#!/usr/bin/env python3
"""Los GIF de Star Virgin: la partida de tools/partida.json repetida en la maquina, solo con sus teclas, y grabada por trozos al ritmo del
MSX2 (un fotograma cada tres cuadros de 1/60 s). La transformacion (b01:6E60) no se graba.

Uso: escenas.py <carpeta> [nombre ...]
"""
import json
import os
import sys

from PIL import Image

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
from imagenes import sobre  # noqa: E402
from jugador import PARTIDA  # noqa: E402
from maquina import CUADRO, Maquina  # noqa: E402

# lo que se apunta al pasar: direccion -> nombre
MARCAS = {0x93D6: "portada", 0x9AB7: "menu", 0x89C3: "nombre", 0x5494: "fase", 0x54A2: "recorrido", 0x551A: "bicho", 0x6E60: "transformacion", 0x728C: "pelea", 0x72BB: "vencido", 0x971F: "clave", 0x9BE5: "final", 0x9F1B: "creditos", 0x9C0A: "quieto", 0x680E: "habla", 0xA08A: "game_over"}


def reproduce(teclas, fin, cada=None, marca=None, pinta=False):
    """Repite la partida. cada(m) se llama en cada cuadro; marca(nombre, m), al pasar por una de MARCAS la primera vez tras otra distinta."""
    m = Maquina(ciega=not pinta)
    m.tecla()
    ds = list(MARCAS)
    for i, a in enumerate(ds):
        m._paradas[i] = a
    ultimo = None
    for t, q in list(teclas) + [[fin, ""]]:
        m._hasta_ciclo.value = t
        while m.reloj < t:
            c = m.cuadro
            m._np.value = len(ds) if marca else 0
            m._anda(1)
            if m._parado.value > 0 and marca and MARCAS[m._parado.value] != ultimo:
                ultimo = MARCAS[m._parado.value]
                marca(ultimo, m)
            if cada and m.cuadro != c:
                cada(m)
        m._hasta_ciclo.value = -1
        m.tecla(*(q.split("+") if q else ()))
    m._np.value = 0
    return m


def gif(cuadros, ruta, esc=2):
    """cuadros: [(imagen, cuadros de 1/60 s)]; se juntan los iguales y el tiempo se redondea acumulado."""
    junta = []
    for i, n in cuadros:
        if junta and junta[-1][0].tobytes() == i.tobytes():
            junta[-1][1] += n
        else:
            junta.append([i, n])
    dur, ac, ya = [], 0.0, 0
    for _, n in junta:
        ac += n * 100 / 59.92
        dur.append((round(ac) - ya) * 10)
        ya = round(ac)
    im = [i.resize((i.width * esc, i.height * esc), Image.NEAREST) if esc > 1 else i for i, _ in junta]
    colores = sorted({c for i, _ in junta for _, c in i.getcolors(65536)})
    if len(colores) <= 255:                              # una sola paleta para todo: nada de colores aproximados
        P = Image.new("P", (1, 1))
        P.putpalette(sum((list(c) for c in colores), []) + [0] * (768 - 3 * len(colores)))
        im = [i.quantize(palette=P, dither=Image.NONE) for i in im]
    im[0].save(ruta, save_all=True, append_images=im[1:], duration=[max(20, d) for d in dur], loop=0, optimize=False, disposal=1)
    return len(im), sum(dur) / 1000


def tramos():
    """[(nombre, cuadro)] de la partida, en orden."""
    with open(PARTIDA, encoding="utf-8") as f:
        p = json.load(f)
    v = []
    reproduce(p["teclas"], p["fin"], marca=lambda n, m: v.append((n, m.cuadro, m.b(0xD8A7))))
    return p, v


