"""Los nombres de lo que se sabe de la RAM de Star Virgin, de los campos de sus fichas, de los parametros de las rutinas y
de los modismos que se repiten. Lo usa tools/anota.py. Cada nombre sale de leer el codigo que lo escribe y lo lee
(src/bNN.mano)."""

# Una cosa del recorrido: 0x13 bytes desde 0xD064 (dos tapas de los bordes, el arma, tres capsulas y cuatro de cada enemigo)
COSA = {0x00: "estado: bit 7 existe, bit 6 se ve, 0-5 cuadros parado", 0x01: "X en la pantalla", 0x02: "Y en la pantalla",
        0x03: "casilla del mapa (baja)", 0x04: "casilla del mapa (alta)", 0x05: "lista de fotogramas (baja)", 0x06: "lista de fotogramas (alta)",
        0x07: "fotograma puesto (baja)", 0x08: "fotograma puesto (alta)", 0x09: "que fotograma", 0x0A: "paso en X", 0x0B: "paso en Y",
        0x0C: "X en el mapa (baja)", 0x0D: "X en el mapa (alta)", 0x0E: "Y en el mapa", 0x0F: "cuenta", 0x10: "cuenta de X", 0x11: "cuenta de Y",
        0x12: "ya ha empezado", 0x13: "la tapa derecha: estado", 0x14: "la tapa derecha: X", 0x15: "Y de la tapa derecha"}
# Un cuerpo de la pelea: 0x18 bytes desde 0xD064 (ella) y 0xD07C (lo que lanza el robot)
CUERPO = {0x00: "estado: bit 7, existe", 0x01: "X en la sala (baja)", 0x02: "X en la sala (alta)", 0x03: "fraccion de Y", 0x04: "Y",
          0x05: "fraccion de X", 0x06: "X en la pantalla", 0x07: "velocidad en Y (baja)", 0x08: "velocidad en Y (alta)",
          0x09: "velocidad en X (baja)", 0x0A: "velocidad en X (alta)", 0x0B: "caja: arriba", 0x0C: "caja: izquierda", 0x0D: "caja: abajo",
          0x0E: "caja: derecha", 0x0F: "lista de fotogramas (baja)", 0x10: "lista de fotogramas (alta)", 0x11: "que fotograma", 0x12: "cuenta",
          0x13: "fotograma puesto (baja)", 0x14: "fotograma puesto (alta)", 0x15: "X del ultimo paso dado", 0x18: "el segundo rayo: estado"}
PIEZA = {0x00: "direccion del sprite (baja)", 0x01: "direccion del sprite (alta)", 0x02: "X de la pieza", 0x03: "Y de la pieza"}
CAJA = {0x00: "direccion del sprite (baja)", 0x01: "direccion del sprite (alta)", 0x02: "X de la pieza", 0x03: "Y de la pieza"}
# Un canal del sonido: 0x32 bytes, cuatro desde 0xDACC (musica) y cuatro desde 0xDB94 (efectos)
CANAL = {0x00: "pista (alta)", 0x01: "pista (baja)", 0x02: "pila (alta)", 0x03: "pila (baja)", 0x04: "lo que le queda a la nota",
         0x05: "lo que dura cada nota", 0x06: "fraccion del compas", 0x07: "compas", 0x08: "pasos hasta que se corta", 0x09: "corte: cuartos de nota, menos uno",
         0x0A: "ruido puesto", 0x0B: "marca sin lector", 0x0F: "envolvente puesta", 0x10: "envolvente (baja)", 0x11: "envolvente (alta)",
         0x12: "paso de la envolvente", 0x13: "vibrato puesto", 0x14: "vibrato: cuanto", 0x15: "vibrato: cuanto, al empezar", 0x16: "vibrato: cada cuantos",
         0x17: "vibrato: cuadros que faltan", 0x18: "deslizamiento puesto", 0x19: "deslizamiento: cuanto", 0x1A: "volumen (bit 7: silencio)",
         0x1B: "tono (alto)", 0x1C: "tono (bajo)"}
ORDEN_MUS = {0x00: "la orden", 0x01: "su primer dato", 0x02: "su segundo dato"}
COPIA = {0x00: "origen X (R#32)", 0x01: "origen X (R#33)", 0x02: "origen Y (R#34)", 0x03: "origen Y (R#35)", 0x04: "destino X (R#36)",
         0x05: "destino X (R#37)", 0x06: "destino Y (R#38)", 0x07: "destino Y (R#39)", 0x08: "ancho (R#40)", 0x09: "ancho (R#41)",
         0x0A: "alto (R#42)", 0x0B: "alto (R#43)", 0x0C: "color (R#44)", 0x0D: "argumento (R#45)", 0x0E: "orden (R#46)"}
