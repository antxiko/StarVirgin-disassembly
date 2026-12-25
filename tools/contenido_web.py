#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Star Virgin'
EDITOR = 'Pony Canyon'
ANIO = 1988
REPOSITORIO = 'https://github.com/antxiko/StarVirgin-disassembly'
SHA1 = '2fc050dbc44ba9dfb72299129d48e5e5e1c892c3'
TAM = 131072
CODIGO = 25238
DATOS = 105834
RUTINAS = 1160
INSTRUCCIONES = 12137
COMENTARIOS = 6263


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Star Virgin</em> es un juego de Pony Canyon, de 1988, para MSX. Todos los derechos sobre el juego siguen siendo de '
       'sus titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se '
       'distribuye.',
 'en': '<em>Star Virgin</em> is a 1988 Pony Canyon game for the MSX. All rights in the game remain with their holders. This is '
       'preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Star Virgin (MSX2) - desensamblado comentado',
        'claim': 'Una hero&iacute;na, cuatro robots y un coronel que quiere dominar el mundo. Aqu&iacute; est&aacute;n <b>los '
                 'mapas enteros</b>, con lo que da cada persona, <b>d&oacute;nde se le da a cada robot</b>, claves para empezar '
                 'en cualquier fase y la partida acabada. Y sus fallos: <b>la quinta patada, que te deja como al principio</b>, '
                 'y una hero&iacute;na que <b>pierde las piernas</b>.',
        'ficha': ['&copy; <b>Ogawa Modeling 1988</b>',
                  '&copy; <b>Pony Canyon 1988</b>',
                  '<b>MSX2</b>, <b>128 KB</b>',
                  'Volcado <b>2fc050db...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>los datos de la ROM</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro.'},
 'en': {'titulo': 'Star Virgin (MSX2) - commented disassembly',
        'claim': 'A heroine, four robots and a colonel who wants to rule the world. Here are <b>the whole maps</b>, with what '
                 'each person gives, <b>where to hit each robot</b>, passwords to start at any stage and the game finished. And '
                 'its bugs: <b>the fifth kick, which leaves you as you began</b>, and a heroine who <b>loses her legs</b>.',
        'ficha': ['&copy; <b>Ogawa Modeling 1988</b>',
                  '&copy; <b>Pony Canyon 1988</b>',
                  '<b>MSX2</b>, <b>128 KB</b>',
                  'Dump <b>2fc050db...</b>'],
        'aviso': "<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>the ROM's own data</b> "
                 'or from <b>running it</b> on an emulator of ours.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'the story, the controls and how you lose',
   'la historia, los controles y c&oacute;mo se pierde'),
  ('THE-MAPS.html',
   'LOS-MAPAS.html',
   'The maps',
   'Los mapas',
   'the five stages, whole, with every room',
   'las cinco fases, enteras, con todas las salas'),
  ('THE-FIGHTS.html',
   'LAS-PELEAS.html',
   'The fights',
   'Las peleas',
   'the beast and the four robots',
   'el bicho y los cuatro robots'),
  ('THE-SOLUTION.html',
   'LA-SOLUCION.html',
   'The solution',
   'La soluci&oacute;n',
   'stage by stage, and the passwords',
   'fase a fase, y las claves'),
  ('THE-PICTURES.html',
   'LOS-DIBUJOS.html',
   'The pictures',
   'Los dibujos',
   'the enemies, the people and the screens',
   'los enemigos, la gente y las pantallas'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'thirteen tunes and twenty noises',
   'trece m&uacute;sicas y veinte ruidos'),
  ('THE-TEXTS.html', 'LOS-TEXTOS.html', 'The texts', 'Los textos', 'translated from Japanese', 'traducidos del japon&eacute;s')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'the fifth kick and the missing legs',
   'la quinta patada y las piernas que faltan')],
 [('UNDER-THE-HOOD.html',
   'POR-DENTRO.html',
   'Under the hood',
   'Por dentro',
   'the figures and who made it',
   'las cifras y qui&eacute;n lo hizo')]]

VIEJAS = {}

LOGOTIPO = 'nombre_del_juego.png'
