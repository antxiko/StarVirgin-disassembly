"""El cartucho, ejecutado en tools/maquina.py: la partida completa, los dibujos contra la VRAM, la clave y los fallos. Hacen falta gcc, numpy,
PIL y la BIOS de un MSX2 japones (variable MSX2_ROMS); sin ellos, falla."""
import json
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import clave  # noqa: E402
import coteja as C  # noqa: E402
import escenas as E  # noqa: E402
import formatos as F  # noqa: E402
import modelo  # noqa: E402
from maquina import Maquina  # noqa: E402


class Dibujos(unittest.TestCase):
    def test_mapas_y_salas(self):
        """Las cinco calles enteras y las 82 salas con puerta: ni un punto distinto."""
        n = 0
        for f in (1, 2, 3, 4, 5):
            m = C.en_la_fase(f)
            for a, b in (C.marco(m), C.calle(m, f), C.salas(m, f) if f != 2 else (0, 0)):
                self.assertEqual(b, 0, f)
                n += a
        self.assertGreater(n, 2500000)

    def test_robots(self):
        for f in (0, 1, 3, 4, 5):
            a, b = C.robot(f)
            self.assertEqual((a, b), (116736, 0), f)


class Partida(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        with open(E.PARTIDA, encoding="utf-8") as f:
            p = json.load(f)
        cls.marcas, cls.mira, cls.peleas = [], [0, 0], {}

        def marca(n, m):
            cls.marcas.append((n, m.b(0xD8A7)))
            if n == "pelea":
                cls.peleas[m.b(0xD8A7)] = m.b(0xDC94), m.b(0xD8C2), m.b(0xDD6A), m.b(0xDD6B)
            if n == "recorrido" and m.b(0xD8A7) in (1, 3, 4, 5):
                a, b = C.dibujos_de_sprites(m)
                cls.mira[0] += a
                cls.mira[1] += b
        cls.m = E.reproduce(p["teclas"], p["fin"], marca=marca)

    def test_llega_al_final_solo_con_las_teclas(self):
        fases = [f for n, f in self.marcas if n == "vencido"]
        self.assertEqual(fases, [0, 1, 3, 4, 5])
        self.assertEqual(self.marcas[-1][0], "quieto")
        self.assertNotIn("game over", [n for n, _ in self.marcas])

    def test_los_robots_de_la_partida(self):
        self.assertEqual({f: v[0] for f, v in self.peleas.items()}, {0: 10, 1: 30, 3: 50, 4: 80, 5: 112})
        self.assertEqual(self.peleas[5][2], 12)              # el golpe de nivel 5, con la espada

    def test_sprites_contra_la_vram(self):
        self.assertGreater(self.mira[0], 5000)
        self.assertEqual(self.mira[1], 0)


class Reglas(unittest.TestCase):
    def test_el_modelo_anda_como_el_cartucho(self):
        """400 vueltas de la calle de la fase 3 con mandos fijos, sin enemigos: el mismo estado en cada una."""
        m = C.en_la_fase(3)
        M = modelo.Modelo(3)
        e = modelo.principio(3)
        import random
        az = random.Random(7)
        m.pon(C.SITIO, 0xFB, 0xCD, 0x94, 0x54, 0x18, 0xFE)
        m.z.pc, m.z.sp, m.z.iff = C.SITIO, 0xDF00, 1
        m.pon(0xD8A9, 1)
        m.hasta(0x54B0, tope=3000)
        for c in range(3, 40):
            m.pon(0xD064 + 0x13 * c, 0)
        q = 0
        for k in range(400):
            if k % 7 == 0:
                q = az.choice([modelo.D, modelo.D, modelo.D | modelo.U, modelo.D | modelo.U, modelo.I, modelo.U, modelo.J, 0])
            m.tecla(*modelo.teclas(q))
            m.hasta(0x54B0, tope=100)
            for c in range(3, 40):
                m.pon(0xD064 + 0x13 * c, 0)
            e = M.paso(e, q)
            s = m.w(0xD8A1)
            r = (m.b(0xD8A8), (m.w(0xD49B) - 0xC060) // 16, m.b(0xD89E), m.b(0xD89F), m.b(0xD8A9), s - 0xB087 + 1 if s else 0, m.b(0xDC75) and 1, m.b(0xD474) & 15)
            self.assertEqual(r, e, k)

    def test_el_quinto_nivel(self):
        m = C.en_la_fase(5)
        v = {}
        for n in range(6):
            m.pon(0xD8C3, n, 0, n, 0)
            C.llama(m, 0xA19B)
            v[n] = m.b(0xDD6B), m.b(0xDD6A)
        self.assertEqual(v, {0: (1, 1), 1: (1, 1), 2: (2, 2), 3: (3, 3), 4: (4, 4), 5: (1, 10)})

    def test_el_tajo_sin_piernas(self):
        """Los sprites que manda el cartucho en el tajo de pie: 12 a la derecha y 8 a la izquierda, tras los siete de las barras."""
        m = Maquina()
        m.hasta(0x4076)
        m.pon(0xD8A7, 1)
        C.llama(m, 0x7319)
        n = {}
        for f in (0x1A, 0x1B):
            m.pon(0xD075, f)
            C.llama(m, 0x7608)
            at = 0x1E600 if m.b(0xD479) else 0x1F600
            k = 0
            while m.vram[at + 4 * k] != 0xD8:
                k += 1
            n[f] = k - 7
        self.assertEqual(n, {0x1A: 12, 0x1B: 8})

    def test_la_clave(self):
        c = clave.hace("えいこ", 4, 3, 2, 1, (17, 99, 200, 85))
        self.assertEqual(clave.lee(c), ("えいこ", 4, 3, 2, 1))
        m = Maquina()
        m.hasta(0x4076)
        m.pon(0xDC99, *[clave.CODIGO[x] for x in c])
        C.llama(m, 0x8859)
        self.assertEqual((m.b(0xDCEF), m.b(0xD8A7), m.b(0xD8C4), m.b(0xD8C3), m.b(0xD8C5)), (1, 4, 3, 2, 1))
        m.pon(0xDC99, clave.CODIGO["あ"])
        C.llama(m, 0x8859)
        self.assertEqual(m.b(0xDCEF), 0)

    def test_las_armas(self):
        """Con el arma puesta en la memoria: el matamoscas quita al de delante; el barutan, a todos los que se ven, y se gasta; el spray lo para."""
        for arma in (1, 2, 3):
            m = E.en_la_calle()
            m.pon(0xD063, arma)
            for _ in range(200):
                m.hasta(0x54B0)
                f = [c for c in range(36) if m.b(0xD0B0 + 0x13 * c) & 0xC0 == 0xC0 and 0 <= m.b(0xD0B1 + 0x13 * c) - m.b(0xD89E) - 8 < 16 and 0 <= m.b(0xD0B2 + 0x13 * c) - m.b(0xD89F) + 16 < 40]
                if f:
                    break
                m.tecla("derecha")
            m.tecla("B")
            m.hasta(0x54B0)
            m.tecla()
            m.hasta(0x54B0)
            v = m.b(0xD0B0 + 0x13 * f[0])
            if arma == 3:
                self.assertGreater(v & 63, 55)
            else:
                self.assertEqual(v, 0)
            self.assertEqual(m.b(0xD063), 0 if arma == 2 else arma)

    def test_reloj_a_cero(self):
        """Al agotarse el tiempo, GAME OVER."""
        m = C.en_la_fase(1)
        m.pon(C.SITIO, 0xFB, 0xCD, 0x94, 0x54, 0x18, 0xFE)
        m.z.pc, m.z.sp, m.z.iff = C.SITIO, 0xDF00, 1
        m.hasta(0x54A2, tope=3000)
        m.pon(0xDACA, 0, 0)
        m.hasta(0x54B0)
        self.assertEqual(m.b(0xD062), 1)


if __name__ == "__main__":
    unittest.main()