def escenas(v):
    """{fichero: (primer cuadro, ultimo)} sacado de las marcas."""
    E, fin = {}, v[-1][1]
    sig = {i: v[i + 1][1] if i + 1 < len(v) else fin + 600 for i in range(len(v))}
    primero = {}
    for i, (n, c, f) in enumerate(v):
        if n == "portada" and n not in primero:
            E["portada"] = (c, sig[i])
        elif n == "menu":
            E["nombre"] = (next(c2 for n2, c2, _ in v[i:] if n2 == "nombre"), next(c2 for n2, c2, _ in v[i:] if n2 == "fase"))
        elif n == "pelea" and (n, f) not in primero:
            E["pelea_%d" % f] = (c - 40, next(c2 for n2, c2, _ in v[i:] if n2 in ("clave", "final")) - 5)
        elif n == "clave" and n not in primero:
            E["clave"] = (c, next(c2 for n2, c2, _ in v[i:] if n2 == "fase"))
        elif n == "recorrido" and f in (1, 2, 3, 4, 5) and (n, f) not in primero:
            E["recorrido_%d" % f] = (c, c + 60 * 45)
        elif n == "final":
            E["final"] = (c, next(c2 for n2, c2, _ in v[i:] if n2 == "quieto") + 60)
        primero[n] = primero[n, f] = 1
    for n in E:                                          # las peleas largas, su ultimo minuto
        if n.startswith("pelea") and E[n][1] - E[n][0] > 3600:
            E[n] = E[n][1] - 3600, E[n][1]
    return E


def graba(d, solo=()):
    p, v = tramos()
    E = {k: x for k, x in escenas(v).items() if not solo or k in solo}
    prohibido = []                                       # la transformacion: desde que empieza hasta la pelea
    for i, (n, c, _) in enumerate(v):
        if n == "transformacion":
            prohibido.append((c, next(c2 for n2, c2, _ in v[i:] if n2 == "pelea")))
    fotos = {k: [] for k in E}
    paso = 3
    antes = [None]

    def cada(m):
        k = m.cuadro
        aqui = [n for n, (a, b) in E.items() if a <= k < b]
        m._ciega.value = 0 if any(a - 3 <= k < b for a, b in E.values()) else 1
        if "portada" in aqui and k % paso == paso - 1:
            antes[0] = m.foto()
        if k % paso or not aqui or any(a <= k < b for a, b in prohibido):
            return
        i = m.foto()
        if "portada" in aqui and antes[0]:               # el nombre y el mar salen en cuadros alternos: se ven a la vez
            i = Image.blend(antes[0], i, 0.5)
        for n in aqui:
            fotos[n].append((i, paso))
        for n, (a, b) in E.items():
            if b <= k + paso and fotos.get(n):
                x = gif(fotos.pop(n), os.path.join(d, n + ".gif"), 1 if n.startswith("recorrido") else 1)
                print(n, x, os.path.getsize(os.path.join(d, n + ".gif")), flush=True)
    fin = max([p["fin"]] + [b * CUADRO + CUADRO for _, b in E.values()])
    reproduce(p["teclas"], p["fin"], cada)
    del fin
    for n in list(fotos):
        if fotos[n]:
            x = gif(fotos.pop(n), os.path.join(d, n + ".gif"), 1)
            print(n, x, os.path.getsize(os.path.join(d, n + ".gif")), flush=True)


def graba_suelta(m, fin, paso=3):
    """Avanza la maquina `fin` cuadros grabandolos."""
    m._ciega.value = 0
    q = []
    for k in range(fin):
        m.corre(1)
        if k % paso == 0:
            q.append((m.foto(), paso))
    return q


def en_la_calle():
    """La partida, hasta que empieza la fase 1; devuelve la maquina."""
    return hasta_la_marca("recorrido", 1)


def hasta_la_marca(nombre, fase=None):
    """La partida, hasta la primera vez que pasa por esa marca."""
    with open(PARTIDA, encoding="utf-8") as f:
        p = json.load(f)
    corte = []
    reproduce([x for x in p["teclas"] if x[0] < 9500 * CUADRO], 9500 * CUADRO, marca=lambda n, m: corte.append((n, m.reloj, m.b(0xD8A7))))
    t = next(r for n, r, f in corte if n == nombre and fase in (None, f))
    return reproduce([x for x in p["teclas"] if x[0] < t], t)


