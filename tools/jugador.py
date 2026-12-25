#!/usr/bin/env python3
"""Juega Star Virgin en tools/maquina.py. Todo lo que aprieta queda apuntado con su ciclo de reloj, y la partida que sale
(tools/partida.json) se repite sin mirar la memoria. El buscador prueba en copias de la maquina y elige lo que mejor sale."""
import heapq
import json
import os
import random
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import modelo  # noqa: E402
from formatos import cosas as F_cosas  # noqa: E402
from maquina import Maquina  # noqa: E402

PARTIDA = os.path.join(AQUI, "partida.json")
VUELTA_PELEA, VUELTA_ANDA = 0x728C, 0x54B0


class Juego:
    def __init__(self, ciega=True):
        self.m = Maquina(ciega=ciega)
        self.log = []
        self.puestas = ()

    # --- lo que se aprieta
    def tecla(self, *q):
        q = tuple(sorted(q))
        if q != self.puestas:
            self.m.tecla(*q)
            self.log.append([self.m.reloj, "+".join(q)])
            self.puestas = q

    def toca(self, *q, n=5, s=5):
        self.tecla(*q)
        self.m.corre(n)
        self.tecla()
        self.m.corre(s)

    def guarda(self):
        return self.m.guarda(), len(self.log), self.puestas

    def carga(self, e):
        self.m.carga(e[0])
        del self.log[e[1]:]
        self.puestas = e[2]

    # --- del encendido al juego
    def empieza(self, nombre=((3, 0), (1, 0), (4, 1))):
        """Portada, START y el nombre: columna y fila de cada letra en el teclado."""
        m = self.m
        m.hasta(0x9485)                              # espera de la portada
        self.toca("A")
        m.hasta(0x9B9A)                              # menu: que lea antes que no hay nada apretado
        m.corre(3)
        self.toca("A")
        m.hasta(0x8B1E)                              # letrero "ponga su nombre"
        m.corre(3)
        self.toca("A")
        m.hasta(0x8B9B)
        m.corre(3)
        for c, f in nombre:
            self.a_la_tecla(c, f)
            self.toca("A")
        self.a_la_tecla(5, 6)                        # la de acabar
        self.toca("A")

    def a_la_tecla(self, col, fila):
        for _ in range(80):
            y, x = self.m.b(0xDCBA), self.m.b(0xDCBB)
            c, f = ((x - 2) // 2 if x < 13 else 5 + (x - 13) // 2), (y - 3) // 2
            if (c, f) == (col, fila):
                return
            self.toca("derecha" if c < col else "izquierda" if c > col else "abajo" if f < fila else "arriba", n=4, s=4)
        raise RuntimeError("no llega a la tecla")

    # --- las peleas
    def vuelta(self, *q):
        """Una vuelta de la pelea con esas teclas; False si ya ha acabado."""
        self.tecla(*q)
        return self.m.hasta(VUELTA_PELEA, 0x72BB, 0x72D5, tope=60) == VUELTA_PELEA

    def macro(self, mac):
        for q, n in mac:
            for _ in range(n):
                if not self.vuelta(*q):
                    return False
        return True

    def valora(self):
        m = self.m
        ella, el = m.b(0xD8C2), m.b(0xDC94)
        if m.b(0xD062) == 2:
            return 10000 + ella
        if m.b(0xD062) == 1:
            return -10000 - el
        d = abs(m.w(0xD065) + 20 - (m.w(0xDC7E) + m.w(0xDC82) // 2))
        return -14 * el + 4 * ella - max(0, d - 60) / 20

    def pelea(self, semilla=1, ensayos=40, hondo=3, tope=900, dice=False):
        az = random.Random(semilla)
        D, I, U, J, A, B = "derecha", "izquierda", "arriba", "abajo", "A", "B"
        mac = [[((), 6)], [((D,), 8)], [((I,), 8)], [((A,), 2), ((), 2)], [((B,), 2), ((), 2)], [((J,), 3), ((J, A), 2), ((J,), 2)], [((J,), 3), ((J, B), 2), ((J,), 2)], [((J,), 8)]]
        for s in (D, I):
            mac += [[((s, U), 6), ((s, U, B), 2), ((s,), 8)], [((s, U), 12), ((s, A), 2), ((s,), 6)], [((s, U), 20), ((s,), 10)], [((s, U), 10), ((s, B), 2), ((s,), 8)], [((s,), 3), ((s, B), 2), ((), 1)], [((s,), 3), ((s, A), 2), ((), 1)], [((s, U), 4), ((s,), 4)]]
        m = self.m
        m.hasta(VUELTA_PELEA)
        plan = []
        for paso in range(tope):
            e = self.guarda()
            mejor = None
            for k in range(ensayos):
                c = plan[1:] + [az.choice(mac)] if k == 0 and plan else [az.choice(mac) for _ in range(hondo)]
                self.carga(e)
                for x in c:
                    if not self.macro(x):
                        break
                v = self.valora() + az.random() * 0.1
                if mejor is None or v > mejor[0]:
                    mejor = (v, c)
            plan = mejor[1]
            self.carga(e)
            sigue = self.macro(plan[0])
            if dice and paso % 5 == 0:
                print("paso", paso, "ella", m.b(0xD8C2), "robot", m.b(0xDC94), "%.1f" % mejor[0], flush=True)
            if not sigue:
                return m.b(0xD062)
        return 0

    # --- el recorrido
    def paso(self, *q):
        """Una vuelta del recorrido con esas teclas; False si la fase ha acabado."""
        self.tecla(*q)
        return self.m.hasta(VUELTA_ANDA, 0x6E60, 0x40DF, 0xA08A, tope=900) == VUELTA_ANDA

    def estado(self):
        """El de tools/modelo.py, leido de la maquina."""
        m = self.m
        salto = m.w(0xD8A1)
        return (m.b(0xD8A8), (m.w(0xD49B) - 0xC060) // 16, m.b(0xD89E), m.b(0xD89F), m.b(0xD8A9), salto - 0xB087 + 1 if salto else 0, m.b(0xDC75) and 1, m.b(0xD474) & 15)

    def fuerzas(self):
        """Energia mas lo que valen las frutas que lleva."""
        m = self.m
        return m.b(0xD8C2) + sum(v for a, v in ((0xD8C7, 10), (0xD8C8, 20), (0xD8C9, 30)) if m.b(a))

    def va(self, G, vale, castigo=5, tope=20000, dice=False):
        """A* sobre la maquina, con 1,7 veces las distancias del modelo: hasta que vale(estado) o, si vale es None, hasta que acabe la fase.
        Un golpe cuesta como `castigo` vueltas. Devuelve las vueltas, o None."""
        m, M = self.m, self.modelo
        dist = M.distancias(G, [e for e in G if (vale or M.final)(e)])
        e0 = self.guarda()
        inicio = self.estado()
        if inicio not in dist:
            inicio = inicio[:7] + (0,)
        f0 = self.fuerzas()
        cola, n, caminos, hechas = [(dist.get(inicio, 0), 0, 0, None, None, 0)], 0, {0: (e0[0], (), f0)}, 0
        vistos, cerca = set(), (9999,)
        while cola and hechas < tope:
            f, _, _, padre, mando, g = heapq.heappop(cola)
            if padre is None:
                est, cam, fz, e = e0[0], (), f0, inicio
            else:
                pe, pc, pf = caminos[padre]
                m.carga(pe)
                m.tecla(*modelo.teclas(mando))
                r = m.hasta(VUELTA_ANDA, 0x6E60, 0x40DF, 0xA08A, tope=900)
                hechas += 1
                cam = pc + (mando,)
                if r != VUELTA_ANDA:
                    if r == 0xA08A or vale:
                        continue
                    break
                if m.b(0xD062) == 1:
                    continue
                e, fz = self.estado(), self.fuerzas()
                if fz < pf:
                    g += castigo * (pf - fz) // 5
                if vale and vale(e):
                    break
                if e not in dist:
                    continue
                if dist[e] < cerca[0]:
                    cerca = dist[e], e, len(cam), hechas
                v = (e, len(cam) // 8, fz, max(0, m.b(0xDC76) - 16))     # recien golpeada retrocede sola cuatro vueltas
                if v in vistos:
                    continue
                vistos.add(v)
                est = m.guarda()
            n += 1
            caminos[n] = (est, cam, fz)
            for q in modelo.MANDOS:
                s = M.paso(e, q)
                if s in dist:
                    heapq.heappush(cola, (g + 1 + 1.7 * dist[s], -g - 1, random.random(), n, q, g + 1))
        else:
            self.carga(e0)
            if dice:
                print("   no llega en %d pruebas; lo mas cerca, a %s" % (hechas, cerca))
            return None
        self.carga(e0)
        for q in cam:
            self.paso(*modelo.teclas(q))
        if dice:
            print("   %d vueltas (%d segun el modelo), %d pruebas" % (len(cam), dist.get(inicio, -1), hechas), flush=True)
        return len(cam)

    def habla(self):
        """Boton A y todo el texto; B lo cortaria sin dar nada (b01:6889)."""
        m = self.m
        self.tecla()
        m.hasta(VUELTA_ANDA)
        self.tecla("A")
        m.hasta(0x680E)
        while True:
            self.tecla()
            m.corre(4)
            r = m.hasta(0x6954, 0x68E8, VUELTA_ANDA, tope=4000)
            if r == VUELTA_ANDA:
                return
            m.corre(3)
            self.tecla("A")
            m.corre(4)

    def reloj(self):
        return self.m.b(0xDACA) * 60 + (self.m.b(0xDACB) >> 4) * 10 + (self.m.b(0xDACB) & 15)

    def fase(self, cosas, antes=None, dice=False):
        """Recorre la fase haciendo todo lo de `cosas` -numeros de persona, o ("capsula", sala)-, siempre lo mas cercano de lo que queda, y sale
        por el final. antes: {persona: la que hay que ver antes}."""
        m = self.m
        self.modelo = modelo.Modelo(m.b(0xD8A7))
        G = self.modelo.todo(modelo.principio(m.b(0xD8A7)))
        vale, lejos = {}, {}
        for x in cosas:
            if isinstance(x, tuple):
                c = [q for q in F_cosas(m.b(0xD8A7), x[1]) if q[0] >= 9][0]
                vale[x] = self.modelo.coge(x[1], c[1], c[2])
            else:
                vale[x] = self.modelo.habla_con(x)
            lejos[x] = self.modelo.distancias(G, [e for e in G if vale[x](e)])
        quedan, orden = list(cosas), []
        while quedan:
            e = self.estado()
            e = e if e in G else e[:7] + (0,)
            x = min((q for q in quedan if (antes or {}).get(q) not in quedan), key=lambda q: lejos[q].get(e, 9999))
            n = self.va(G, vale[x], dice=dice)
            if n is None:
                return None
            if not isinstance(x, tuple):
                self.habla()
            quedan.remove(x)
            orden.append(x)
            if dice:
                print(x, "corazones", m.b(0xD8C1), "energia", m.b(0xD8C2), "fuerzas", self.fuerzas(), "reloj", self.reloj(), "sala %02X" % m.b(0xD8A8), "niveles", m.trozo(0xD8C3, 4).hex(), flush=True)
        return orden if self.va(G, None, dice=dice) is not None else None

    def mar(self, dice=False):
        """La fase 2: anda sola; solo se decide cuando saltar. Capa a capa, se queda con la que mas fruta lleva de cada altura."""
        m = self.m
        e0 = self.guarda()
        capa = {(): (e0[0], (), m.b(0xD8C2))}
        while True:
            nueva = {}
            for est, cam, _ in capa.values():
                for q in ((), ("arriba",)):
                    m.carga(est)
                    m.tecla(*q)
                    r = m.hasta(VUELTA_ANDA, 0x40B8, tope=900)
                    if r != VUELTA_ANDA or m.b(0xD062) == 2:
                        mejor = max(capa.values(), key=lambda t: t[2])
                        self.carga(e0)
                        for x in mejor[1]:
                            self.tecla(*x)
                            m.hasta(VUELTA_ANDA)
                        self.tecla()
                        m.hasta(0x40B8, tope=900)
                        if dice:
                            print("mar: energia", m.b(0xD8C2), len(mejor[1]), "vueltas")
                        return m.b(0xD8C2)
                    k = m.b(0xD89F), m.w(0xD8A1), q
                    if k not in nueva or nueva[k][2] < m.b(0xD8C2):
                        nueva[k] = (m.guarda(), cam + (q,), m.b(0xD8C2))
            capa = nueva


# Lo que se hace en cada fase, y lo que pide otra cosa antes: la cartera (2) por la propina (16), por el sake (6), por el barutan (0)
QUE = {
    1: ([8, 14, 22, 25, 31, 5, 10, 27, 26, 2, 16, 6, 0] + [("capsula", s) for s in (2, 8, 0xC, 0x11)], {16: 2, 6: 16, 0: 6}),
    3: ([34, 36, 38, 39, 44, 37, 43, 45, 42, 33, 41] + [("capsula", s) for s in (0x1C, 0x23, 0x2B, 0x2D)], {33: 42, 41: 33}),
    4: ([49, 50, 52, 53, 54, 48, 51, 55, 47] + [("capsula", s) for s in (0x2E, 0x32, 0x33, 0x39)], {}),
    5: ([59, 60, 61, 62, 68, 57, 64, 66, 58] + [("capsula", s) for s in (0x3A, 0x3B, 0x41, 0x4B, 0x50, 0x58)], {}),
}


def guarda_partida(j, fichero=PARTIDA, **mas):
    with open(fichero, "w", encoding="utf-8", newline="\n") as f:
        json.dump(dict(mas, teclas=j.log, fin=j.m.reloj), f, separators=(",", ":"))