COFRE = {0x00: "fase", 0x01: "sala", 0x02: "columna", 0x03: "fila", 0x04: "retrato", 0x05: "texto"}
PUERTA = {0x00: "sala", 0x01: "casilla (baja)", 0x02: "casilla (alta)", 0x03: "tecla", 0x04: "sala a la que lleva", 0x05: "X al llegar",
          0x06: "Y al llegar", 0x07: "mapa al llegar (bajo)", 0x08: "mapa al llegar (alto)"}
FRASE = {0x00: "que marca la activa (14h: siempre)", 0x01: "que marca pone (14h: ninguna)", 0x02: "que da (FEh: nada)", 0x03: "que se lleva (FEh: nada)",
         0x04: "texto (bajo)", 0x05: "texto (alto)"}
POSE = {0x00: "origen X (bajo)", 0x01: "origen X (alto)", 0x02: "origen Y (bajo)", 0x03: "origen Y (alto)", 0x04: "caja: izquierda",
        0x05: "caja: arriba", 0x06: "caja: derecha", 0x07: "caja: abajo"}
CLAVE = {n: "byte %d de la clave" % n for n in range(9)}
CLAVE.update({0x09: "suma (alta)", 0x0A: "suma (baja)", 0x0B: "con que se cifra"})
LETRA = {0x00: "el siguiente"}
SALTO = {0x00: "casilla de la escena", 0x01: "la de debajo"}

