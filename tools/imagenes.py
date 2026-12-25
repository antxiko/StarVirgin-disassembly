#!/usr/bin/env python3
"""Las imagenes de Star Virgin, dibujadas desde la ROM con tools/formatos.py. Las que llevan letreros nuestros salen dos veces, en espanol y,
con _en, en ingles; de las grandes hay ademas una reducida, con _peq.

Uso: imagenes.py <carpeta>
"""
import os
import sys

from PIL import Image, ImageDraw, ImageFont

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402

FONDO, TINTA, CLARO = (24, 24, 32), (235, 235, 235), (255, 214, 90)
FASES = {1: ("La ciudad", "The town"), 2: ("El mar", "The sea"), 3: ("La aldea", "The village"), 4: ("La selva", "The jungle"), 5: ("La base", "The base")}
CAPSULA = {9: ("patada", "kick"), 10: ("salto", "jump"), 11: ("golpe", "punch"), 12: ("espada", "sword")}
DA = {0: ("corazon", "heart"), 1: ("platano", "banana"), 2: ("uvas", "grapes"), 3: ("melon", "melon"), 4: ("sake", "sake"), 5: ("cartera", "wallet"), 6: ("dinero", "money"), 7: ("coco", "coconut"),
      8: ("cerveza", "beer"), 0x80: ("matamoscas", "swatter"), 0x81: ("barutan", "barutan"), 0x82: ("spray", "spray")}
DA_BIEN = {"corazon": "corazón", "platano": "plátano", "melon": "melón"}


def fuente(t, ya={}):
    if t not in ya:
        for n in ("arial.ttf", "DejaVuSans.ttf", "Arial.ttf"):      # hacen falta acentos
            try:
                ya[t] = ImageFont.truetype(n, t)
                break
            except OSError:
                pass
        else:
            raise RuntimeError("hace falta una letra con acentos: arial.ttf o DejaVuSans.ttf")
    return ya[t]


def im(L, P):
    P = F.paleta(P) if isinstance(P, int) else P
    i = Image.new("RGB", (len(L[0]), len(L)))
    i.putdata([P[v] for f in L for v in f])
    return i


def x(i, n):
    return i.resize((i.width * n, i.height * n), Image.NEAREST)


def sobre(i, pix, P, x0, y0, esc=1):
    """Pinta {(x, y): color} encima de una imagen."""
    P = F.paleta(P) if isinstance(P, int) else P
    for (a, b), v in pix.items():
        for j in range(esc):
            for k in range(esc):
                if 0 <= (x0 + a) * esc + k < i.width and 0 <= (y0 + b) * esc + j < i.height:
                    i.putpixel(((x0 + a) * esc + k, (y0 + b) * esc + j), P[v])


def suelto(pix, P, margen=2, fondo=(96, 96, 104)):
    xs, ys = [a for a, _ in pix], [b for _, b in pix]
    i = Image.new("RGB", (max(xs) - min(xs) + 1 + 2 * margen, max(ys) - min(ys) + 1 + 2 * margen), fondo)
    sobre(i, pix, P, margen - min(xs), margen - min(ys))
    return i


def rotulo(d, xy, t, tam=13, color=TINTA, ancla="la", caja=False):
    f = fuente(tam)
    if caja:
        b = d.textbbox(xy, t, font=f, anchor=ancla)
        d.rectangle((b[0] - 2, b[1] - 1, b[2] + 2, b[3] + 1), fill=(0, 0, 0))
    d.text(xy, t, font=f, fill=color, anchor=ancla)


def ancho(t, tam=13):
    return fuente(tam).getlength(t)


def guarda(i, d, nombre, en=False, peq=0):
    n = nombre + ("_en" if en else "")
    i.save(os.path.join(d, n + ".png"), optimize=True)
    if peq:
        i.resize((peq, round(i.height * peq / i.width)), Image.BOX).save(os.path.join(d, n + "_peq.png"), optimize=True)


# ---------------------------------------------------------------- mapas
def que_da(conv):
    return [q[2] for q in F.frases(conv) if q[2] != 0xFE]


