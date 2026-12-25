#!/usr/bin/env python3
"""El recorrido de Star Virgin, en Python y sin enemigos: andar (b00:57DF), altura (b01:64F2) y puertas (b01:66CF). Sirve para saber cuantas
vueltas hay de cualquier sitio a cualquier otro; quien juega es la maquina (tools/jugador.py).

Estado: (sala, columna izquierda del mapa, X, Y, mira a la derecha, paso del salto, en el aire, mando de la vuelta anterior)
"""
import os
import sys
from collections import deque

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402

D, I, J, U = 1, 2, 4, 8
MANDOS = (0, D, I, U, J, D | U, I | U)
SALTO = F.by(0xB087, 7)
NOMBRE = {D: "derecha", I: "izquierda", J: "abajo", U: "arriba"}


def teclas(m):
    return tuple(NOMBRE[b] for b in (D, I, J, U) if m & b)


class Modelo:
    def __init__(self, fase):
        self.fase = fase
        self.capa = F.CAPA_DE_FASE[fase]
        self.mapas, self.duras, self.fin, self.tope = {}, {}, {}, {}
        for c in {self.capa, 6, 7}:
            self.mapas[c] = F.mapa(c)
            a = F.pal(0xAFD7 + 2 * c)
            self.duras[c] = frozenset(F.by(a + 1, F.by(a)))
            self.fin[c] = F.pal(0xAFC7 + 2 * c) - 0xC060
            self.tope[c] = (F.pal(0xAFB7 + 2 * c) - 0xC060) // 16
        self.puertas = {}
        for s, col, fil, t, a, x, y, m in F.puertas(fase):
            self.puertas.setdefault((s, col * 16 + fil, t), (a, x, y, m))
        self.llegada = F.pal(0xB0B8 + 2 * fase) - 0xC060

    def lugar(self, s):
        """(capa, mapa desde su primera casilla)."""
        if not s:
            return self.capa, 0
        t, c = F.sala(s)
        return c, t * 16

    def choca(self, s, h):
        c, d = self.lugar(s)
        if (h & ~15) == self.fin[c]:
            return True
        return self.casilla(c, d, h) in self.duras[c]

    def casilla(self, c, d, h):
        h += d
        return self.mapas[c][h] if 0 <= h < 4096 else 0

    def escalera(self, s, h):
        c, d = self.lugar(s)
        return self.casilla(c, d, h) == 0x67

    @staticmethod
    def cabeza(col, x, y):
        return col * 16 + ((x - 0x20) & 0xF8) * 2 + ((y - 8) >> 3)

    def paso(self, e, m):
        s, col, x, y, mira, salto, aire, antes = e
        nuevo = m if m != antes else 0                # recien apretado: todo, si algo ha cambiado (b00:4D27)
        p = self.puertas.get((s, self.cabeza(col, x, y), m))
        if p:
            s, x, y, col = p
            m = nuevo = salto = aire = 0
        sube = 0
        lados = m & 3
        h = self.cabeza(col, x, y)
        if lados == I and not mira:
            if not self.choca(s, h - 16) and not self.choca(s, h - 15):
                sube = self.choca(s, h - 14)
                if x >= 0x60:
                    x -= 8
                elif col:
                    col -= 1
                elif x != 0x20:
                    x -= 8
        elif lados == D and mira:
            if not self.choca(s, h + 32) and not self.choca(s, h + 33):
                sube = self.choca(s, h + 34)
                if x < 0x58:
                    x += 8
                elif col != self.tope[self.lugar(s)[0]]:
                    col += 1
                elif x != 0x90:
                    x += 8
        if lados:
            mira = lados & 1
        if sube:
            y -= 8
        cae = esc = 0
        h = self.cabeza(col, x, y)
        if self.choca(s, h + 3) or self.choca(s, h + 0x13):
            salto = aire = 0
        elif self.escalera(s, h + 3):
            salto = aire = 0
            if m & J:
                y += 8
                esc = 1
        else:
            y += 8
            aire = cae = 1
        h = self.cabeza(col, x, y)
        if m & U and any(self.escalera(s, h + k) for k in range(3)):
            y -= 8
            esc = aire = 1
            if cae:
                y -= 8
        if not aire and nuevo & U:
            salto, aire = 1, 1
        if salto:
            v = SALTO[salto - 1]
            h = self.cabeza(col, x, y)
            if not v or self.choca(s, h - 1) or self.choca(s, h + 15):
                salto = 0
            else:
                y -= v
                salto += 1
        if esc:
            aire = salto = 0
        y &= 255
        if y in (0, 0xF8):
            y, aire, salto = 8, 0, 0
        elif y >= 0x70:
            y = 0x70
        return s, col, x, y, mira, salto, aire, m

    def todo(self, e):
        """Todos los estados a los que se llega desde e: {estado: [(mando, estado siguiente)]}."""
        G, cola = {}, deque([e])
        while cola:
            a = cola.popleft()
            if a in G:
                continue
            G[a] = [(m, self.paso(a, m)) for m in MANDOS]
            cola.extend(b for _, b in G[a] if b not in G)
        return G

    @staticmethod
    def distancias(G, metas):
        """Vueltas que faltan desde cada estado hasta el mas cercano de `metas`."""
        atras = {}
        for a, l in G.items():
            for _, b in l:
                atras.setdefault(b, []).append(a)
        dist = {a: 0 for a in metas if a in G}
        cola = deque(dist)
        while cola:
            b = cola.popleft()
            for a in atras.get(b, ()):
                if a not in dist:
                    dist[a] = dist[b] + 1
                    cola.append(a)
        return dist

    # --- metas
    def habla_con(self, i):
        q = F.by(0xA8F7 + 6 * i, 6)
        z = 16 * q[2] + q[3]

        def vale(e):
            s, col, x, y, mira, _, aire, _ = e
            if aire or s != q[1]:
                return False
            h = self.cabeza(col, x, y) + (16 if mira else -32)
            return z in (h, h + 16)
        return vale

    def coge(self, s, x, y):
        z = x // 8 * 16 + y // 8                      # b01:62B7

        def vale(e):
            if e[0] != s:
                return False
            h = self.cabeza(*e[1:4])
            return 0 <= z - (h - 1) < 4 or 0 <= z - (h - 17) < 4     # b01:6B3D
        return vale

    def final(self, e):
        return e[0] == 0 and self.cabeza(*e[1:4]) & ~15 == self.llegada


def principio(fase):
    _, _, x, y = F.by(0xAEED + 4 * fase, 4)
    return 0, 0, x, y, 1, 0, 0, 0


if __name__ == "__main__":
    import time
    for f in (1, 3, 4, 5):
        t = time.time()
        M = Modelo(f)
        G = M.todo(principio(f))
        n = sum(1 for e in G if M.final(e))
        print(f, "estados", len(G), "salas", len({e[0] for e in G}), "de llegada", n, "%.1f s" % (time.time() - t))
        for i in range(73):
            q = F.by(0xA8F7 + 6 * i, 6)
            if q[0] == f:
                v = M.habla_con(i)
                print("  persona", i, "sala %02X" % q[1], sum(1 for e in G if v(e)), end=";")
        print()