VARIABLES = {
    0xC000: "de paso: la X del texto, un ancho o una cuenta", 0xC001: "de paso: la Y del texto o un alto", 0xC002: "de paso: lo que da, o una columna", 0xC003: "de paso: lo que gasta, o una fila",
    0xC004: "de paso: renglones llenos, o una columna", 0xC005: "de paso: fila", 0xC006: "de paso: columna", 0xC007: "de paso: columna, turno del texto o tecla",
    0xC008: "de paso: hay espejo, Y o letras ya puestas", 0xC009: "de paso: capa, columna o fotograma", 0xC00A: "de paso: una direccion o una X", 0xC00B: "de paso (alta)",
    0xC00C: "de paso: otra direccion", 0xC00D: "de paso (alta)", 0xC00E: "de paso: la marca que se pone, o el alto", 0xC010: "de paso: la frase, o el ancho que se ve",
    0xC012: "de paso: Y en la pantalla", 0xC014: "de paso: de que pagina, o X en la pantalla", 0xC016: "de paso: donde se pinta, o Y de origen", 0xC018: "de paso: en que casilla va, o X de origen",
    0xC01A: "de paso: una direccion", 0xC01C: "de paso: otra direccion", 0xC01D: "de paso (alta)", 0xC01E: "banco que hay en 0xA000",
    0xC01F: "la casilla montada (32 bytes)", 0xC020: "la casilla montada", 0xC03F: "sus cuatro colores, o el espejo", 0xC040: "segundo color", 0xC041: "tercer color", 0xC042: "cuarto color, o fin de la fila del espejo",
    0xC04F: "el sprite en espejo", 0xC05F: "capa del mapa (0 a 7)", 0xC060: "el mapa: 256 columnas de 16 casillas", 0xD060: "semilla del azar",
    0xD062: "como acaba: 0 sigue, 1 muerta, 2 fase hecha", 0xD063: "arma que lleva (0 a 3)", 0xD064: "las cosas: tapa izquierda, o ella en la pelea", 0xD065: "ella en la pelea: X", 0xD070: "ella: caja, izquierda", 0xD072: "ella: caja, derecha", 0xD075: "ella: fotograma", 0xD077: "la tapa derecha",
    0xD07C: "lo que lanza el robot", 0xD08A: "el arma", 0xD094: "el segundo rayo", 0xD09D: "las capsulas", 0xD0B0: "enemigos 0", 0xD0C3: "enemigos", 0xD0FC: "enemigos 1", 0xD13C: "la chispa del golpe", 0xD13D: "la chispa: X", 0xD13E: "la chispa: X (alta)",
    0xD140: "la chispa: Y", 0xD148: "enemigos 2", 0xD14B: "la chispa: fotogramas", 0xD14C: "la chispa: fotogramas (alta)", 0xD151: "cuadros de chispa", 0xD194: "enemigos 3", 0xD1E0: "enemigos 4", 0xD22C: "enemigos 5",
    0xD278: "enemigos 6", 0xD2C4: "enemigos 7", 0xD310: "enemigos 8", 0xD464: "la orden del VDP", 0xD465: "la orden del VDP", 0xD466: "la orden: origen Y", 0xD468: "la orden: destino X",
    0xD46A: "la orden: destino Y", 0xD46B: "la orden: pagina de destino", 0xD46C: "la orden: ancho", 0xD46D: "la orden: ancho (alto)", 0xD46E: "la orden: alto", 0xD46F: "la orden: alto (alta)", 0xD470: "la orden: color", 0xD471: "la orden: argumento", 0xD472: "la orden",
    0xD473: "pide cambiar de pagina", 0xD474: "el mando: derecha, izquierda, abajo, arriba, B, A (bits 0 a 5)", 0xD475: "recien apretado", 0xD476: "apretado, con repeticion", 0xD477: "vueltas con lo mismo apretado", 0xD478: "el VDP, ocupado",
    0xD479: "pagina que se ve", 0xD47A: "la paleta puesta", 0xD47B: "la paleta puesta", 0xD49A: "pide mandar la paleta", 0xD49B: "casilla del mapa en la columna izquierda", 0xD49D: "lo que habia debajo de ella",
    0xD89C: "cuenta del bicho", 0xD89D: "dibujo de ella", 0xD89E: "X de ella", 0xD89F: "Y de ella", 0xD8A0: "ha andado", 0xD8A1: "por donde va el salto", 0xD8A3: "cuenta de los pasos", 0xD8A4: "sube un escalon, o cae", 0xD8A5: "en la escalera",
    0xD8A6: "sala dentro de la tira", 0xD8A7: "fase (0 a 5)", 0xD8A8: "sala (0: la calle)", 0xD8A9: "hacia donde mira (1: derecha)", 0xD8AA: "marcas de la fase, o estrellas", 0xD8AB: "marcas de la fase",
    0xD8BD: "marca 13h: ya estan los cinco corazones", 0xD8BE: "objetos que lleva (3)", 0xD8C1: "corazones de la fase", 0xD8C2: "energia", 0xD8C3: "nivel de patada", 0xD8C4: "nivel de salto", 0xD8C5: "nivel de golpe",
    0xD8C6: "tiene la espada", 0xD8C7: "lleva el platano", 0xD8C8: "lleva la uva", 0xD8C9: "lleva el melon", 0xD8CA: "salas cuya capsula ya se cogio (10)", 0xD8CB: "salas cuya capsula ya se cogio",
    0xD8D4: "se esta en la demostracion", 0xD8D5: "puntero al dibujo comprimido", 0xD8D7: "donde se pinta", 0xD8D9: "racha", 0xD8DA: "bytes en la linea", 0xD8DB: "lineas", 0xD8DC: "byte que toca", 0xD8DD: "el segundo de la pareja",
    0xD8E0: "alto del dibujo", 0xD8E1: "ancho del dibujo", 0xD8E2: "columna del dibujo", 0xD8E3: "columna del siguiente", 0xD8E4: "cuenta del final", 0xD8E5: "columna que toca", 0xD8E6: "sin lector", 0xD8E7: "sin lector", 0xD8E8: "sin lector", 0xD8E9: "el golpe ha dado al robot",
    0xD8EA: "las cifras del reloj, montadas", 0xD8EE: "los dos puntos", 0xD8F2: "decenas", 0xD8F6: "unidades", 0xD96A: "las cifras grandes",
    0xDACA: "minutos que quedan", 0xDACB: "segundos que quedan (BCD)", 0xDACC: "canales de la musica", 0xDACD: "canales de la musica", 0xDB94: "canales de los efectos", 0xDB95: "canales de los efectos",
    0xDC5C: "canales que suenan: 7-4 musica, 3-0 efectos", 0xDC5D: "marcas del sonido", 0xDC5E: "hay que escribir el mezclador", 0xDC5F: "canal del PSG", 0xDC60: "1 musica, 0 efectos", 0xDC61: "sin escritor: siempre 0", 0xDC62: "bit del canal",
    0xDC63: "los registros del PSG", 0xDC69: "tono del ruido", 0xDC6A: "mezclador (R7)", 0xDC6B: "los volumenes", 0xDC72: "le han dado (pelea: bit 0 cae, 1 vuela, 2 hacia que lado, 3 fuerte, 4 toca suelo)", 0xDC73: "ya ha saltado", 0xDC74: "cuadros de salto", 0xDC75: "esta en el aire",
    0xDC76: "vueltas sin que le den", 0xDC77: "patron de sprite", 0xDC78: "por donde va la animacion", 0xDC7A: "vueltas de este fotograma", 0xDC7B: "X de lo que se ve de la sala", 0xDC7C: "X de lo que se ve (alta)", 0xDC7D: "agachada", 0xDC7E: "X del robot", 0xDC80: "Y del robot",
    0xDC81: "pose del robot (bit 0: mira a la derecha)", 0xDC82: "ancho del robot", 0xDC84: "alto del robot", 0xDC86: "robot, caja: izquierda", 0xDC87: "robot, caja: arriba", 0xDC88: "robot, caja: derecha", 0xDC89: "robot, caja: abajo",
    0xDC8A: "robot: cuenta 1", 0xDC8B: "robot: cuenta 2", 0xDC8C: "robot: cuenta 3", 0xDC8D: "robot: salta, o cuenta 4", 0xDC8E: "robot: cuenta 5 o arco del salto", 0xDC8F: "robot: X de antes", 0xDC90: "robot: paso del salto", 0xDC91: "cuadros del rayo en el suelo",
    0xDC92: "interrupciones desde la ultima vuelta", 0xDC93: "linea en que empieza la pantalla", 0xDC94: "energia del robot", 0xDC95: "golpe: izquierda", 0xDC96: "golpe: arriba", 0xDC97: "golpe: derecha", 0xDC98: "golpe: abajo",
    0xDC99: "la clave: 16 letras", 0xDCA9: "el nombre: 4 letras", 0xDCB9: "columna del teclado", 0xDCBA: "cursor", 0xDCBC: "tecla que toca", 0xDCBD: "letra que se escribe", 0xDCBE: "que letra es", 0xDCCE: "bits que sobran",
    0xDCDE: "la clave, en trozos de 6 bits", 0xDCEF: "la clave vale", 0xDCF0: "la clave, en bytes", 0xDD00: "orden del VDP de la escena", 0xDD10: "fotograma de la escena", 0xDD11: "casilla de paso, o la clave", 0xDD31: "columna", 0xDD32: "fila",
    0xDD33: "casilla", 0xDD35: "X menor pintada", 0xDD36: "Y menor pintada", 0xDD37: "X que se borra", 0xDD38: "Y que se borra", 0xDD39: "la otra casilla, o la clave con blancos", 0xDD59: "orden del VDP, o las estrellas", 0xDD5A: "la orden del VDP",
    0xDD69: "energia que quita el robot", 0xDD6A: "energia que quita el golpe", 0xDD6B: "energia que quita la patada",
    0xF3E0: "copia de R#1", 0xFFE7: "copia de R#8", 0xFFE8: "copia de R#9", 0xFD9A: "H.KEYI", 0xFD9B: "a donde salta H.KEYI", 0xF37F: "la pila, bajo lo de la BIOS", 0xFCC1: "EXPTBL",
}
BIOS = {0x0024: "ENASLT", 0x0090: "GICINI", 0x0093: "WRTPSG", 0x00D5: "GTSTCK", 0x00D8: "GTTRIG", 0x0138: "RSLREG", 0x0141: "SNSMAT", 0x015F: "EXTROM"}
FICHA_IX = {}
FICHA_IY = {}
RANGOS = [
    (0, 0x4394, 0x44CB, CANAL, None), (0, 0x4598, 0x49CC, CANAL, ORDEN_MUS), (0, 0x4EDB, 0x4FE0, COFRE, COPIA), (0, 0x5140, 0x5274, COSA, None),
    (0, 0x5A05, 0x5AEC, COFRE, COPIA), (0, 0x5BC5, 0x5C59, COPIA, None), (0, 0x5C8B, 0x6000, COSA, None), (0, 0x5952, 0x5974, {0: "cuanto corre el mapa", 1: "cuanto corre el mapa (alto)", 2: "que columna entra", 3: "que columna entra (alto)", 4: "donde se pinta: fila", 5: "donde se pinta: columna"}, None),
    (1, 0x6000, 0x638E, COSA, COSA), (1, 0x638E, 0x6408, COSA, PIEZA), (1, 0x6408, 0x645D, COSA, None), (1, 0x645D, 0x6485, COSA, PIEZA),
    (1, 0x6485, 0x64C2, COSA, None), (1, 0x64C2, 0x64F2, COSA, PIEZA), (1, 0x66CF, 0x678A, PUERTA, None), (1, 0x67BB, 0x6905, COFRE, FRASE),
    (1, 0x6B3D, 0x6E00, COSA, COSA), (1, 0x6F40, 0x7059, SALTO, COPIA), (1, 0x7061, 0x7143, COPIA, None), (1, 0x7163, 0x71A4, COPIA, None),
    (1, 0x7319, 0x7376, CUERPO, None), (1, 0x7551, 0x7665, CUERPO, None), (1, 0x7665, 0x76A2, CUERPO, None), (1, 0x76A2, 0x76DE, CUERPO, PIEZA),
    (1, 0x76DE, 0x7721, CUERPO, None), (1, 0x7721, 0x774E, CUERPO, PIEZA), (1, 0x774E, 0x77D7, CUERPO, None), (1, 0x77D7, 0x781D, CUERPO, PIEZA),
    (1, 0x7896, 0x7B02, CUERPO, None), (1, 0x7B02, 0x7B9F, CUERPO, {0: "fotograma u orden", 1: "vueltas, o a donde salta", 2: "a donde salta (alta)"}), (1, 0x7C71, 0x7F08, CUERPO, CUERPO),
    (2, 0x819A, 0x82FA, CUERPO, CUERPO), (2, 0x82FA, 0x8307, CUERPO, CUERPO), (2, 0x8307, 0x833A, {0: "vueltas que dura", 1: "velocidad en X", 2: "velocidad en Y"}, CUERPO), (2, 0x833A, 0x835F, None, CUERPO),
    (2, 0x852F, 0x86EA, CUERPO, CUERPO), (2, 0x86EA, 0x8758, POSE, None), (2, 0x8840, 0x8859, COPIA, None), (2, 0x888E, 0x8941, CLAVE, LETRA), (2, 0x8941, 0x89C3, CLAVE, LETRA),
    (2, 0x9261, 0x93D6, CLAVE, LETRA), (2, 0x9577, 0x95B8, COPIA, None), (2, 0x95B8, 0x9664, COSA, None), (2, 0x9664, 0x971F, COPIA, None), (2, 0x97B2, 0x97C2, COPIA, None), (2, 0x97C2, 0x97FC, COPIA, None),
    (2, 0x97FC, 0x9842, COPIA, None), (2, 0x9894, 0x98C7, COPIA, None), (2, 0x98F0, 0x98F4, COPIA, None), (2, 0x9A00, 0x9A5E, COPIA, None), (2, 0x9DB8, 0x9E5F, COSA, None), (2, 0x9E80, 0x9F0A, COPIA, None),
    (15, 0xB288, 0xB2F5, None, COPIA),
]
VARIABLES_TRAMO = []
BITS = {0xD474: ("derecha", "izquierda", "abajo", "arriba", "boton B", "boton A"), 0xD475: ("derecha", "izquierda", "abajo", "arriba", "boton B", "boton A"),
        0xD476: ("derecha", "izquierda", "abajo", "arriba", "boton B", "boton A")}
