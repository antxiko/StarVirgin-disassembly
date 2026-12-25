"""Lo que se afirma de Star Virgin, comprobado contra los bytes del cartucho y su listado. Sin numpy ni PIL."""
import hashlib
import os
import re
import subprocess
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import formatos as F  # noqa: E402

SHA = "9efe539c0789eab12e4472dbe3afdd2ff4956a9607c88b6e2e77a63dba2a48ee"
CON_CODIGO = (0, 1, 2, 3, 13, 15)
_D = {}


def ins(b):
    """{direccion: instruccion} del listado del banco b."""
    if b not in _D:
        out = {}
        with open(os.path.join(RAIZ, "src", "starvirgin_b%02X.asm" % b), encoding="utf-8") as f:
            for ln in f:
                g = re.match(r"^\t(\S.*?)\s*;([0-9a-f]{4})", ln)
                if g and not g.group(1).startswith("def"):
                    out[int(g.group(2), 16)] = re.sub(r"\s+", " ", g.group(1)).strip()
        _D[b] = out
    return _D[b]


def todas():
    for b in CON_CODIGO:
        for a, t in ins(b).items():
            yield b, a, t


def guion(nombre, *arg):
    return subprocess.run([sys.executable, os.path.join(RAIZ, "tools", nombre)] + list(arg), capture_output=True, text=True, encoding="utf-8", errors="replace").stdout


class Cartucho(unittest.TestCase):
    def test_la_rom_y_la_reensamblada(self):
        self.assertEqual(hashlib.sha256(F.ROM).hexdigest(), SHA)
        with open(os.path.join(RAIZ, "work", "reensamblada.rom"), "rb") as f:
            self.assertEqual(hashlib.sha256(f.read()).hexdigest(), SHA)

    def test_cabecera(self):
        self.assertEqual(F.by(0x4000, 16), b"AB\x10\x40" + bytes(12))

    def test_ascii_de_8(self):
        """Solo se escribe en los cuatro registros de un ASCII de 8 KB, y los tres primeros una sola vez."""
        n = {}
        for b, a, t in todas():
            g = re.match(r"ld \(0([67][0-9a-f]{3})h\),a", t)
            if g:
                n.setdefault(g[1], []).append(a)
        self.assertEqual({k: len(v) for k, v in n.items()}, {"6000": 1, "6800": 1, "7000": 1, "7800": 6})

    def test_ni_un_byte_sin_explicar(self):
        self.assertIn("TOTAL sin explicar: 0 bytes", guion("presupuesto.py"))

    def test_comentarios_y_nombres(self):
        n = c = 0
        for b in CON_CODIGO:
            f = os.path.join("src", "starvirgin_b%02X.asm" % b)
            g = re.search(r"en total: (\d+) instrucciones, (\d+) comentarios", guion("densidad.py", os.path.join(RAIZ, f)))
            n, c = n + int(g[1]), c + int(g[2])
            for a, t in ins(b).items():
                if t.startswith("call"):
                    self.assertNotRegex(t, r"\b(?:L_|sub_)", "b%02X:%04X" % (b, a))
        self.assertGreater(c / n, 0.5)

    def test_solo_el_psg(self):
        """Ningun puerto fijo: el VDP, por el que da la BIOS en 6 y 7; el PSG, por WRTPSG."""
        self.assertEqual([t for _, _, t in todas() if re.match(r"(out|in) .*\(0[0-9a-f]{2}h\)", t)], [])
        self.assertNotIn(b"OPLL", F.ROM)

    def test_ningun_nombre_de_otro_juego(self):
        otros = re.compile("|".join(["dragon ?buster", "projecta", "super ?runner", "hacker", "ishtar", "stadium", "butamaru", "namcot"]), re.I)
        for car in ("tools", "src", "tests"):
            for f in sorted(os.listdir(os.path.join(RAIZ, car))):
                if f.endswith((".py", ".c", ".sh", ".mano", ".notes", ".asm", ".entries", ".tsv")) and f not in ("test_listado.py", "test_web.py"):
                    with open(os.path.join(RAIZ, car, f), encoding="utf-8") as h:
                        self.assertIsNone(otros.search(h.read()), f)


class Textos(unittest.TestCase):
    def test_las_conversaciones(self):
        t = {f[4]: f[5] for c in range(71) for f in F.frases(c)}
        self.assertEqual(len(t), 109)
        self.assertEqual((min(t), max(t)), (0xA578, 0xB5FD))
        self.assertTrue(t[0xB59A].startswith("よばれてとびでて"))

    def test_las_traducciones(self):
        with open(os.path.join(RAIZ, "tools", "traducciones.tsv"), encoding="utf-8") as f:
            filas = [ln.rstrip("\n").split("\t") for ln in f]
        self.assertEqual({len(x) for x in filas}, {4})
        self.assertTrue(all(all(x) for x in filas))
        self.assertEqual(len(filas), 153)
        junta = lambda s: re.sub(r"[\s　▲/│]", "", s)     # noqa: E731
        por = {int(x[0][4:], 16): x[1] for x in filas if x[0].startswith("b0E:")}
        for c in range(71):
            for q in F.frases(c):
                self.assertEqual(junta(por[q[4]]), junta(q[5]))

    def test_push_button_no_lo_lee_nadie(self):
        self.assertEqual(F.texto(0xBF71)[0], "PUSH　BUTTON")
        self.assertEqual([a for _, a, t in todas() if re.search(r"0bf7[1-9a-c]h", t)], [])


