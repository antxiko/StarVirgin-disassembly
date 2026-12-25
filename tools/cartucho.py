"""Lo que la maquinaria (tools/bancos.py) necesita saber de ESTE cartucho, medido en los bytes de la ROM.

MegaROM ASCII de 8 KB, 128 KB, 16 bancos. b00:4034 pone los bancos 0, 1 y 2 en 0x4000, 0x6000 y 0x8000 y ya no se
cambian; la ventana 0xA000 (registro 0x7800) va rotando entre el 3 y los demas.
"""
TAM = 0x2000
BANCOS = list(range(16))
ORG = {0: 0x4000, 1: 0x6000, 2: 0x8000}
for _b in range(3, 16):
    ORG[_b] = 0xA000


def nombre(b):
    return "b%02X" % b


# Modulos: nombre -> (desplazamiento en la ROM, bytes, org)
MODULOS = {nombre(b): (b * TAM, TAM, ORG[b]) for b in BANCOS}
ORDEN = [nombre(b) for b in BANCOS]
REGISTRO = {0x7800: 0xA000}     # las otras ventanas se ponen una vez, en 4037-403F
PON_BANCO = 0x4CC4        # A = banco para 0xA000
PON_CASA = 0x4CCD         # vuelve a poner el 3

# El banco que hay en una ventana si la rutina que salta no lo pone ella: modulo -> {ventana: banco}.
CASA = {"b00": {0x6000: 1, 0x8000: 2, 0xA000: 3}, "b01": {0x8000: 2, 0xA000: 3}, "b02": {0x6000: 1, 0xA000: 3},
        "b03": {0x6000: 1, 0x8000: 2}}
BANCO_A_MANO = {}
PONEN = {}
TABLAS = [
    ("b00", 0x4708, 23),   # b00:4707, la orden 0xA1 + n de la musica
    ("b03", 0xB2C1, 6),    # b01:7407, el preparativo de cada jefe
    ("b03", 0xB866, 6),    # b01:7FBC, lo que hace cada jefe
]
DESPACHA = {}
CIEGOS_SIN_DESTINO = {}


if __name__ == "__main__":
    import sys
    if len(sys.argv) == 3 and sys.argv[1] == "org":
        print("%#06x" % MODULOS["b" + sys.argv[2].upper()][2])