def lugar(fase, s, bichos=True):
    """El lienzo de la calle o de una sala con su gente, y los sprites encima, a escala 1."""
    if s:
        t, c = F.sala(s)
        L = F.dibuja_mapa(c, t, 16)
    else:
        c = F.CAPA_DE_FASE[fase]
        L = F.dibuja_mapa(c, 0, F.columnas_de_capa(c))
        if fase in (1, 3, 4, 5):
            r, y = F.robot_lejos(fase)
            F.pon(L, r, (F.pal(0xB2F5 + 2 * c, 15) - 0xC060) // 16 * 8, y, hueco=0)
    for _, col, fil, ret, _ in F.gente(fase, s):
        if ret < 54:
            F.pon(L, F.retrato(ret), col * 8, fil * 8, hueco=0)
    i = im(L, fase)
    if bichos:
        for q, a, b in F.cosas(fase, s):
            pix = F.cosa(F.LISTA_CAPSULA, 2 * (q - 9)) if q >= 9 and fase != 2 else F.cosa(F.LISTA_CAPSULA, q) if fase == 2 else F.cosa(F.LISTA_ENEMIGO[q], 0)
            sobre(i, pix, fase, a, b + 1)
    return i


def mapa_de_fase(d, fase):
    i1 = lugar(fase, 0)
    n = -(-i1.width // 512)
    for en in (0, 1):
        alto = 256 + 46
        o = Image.new("RGB", (1024 + 16, 34 + n * alto), FONDO)
        dr = ImageDraw.Draw(o)
        rotulo(dr, (8, 6), FASES[fase][en] + (": the street, left to right" if en else ": la calle, de izquierda a derecha") if fase != 2 else FASES[2][en] + (": from left to right" if en else ": de izquierda a derecha"), 18, CLARO)
        for k in range(n):
            y = 34 + k * alto
            o.paste(x(i1.crop((k * 512, 0, min(i1.width, k * 512 + 512), 128)), 2), (8, y + 40))
            fin = [0, 0]                                   # dos renglones de letreros: ninguno pisa al de al lado
            marcas = [(col * 8, "%s %d" % ("Room" if en else "Sala", dest)) for s, col, _, _, dest, *_ in F.puertas(fase) if s == 0 and dest]
            marcas += [(col * 8, "to the other level" if en else "al otro nivel") for s, col, _, _, dest, *_ in F.puertas(fase) if s == 0 and not dest]
            marcas += [(col * 8, str(q)) for q, col, _, ret, _ in F.gente(fase, 0) if ret < 54]
            for px, t in sorted(marcas):
                if not k * 512 <= px < k * 512 + 512:
                    continue
                px = 8 + (px - k * 512) * 2
                w = ancho(t, 13) + 10
                px = min(px, 1024 - w + 8)
                fila = 0 if px >= fin[0] else 1
                rotulo(dr, (px, y + 4 + 17 * fila), t, 13, CLARO if t.isdigit() else TINTA)
                fin[fila] = px + w
        guarda(o, d, "mapa_fase_%d" % fase, en, 780)


def salas_de_fase(d, fase):
    ps = F.puertas(fase)
    ss = sorted({p[4] for p in ps if p[4]})
    por = 4
    an, al = 256 + 14, 256 + 58
    for en in (0, 1):
        o = Image.new("RGB", (por * an + 14, 34 + -(-len(ss) // por) * al), FONDO)
        dr = ImageDraw.Draw(o)
        rotulo(dr, (8, 6), FASES[fase][en] + (": the rooms" if en else ": las salas"), 18, CLARO)
        for k, s in enumerate(ss):
            a, b = 14 + k % por * an, 34 + k // por * al
            o.paste(x(lugar(fase, s), 2), (a, b + 20))
            desde = sorted({p[0] for p in ps if p[4] == s})
            rotulo(dr, (a, b + 2), "%s %d" % ("Room" if en else "Sala", s), 14, CLARO)
            t = ("from: " if en else "desde: ") + ", ".join((("street" if en else "calle") if not q else str(q)) for q in desde)
            rotulo(dr, (a + 254, b + 3), t, 12, TINTA, "ra")
            hay = []
            for q, _, _, ret, conv in F.gente(fase, s):
                da = [DA[v][en] for v in que_da(conv)]
                da = [v if en else DA_BIEN.get(v, v) for v in da]
                hay.append("%d%s" % (q, (": " + ", ".join(da)) if da else ""))
            hay += [("capsule: " if en else "cápsula: ") + CAPSULA[q][en] for q, *_ in F.cosas(fase, s) if q >= 9]
            # en dos renglones si no cabe
            r = [""]
            for h in hay:
                if r[-1] and ancho(r[-1] + "  " + h, 12) > 254:
                    r.append("")
                r[-1] += ("  " if r[-1] else "") + h
            for j, t in enumerate(r[:2]):
                rotulo(dr, (a, b + 278 + 15 * j), t, 12)
        guarda(o, d, "salas_fase_%d" % fase, en, 780)


# ---------------------------------------------------------------- hojas
def hoja(piezas, cols, esc=2, tam=12, sep=12, titulo=None, fondo=FONDO):
    """piezas: [(imagen, letrero)]; cada columna, tan ancha como lo mas ancho que lleva."""
    piezas = [(x(i, esc), t.split("\n")) for i, t in piezas]
    filas = [piezas[k:k + cols] for k in range(0, len(piezas), cols)]
    an = [int(max(max([f[c][0].width] + [ancho(t, tam) for t in f[c][1]]) for f in filas if c < len(f))) for c in range(max(len(f) for f in filas))]
    al = [max(i.height for i, _ in f) + (tam + 4) * max(len(t) for _, t in f) + 6 for f in filas]
    y = 34 if titulo else sep
    W = max(sum(an) + sep * (len(an) + 1), int(ancho(titulo or "", 18)) + 28)
    o = Image.new("RGB", (W, y + sum(al) + sep * len(al)), fondo)
    dr = ImageDraw.Draw(o)
    if titulo:
        rotulo(dr, (sep, 7), titulo, 18, CLARO)
    for f, h in zip(filas, al):
        a = sep
        base = max(i.height for i, _ in f)
        for (i, t), w in zip(f, an):
            o.paste(i, (a + (w - i.width) // 2, y + base - i.height))
            for j, q in enumerate(t):
                rotulo(dr, (a + w / 2, y + base + 4 + j * (tam + 4)), q, tam, TINTA, "ma")
            a += w + sep
        y += h + sep
    return o


def dos(d, nombre, f, peq=0):
    for en in (0, 1):
        guarda(f(en), d, nombre, en, peq)


ENEMIGOS = [("0: bota, 32 pasos a cada lado", "0: hops, 32 steps each way"), ("1: vuela en zigzag", "1: flies in zigzag"), ("2: anda, 32 pasos a cada lado", "2: walks, 32 steps each way"), ("3: vuela al azar", "3: flies at random"),
            ("4: aletea y va y viene", "4: flutters to and fro"), ("5: vuela deprisa, a brincos", "5: flies fast, bobbing"), ("6: se arrastra, 48 pasos a cada lado", "6: crawls, 48 steps each way"), ("7: sube y baja, 16 pasos", "7: up and down, 16 steps"), ("8: anda, 32 pasos a cada lado", "8: walks, 32 steps each way")]


def enemigos(en):
    P = []
    for n in range(9):
        a, b = suelto(F.cosa(F.LISTA_ENEMIGO[n], 0), 1), suelto(F.cosa(F.LISTA_ENEMIGO[n], 2), 1)
        o = Image.new("RGB", (a.width + b.width + 6, max(a.height, b.height)), (96, 96, 104))
        o.paste(a, (0, o.height - a.height))
        o.paste(b, (a.width + 6, o.height - b.height))
        P.append((o, ENEMIGOS[n][en]))
    return hoja(P, 3, 4, 13, titulo="The nine enemies" if en else "Los nueve enemigos")


def objetos(en):
    N = [("patada %d" % n, "kick %d" % n) for n in range(1, 6)] + [("salto %d" % n, "jump %d" % n) for n in range(1, 6)] + [("golpe %d" % n, "punch %d" % n) for n in range(1, 6)] + [
        ("espada", "sword"), ("plátano: 10", "banana: 10"), ("uvas: 20", "grapes: 20"), ("melón: 30", "melon: 30"), ("sake", "sake"), ("cartera", "wallet"), ("dinero", "money"), ("coco", "coconut"),
        ("cerveza", "beer"), ("matamoscas", "fly swatter"), ("barutan", "barutan"), ("spray", "bug spray")]
    return hoja([(im(F.icono(k), 1), n[en]) for k, n in enumerate(N)], 9, 3, 12, titulo="The icons on the panel" if en else "Los iconos del marcador")


def armas_y_capsulas(en):
    P = [(suelto(F.cosa(F.LISTA_CAPSULA, 2 * k), 1), CAPSULA[9 + k][en]) for k in range(4)]
    for k, n in enumerate((("matamoscas", "fly swatter"), ("barutan", "barutan"), ("spray", "bug spray"))):
        a = F.pal(0xB066 + 2 * k)
        A, B = F.cosa(a, 0), F.cosa(a, 2)
        o = Image.new("RGB", (76, 44), (96, 96, 104))
        sobre(o, A, 1, 2, 14)
        sobre(o, B, 1, 38, 14)
        P.append((o, n[en] + (": at rest and in use" if en else ": en reposo y en uso")))
    return hoja(P, 4, 3, 13, titulo="Capsules and weapons" if en else "Las cápsulas y las armas")


def vecinos(en):
    usos = {}
    for i in range(73):
        q = F.by(0xA8F7 + 6 * i, 6)
        usos.setdefault(q[4], []).append((q[0], q[1]))
    P = []
    for r in range(54):
        P.append((im(F.retrato(r), usos.get(r, [(1, 0)])[0][0]), "%d" % r))
    return hoja(P, 14, 3, 12, 10, titulo="The 54 portraits" if en else "Los 54 retratos")


ROBOT = {0: ("La bestia de la fase 0", "The beast of stage 0"), 1: ("El tanque de la ciudad", "The tank of the town"), 3: ("El samurái de la aldea", "The samurai of the village"), 4: ("El samurái oscuro de la selva", "The dark samurai of the jungle"), 5: ("El gigante de la base", "The giant of the base")}
CAJAS = {0: 0xB7BA, 1: 0xB7E2, 3: 0xB80A, 4: 0xB832, 5: 0xB85A}


def robot(fase):
    an, al, ps = F.poses(fase)
    H = F.hoja_de_robot(fase)

    def f(en):
        P = []
        for k, (a, b, caja) in enumerate(ps):
            if fase != 5 and k & 1:
                continue
            i = x(im([r[a:a + an] for r in H[b:b + al]], 8 + fase), 2)
            dr = ImageDraw.Draw(i)
            for c, col in ((caja, (255, 60, 60)), (F.by(CAJAS[fase] + 4 * k, 4), (90, 255, 90))):
                c = [F.signo(v) if v > 0xF0 or (v == 0xB0 and fase == 5) else v for v in c]
                if fase == 5 and col == (255, 60, 60) and c[2]:
                    c = [ps[k][2][0], 0xB0, ps[k][2][2], 0xF7]
                if c[2] and c[3]:
                    y0, y1 = sorted((c[1], c[3]))
                    x0, x1 = sorted((c[0], c[2]))
                    dr.rectangle((x0 * 2, max(0, y0) * 2, x1 * 2 + 1, y1 * 2 + 1), outline=col)
            P.append((i, ("pose %d" % k)))
        t = ROBOT[fase][en] + (". Red: where it hurts. Green: where it can be hit" if en else ". Rojo: donde hace daño. Verde: donde se le puede dar")
        return hoja(P, 5 if an < 100 else 3, 1, 13, titulo=t)
    return f


ELLA = [("quieta", "standing", 0), ("anda", "walking", 4), ("anda", "walking", 8), ("agachada", "crouching", 0xC), ("salta", "jumping", 0x10), ("prepara el golpe", "winding up", 0x14), ("golpe", "punch", 0x18), ("prepara la patada", "winding up a kick", 0x1C), ("patada", "kick", 0x20),
        ("agachada, prepara", "crouching, winding up", 0x24), ("golpe agachada", "crouching punch", 0x28), ("patada agachada", "crouching kick", 0x2C), ("en el aire, prepara", "in the air, winding up", 0x30), ("golpe en el aire", "punch in the air", 0x34), ("patada en el aire", "kick in the air", 0x38), ("le han dado", "she has been hit", 0x3C)]


def ella_pelea(en):
    P = []
    for es, ing, n in ELLA:
        for esp in (0, 2):
            if esp and n not in (0, 0x18, 0x28, 0x34):
                continue
            pix = F.cuerpo(F.LISTA_ELLA, n + esp)
            i = Image.new("RGB", (80, 66), (96, 96, 104))
            sobre(i, pix, 9, 0, 0)
            c = F.by(0xB6BA + 4 * (n + esp), 4)
            i = x(i, 2)
            if c[2] and c[2] >= c[0]:
                ImageDraw.Draw(i).rectangle((c[0] * 2, c[1] * 2, c[2] * 2 + 1, c[3] * 2 + 1), outline=(90, 255, 90))
            P.append((i, (ing if en else es) + ((", with the sword" if en else ", con la espada") if esp else "")))
    return hoja(P, 5, 1, 13, titulo="Her poses in the fights. Green: where the blow lands" if en else "Sus poses en las peleas. Verde: donde pega")


def fallo_piernas(en):
    P = []
    for n, t in ((0x1A, ("a la derecha: 12 sprites", "to the right: 12 sprites")), (0x1B, ("a la izquierda: 8 de 12", "to the left: 8 out of 12"))):
        i = Image.new("RGB", (80, 66), (96, 96, 104))
        sobre(i, F.cuerpo(F.LISTA_ELLA, n), 9, 0, 0)
        P.append((i, t[en]))
    return hoja(P, 2, 4, 14, titulo="Sword stroke, standing" if en else "Tajo de pie con la espada")


def disparos(en):
    N = [(0xAD71, 0, 9, ("bala del tanque", "the tank's shell")), (0xAD71, 2, 9, ("pinza del tanque", "the tank's claw")), (0xAD71, 4, 9, ("la pinza, otra pose", "the claw, other pose")), (0xAD7D, 0, 12, ("bola del samurái oscuro", "the dark samurai's shot")),
         (0xAD51, 0, 13, ("bola de fuego del gigante", "the giant's fireball")), (0xAD51, 4, 13, ("en el suelo", "on the ground")), (0xAD51, 8, 13, ("en el suelo, luego", "on the ground, later")), (0xAD51, 12, 13, ("en el suelo, al final", "on the ground, at the end")), (0xAD8D, 0, 9, ("chispa del golpe", "spark of a blow"))]
    return hoja([(suelto(F.cuerpo(a, n), p, 3, (24, 24, 72)), t[en]) for a, n, p, t in N], 5, 4, 13, titulo="What flies in the fights" if en else "Lo que vuela en las peleas")


def nubes(en):
    P = [(im(F.nube(n), 8), ("cloud %d" if en else "nube %d") % (n + 1) + (("\nblank", "\nen blanco")[1 - en] if n == 3 else "\n" + ("never read" if en else "no se lee") if n == 4 else "")) for n in range(5)]
    return hoja(P, 5, 4, 13, titulo="The clouds" if en else "Las nubes")


def sin_uso(en):
    o = suelto(F.pinta_sprites(F.fotograma(0xB844, False)[0]), 9, 3, (24, 24, 72))
    P = [(o, ("frame AD8D[1]" if en else "fotograma AD8D[1]"))]
    for k in range(6):
        P.append((suelto(F.pinta_sprites([(0xCEE0 + 48 * k, 0, 0)]), 1), "0B:%04X" % (0xAEE0 + 48 * k)))
    return hoja(P, 7, 4, 13, titulo="Drawings nothing asks for" if en else "Dibujos que no pide nadie")


def paletas(en):
    N = [("Fase 0", "Stage 0"), ("La ciudad", "The town"), ("El mar", "The sea"), ("La aldea", "The village"), ("La selva", "The jungle"), ("La base", "The base"), ("6", "6"), ("7", "7"), ("Pelea 0", "Fight 0"), ("Pelea 1", "Fight 1"), ("10", "10"), ("Pelea 3", "Fight 3"), ("Pelea 4", "Fight 4"), ("Pelea 5", "Fight 5"), ("14", "14"), ("15", "15"),
         ("Portada y menú", "Title and menu"), ("Clave y GAME OVER", "Password and GAME OVER"), ("Créditos", "Credits"), ("Final", "Ending")]
    o = Image.new("RGB", (16 * 26 + 200, 34 + 20 * 24 + 8), FONDO)
    dr = ImageDraw.Draw(o)
    rotulo(dr, (10, 7), "The 20 palettes" if en else "Las 20 paletas", 18, CLARO)
    for p in range(20):
        rotulo(dr, (10, 38 + 24 * p), "%d" % p + ("" if N[p][en].isdigit() else "  " + N[p][en]), 13)
        for c, v in enumerate(F.paleta(p)):
            dr.rectangle((190 + 26 * c, 34 + 24 * p, 190 + 26 * c + 24, 34 + 24 * p + 21), fill=v)
    return o


def letras(en):
    P = []
    for c in range(0x70):
        L = F.casilla4(6, 0xE0 + c)
        P.append((im(L, 1), "%02X" % c))
    return hoja(P, 16, 3, 11, 8, titulo="The letters and their codes" if en else "Las letras y su código")


def portada():
    """La portada como la deja b02:93D6: el mar, el nombre del juego y ella."""
    L = F.lienzo(256, 192)
    for f in range(24):
        for c in range(32):
            F.pon(L, F.casilla16(9, F.by(0xBC9C + 2 * f + (c & 1))), c * 8, f * 8)
    F.pon(L, F.nombre_del_juego(), 64, 8, hueco=None)
    return L


def main(d):
    os.makedirs(d, exist_ok=True)
    for f in FASES:
        mapa_de_fase(d, f)
        if f != 2:
            salas_de_fase(d, f)
    dos(d, "enemigos", enemigos)
    dos(d, "iconos", objetos)
    dos(d, "capsulas_y_armas", armas_y_capsulas)
    dos(d, "retratos", vecinos, 780)
    for f in ROBOT:
        dos(d, "robot_%d" % f, robot(f), 780 if f == 5 else 0)
    dos(d, "ella_pelea", ella_pelea, 780)
    dos(d, "fallo_piernas", fallo_piernas)
    dos(d, "disparos", disparos)
    dos(d, "nubes", nubes)
    dos(d, "sin_uso", sin_uso)
    dos(d, "paletas", paletas)
    dos(d, "letras", letras)
    x(im(F.nombre_del_juego(), 0x10), 4).save(os.path.join(d, "nombre_del_juego.png"))
    x(im(F.emblema(), 1), 4).save(os.path.join(d, "emblema.png"))
    o = Image.new("RGB", (8 * 18 - 2, 24), (96, 96, 104))
    for n in range(8):
        a = im(F.ella_andando(n), 1)
        o.paste(a, (18 * n, 0), Image.eval(a.convert("L"), lambda v: 255 if v else 0))
    x(o, 4).save(os.path.join(d, "ella_andando.png"))
    x(im(F.ella_en_la_tabla(), 2), 4).save(os.path.join(d, "ella_en_la_tabla.png"))
    o = Image.new("RGB", (4 * 68 - 4, 64), FONDO)
    for n in range(4):
        o.paste(im(F.descomprime(n), 0x11), (68 * n, 0))
    x(o, 3).save(os.path.join(d, "fotos_de_la_clave.png"))
    x(im(F.por_casillas(0xA000, 9), 0x12), 3).save(os.path.join(d, "dibujo_de_los_creditos.png"))
    o = Image.new("RGB", (3 * 68 - 4, 48), FONDO)
    for n, a in enumerate((0xA086, 0xA0B8, 0xA0EA)):
        o.paste(im(F.por_casillas(a, 9), 0x13), (68 * n, 0))
    x(o, 4).save(os.path.join(d, "volcan_del_final.png"))
    x(im(F.marco(), 1), 2).save(os.path.join(d, "marco.png"))


if __name__ == "__main__":
    main(sys.argv[1])