def menu(d):
    """El menu: abajo y arriba."""
    m = hasta_la_marca("menu")
    m.tecla()
    q = graba_suelta(m, 230)
    for t in ("abajo", "arriba"):
        m.tecla(t)
        q += graba_suelta(m, 6)
        m.tecla()
        q += graba_suelta(m, 54)
    print("menu", gif(q, os.path.join(d, "menu.gif"), 1), flush=True)


def fase_0(d):
    """La escena de la jungla; cada vez que se aprieta A, ella grita una cosa u otra (b00:55F9)."""
    m = hasta_la_marca("bicho")
    q = []
    for k in range(4):
        m.tecla("A")
        q += graba_suelta(m, 9)
        m.tecla()
        q += graba_suelta(m, 51)
    print("fase_0", gif(q, os.path.join(d, "fase_0.gif"), 1), flush=True)


def game_over(d):
    """Con las teclas: anda a la derecha, sin esquivar nada, hasta quedarse sin energia; luego, CONTINUE."""
    m = en_la_calle()
    q, visto = [], None
    for k in range(60 * 200):
        if visto is None and k % 24 == 0:                # con un salto de vez en cuando, por los escalones
            m.tecla(*("derecha", "arriba")[:1 + (k % 72 == 0)])
        m._np.value = 0
        m._ciega.value = 0
        m.corre(1)
        if k % 3 == 0:
            q.append((m.foto(), 3))
        if visto is None and m.b(0xD062) == 1:
            visto = k
            m.tecla()
            q = q[-100:]
        if visto and k == visto + 60:                    # la fase espera un boton (b00:5506)
            m.tecla("A")
        if visto and k == visto + 70:
            m.tecla()
        if visto and k == visto + 60 * 14:
            break
    print("game_over", gif(q, os.path.join(d, "game_over.gif"), 1), flush=True)


def armas(d):
    """Las tres armas. El arma se pone escribiendo en la memoria (0xD063); lo demas, con las teclas."""
    for n, t in ((1, "matamoscas"), (2, "barutan"), (3, "spray")):
        m = en_la_calle()
        m.pon(0xD063, n)
        m._ciega.value = 0
        q, usada = [], 0
        for k in range(60 * 14):
            if k % 6 == 0:
                cerca = [m.trozo(0xD0B0 + 0x13 * c, 3) for c in range(36)]
                cerca = [f for f in cerca if f[0] & 0xC0 == 0xC0 and f[0] & 63 == 0 and 0 <= f[1] - m.b(0xD89E) - 8 < 16 and 0 <= f[2] - (m.b(0xD89F) - 16) < 40]
                if usada:
                    m.tecla()
                    usada += 1
                elif cerca:
                    m.tecla("B")
                    usada = 1
                else:
                    m.tecla("derecha")
            m.corre(1)
            if k % 3 == 0:
                q.append((m.foto(), 3))
            if usada > 50:
                break
        print("arma", t, usada, gif(q, os.path.join(d, "arma_%s.gif" % t), 1), flush=True)


def animados(d):
    """Los enemigos, con sus dibujos alternados como al moverse, y las cinco peleas quietas no: solo lo que cambia de dibujo."""
    for n in range(9):
        q = []
        for f in (0, 2):
            i = Image.new("RGB", (40, 34), (96, 96, 104))
            sobre(i, F.cosa(F.LISTA_ENEMIGO[n], f), 1, 4, 4)
            q.append((i, 12))
        gif(q, os.path.join(d, "enemigo_%d.gif" % n), 4)


if __name__ == "__main__":
    os.makedirs(sys.argv[1], exist_ok=True)
    graba(sys.argv[1], sys.argv[2:])
    if len(sys.argv) == 2:
        animados(sys.argv[1])
        menu(sys.argv[1])
        fase_0(sys.argv[1])
        armas(sys.argv[1])
        game_over(sys.argv[1])
