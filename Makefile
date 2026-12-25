# Star Virgin (Pony Canyon, MSX2) - desensamblado
#
# El orden de las cosas: trazar el flujo -> generar el listado -> comprobar que vuelve a dar la ROM byte a byte ->
# las comprobaciones que el reensamblado NO cubre.
#
# MegaROM ASCII de 8 KB, 128 KB, 16 bancos. Cada banco es un modulo (b00..b0F) con el org de la ventana en la que corre
# o se lee (tools/cartucho.py), su trazado, sus notas y su listado.
#
# La ROM no se distribuye. Hace falta en la raiz como starvirgin.rom, y `make comprueba` verifica el sha256.

ROM      = starvirgin.rom
SHA      = 9efe539c0789eab12e4472dbe3afdd2ff4956a9607c88b6e2e77a63dba2a48ee
SRC      = src
WORK     = work
TITULO   = Star Virgin - Pony Canyon - MSX2 - MegaROM de 128 KB (ASCII 8 KB)
BANCOS   = 00 01 02 03 04 05 06 07 08 09 0A 0B 0C 0D 0E 0F

all: listado verify sanity test

$(ROM):
	@echo "=================================================================="
	@echo " Falta $(ROM), y este repositorio NO lo distribuye."
	@echo ""
	@echo " Es Star Virgin (Pony Canyon) para MSX2, 131072 bytes exactos."
	@echo " Ponlo aqui con ese nombre. Para comprobar que es el mismo:"
	@echo "     sha256sum $(ROM)"
	@echo "     $(SHA)"
	@echo "=================================================================="
	@false

comprueba: $(ROM)
	@echo "$(SHA)  $(ROM)" | sha256sum -c -

$(WORK)/b00.bin: $(ROM)
	@mkdir -p $(WORK)
	python3 -c "d=open('$(ROM)','rb').read(); [open('$(WORK)/b%02X.bin'%b,'wb').write(d[b*0x2000:(b+1)*0x2000]) for b in range(16)]"

# El trazado de los dieciseis bancos (y las llamadas que cruzan el mapper).
trace: $(WORK)/b00.bin
	python3 tools/bancos.py

listado: trace
	@python3 tools/anota.py --escribe > $(WORK)/anota.log
	@for b in $(BANCOS); do \
	  python3 tools/mkasm.py $(WORK)/b$$b.bin `python3 tools/cartucho.py org $$b` \
	        $(WORK)/b$$b.trace.json $(SRC)/b$$b.notes $(WORK)/msx.sym $(SRC)/starvirgin_b$$b.asm \
	        "$(TITULO) - banco $$b" || exit 1; \
	done

# La prueba que decide si el desensamblado es fiable: cada banco reensambla a sus 8192 bytes, y los dieciseis
# dan el fichero entero.
verify: $(WORK)/b00.bin
	@for b in $(BANCOS); do \
	  sh tools/verify_build.sh $(SRC)/starvirgin_b$$b.asm $(WORK)/b$$b.bin \
	     `python3 tools/cartucho.py org $$b` $(WORK)/b$$b.out.bin || exit 1; \
	done
	@cat $(foreach b,$(BANCOS),$(WORK)/b$(b).out.bin) > $(WORK)/reensamblada.rom
	@echo "$(SHA)  $(WORK)/reensamblada.rom" | sha256sum -c -

# Lo que el reensamblado NO puede cazar: que el trazado se haya quedado viejo frente a lo declarado
# (src/bNN.entries, tools/cartucho.py), y que quede algun byte sin explicar.
sanity: $(WORK)/b00.bin
	@python3 tools/bancos.py > $(WORK)/bancos.txt
	@cat $(WORK)/bancos.txt
	@echo "== ni un byte sin explicar =="
	@python3 tools/presupuesto.py | tail -1

densidad:
	@for b in $(BANCOS); do \
	  echo "-- b$$b"; python3 tools/densidad.py $(SRC)/starvirgin_b$$b.asm | tail -2; \
	done

# Las pruebas rapidas (listado) y las lentas (el cartucho ejecutado; piden gcc, PIL y numpy).
PYIMG ?= python
test:
	@python3 -m unittest tests.test_listado -v
	@$(PYIMG) -m unittest tests.test_juego -v

# ---------------------------------------------------------------------------
# El material de la web, sacado de la ROM: imagenes, GIF y sonidos, en work/web.
# ---------------------------------------------------------------------------
imagenes: $(ROM)
	$(PYIMG) tools/imagenes.py $(WORK)/web

gif: $(ROM)
	$(PYIMG) tools/escenas.py $(WORK)/web

sonidos: $(ROM)
	$(PYIMG) tools/sonidos.py $(WORK)/web

cotejo: $(ROM)
	$(PYIMG) tools/coteja.py

.PHONY: all comprueba trace listado verify sanity densidad test clean imagenes gif sonidos cotejo

clean:
	rm -f $(WORK)/b*.trace.json $(WORK)/b*.blocks $(WORK)/b*.out.bin $(WORK)/reensamblada.rom

# La web: docs/ con Jekyll.
JEKYLL ?= C:/msys64/mingw64/bin/ruby C:/msys64/mingw64/bin/jekyll
web:
	python3 tools/jekyll.py docs
	python3 tools/make_web.py docs/imagenes docs/index.html en
	python3 tools/make_web.py docs/imagenes docs/es/index.html es
	rm -rf $(WORK)/_site
	$(JEKYLL) build -s docs -d $(WORK)/_site
	python3 tools/check_enlaces.py $(WORK)/_site

.PHONY: web
