#!/usr/bin/env python3
"""Las once musicas y los veintidos efectos, ejecutando el motor del cartucho: b00:4A4C pone una musica, b00:4A58 un efecto y b00:4480 toca
un cuadro. Lo que escribe al PSG va a tools/psg_sintesis.py. Las musicas que dan vueltas se oyen dos veces y se apagan.

Uso: sonidos.py <carpeta>
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import psg_sintesis as P  # noqa: E402
import variables as V  # noqa: E402
from maquina import Maquina  # noqa: E402

SITIO = 0xE000
MUSICAS = {1: "transformacion", 2: "game_over", 23: "portada", 24: "final", 25: "pelea", 26: "ultima_pelea", 27: "fase_0", 28: "ciudad",
           29: "mar", 30: "aldea_y_selva", 31: "base", 32: "menu", 33: "clave"}
FICHEROS = {n: "musica_%02d_%s.mp3" % (n, t) for n, t in MUSICAS.items()}
FICHEROS.update({n: "efecto_%02d.mp3" % n for n in range(3, 23)})


def corre(n, tope=60 * 400):
    """(cuadros [(registro, valor)], cuadro en que empieza la vuelta o None)."""
    g = Maquina()
    g.tecla()
    g.hasta(0x4076)
    pone = 0x4A4C if n in MUSICAS else 0x4A58
    cod = [0xF3, 0xCD, 0x4A, 0x44, 0xCD, 0xCD, 0x4C, 0x3E, n, 0xCD, pone & 255, pone >> 8, 0xF3, 0x3E, 0x0B, 0x32, 0x00, 0x78]
    bucle = SITIO + len(cod)
    cod += [0x00, 0xCD, 0x80, 0x44, 0xF3, 0x18, 0xF9]        # nop / call 4480 / di / jr
    g.pon(SITIO, *cod)
    g.z.pc, g.z.sp, g.z.iff = SITIO, 0xF000, 0
    g.vr[1] &= 0xDF                                          # sin interrupcion: los cuadros los da este bucle
    g.hasta(bucle)
    g.sonidos()
    out, vistos, antes = [], {}, None
    base = 0xDACC if n in MUSICAS else 0xDB94
    for k in range(tope if n != 13 else 60 * 8):
        if not g.b(0xDC5C):
            return out, None
        # por donde va cada canal y lo que le queda a su nota; se mira solo cuando da un paso
        e = b""
        for c in range(4):
            f = base + 0x32 * c
            pila = (g.b(f + 2) << 8 | g.b(f + 3)) - f - 0x1D             # las vueltas que le quedan a cada repeticion
            e += g.trozo(f, 2) + g.trozo(f + 4, 2) + g.trozo(f + 0x1D, max(0, pila)) + b"/"
        if e != antes:
            if e in vistos and k - vistos[e] > 30:
                return out, vistos[e]
            vistos.setdefault(e, k)
        antes = e
        g.z.pc = bucle
        g.hasta(bucle + 1)
        g.hasta(bucle)
        out.append([(r, v) for _, r, v in g.sonidos() if r < 14])
    return out[:60 * 8], 0                                   # el efecto 13: sus tres canales dan vueltas distintas, sin fin


def saca(n, ruta=None):
    """(segundos, segundos de la vuelta o None)."""
    c, i = corre(n)
    if ruta:
        if i is not None:
            q, fund = P.desarrolla(c + c[i:], i, fundido=5.0)
        else:
            q, fund = c + [[(8, 0), (9, 0), (10, 0)]] * 12, 0
        P.a_mp3(P.sintetiza(q), ruta, fund)
    return len(c) / 59.92, (len(c) - i) / 59.92 if i is not None else None


def main(d):
    os.makedirs(d, exist_ok=True)
    for n, f in FICHEROS.items():
        r = os.path.join(d, f)
        s, v = saca(n, r)
        nombre = V.MUSICAS.get(n) if n in MUSICAS else V.EFECTOS[n]
        print("%s\t%.2f\t%s\t%d\t%s" % (f, s, "%.2f" % v if v else "-", os.path.getsize(r), nombre), flush=True)


if __name__ == "__main__":
    main(sys.argv[1])
