# Por dentro

## Rehacer la ROM

La imagen no se distribuye. Con la tuya en la raíz como `starvirgin.rom` (131.072 bytes, sha1 `2fc050dbc44ba9dfb72299129d48e5e5e1c892c3`):

    make comprueba    # el sha256 del volcado
    make              # los listados, el reensamblado byte a byte y las comprobaciones
    make test         # las pruebas (las del juego necesitan gcc y la ROM de un MSX2)
    make web          # las páginas, con Jekyll

`python3 tools/clave.py` hace y lee las claves de 16 letras.

## Las cifras

| | |
|---|---|
| bytes | 131.072 |
| de ellos, código | 25.238 |
| y datos, con nombre | 105.834 |
| bytes sin identificar | 0 |
| instrucciones | 12.137 |
| instrucciones comentadas | 6.263 (51,6 %) |
| rutinas y etiquetas | 1.160 |

**Las calles y las salas, comparadas** con las que pinta el cartucho: 2.633.408 puntos, 0 distintos. Los cinco rivales: 583.680, 0 distintos. Todo está medido en nuestro emulador, no en un MSX de verdad.

## La clave

Lleva cuatro letras del nombre, la fase, los niveles de salto, patada y golpe, y **algunos números al azar**. Por eso la misma partida da claves distintas. No guarda la vida, la fruta ni la espada.

## Quién lo hizo

Según los créditos (la lectura de los nombres es nuestra):

| | |
|---|---|
| Supervisión | Kunihiko Kagawa |
| Programa | Hikonori Suzuki, Masayuki Hirashima |
| Música | Kenji Kawai |
| Gráficos | Hideyuki Furuhashi |
| Ayudantes | Hironari Tadokoro, Masanobu Ito |

Lo firman **K.K. Ogawa Modeling** y **Pony Canyon**, 1988.

## Las otras copias

- Una cambia un solo byte, sin efecto.
- Hay una **traducción al inglés** de un aficionado, «Django». Las de aquí son nuestras, hechas del japonés.
- Tres disquetes llevan el juego partido en ficheros.