VDP_ORDEN = {}
MUSICAS = {0x01: "la transformacion", 0x02: "GAME OVER", 0x17: "la portada", 0x18: "el final", 0x19: "la pelea", 0x1A: "la ultima pelea", 0x1B: "la fase 0", 0x1C: "la ciudad",
           0x1D: "el mar", 0x1E: "la aldea y la selva", 0x1F: "la base", 0x20: "el menu y el nombre", 0x21: "la clave", 0x00: "silencio"}
EFECTOS = {0x03: "golpe con la espada", 0x04: "barutan", 0x05: "le han dado", 0x06: "una letra del texto", 0x07: "coge algo", 0x08: "los cinco corazones", 0x09: "cursor", 0x0A: "salto en el recorrido",
           0x0B: "matamoscas", 0x0C: "spray", 0x0D: "sin uso: nadie lo pide", 0x0E: "sin uso: nadie lo pide", 0x0F: "golpe", 0x10: "salto en la pelea", 0x11: "el robot dispara", 0x12: "patada", 0x13: "cae la bola de fuego", 0x14: "le da el robot", 0x15: "enemigo tocado", 0x16: "golpe al robot"}


def _seguidas(patron, com):
    return [(patron, com)]


MODISMOS = [
    [(r"ld a,\(00007h\)", "puerto del VDP para escribir"), (r"inc a", "el de los registros"), (r"ld c,a", None)],
    [(r"ld a,\(00007h\)", "puerto del VDP para escribir"), (r"ld c,a", "en C")],
    [(r"ld a,\(00006h\)", "puerto del VDP para leer"), (r"inc a", "el de estado"), (r"ld c,a", None)],
    [(r"ld a,\(00006h\)", "puerto del VDP para leer"), (r"ld c,a", "en C")],
    [(r"push af", "se guarda todo"), (r"push bc", None), (r"push de", None), (r"push hl", None)],
    [(r"pop hl", "se recupera todo"), (r"pop de", None), (r"pop bc", None), (r"pop af", None)],
    [(r"ld hl,\((.*)\)", None), (r"ld de,0c060h", None), (r"or a", None), (r"sbc hl,de", "distancia al principio del mapa"), (r"srl h", "entre 16: en columnas")],
    [(r"add hl,hl", "por 32"), (r"add hl,hl", None), (r"add hl,hl", None), (r"add hl,hl", None), (r"add hl,hl", None)],
    [(r"add hl,hl", "por 16"), (r"add hl,hl", None), (r"add hl,hl", None), (r"add hl,hl", None)],
    [(r"add hl,hl", "por 8"), (r"add hl,hl", None), (r"add hl,hl", None)],
    [(r"add hl,hl", "por 4"), (r"add hl,hl", None)],
    [(r"srl [ae]", "entre 8"), (r"srl [ae]", None), (r"srl [ae]", None)],
    [(r"ld e,\(hl\)", "la palabra de la tabla"), (r"inc hl", None), (r"ld d,\(hl\)", None)],
    [(r"add hl,bc", "ocho puntos mas abajo"), (r"pop bc", None), (r"djnz .*", "la siguiente")],
    [(r"add ix,de", "la siguiente"), (r"djnz .*", None)],
    [(r"add iy,de", "la siguiente"), (r"djnz .*", None)],
    [(r"add ix,bc", "la siguiente"), (r"pop bc", None), (r"djnz .*", None)],
    [(r"otir", "a la VRAM")], [(r"inir", "de la VRAM")], [(r"halt", "un cuadro")],
    [(r"ld de,00013h", "una cosa: 0x13 bytes")], [(r"ld de,00018h", "un cuerpo: 0x18 bytes")], [(r"ld bc,00080h", "una linea: 128 bytes")], [(r"ld de,00080h", "una linea: 128 bytes")],
    [(r"cp 0ffh", "FFh: se acaba")], [(r"ld a,091h", "R#17: por que registro se empieza")],
    [(r"ld a,h", None), (r"cp 0c0h", "pasa de 0xC000? entonces es del banco 0x0B"), (r"ld a,00ah", "banco 0x0A"), (r"jr c,.*", None), (r"ld a,h", None), (r"sub 020h", "8 KB menos"), (r"ld h,a", None), (r"ld a,00bh", "banco 0x0B")],
    [(r"ld b,000h", None), (r"or a", None), (r"jp p,.*", "va a la derecha?"), (r"ld b,001h", "si no, el otro lado")],
    [(r"neg", "cambia de signo")], [(r"daa", "en decimal")], [(r"ei", "ya pueden entrar interrupciones")], [(r"di", "sin interrupciones")],
]
PARAMS = {
    "pon_banco": [("a", "banco 0x%02X")], "musica": [("a", "musica %d")], "efecto": [("a", "efecto %d")], "funde_a": [("a", "paleta %d")], "azar": [("hl", "de 0 a 0x%02X%02X, sin llegar")],
    "letra": [("a", "letra 0x%02X"), ("hl", "columna 0x%02X, fila 0x%02X")], "rotulo": [("hl", "columna 0x%02X, fila 0x%02X"), ("ix", "texto en 0x%02X%02X")], "icono": [("hl", "columna 0x%02X, fila 0x%02X")],
    "pon_scroll": [("a", "linea %d")], "ve_pagina": [("a", "pagina %d")], "espera_b": [("b", "%d cuadros")], "choca": [("de", "casilla a 0x%02X%02X de ella")], "es_escalera": [("de", "casilla a 0x%02X%02X de ella")],
    "orden_vdp": [("hl", "orden en 0x%02X%02X")], "marco": [("hl", "columna 0x%02X, fila 0x%02X"), ("de", "0x%02X de ancho, 0x%02X de alto")], "descomprime": [("hl", "columna 0x%02X, fila 0x%02X")],
    "vram_escribe": [("hl", "VRAM 0x0%02X%02X")], "vram_escribe_alta": [("hl", "VRAM 0x1%02X%02X")], "pon_color": [("a", "color %d")],
}
