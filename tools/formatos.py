"""Los formatos de Star Virgin, leidos de la ROM y pintados como los pinta el juego: casillas de cuatro colores y de dieciseis, paletas,
mapas, sprites, robots, dibujos comprimidos y textos. Los dibujos son listas de filas de indices de color (0 a 15)."""
import os
import unicodedata

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def rom():
    ruta = os.path.join(RAIZ, "starvirgin.rom")
    if not os.path.exists(ruta):
        raise RuntimeError("falta starvirgin.rom (Star Virgin, Pony Canyon, MSX2, 131072 bytes)")
    with open(ruta, "rb") as f:
        return f.read()


ROM = rom()


def des(a, b=3):
    """Desplazamiento en la ROM de la direccion `a` con el banco `b` en 0xA000."""
    return a - 0x4000 if a < 0xA000 else b * 0x2000 + a - 0xA000


def by(a, n=None, b=3):
    o = des(a, b)
    return ROM[o] if n is None else ROM[o:o + n]


def pal(a, b=3):
    return by(a, None, b) | by(a + 1, None, b) << 8


# ---------------------------------------------------------------- colores
def paleta(n):
    """Los 16 colores de la paleta n (0xAC32), en RGB."""
    t = by(0xAC32 + 32 * n, 32)
    return [((t[2 * i] >> 4 & 7) * 255 // 7, (t[2 * i + 1] & 7) * 255 // 7, (t[2 * i] & 7) * 255 // 7) for i in range(16)]


# ---------------------------------------------------------------- casillas
def casilla4(banco, n):
    """b00:4C10: 16 bytes en 0xA000 + 16n, dos bits por punto, y cuatro colores en 0xBC00 + 2n."""
    p, c = by(0xA000 + 16 * n, 16, banco), by(0xBC00 + 2 * n, 2, banco)
    col = (c[0] >> 4, c[0] & 15, c[1] >> 4, c[1] & 15)
    return [[col[p[2 * y + (x >> 2)] >> (6 - 2 * (x & 3)) & 3] for x in range(8)] for y in range(8)]


def casilla16(banco, n, base=0xA000):
    p = by(base + 32 * n, 32, banco)
    return [[p[4 * y + (x >> 1)] >> (0 if x & 1 else 4) & 15 for x in range(8)] for y in range(8)]


def lienzo(an, al, c=0):
    return [[c] * an for _ in range(al)]


def pon(L, d, x, y, hueco=None, espejo=False):
    """Pone el dibujo d en el lienzo; el color `hueco` no se pinta."""
    for j, f in enumerate(d):
        if 0 <= y + j < len(L):
            for i, v in enumerate(reversed(f) if espejo else f):
                if v != hueco and 0 <= x + i < len(L[0]):
                    L[y + j][x + i] = v
    return L


# ---------------------------------------------------------------- mapas
def mapa(capa):
    """b00:4D6F: 128 columnas de ocho bloques de 2 x 2 casillas; 4096 casillas por columnas de 16."""
    bl, mp = pal(0xABCA + 4 * capa), pal(0xABCC + 4 * capa)
    M = [0] * 4096
    for c in range(128):
        for f in range(8):
            q = by(bl + 4 * by(mp + 8 * c + f, None, 12), 4, 12)
            i = 32 * c + 2 * f
            M[i], M[i + 16], M[i + 1], M[i + 17] = q
    return M


def casilla_de_capa(capa, t):
    """b00:5045 y 5054: las 112 primeras son del banco 6; las demas, del banco y sitio de la capa."""
    if t < 0x70:
        return casilla4(6, 0x70 + t)
    b, o = by(0xABEA + 3 * capa), pal(0xABEB + 3 * capa)
    return casilla4(b, t - 0x70 + o)


def dibuja_mapa(capa, desde, columnas):
    M, L, ya = mapa(capa), lienzo(columnas * 8, 128), {}
    for c in range(columnas):
        for f in range(16):
            t = M[(desde + c) * 16 + f]
            if t not in ya:
                ya[t] = casilla_de_capa(capa, t)
            pon(L, ya[t], c * 8, f * 8)
    return L


CAPA_DE_FASE = [by(0xAEED + 4 * f) for f in range(6)]


def columnas_de_capa(c):
    """Hasta donde deja correr el mapa b00:58E1, mas las 16 columnas que se ven."""
    return 16 if c == 0 else (pal(0xAFB7 + 2 * c) - 0xC060) // 16 + 16


def sala(s):
    """(columna de la tira, capa) de la sala s, de 1 a 91."""
    t, c = by(0xA200 + 2 * (s - 1), 2)
    return t * 16, c


def retrato(n):
    """b00:5310: 2 x 3 casillas del banco 8."""
    L = lienzo(16, 24)
    for i in range(6):
        pon(L, casilla4(8, 0xE0 + by(0xAA72 + 6 * n + i, None, 13)), i % 2 * 8, i // 2 * 8)
    return L


def gente(fase, s):
    """[(numero, columna, fila, retrato, conversacion)] de esa fase y esa sala."""
    out = []
    for i in range(73):
        q = by(0xA8F7 + 6 * i, 6)
        if q[0] == fase and q[1] == s:
            out.append((i, q[2], q[3], q[4], q[5]))
    return out


def puertas(fase):
    """[(sala, columna, fila, tecla, sala a la que lleva, X, Y, columna de llegada)]. El cartucho cuenta dos de mas en la fase 1."""
    a = pal(0xA2B6 + 2 * fase)
    n = {0: 0, 1: 52, 2: 0}.get(fase, by(a))
    out = []
    for i in range(n):
        q = by(a + 1 + 9 * i, 9)
        m = (q[1] | q[2] << 8) - 0xC060
        out.append((q[0], m // 16, m % 16, q[3], q[4], q[5], q[6], ((q[7] | q[8] << 8) - 0xC060) // 16))
    return out


def cosas(fase, s=0):
    """[(que es, X, Y)] de la calle (s = 0) o de una sala."""
    a = pal(0xBADD + 2 * (s - 1), 13) if s else pal(0xBAD1 + 2 * fase, 13)
    out = []
    while by(a, None, 13) != 0xFF:
        out.append((by(a, None, 13), pal(a + 1, 13), by(a + 3, None, 13)))
        a += 4
    return out


# ---------------------------------------------------------------- sprites
def sprite(p):
    """32 bytes de dibujo y 16 de color; desde 0xC000 estan en el banco 0x0B (b01:63A1)."""
    return by(p, 48, 10) if p < 0xC000 else by(p - 0x2000, 48, 11)


def signo(v):
    return v - 256 if v > 127 else v


def fotograma(p, cuerpo):
    """([(sprite, dx, dy)], caja) del fotograma en 0x0D:p; los de los cuerpos de la pelea llevan caja."""
    n = by(p, None, 13)
    a = p + (5 if cuerpo else 1)
    pz = [(pal(a + 4 * i, 13), signo(by(a + 4 * i + 2, None, 13)), signo(by(a + 4 * i + 3, None, 13))) for i in range(n)]
    return pz, tuple(by(p + 1, 4, 13)) if cuerpo else None


def pinta_sprites(piezas, espejo=False):
    """{(x, y): color} como lo hace el V9938: el sprite de menor numero tapa; con el bit CC (0x40), se suma (OR) al anterior."""
    pix = {}
    ys = [dy for _, _, dy in piezas] or [0]
    for y in range(min(ys), max(ys) + 16):
        ya, g, hay = {}, {}, set()

        def cierra():
            for x in hay:
                ya.setdefault(x, g.get(x, 0))
        for p, dx, dy in piezas:
            f = y - dy
            if not 0 <= f < 16:
                continue
            r = sprite(p)
            c, bits = r[32 + f], r[f] << 8 | r[16 + f]
            if not c & 0x40:
                cierra()
                g, hay = {}, set()
            x0 = dx - (32 if c & 0x80 else 0)
            for k in range(16):
                if bits >> (k if espejo else 15 - k) & 1:
                    g[x0 + k] = g.get(x0 + k, 0) | c & 15
                    hay.add(x0 + k)
        cierra()
        for x, v in ya.items():
            if v:
                pix[x, y] = v
    return pix


def cosa(lista, n):
    """El fotograma n de una lista de 0x0D; los impares van en espejo (b01:6391)."""
    return pinta_sprites(fotograma(pal(lista + 2 * n, 13), False)[0], n & 1)


def cuerpo(lista, n):
    return pinta_sprites(fotograma(pal(lista + 2 * n, 13), True)[0], n & 1)


LISTA_ENEMIGO = [pal(0xAC20 + 2 * i) for i in range(9)]
LISTA_CAPSULA, LISTA_ELLA = 0xAD95, 0xACC9


# ---------------------------------------------------------------- robots
def trozos(fase):
    a = pal(0xB2E9 + 2 * fase)
    return [(pal(a + 1 + 6 * k),) + tuple(by(a + 3 + 6 * k, 4)) for k in range(by(a))]


def hoja_de_robot(fase):
    """b01:7319: las dos paginas altas de la VRAM (256 x 512) con las poses del robot y sus espejos."""
    L = lienzo(256, 512)
    for p, f, c, f2, c2 in trozos(fase):
        an, al, esp = by(p, 3, 13)
        for i in range(an * al):
            t = pal(p + 3 + 2 * i, 13)
            if t:
                T = casilla4(7 + (t >> 9), t & 0x1FF)
                x, y = i % an, i // an
                pon(L, T, (c + x) * 8, (f + y - 64) * 8)
                if esp:
                    pon(L, T, (c2 - x) * 8, (f2 + y - 64) * 8, espejo=True)
    return L


def poses(fase):
    """(ancho, alto, [(X, Y en la hoja, caja)]) de b02:86EA."""
    a = pal(0xB872 + 2 * fase)
    an, al = pal(a), pal(a + 2)
    n = {0: 10, 1: 10, 3: 10, 4: 10, 5: 3}[fase]
    return an, al, [(pal(a + 4 + 8 * i), pal(a + 6 + 8 * i) - 0x200, tuple(by(a + 8 + 8 * i, 4))) for i in range(n)]


def pose(fase, n):
    an, al, ps = poses(fase)
    x, y, _ = ps[n]
    return [f[x:x + an] for f in hoja_de_robot(fase)[y:y + al]]


def robot_lejos(fase):
    """b00:5780: el que espera al final de la fase; (dibujo, Y dentro de la ventana)."""
    b, fila, q = by(0xAF1B + 4 * fase), by(0xAF1C + 4 * fase), pal(0xAF1D + 4 * fase)
    an, al = by(q, 2, 13)
    L = lienzo(an * 8, al * 8)
    for i in range(an * al):
        t = by(q + 2 + i, None, 13)
        if t:
            pon(L, casilla4(b, t), i % an * 8, i // an * 8)
    return L, (fila - 0x68) * 8


# ---------------------------------------------------------------- dibujos sueltos
def por_casillas(a, banco, casilla=casilla16, suma=0):
    """Ancho, alto y casillas, en el banco 0x0D."""
    an, al = by(a, 2, 13)
    L = lienzo(an * 8, al * 8)
    for i in range(an * al):
        t = by(a + 2 + i, None, 13)
        if t or not suma:
            pon(L, casilla(banco, t + suma), i % an * 8, i // an * 8)
    return L


def nombre_del_juego():
    return por_casillas(0xA11C, 6, casilla4, 0x150)


def descomprime(n):
    """b01:71A4: 0n b, n+1 veces b; n0 a b, n+1 veces la pareja; lo demas, tal cual. 64 x 64 puntos."""
    a, out = des(pal(0xB2B9 + 2 * n), 15), []
    while len(out) < 2048:
        c = ROM[a]
        a += 1
        if c < 16:
            out += [ROM[a]] * (c + 1)
            a += 1
        elif not c & 15:
            out += list(ROM[a:a + 2]) * ((c >> 4) + 1)
            a += 2
        else:
            out.append(c)
    return [[v for b in out[32 * y:32 * y + 32] for v in (b >> 4, b & 15)] for y in range(64)]


def icono(n):
    L = lienzo(16, 16)
    for i in range(4):
        pon(L, casilla16(4, by(0xABB6 + 4 * n + i, None, 13)), i % 2 * 8, i // 2 * 8)
    return L


def ella_andando(n):
    L = lienzo(16, 24)
    for i in range(6):
        pon(L, casilla16(4, by(0xA96A + 6 * n + i, None, 13)), i % 2 * 8, i // 2 * 8)
    return L


def ella_en_la_tabla():
    L = lienzo(32, 32)
    for i in range(16):
        t = by(0xAF05 + i)
        if t:
            pon(L, casilla_de_capa(2, t), i % 4 * 8, i // 4 * 8)
    return L


def emblema():
    L = lienzo(48, 32)
    for i in range(24):
        pon(L, casilla16(14, by(0xBDB8 + i), 0xB800), i % 6 * 8, i // 6 * 8)
    return L


def marco():
    """b00:50B6: 24 x 32 casillas comprimidas, por columnas: 256 x 192 puntos sin los letreros."""
    L, a, x = lienzo(256, 192), 0xA000, 0
    while x < 768:
        n, t = by(a, 2, 14)
        for _ in range(n):
            pon(L, casilla16(4, t), x // 24 * 8, x % 24 * 8)
            x += 1
        a += 2
    return L


def nube(n):
    d = by(0xB437 + 256 * n, 256, 15)
    return [[v for b in d[16 * y:16 * y + 16] for v in (b >> 4, b & 15)] for y in range(16)]


# ---------------------------------------------------------------- letras y textos
SIGNOS = {0: "▲", 1: "▶", 2: "！", 3: "“", 4: "ー", 0xF: "？", 0x2A: "─", 0x2B: "│", 0x2C: "╭", 0x2D: "╮", 0x2E: "╰", 0x2F: "╯", 0x30: "。", 0x31: "「", 0x32: "」", 0x33: "、",
          0x34: "・", 0x69: "_", 0x6A: "　", 0x6F: "©"}
SIGNOS.update({5 + i: str(i) for i in range(10)})
SIGNOS.update({0x10 + i: chr(65 + i) for i in range(26)})
SIGNOS.update({0x35 + i: c for i, c in enumerate("をゃゅょっあいうえおかきくけこさしすせそたちつてとなにぬねのはひふへほまみむめもやゆよらりるれろわん゛゜")})
SIGNOS.update({0x6B + i: c for i, c in enumerate("ぁぃぇぉ")})


def signo_de(c):
    """b00:4B16: 0x70 a 0xAF, la letra menos 0x40 con dos rayitas; desde 0xB0, menos 0x80 con circulito."""
    if c >= 0xB0:
        return unicodedata.normalize("NFC", SIGNOS[c - 0x80] + "\u309a")
    if c >= 0x70:
        return unicodedata.normalize("NFC", SIGNOS[c - 0x40] + "\u3099")
    return SIGNOS[c]


def texto(a, b=3):
    """(texto hasta FFh, direccion siguiente); FDh es otro renglon."""
    s = ""
    while by(a, None, b) != 0xFF:
        s += "\n" if by(a, None, b) == 0xFD else signo_de(by(a, None, b))
        a += 1
    return s, a + 1


def frases(conv):
    """[(marca que la activa, marca que pone, da, se lleva, direccion del texto, texto)] de una conversacion."""
    q, out = pal(0xA178 + 2 * conv, 14), []
    while True:
        c = tuple(by(q, 4, 14))
        t = pal(q + 4, 14)
        out.append(c + (t, texto(t, 14)[0]))
        if c[0] == 0x14:
            return out
        q += 6
