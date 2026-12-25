#!/usr/bin/env python3
"""Lo que se dibuja desde la ROM, contra lo que el cartucho deja en la VRAM (tools/maquina.py). Cada funcion devuelve (puntos mirados,
puntos distintos). Para verlo todo se cambia la memoria: se le dice al cartucho que sala o que columna pintar y se llama a su rutina."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import jugador as J  # noqa: E402

SITIO = 0xE000


def llama(m, rutina, tope=900):
    """Llama a una rutina del cartucho y vuelve."""
    m.pon(SITIO, 0xFB, 0xCD, rutina & 255, rutina >> 8, 0x00, 0x18, 0xFD)
    m.z.pc, m.z.sp, m.z.iff, m.z.halt = SITIO, 0xDF00, 1, 0
    m.hasta(SITIO + 4, tope=tope)


def en_la_fase(fase):
    """La maquina con la fase preparada por b00:567C."""
    m = J.Maquina()
    m.hasta(0x4076)
    m.pon(0xD8A7, fase)
    llama(m, 0x567C)
    return m


def vram(m, x, y, an, al):
    return [[m.vram[(y + j) * 128 + (x + i >> 1)] >> (0 if (x + i) & 1 else 4) & 15 for i in range(an)] for j in range(al)]


def cuenta(A, B, salta=()):
    n = d = 0
    for j, (f, g) in enumerate(zip(A, B)):
        for i, (a, b) in enumerate(zip(f, g)):
            if any(x0 <= i < x1 and y0 <= j < y1 for x0, y0, x1, y1 in salta):
                continue
            n += 1
            d += a != b
    return n, d


def lugar(fase, s, con_gente=True):
    if s:
        t, c = F.sala(s)
        L = F.dibuja_mapa(c, t, 16)
    else:
        c = F.CAPA_DE_FASE[fase]
        L = F.dibuja_mapa(c, 0, F.columnas_de_capa(c))
    for _, col, fil, ret, _ in F.gente(fase, s):
        if ret < 54:
            F.pon(L, F.retrato(ret), col * 8, fil * 8, hueco=0)
    return L


def calle(m, fase):
    """La ventana de 128 x 128 de la calle, de 16 en 16 columnas hasta la ultima."""
    L, n, d = lugar(fase, 0), 0, 0
    c = F.CAPA_DE_FASE[fase]
    fin = F.columnas_de_capa(c) - 16
    for col in sorted(set(range(0, fin + 1, 16)) | {fin}):
        q = 0xC060 + 16 * col
        m.pon(0xD8A8, 0)
        m.pon(0xD8A6, 0)
        m.pon(0xC05F, c)
        m.pon(0xD49B, q & 255, q >> 8)
        llama(m, 0x4DCA)
        x, y = m.b(0xD89E) - 32, m.b(0xD89F) - 8
        ella = 32 if fase == 2 else 16
        a, b = cuenta(vram(m, 32, (0 if m.b(0xD479) == 0 else 256) + 8, 128, 128), [f[col * 8:col * 8 + 128] for f in L], [(x, y, x + ella, y + 32)])
        n, d = n + a, d + b
    return n, d


def salas(m, fase):
    n = d = 0
    for s in sorted({p[4] for p in F.puertas(fase) if p[4]}):
        t, c = F.by(0xA200 + 2 * (s - 1), 2)
        m.pon(0xD8A8, s)
        m.pon(0xD8A6, t)
        m.pon(0xC05F, c)
        m.pon(0xD49B, 0x60, 0xC0)
        llama(m, 0x4DCA)
        x, y = m.b(0xD89E) - 32, m.b(0xD89F) - 8
        a, b = cuenta(vram(m, 32, (0 if m.b(0xD479) == 0 else 256) + 8, 128, 128), lugar(fase, s), [(x, y, x + 16, y + 24)])
        n, d = n + a, d + b
    return n, d


def marco(m):
    """El marco, en la pagina que se ve, sin la ventana ni los letreros del marcador."""
    y = 0 if m.b(0xD479) == 0 else 256
    return cuenta(vram(m, 0, y, 256, 192), F.marco(), [(32, 8, 160, 136), (192, 8, 256, 144), (184, 152, 256, 192)])


def robot(fase):
    """La hoja de poses, en las paginas 2 y 3."""
    m = J.Maquina()
    m.hasta(0x4076)
    m.pon(0xD8A7, fase)
    llama(m, 0x7319)
    A = vram(m, 0, 512, 256, 512)
    B = F.hoja_de_robot(fase)
    # las tablas de sprites estan en las lineas 0x1C8 a 0x1FF de cada mitad
    return cuenta(A, B, [(0, 0x188 + 0x40, 256, 512)])


def dibujos_de_sprites(m):
    """Los sprites que hay ahora mismo en el recorrido: patron y colores en la VRAM, contra los de la ROM."""
    n = d = k = 0
    base = 0xF800 if m.b(0xD479) else 0xE800                # se pintaron antes de cambiar de pagina
    for c in range(40):
        f = m.trozo(0xD064 + 0x13 * c, 0x13)
        if not f[0] & 0x40:
            continue
        esp = f[9] & 1
        for p, _, _ in F.fotograma(f[7] | f[8] << 8, False)[0]:
            r = F.sprite(p)
            pat = r[:32]
            if esp:
                g = [int("{:08b}".format(b)[::-1], 2) for b in pat]
                pat = bytes(g[16:] + g[:16])
            v = bytes(m.vram[0x10000 + base + 32 * k:0x10000 + base + 32 * k + 32])
            w = bytes(m.vram[0x10000 + base - 0x400 + 16 * k:0x10000 + base - 0x400 + 16 * k + 16])
            n += 48
            d += sum(a != b for a, b in zip(v + w, pat + r[32:48]))
            k += 1
    return n, d


if __name__ == "__main__":
    for f in (1, 2, 3, 4, 5):
        M = en_la_fase(f)
        print("fase", f, "marco", marco(M), "calle", calle(M, f), "salas", salas(M, f) if f != 2 else "-", flush=True)
    for f in (0, 1, 3, 4, 5):
        print("robot", f, robot(f), flush=True)
