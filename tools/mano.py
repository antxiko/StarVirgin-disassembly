#!/usr/bin/env python3
"""Compila las notas a mano, work/mNN.txt y work/mNN_datos.txt (con `4014 texto` como abreviatura de `C 0x4014 texto`), a src/bNN.mano y
comprueba que cada direccion sea una instruccion del listado y que no haya nombres repetidos."""
import os, re, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import ver
mal, visto = 0, {}
for b in range(16):
    f = "work/m%02X.txt" % b
    g = "work/m%02X_datos.txt" % b
    if not os.path.exists(f) and not os.path.exists(g):
        continue
    texto = "".join(open(x, encoding="utf-8").read() for x in (f, g) if os.path.exists(x)).splitlines()
    ins = {a for a, _, _ in ver.lineas(b) if a is not None}
    out, hechos = [], set()
    fijas = {int(x.split()[0], 16) for x in texto if re.match(r"^[0-9a-fA-F]{4} ", x)}
    for ln in texto:
        if re.match(r"^[0-9a-fA-F]{4} ", ln):
            ln = "C 0x" + ln[:4].upper() + ln[4:]
        p = ln.split(None, 3)
        if len(p) > 1 and p[0] in "LC":
            a = int(p[1], 16)
            if a not in ins and p[0] == "C":          # apuntado a ojo: a la instruccion libre mas cercana
                cerca = sorted((abs(a - i), i) for i in ins if abs(a - i) <= 3 and ("C", i) not in hechos and i not in fijas)
                if cerca:
                    if "-v" in sys.argv:
                        print("b%02X %04X -> %04X %s" % (b, a, cerca[0][1], ln.split(None, 2)[2]))
                    a = cerca[0][1]
                    ln = "C 0x%04X %s" % (a, ln.split(None, 2)[2])
            if a not in ins:
                print("b%02X: no es instruccion: %s" % (b, ln[:80])); mal += 1
            if (p[0], a) in hechos:
                print("b%02X: repetido: %s" % (b, ln[:80])); mal += 1
            hechos.add((p[0], a))
            if p[0] == "L":
                if p[2] in visto:
                    print("b%02X: nombre repetido (%s): %s" % (b, visto[p[2]], p[2])); mal += 1
                visto[p[2]] = "b%02X" % b
        out.append(ln)
    open("src/b%02X.mano" % b, "w", encoding="utf-8", newline="\n").write("\n".join(out) + "\n")
sys.exit(1 if mal else 0)