class Reglas(unittest.TestCase):
    def test_personas_y_puertas(self):
        self.assertEqual({f: sum(len(F.gente(f, s)) for s in range(92)) for f in range(6)}, {0: 0, 1: 33, 2: 0, 3: 14, 4: 10, 5: 16})
        self.assertEqual({f: len(F.puertas(f)) for f in range(6)}, {0: 0, 1: 52, 2: 0, 3: 34, 4: 24, 5: 66})

    def test_cinco_corazones_por_fase(self):
        for f in (1, 3, 4, 5):
            n = [p[0] for s in range(92) for p in F.gente(f, s) if any(q[2] == 0 for q in F.frases(p[4]))]
            self.assertEqual(len(n), 5, f)

    def test_el_cartucho_cuenta_dos_puertas_de_mas(self):
        self.assertEqual(F.by(0xA2C3), 54)
        self.assertEqual((F.pal(0xA2B6 + 6) - 0xA2C4) // 9, 52)

    def test_las_capsulas(self):
        """Una de patada, una de salto y una de golpe por fase, y dos en la ultima; la espada, en cada una."""
        for f in (1, 3, 4, 5):
            s = sorted({p[4] for p in F.puertas(f)} - {0})
            c = sorted(q for x in s for q, *_ in F.cosas(f, x) if q >= 9)
            self.assertEqual(c, [9, 9, 10, 10, 11, 11, 12] if f == 5 else [9, 10, 11, 12])

    def test_el_quinto_nivel_se_sale_de_la_tabla(self):
        """Las tablas de patada y golpe tienen cinco valores (niveles 0 a 4) y hay cinco capsulas de cada: el 5 lee lo que viene detras."""
        self.assertEqual(list(F.by(0xBF84, 6)), [1, 1, 2, 3, 4, 1])
        self.assertEqual(list(F.by(0xBF89, 6)), [1, 1, 2, 3, 4, 10])
        self.assertEqual((ins(3)[0xA1A9], ins(3)[0xA1B9]), ("ld ix,0bf84h", "ld ix,0bf89h"))

    def test_robots(self):
        self.assertEqual(list(F.by(0xBF8E, 6)), [10, 30, 0, 50, 80, 112])
        self.assertEqual(list(F.by(0xBF94, 6)), [4, 5, 0, 6, 8, 12])
        self.assertEqual(list(F.by(0xB2DD, 6)), [60, 70, 80, 90, 100, 110])

    def test_los_relojes(self):
        self.assertEqual(F.by(0xBEA6, 12, 13).hex(), "000004000000040004000500")

    def test_el_tajo_a_la_izquierda_pierde_las_piernas(self):
        d, i = F.pal(0xACC9 + 2 * 0x1A, 13), F.pal(0xACC9 + 2 * 0x1B, 13)
        self.assertEqual((F.by(d, None, 13), F.by(i, None, 13)), (12, 8))
        self.assertEqual(i + 5 + 4 * 12, F.pal(0xACC9 + 2 * 0x1C, 13))
        self.assertEqual({F.pal(i + 5 + 4 * k, 13) for k in range(12)}, {F.pal(d + 5 + 4 * k, 13) for k in range(12)})

    def test_la_cuarta_nube_esta_en_blanco(self):
        self.assertEqual({v for f in F.nube(3) for v in f}, {0})
        self.assertTrue(any(v for f in F.nube(4) for v in f))
        self.assertEqual((ins(15)[0xB30B], ins(15)[0xB337]), ("ld b,004h", "ld b,004h"))

    def test_efectos_que_nadie_pide(self):
        pide = set(F.by(0xB06C, 3))
        for b in CON_CODIGO:
            L = sorted(ins(b).items())
            for i, (_, t) in enumerate(L):
                if re.match(r"(call|jp) (n?z,)?(efecto|04a58h)$", t):
                    v = [int(x[6:8], 16) for _, x in L[max(0, i - 14):i] if re.match(r"ld a,0[0-9a-f]{2}h", x)]
                    pide.update(v[-2:])                  # hay dos sitios que eligen entre dos
        self.assertNotIn(0x0D, pide)
        self.assertNotIn(0x0E, pide)

    def test_azar_con_el_registro_que_no_es(self):
        """b02:849A carga A y b00:4102 mira HL."""
        self.assertEqual((ins(2)[0x849A], ins(2)[0x849C]), ("ld a,064h", "call 04102h"))
        self.assertEqual((ins(0)[0x4105], ins(0)[0x4106]), ("ld a,h", "or l"))


if __name__ == "__main__":
    unittest.main()
