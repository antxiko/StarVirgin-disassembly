#!/usr/bin/env python3
"""La clave de 16 letras de Star Virgin (b02:9261 la hace y b02:8859 la deshace).

Doce bytes: 0, 1, 3 y 4, el nombre; 2, 5 y 8, al azar; 6, fase y nivel de salto; 7, niveles de patada y golpe; 9 y 10, la suma de los nueve
primeros; 11, al azar: los once primeros se cifran (XOR) con el. Luego, los doce con la mascara de 0xBC14, y cada tres bytes son cuatro letras.

Uso: clave.py                  una clave por fase, con el nombre えいこ
     clave.py <16 letras>      que dice esa clave
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402

LETRAS, MASCARA = F.by(0xBC20, 64), F.by(0xBC14, 12)
CODIGO = {F.signo_de(c): c for c in list(LETRAS) + list(F.by(0xBB2C, 90))}


def hace(nombre, fase, salto=0, patada=0, golpe=0, azar=(0, 0, 0, 0)):
    n = [CODIGO[x] for x in nombre] + [0x6A] * (4 - len(nombre))
    b = [n[0], n[1], azar[0], n[2], n[3], azar[1], fase << 4 | salto, patada << 4 | golpe, azar[2]]
    s = sum(b)
    b += [s >> 8, s & 255]
    b = [v ^ azar[3] for v in b] + [azar[3]]
    b = [v ^ m for v, m in zip(b, MASCARA)]
    out = []
    for i in range(0, 12, 3):
        t = b[i:i + 3]
        out += [v >> 2 for v in t] + [(t[0] & 3) << 4 | (t[1] & 3) << 2 | t[2] & 3]
    return "".join(F.signo_de(LETRAS[v]) for v in out)


def lee(clave):
    """(nombre, fase, salto, patada, golpe), o None si no vale."""
    v = [LETRAS.index(CODIGO[x]) if isinstance(x, str) else LETRAS.index(x) for x in clave]
    b = []
    for i in range(0, 16, 4):
        q = v[i:i + 4]
        b += [q[k] << 2 | q[3] >> (4 - 2 * k) & 3 for k in range(3)]
    b = [x ^ m for x, m in zip(b, MASCARA)]
    b = [x ^ b[11] for x in b[:11]]
    if b[9] << 8 | b[10] != sum(b[:9]):
        return None
    return "".join(F.signo_de(c) for c in (b[0], b[1], b[3], b[4])).rstrip("　"), b[6] >> 4, b[6] & 15, b[7] >> 4, b[7] & 15


if __name__ == "__main__":
    if len(sys.argv) > 1:
        print(lee(sys.argv[1]))
    else:
        for f in range(1, 6):
            print(f, hace("えいこ", f, f - 1, f - 1 - (f == 5) * 0, f - 1))
