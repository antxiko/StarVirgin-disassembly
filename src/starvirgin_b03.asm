; ==========================================================================
; Star Virgin - Pony Canyon - MSX2 - MegaROM de 128 KB (ASCII 8 KB) - banco 03
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0a000


; ======================================================================
; CODIGO 0xa000..0xa1fb  (507 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== BANCO 3: el de casa en 0xA000. El borrado de la pantalla, el GAME OVER y casi todas las tablas =====
; ----------------------------------------------------------------------
deshace_b1:		; Sigue de b02:9FFF
	res 2,l		;a000
	sla l		;a002
L_A004:
	call cuadrito		;a004   ; un cuadrito
	push de			;a007
	ld de,00008h		;a008
	add hl,de			;a00b
	pop de			;a00c
	djnz L_A004		;a00d
	add a,002h		;a00f   ; dos lineas mas abajo
	dec e			;a011
	jp nz,09ff8h		;a012   ; vuelve a 9FF8, en el banco 2
	ret			;a015
deshace_c:		; Puntos de la tercera columna
	ld d,020h		;a016
	ld e,004h		;a018
deshace_c1:		; Cuatro lineas
	ld b,d			;a01a
	ld (0d46ah),a		;a01b   ; 0xD46A la orden: destino Y
	ld h,000h		;a01e
	ld l,e			;a020
	inc l			;a021
	inc l			;a022
	res 2,l		;a023
	sla l		;a025
deshace_c2:		; 32 cuadritos
	call cuadrito		;a027   ; cuadrito: Pone negro un cuadrito de 2 x 2 en X = HL
	push de			;a02a
	ld de,00008h		;a02b
	add hl,de			;a02e
	pop de			;a02f
	djnz deshace_c2		;a030   ; deshace_c2: 32 cuadritos
	add a,002h		;a032
	dec e			;a034
	jp nz,deshace_c1		;a035   ; deshace_c1: Cuatro lineas
	ret			;a038
deshace_d:		; Puntos de la cuarta
	ld d,020h		;a039
	ld e,004h		;a03b
deshace_d1:		; Cuatro lineas
	ld b,d			;a03d
	ld (0d46ah),a		;a03e   ; 0xD46A la orden: destino Y
	ld h,000h		;a041
	ld l,e			;a043
	inc l			;a044
	inc l			;a045
	inc l			;a046
	res 2,l		;a047
	sla l		;a049
deshace_d2:		; 32 cuadritos
	call cuadrito		;a04b   ; cuadrito: Pone negro un cuadrito de 2 x 2 en X = HL
	push de			;a04e
	ld de,00008h		;a04f
	add hl,de			;a052
	pop de			;a053
	djnz deshace_d2		;a054   ; deshace_d2: 32 cuadritos
	add a,002h		;a056
	dec e			;a058
	jp nz,deshace_d1		;a059   ; deshace_d1: Cuatro lineas
	ret			;a05c
cuadrito:		; Pone negro un cuadrito de 2 x 2 en X = HL
	ld (0d468h),hl		;a05d   ; 0xD468 la orden: destino X
	exx			;a060
	ld hl,0d464h		;a061   ; orden en 0xD464
	call 042ceh		;a064   ; orden_vdp: Manda al VDP la orden de HL
	exx			;a067
	ret			;a068
cuadrito_orden:		; La orden: rellenar 2 x 2
	xor a			;a069
	ld (0d471h),a		;a06a   ; 0xD471 la orden: argumento
	ld (0d470h),a		;a06d   ; 0xD470 la orden: color
	ld (0d46fh),a		;a070   ; 0xD46F la orden: alto (alta)
	ld (0d46dh),a		;a073   ; 0xD46D la orden: ancho (alto)
	ld a,(0d479h)		;a076   ; 0xD479 pagina que se ve
	ld (0d46bh),a		;a079   ; 0xD46B la orden: pagina de destino
	ld a,002h		;a07c
	ld (0d46eh),a		;a07e   ; 0xD46E la orden: alto
	ld (0d46ch),a		;a081   ; 0xD46C la orden: ancho
	ld a,0c0h		;a084   ; C0h: relleno rapido
	ld (0d472h),a		;a086   ; 0xD472 la orden
	ret			;a089
game_over:		; GAME OVER: el dibujo de la fase, la clave, START o CONTINUE
	push ix		;a08a
	push iy		;a08c
	push af			;a08e   ; se guarda todo
	push bc			;a08f
	push de			;a090
	push hl			;a091
	call 05358h		;a092   ; prepara_pantalla: Apaga, borra la VRAM y deja a cero la orden, las cosas y la paleta
	call 0414fh		;a095   ; enciende: Enciende la pantalla
	ld hl,00b01h		;a098   ; dos marcos
	ld de,0080ah		;a09b   ; 0x08 de ancho, 0x0A de alto
	call marco		;a09e   ; marco: Un marco de D x E
	ld hl,0050eh		;a0a1   ; columna 0x05, fila 0x0E
	ld de,00909h		;a0a4   ; 0x09 de ancho, 0x09 de alto
	call marco		;a0a7   ; marco: Un marco de D x E
	ld a,(0d8a7h)		;a0aa   ; 0xD8A7 fase (0 a 5)
	cp 003h		;a0ad   ; la fase 2 no tiene dibujo
	jp c,game_over_2		;a0af   ; game_over_2: El dibujo
	dec a			;a0b2
game_over_2:		; El dibujo
	ld hl,00830h		;a0b3   ; columna 0x08, fila 0x30
	call 071a4h		;a0b6   ; b01 descomprime: Descomprime el dibujo A en HL
	ld hl,00b0ch		;a0b9   ; columna 0x0B, fila 0x0C
	ld ix,0bf57h		;a0bc   ; texto en 0xBF57
	ld a,(ix+000h)		;a0c0
	call 08ef2h		;a0c3   ; b02 rotulo: Escribe el texto de IX hasta FFh
	ld hl,01211h		;a0c6   ; columna 0x12, fila 0x11
	ld ix,0bf62h		;a0c9   ; texto en 0xBF62
	ld a,(ix+000h)		;a0cd
	call 08ef2h		;a0d0   ; b02 rotulo: Escribe el texto de IX hasta FFh
	ld hl,01213h		;a0d3   ; columna 0x12, fila 0x13
	ld ix,0bf68h		;a0d6   ; texto en 0xBF68
	ld a,(ix+000h)		;a0da
	call 08ef2h		;a0dd   ; b02 rotulo: Escribe el texto de IX hasta FFh
	ld hl,01111h		;a0e0   ; columna 0x11, fila 0x11
	ld a,001h		;a0e3   ; letra 0x01
	call 04b16h		;a0e5   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	ld a,011h		;a0e8   ; paleta 17
	call 053f6h		;a0ea   ; funde_a: Sube los colores desde el negro hasta la paleta A, en siete pasos
	ld hl,00610h		;a0ed   ; columna 0x06, fila 0x10
	ld ix,0bf7dh		;a0f0   ; el letrero de la clave
	ld a,(ix+000h)		;a0f4
	call 08ef2h		;a0f7   ; b02 rotulo: Escribe el texto de IX hasta FFh
	ld hl,00613h		;a0fa
	call 09975h		;a0fd   ; b02 pinta_clave: La clave
	call elige_dos		;a100   ; 11h: START
	ld a,l			;a103
	cp 011h		;a104   ; START arranca de cero: salta a INIT
	jp z,04010h		;a106   ; init: Lo primero que corre
	xor a			;a109
	call 05456h		;a10a   ; apaga_colores: Baja los colores a negro, en siete pasos
	pop hl			;a10d   ; se recupera todo
	pop de			;a10e
	pop bc			;a10f
	pop af			;a110
	pop iy		;a111
	pop ix		;a113
	ret			;a115
marco:		; Un marco de D x E
	push de			;a116
	push hl			;a117
	dec de			;a118
	dec de			;a119
	ld a,02ch		;a11a   ; letra 0x2C
	call 04b16h		;a11c   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	inc h			;a11f
	ld a,02ah		;a120   ; letra 0x2A
	ld b,d			;a122
marco_1:		; Raya
	call 04b16h		;a123   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	inc h			;a126
	djnz marco_1		;a127   ; marco_1: Raya
	ld a,02dh		;a129   ; letra 0x2D
	call 04b16h		;a12b   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	pop hl			;a12e
	push hl			;a12f
	inc l			;a130
	ld c,d			;a131
	ld b,e			;a132
marco_2:		; Un lado y otro
	call 08edbh		;a133   ; b02 renglon: Un renglon del marco
	djnz marco_2		;a136   ; marco_2: Un lado y otro
	ld a,02eh		;a138   ; letra 0x2E
	call 04b16h		;a13a   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	inc h			;a13d
	ld a,02ah		;a13e   ; letra 0x2A
	ld b,d			;a140
marco_3:		; Raya
	call 04b16h		;a141   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	inc h			;a144
	djnz marco_3		;a145   ; marco_3: Raya
	ld a,02fh		;a147   ; letra 0x2F
	call 04b16h		;a149   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	pop hl			;a14c
	pop de			;a14d
	ret			;a14e
elige_dos:		; Elige entre dos renglones
	ld hl,01111h		;a14f
elige_dos_1:		; Otra vez
	call 04cdah		;a152   ; lee_mando: Lee cursores, mando 1, espacio y GRAPH
	ld a,(0d475h)		;a155   ; 0xD475 recien apretado
	bit 2,a		;a158   ; abajo
	call nz,elige_abajo		;a15a   ; elige_abajo: Abajo
	bit 3,a		;a15d
	call nz,elige_arriba		;a15f   ; elige_arriba: Arriba
	bit 5,a		;a162
	call nz,elige_ya		;a164   ; elige_ya: Elegido
	cp 0ffh		;a167   ; FFh: no hay, o se acaba
	jp nz,elige_dos_1		;a169   ; elige_dos_1: Otra vez
	ret			;a16c
elige_ya:		; Elegido
	ld a,009h		;a16d   ; efecto 9: cursor
	call 04a58h		;a16f   ; efecto: Calla el efecto que haya y pone el A
	ld a,0ffh		;a172
	ret			;a174
elige_abajo:		; Abajo
	ld a,009h		;a175   ; efecto 9: cursor
	call 04a58h		;a177   ; efecto: Calla el efecto que haya y pone el A
	ld l,011h		;a17a
	ld a,06ah		;a17c   ; letra 0x6A
	call 04b16h		;a17e   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	ld l,013h		;a181
	ld a,001h		;a183
	jp 04b16h		;a185   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
elige_arriba:		; Arriba
	ld a,009h		;a188   ; efecto 9: cursor
	call 04a58h		;a18a   ; efecto: Calla el efecto que haya y pone el A
	ld l,013h		;a18d
	ld a,06ah		;a18f   ; letra 0x6A
	call 04b16h		;a191   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	ld l,011h		;a194
	ld a,001h		;a196
	jp 04b16h		;a198   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
pon_danios:		; De los niveles y la fase, lo que quita cada cosa en la pelea
	push ix		;a19b
	push iy		;a19d
	push af			;a19f   ; se guarda todo
	push bc			;a1a0
	push de			;a1a1
	push hl			;a1a2
	ld a,(0d8c3h)		;a1a3   ; 0xD8C3 nivel de patada
	ld d,000h		;a1a6   ; la patada
	ld e,a			;a1a8
	ld ix,0bf84h		;a1a9   ; tabla danio_de_patada
	add ix,de		;a1ad
	ld a,(ix+000h)		;a1af
	ld (0dd6bh),a		;a1b2   ; 0xDD6B energia que quita la patada
	ld a,(0d8c5h)		;a1b5   ; el golpe
	ld e,a			;a1b8
	ld ix,0bf89h		;a1b9   ; tabla danio_de_golpe
	add ix,de		;a1bd
	ld a,(ix+000h)		;a1bf
	ld (0dd6ah),a		;a1c2   ; 0xDD6A energia que quita el golpe
	ld a,(0d8c6h)		;a1c5   ; 0xD8C6 tiene la espada
	and a			;a1c8   ; con la espada, dos mas
	jp z,pon_danios_2		;a1c9   ; pon_danios_2: Lo de esta fase
	ld ix,0dd6ah		;a1cc   ; 0xDD6A energia que quita el golpe
	inc (ix+000h)		;a1d0
	inc (ix+000h)		;a1d3
pon_danios_2:		; Lo de esta fase
	ld a,(0d8a7h)		;a1d6   ; 0xD8A7 fase (0 a 5)
	ld e,a			;a1d9   ; la energia del robot
	ld ix,0bf8eh		;a1da   ; tabla energia_de_robot
	add ix,de		;a1de
	ld a,(ix+000h)		;a1e0
	ld (0dc94h),a		;a1e3   ; 0xDC94 energia del robot
	ld ix,0bf94h		;a1e6   ; y lo que quita
	add ix,de		;a1ea
	ld a,(ix+000h)		;a1ec
	ld (0dd69h),a		;a1ef   ; 0xDD69 energia que quita el robot
	pop hl			;a1f2   ; se recupera todo
	pop de			;a1f3
	pop bc			;a1f4
	pop af			;a1f5
	pop iy		;a1f6
	pop ix		;a1f8
	ret			;a1fa

; ----------------------------------------------------------------------
; DATOS relleno_3a: Cinco bytes FFh sin uso
;   0xa1fb..0xa200  (5 bytes)
DATA_relleno_3a:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh	; a1fb

; ----------------------------------------------------------------------
; DATOS salas: De cada sala (1 a 91): columna de la tira y capa (6 o 7)
;   0xa200..0xa2b6  (182 bytes)
DATA_salas:
	defb 001h,006h	; a200
	defb 00ch,006h	; a202
	defb 000h,006h	; a204
	defb 001h,006h	; a206
	defb 007h,006h	; a208
	defb 001h,006h	; a20a
	defb 005h,006h	; a20c
	defb 007h,006h	; a20e
	defb 001h,006h	; a210
	defb 005h,006h	; a212
	defb 001h,006h	; a214
	defb 00fh,006h	; a216
	defb 00dh,006h	; a218
	defb 00eh,006h	; a21a
	defb 004h,006h	; a21c
	defb 003h,006h	; a21e
	defb 001h,006h	; a220
	defb 001h,006h	; a222
	defb 002h,006h	; a224
	defb 001h,006h	; a226
	defb 001h,006h	; a228
	defb 001h,006h	; a22a
	defb 002h,006h	; a22c
	defb 001h,006h	; a22e
	defb 007h,006h	; a230
	defb 009h,006h	; a232
	defb 000h,007h	; a234
	defb 00ch,006h	; a236
	defb 00bh,006h	; a238
	defb 009h,006h	; a23a
	defb 009h,006h	; a23c
	defb 009h,006h	; a23e
	defb 00eh,006h	; a240
	defb 00dh,006h	; a242
	defb 00fh,006h	; a244
	defb 009h,006h	; a246
	defb 00ch,006h	; a248
	defb 00ch,006h	; a24a
	defb 00bh,006h	; a24c
	defb 00fh,006h	; a24e
	defb 002h,007h	; a250
	defb 002h,007h	; a252
	defb 00eh,006h	; a254
	defb 00dh,006h	; a256
	defb 00fh,006h	; a258
	defb 00ch,006h	; a25a
	defb 00bh,006h	; a25c
	defb 00fh,006h	; a25e
	defb 00eh,006h	; a260
	defb 00dh,006h	; a262
	defb 00fh,006h	; a264
	defb 00ch,006h	; a266
	defb 00bh,006h	; a268
	defb 00fh,006h	; a26a
	defb 00eh,006h	; a26c
	defb 00dh,006h	; a26e
	defb 00fh,006h	; a270
	defb 002h,007h	; a272
	defb 002h,007h	; a274
	defb 003h,007h	; a276
	defb 008h,006h	; a278
	defb 008h,006h	; a27a
	defb 001h,007h	; a27c
	defb 004h,006h	; a27e
	defb 002h,007h	; a280
	defb 006h,006h	; a282
	defb 006h,006h	; a284
	defb 008h,006h	; a286
	defb 008h,006h	; a288
	defb 001h,007h	; a28a
	defb 002h,007h	; a28c
	defb 002h,007h	; a28e
	defb 006h,006h	; a290
	defb 006h,006h	; a292
	defb 007h,006h	; a294
	defb 008h,006h	; a296
	defb 006h,006h	; a298
	defb 006h,006h	; a29a
	defb 003h,007h	; a29c
	defb 007h,006h	; a29e
	defb 008h,006h	; a2a0
	defb 002h,007h	; a2a2
	defb 001h,007h	; a2a4
	defb 008h,006h	; a2a6
	defb 008h,006h	; a2a8
	defb 00dh,006h	; a2aa
	defb 00eh,006h	; a2ac
	defb 00fh,006h	; a2ae
	defb 009h,006h	; a2b0
	defb 00ah,006h	; a2b2
	defb 009h,006h	; a2b4

; ----------------------------------------------------------------------
; DATOS puertas_de_fase: Lista de puertas de cada fase; la 0 y la 2, a un cero
;   0xa2b6..0xa2c2  (12 bytes)
DATA_puertas_de_fase:
	defw 0a2c2h,0a2c3h,0a2c2h,0a498h,0a5cbh,0a6a4h	; a2b6

; ----------------------------------------------------------------------
; DATOS puertas_ninguna: Lista vacia
;   0xa2c2..0xa2c3  (1 bytes)
DATA_puertas_ninguna:
	defb 000h	; a2c2

; ----------------------------------------------------------------------
; DATOS puertas_1: Fase 1. Cuantas (dice 54 y hay 52: las dos ultimas las lee
;   de la lista siguiente) y, de cada una, sala, casilla (2), tecla, sala a la
;   que lleva, X, Y y casilla de llegada (2)
;   0xa2c3..0xa498  (469 bytes)
DATA_puertas_1:
	defb 036h	; a2c3
	defb 000h,00bh,0c2h,008h,001h,030h,060h,060h,0c0h	; a2c4  .....0``.
	defb 001h,06bh,0c0h,002h,000h,058h,060h,090h,0c1h	; a2cd  .k...X`..
	defb 000h,063h,0c2h,008h,002h,030h,060h,060h,0c0h	; a2d6  .c...0``.
	defb 002h,08dh,0c0h,004h,000h,058h,020h,0f0h,0c1h	; a2df  .....X ..
	defb 000h,049h,0c3h,008h,004h,030h,060h,060h,0c0h	; a2e8  .I...0``.
	defb 004h,06bh,0c0h,002h,000h,058h,050h,0d0h,0c2h	; a2f1  .k...XP..
	defb 000h,0a1h,0c3h,008h,003h,030h,060h,060h,0c0h	; a2fa  .....0``.
	defb 003h,08dh,0c0h,004h,000h,058h,010h,030h,0c3h	; a303  .....X.0.
	defb 000h,049h,0c4h,008h,007h,020h,060h,060h,0c0h	; a30c  .I... ``.
	defb 007h,06bh,0c0h,002h,000h,058h,050h,0d0h,0c3h	; a315  .k...XP..
	defb 007h,08dh,0c0h,004h,005h,030h,008h,060h,0c0h	; a31e  .....0.`.
	defb 005h,080h,0c0h,008h,007h,030h,060h,060h,0c0h	; a327  .....0``.
	defb 007h,01bh,0c1h,008h,006h,030h,060h,060h,0c0h	; a330  .....0``.
	defb 006h,06bh,0c0h,002h,007h,078h,060h,060h,0c0h	; a339  .k...x``.
	defb 000h,00dh,0c5h,004h,00dh,030h,008h,060h,0c0h	; a342  .....0.`.
	defb 00dh,080h,0c0h,008h,000h,058h,070h,090h,0c4h	; a34b  .....Xp..
	defb 00dh,08dh,0c0h,004h,00eh,030h,008h,060h,0c0h	; a354  .....0.`.
	defb 00eh,080h,0c0h,008h,00dh,030h,070h,060h,0c0h	; a35d  .....0p`.
	defb 00dh,00bh,0c1h,008h,00ch,030h,060h,060h,0c0h	; a366  .....0``.
	defb 00ch,06bh,0c0h,002h,00dh,070h,060h,060h,0c0h	; a36f  .k...p``.
	defb 000h,0a7h,0c5h,008h,00ah,020h,060h,060h,0c0h	; a378  ..... ``.
	defb 00ah,06bh,0c0h,002h,000h,058h,040h,030h,0c5h	; a381  .k...X@0.
	defb 00ah,08dh,0c0h,004h,008h,030h,008h,060h,0c0h	; a38a  .....0.`.
	defb 008h,080h,0c0h,008h,00ah,030h,070h,060h,0c0h	; a393  .....0p`.
	defb 00ah,01bh,0c1h,008h,009h,030h,060h,060h,0c0h	; a39c  .....0``.
	defb 009h,06bh,0c0h,002h,00ah,078h,060h,060h,0c0h	; a3a5  .k...x``.
	defb 000h,00bh,0c7h,008h,00bh,030h,060h,060h,0c0h	; a3ae  .....0``.
	defb 00bh,06bh,0c0h,002h,000h,058h,060h,090h,0c6h	; a3b7  .k...X`..
	defb 000h,0cdh,0c8h,004h,019h,030h,008h,060h,0c0h	; a3c0  .....0.`.
	defb 019h,080h,0c0h,008h,000h,058h,070h,050h,0c8h	; a3c9  .....XpP.
	defb 000h,087h,0c9h,008h,010h,030h,060h,060h,0c0h	; a3d2  .....0``.
	defb 010h,06bh,0c0h,002h,000h,058h,040h,010h,0c9h	; a3db  .k...X@..
	defb 010h,00bh,0c1h,008h,00fh,040h,060h,060h,0c0h	; a3e4  .....@``.
	defb 00fh,0abh,0c0h,004h,010h,070h,060h,060h,0c0h	; a3ed  .....p``.
	defb 000h,0abh,0cah,008h,013h,030h,060h,060h,0c0h	; a3f6  .....0``.
	defb 013h,06bh,0c0h,002h,000h,058h,060h,030h,0cah	; a3ff  .k...X`0.
	defb 013h,09bh,0c0h,008h,012h,030h,060h,060h,0c0h	; a408  .....0``.
	defb 012h,06bh,0c0h,002h,013h,038h,060h,060h,0c0h	; a411  .k...8``.
	defb 013h,0dbh,0c0h,008h,011h,030h,060h,060h,0c0h	; a41a  .....0``.
	defb 011h,06bh,0c0h,002h,013h,058h,060h,060h,0c0h	; a423  .k...X``.
	defb 013h,01bh,0c1h,008h,014h,030h,060h,060h,0c0h	; a42c  .....0``.
	defb 014h,06bh,0c0h,002h,013h,078h,060h,060h,0c0h	; a435  .k...x``.
	defb 000h,087h,0cch,008h,017h,030h,060h,060h,0c0h	; a43e  .....0``.
	defb 017h,06bh,0c0h,002h,000h,058h,040h,010h,0cch	; a447  .k...X@..
	defb 000h,0a7h,0cch,008h,017h,030h,060h,060h,0c0h	; a450  .....0``.
	defb 017h,06bh,0c0h,002h,000h,058h,040h,030h,0cch	; a459  .k...X@0.
	defb 017h,09bh,0c0h,008h,016h,030h,060h,060h,0c0h	; a462  .....0``.
	defb 016h,06bh,0c0h,002h,017h,038h,060h,060h,0c0h	; a46b  .k...8``.
	defb 017h,0dbh,0c0h,008h,015h,030h,060h,060h,0c0h	; a474  .....0``.
	defb 015h,06bh,0c0h,002h,017h,058h,060h,060h,0c0h	; a47d  .k...X``.
	defb 017h,01bh,0c1h,008h,018h,030h,060h,060h,0c0h	; a486  .....0``.
	defb 018h,06bh,0c0h,002h,017h,078h,060h,060h,0c0h	; a48f  .k...x``.

; ----------------------------------------------------------------------
; DATOS puertas_3: Fase 3, igual: 34
;   0xa498..0xa5cb  (307 bytes)
DATA_puertas_3:
	defb 022h	; a498
	defb 000h,059h,0c2h,008h,01bh,030h,060h,060h,0c0h	; a499  .Y...0``.
	defb 01bh,06bh,0c0h,002h,000h,058h,050h,0e0h,0c1h	; a4a2  .k...XP..
	defb 01bh,0dbh,0c0h,008h,01ah,030h,060h,060h,0c0h	; a4ab  .....0``.
	defb 01ah,06bh,0c0h,002h,01bh,058h,060h,060h,0c0h	; a4b4  .k...X``.
	defb 01bh,01bh,0c1h,008h,059h,030h,060h,060h,0c0h	; a4bd  ....Y0``.
	defb 059h,06bh,0c0h,002h,01bh,078h,060h,060h,0c0h	; a4c6  Yk...x``.
	defb 000h,051h,0c3h,008h,01dh,030h,070h,060h,0c0h	; a4cf  .Q...0p`.
	defb 01dh,08dh,0c0h,004h,000h,058h,008h,0e0h,0c2h	; a4d8  .....X...
	defb 01dh,080h,0c0h,008h,01ch,030h,070h,060h,0c0h	; a4e1  .....0p`.
	defb 01ch,08dh,0c0h,004h,01dh,030h,008h,060h,0c0h	; a4ea  .....0.`.
	defb 000h,087h,0c5h,008h,020h,030h,060h,060h,0c0h	; a4f3  .... 0``.
	defb 020h,06bh,0c0h,002h,000h,058h,040h,010h,0c5h	; a4fc   k...X@..
	defb 000h,08dh,0c6h,004h,022h,030h,008h,060h,0c0h	; a505  ...."0.`.
	defb 022h,080h,0c0h,008h,000h,058h,070h,010h,0c6h	; a50e  "....Xp..
	defb 022h,08dh,0c0h,004h,021h,030h,008h,060h,0c0h	; a517  "...!0.`.
	defb 021h,080h,0c0h,008h,022h,030h,070h,060h,0c0h	; a520  !..."0p`.
	defb 022h,00bh,0c1h,008h,023h,030h,060h,060h,0c0h	; a529  "...#0``.
	defb 023h,06bh,0c0h,002h,022h,070h,060h,060h,0c0h	; a532  #k.."p``.
	defb 000h,0d9h,0c9h,008h,024h,030h,060h,060h,0c0h	; a53b  ....$0``.
	defb 024h,06bh,0c0h,002h,000h,058h,050h,060h,0c9h	; a544  $k...XP`.
	defb 000h,010h,0cbh,008h,027h,030h,070h,060h,0c0h	; a54d  ....'0p`.
	defb 027h,08dh,0c0h,004h,000h,058h,008h,0a0h,0cah	; a556  '....X...
	defb 027h,080h,0c0h,008h,026h,030h,070h,060h,0c0h	; a55f  '...&0p`.
	defb 026h,08dh,0c0h,004h,027h,030h,008h,060h,0c0h	; a568  &...'0.`.
	defb 000h,03bh,0cdh,008h,05ah,030h,060h,060h,0c0h	; a571  ....Z0``.
	defb 05ah,06bh,0c0h,002h,000h,058h,060h,0c0h,0cch	; a57a  Zk...X`..
	defb 05ah,01bh,0c1h,008h,05bh,030h,060h,060h,0c0h	; a583  Z...[0``.
	defb 05bh,06bh,0c0h,002h,05ah,078h,060h,060h,0c0h	; a58c  [k..Zx``.
	defb 000h,0edh,0cdh,004h,02ch,030h,008h,060h,0c0h	; a595  ....,0.`.
	defb 02ch,080h,0c0h,008h,000h,058h,070h,070h,0cdh	; a59e  ,....Xpp.
	defb 02ch,08dh,0c0h,004h,02bh,030h,008h,060h,0c0h	; a5a7  ,...+0.`.
	defb 02bh,080h,0c0h,008h,02ch,030h,070h,060h,0c0h	; a5b0  +...,0p`.
	defb 02ch,00bh,0c1h,008h,02dh,030h,060h,060h,0c0h	; a5b9  ,...-0``.
	defb 02dh,06bh,0c0h,002h,02ch,070h,060h,060h,0c0h	; a5c2  -k..,p``.

; ----------------------------------------------------------------------
; DATOS puertas_4: Fase 4: 24
;   0xa5cb..0xa6a4  (217 bytes)
DATA_puertas_4:
	defb 018h	; a5cb
	defb 000h,0b0h,0c1h,008h,02fh,030h,070h,060h,0c0h	; a5cc  ..../0p`.
	defb 02fh,08dh,0c0h,004h,000h,058h,008h,040h,0c1h	; a5d5  /....X.@.
	defb 02fh,080h,0c0h,008h,02eh,030h,070h,060h,0c0h	; a5de  /....0p`.
	defb 02eh,08dh,0c0h,004h,02fh,030h,008h,060h,0c0h	; a5e7  ..../0.`.
	defb 000h,0adh,0c2h,004h,032h,030h,008h,060h,0c0h	; a5f0  ....20.`.
	defb 032h,080h,0c0h,008h,000h,058h,070h,030h,0c2h	; a5f9  2....Xp0.
	defb 032h,08dh,0c0h,004h,031h,030h,008h,060h,0c0h	; a602  2...10.`.
	defb 031h,080h,0c0h,008h,032h,030h,070h,060h,0c0h	; a60b  1...20p`.
	defb 032h,00bh,0c1h,008h,033h,030h,060h,060h,0c0h	; a614  2...30``.
	defb 033h,06bh,0c0h,002h,032h,070h,060h,060h,0c0h	; a61d  3k..2p``.
	defb 000h,0e7h,0c5h,008h,030h,030h,060h,060h,0c0h	; a626  ....00``.
	defb 030h,06bh,0c0h,002h,000h,058h,040h,070h,0c5h	; a62f  0k...X@p.
	defb 000h,050h,0c9h,008h,035h,030h,070h,060h,0c0h	; a638  .P..50p`.
	defb 035h,08dh,0c0h,004h,000h,058h,008h,0e0h,0c8h	; a641  5....X...
	defb 035h,080h,0c0h,008h,034h,030h,070h,060h,0c0h	; a64a  5...40p`.
	defb 034h,08dh,0c0h,004h,035h,030h,008h,060h,0c0h	; a653  4...50.`.
	defb 000h,00dh,0cah,004h,038h,030h,008h,060h,0c0h	; a65c  ....80.`.
	defb 038h,080h,0c0h,008h,000h,058h,070h,090h,0c9h	; a665  8....Xp..
	defb 038h,08dh,0c0h,004h,037h,030h,008h,060h,0c0h	; a66e  8...70.`.
	defb 037h,080h,0c0h,008h,038h,030h,070h,060h,0c0h	; a677  7...80p`.
	defb 038h,00bh,0c1h,008h,039h,030h,060h,060h,0c0h	; a680  8...90``.
	defb 039h,06bh,0c0h,002h,038h,070h,060h,060h,0c0h	; a689  9k..8p``.
	defb 000h,019h,0cch,008h,036h,030h,060h,060h,0c0h	; a692  ....60``.
	defb 036h,06bh,0c0h,002h,000h,058h,050h,0a0h,0cbh	; a69b  6k...XP..

; ----------------------------------------------------------------------
; DATOS puertas_5: Fase 5: 66
;   0xa6a4..0xa8f7  (595 bytes)
DATA_puertas_5:
	defb 042h	; a6a4
	defb 000h,000h,0c1h,008h,03ah,030h,070h,060h,0c0h	; a6a5  ....:0p`.
	defb 03ah,08dh,0c0h,004h,000h,058h,008h,090h,0c0h	; a6ae  :....X...
	defb 000h,0ebh,0c1h,008h,03ch,020h,060h,060h,0c0h	; a6b7  ....< ``.
	defb 03ch,06bh,0c0h,002h,000h,058h,060h,070h,0c1h	; a6c0  <k...X`p.
	defb 03ch,080h,0c0h,008h,03bh,030h,070h,060h,0c0h	; a6c9  <....0p`.
	defb 03bh,08dh,0c0h,004h,03ch,030h,008h,060h,0c0h	; a6d2  ....<0.`.
	defb 000h,0cbh,0c2h,004h,000h,058h,060h,010h,0cah	; a6db  .....X`..
	defb 000h,08bh,0cah,008h,000h,058h,060h,050h,0c2h	; a6e4  .....X`P.
	defb 000h,00bh,0c3h,008h,03fh,030h,060h,060h,0c0h	; a6ed  ....?0``.
	defb 03fh,06bh,0c0h,002h,000h,058h,060h,090h,0c2h	; a6f6  ?k...X`..
	defb 03fh,0dbh,0c0h,008h,03eh,030h,060h,060h,0c0h	; a6ff  ?...>0``.
	defb 03eh,06bh,0c0h,002h,03fh,058h,060h,060h,0c0h	; a708  >k..?X``.
	defb 03fh,01bh,0c1h,008h,03dh,030h,060h,060h,0c0h	; a711  ?...=0``.
	defb 03dh,06bh,0c0h,002h,03fh,078h,060h,060h,0c0h	; a71a  =k..?x``.
	defb 000h,0cbh,0c3h,004h,000h,058h,060h,010h,0cbh	; a723  .....X`..
	defb 000h,08bh,0cbh,008h,000h,058h,060h,050h,0c3h	; a72c  .....X`P.
	defb 000h,02bh,0c4h,008h,040h,040h,060h,060h,0c0h	; a735  .+..@@``.
	defb 040h,0abh,0c0h,004h,000h,058h,060h,0b0h,0c3h	; a73e  @....X`..
	defb 000h,080h,0c4h,008h,043h,030h,070h,060h,0c0h	; a747  ....C0p`.
	defb 043h,08dh,0c0h,004h,000h,058h,008h,010h,0c4h	; a750  C....X...
	defb 043h,080h,0c0h,008h,042h,030h,070h,060h,0c0h	; a759  C...B0p`.
	defb 042h,08dh,0c0h,004h,043h,030h,008h,060h,0c0h	; a762  B...C0.`.
	defb 042h,080h,0c0h,008h,041h,030h,070h,060h,0c0h	; a76b  B...A0p`.
	defb 041h,08dh,0c0h,004h,042h,030h,008h,060h,0c0h	; a774  A...B0.`.
	defb 000h,02dh,0c5h,004h,000h,058h,008h,0b0h,0cch	; a77d  .-...X...
	defb 000h,020h,0cdh,008h,000h,058h,070h,0b0h,0c4h	; a786  . ...Xp..
	defb 000h,0abh,0c5h,008h,046h,030h,060h,060h,0c0h	; a78f  ....F0``.
	defb 046h,06bh,0c0h,002h,000h,058h,060h,030h,0c5h	; a798  Fk...X`0.
	defb 046h,0dbh,0c0h,008h,044h,030h,060h,060h,0c0h	; a7a1  F...D0``.
	defb 044h,06bh,0c0h,002h,046h,058h,060h,060h,0c0h	; a7aa  Dk..FX``.
	defb 046h,01bh,0c1h,008h,045h,030h,060h,060h,0c0h	; a7b3  F...E0``.
	defb 045h,06bh,0c0h,002h,046h,078h,060h,060h,0c0h	; a7bc  Ek..Fx``.
	defb 000h,00dh,0c6h,004h,000h,058h,008h,0b0h,0cdh	; a7c5  .....X...
	defb 000h,020h,0ceh,008h,000h,058h,070h,090h,0c5h	; a7ce  . ...Xp..
	defb 000h,0a0h,0c6h,008h,047h,030h,070h,060h,0c0h	; a7d7  ....G0p`.
	defb 047h,08dh,0c0h,004h,000h,058h,008h,030h,0c6h	; a7e0  G....X.0.
	defb 000h,060h,0c7h,008h,04ah,030h,070h,060h,0c0h	; a7e9  .`..J0p`.
	defb 04ah,08dh,0c0h,004h,000h,058h,008h,0f0h,0c6h	; a7f2  J....X...
	defb 04ah,080h,0c0h,008h,049h,030h,070h,060h,0c0h	; a7fb  J...I0p`.
	defb 049h,08dh,0c0h,004h,04ah,030h,008h,060h,0c0h	; a804  I...J0.`.
	defb 049h,080h,0c0h,008h,048h,030h,070h,060h,0c0h	; a80d  I...H0p`.
	defb 048h,08dh,0c0h,004h,049h,030h,008h,060h,0c0h	; a816  H...I0.`.
	defb 000h,06dh,0c7h,004h,000h,058h,008h,0f0h,0ceh	; a81f  .m...X...
	defb 000h,060h,0cfh,008h,000h,058h,070h,0f0h,0c6h	; a828  .`...Xp..
	defb 000h,06dh,0c9h,004h,04bh,030h,008h,060h,0c0h	; a831  .m..K0.`.
	defb 04bh,080h,0c0h,008h,000h,058h,070h,0f0h,0c8h	; a83a  K....Xp..
	defb 000h,00bh,0cah,008h,04ch,030h,060h,060h,0c0h	; a843  ....L0``.
	defb 04ch,06bh,0c0h,002h,000h,058h,060h,090h,0c9h	; a84c  Lk...X`..
	defb 000h,00dh,0cbh,004h,04dh,030h,008h,060h,0c0h	; a855  ....M0.`.
	defb 04dh,080h,0c0h,008h,000h,058h,070h,090h,0cah	; a85e  M....Xp..
	defb 04dh,08dh,0c0h,004h,04eh,030h,008h,060h,0c0h	; a867  M...N0.`.
	defb 04eh,080h,0c0h,008h,04dh,030h,070h,060h,0c0h	; a870  N...M0p`.
	defb 04eh,08dh,0c0h,004h,050h,030h,008h,060h,0c0h	; a879  N...P0.`.
	defb 050h,080h,0c0h,008h,04eh,030h,070h,060h,0c0h	; a882  P...N0p`.
	defb 000h,00bh,0cch,008h,04fh,030h,060h,060h,0c0h	; a88b  ....O0``.
	defb 04fh,06bh,0c0h,002h,000h,058h,060h,090h,0cbh	; a894  Ok...X`..
	defb 04fh,080h,0c0h,008h,052h,030h,070h,060h,0c0h	; a89d  O...R0p`.
	defb 052h,08dh,0c0h,004h,04fh,030h,008h,060h,0c0h	; a8a6  R...O0.`.
	defb 000h,0cbh,0cch,008h,051h,030h,060h,060h,0c0h	; a8af  ....Q0``.
	defb 051h,06bh,0c0h,002h,000h,058h,060h,050h,0cch	; a8b8  Qk...X`P.
	defb 000h,0cdh,0ceh,004h,056h,030h,008h,060h,0c0h	; a8c1  ....V0.`.
	defb 056h,080h,0c0h,008h,000h,058h,070h,050h,0ceh	; a8ca  V....XpP.
	defb 056h,08dh,0c0h,004h,057h,030h,008h,060h,0c0h	; a8d3  V...W0.`.
	defb 057h,080h,0c0h,008h,056h,030h,070h,060h,0c0h	; a8dc  W...V0p`.
	defb 056h,00bh,0c1h,008h,058h,030h,060h,060h,0c0h	; a8e5  V...X0``.
	defb 058h,06bh,0c0h,002h,056h,070h,060h,060h,0c0h	; a8ee  Xk..Vp``.

; ----------------------------------------------------------------------
; DATOS gente: Las 73 personas: fase, sala, columna, fila, retrato (0 a 53) y
;   conversacion
;   0xa8f7..0xaaad  (438 bytes)
DATA_gente:
	defb 001h,000h,024h,00bh,000h,000h	; a8f7
	defb 001h,000h,040h,009h,001h,001h	; a8fd
	defb 001h,000h,094h,007h,002h,002h	; a903
	defb 001h,000h,0cch,007h,003h,003h	; a909
	defb 001h,000h,0deh,007h,01ch,01fh	; a90f
	defb 001h,001h,00ah,00bh,004h,004h	; a915
	defb 001h,004h,00ah,00bh,005h,005h	; a91b
	defb 001h,005h,008h,00bh,006h,006h	; a921
	defb 001h,005h,00ch,00bh,007h,007h	; a927
	defb 001h,006h,008h,00bh,008h,008h	; a92d
	defb 001h,006h,00ch,00bh,009h,009h	; a933
	defb 001h,007h,004h,00bh,00ah,00ah	; a939
	defb 001h,007h,008h,00bh,00bh,00bh	; a93f
	defb 001h,009h,008h,00bh,00ch,00ch	; a945
	defb 001h,009h,00ch,00bh,00dh,00dh	; a94b
	defb 001h,00ah,004h,00bh,00eh,00eh	; a951
	defb 001h,00ah,008h,00bh,00fh,00fh	; a957
	defb 001h,00bh,006h,00bh,010h,010h	; a95d
	defb 001h,00bh,008h,00bh,010h,011h	; a963
	defb 001h,00bh,00ah,00bh,010h,012h	; a969
	defb 001h,00bh,00ch,00bh,010h,013h	; a96f
	defb 001h,00eh,008h,00bh,011h,014h	; a975
	defb 001h,00eh,00ch,00bh,012h,015h	; a97b
	defb 001h,00fh,00ah,00bh,013h,016h	; a981
	defb 001h,010h,006h,00bh,014h,017h	; a987
	defb 001h,012h,00ah,00bh,015h,018h	; a98d
	defb 001h,013h,00dh,00bh,016h,019h	; a993
	defb 001h,014h,00ah,00bh,017h,01ah	; a999
	defb 001h,015h,00ch,00bh,018h,01bh	; a99f
	defb 001h,015h,008h,00bh,019h,01ch	; a9a5
	defb 001h,017h,00dh,00bh,01ah,01dh	; a9ab
	defb 001h,018h,00ah,00bh,01bh,01eh	; a9b1
	defb 001h,000h,0eeh,00bh,036h,043h	; a9b7
	defb 003h,000h,018h,009h,01dh,020h	; a9bd
	defb 003h,000h,038h,009h,01eh,021h	; a9c3
	defb 003h,000h,03ch,009h,01fh,022h	; a9c9
	defb 003h,000h,0e6h,00bh,020h,023h	; a9cf
	defb 003h,059h,00ah,00bh,021h,024h	; a9d5
	defb 003h,01ah,00ah,00bh,022h,025h	; a9db
	defb 003h,01bh,004h,00bh,023h,026h	; a9e1
	defb 003h,01bh,00dh,00bh,024h,027h	; a9e7
	defb 003h,020h,00ah,00bh,025h,028h	; a9ed
	defb 003h,024h,00ah,00bh,026h,029h	; a9f3
	defb 003h,026h,00ah,00bh,027h,02ah	; a9f9
	defb 003h,027h,00ah,00bh,028h,02bh	; a9ff
	defb 003h,05bh,00ah,00bh,029h,02ch	; aa05
	defb 003h,000h,0f8h,00bh,036h,044h	; aa0b
	defb 004h,02fh,008h,00bh,02ch,042h	; aa11
	defb 004h,02fh,00ch,00bh,02ah,02dh	; aa17
	defb 004h,030h,008h,00bh,02bh,02eh	; aa1d
	defb 004h,030h,00ch,00bh,020h,02fh	; aa23
	defb 004h,034h,008h,00bh,02ch,033h	; aa29
	defb 004h,034h,00ch,00bh,02bh,031h	; aa2f
	defb 004h,036h,00ah,00bh,02dh,032h	; aa35
	defb 004h,037h,008h,00bh,02ch,030h	; aa3b
	defb 004h,037h,00ch,00bh,02dh,034h	; aa41
	defb 004h,000h,0f6h,00bh,036h,045h	; aa47
	defb 005h,000h,004h,00bh,02eh,035h	; aa4d
	defb 005h,000h,008h,00bh,02fh,036h	; aa53
	defb 005h,000h,020h,00bh,030h,037h	; aa59
	defb 005h,000h,0b6h,00bh,02eh,038h	; aa5f
	defb 005h,000h,0deh,00bh,031h,039h	; aa65
	defb 005h,000h,0f1h,00bh,032h,03ah	; aa6b
	defb 005h,03eh,00ah,00bh,033h,03bh	; aa71
	defb 005h,040h,00ah,00bh,030h,03ch	; aa77
	defb 005h,044h,00ah,00bh,02eh,03dh	; aa7d
	defb 005h,045h,00ah,00bh,02fh,03eh	; aa83
	defb 005h,047h,00ah,00bh,02eh,03fh	; aa89
	defb 005h,057h,00ah,00bh,030h,040h	; aa8f
	defb 005h,048h,00ah,00bh,034h,041h	; aa95
	defb 005h,048h,008h,00bh,035h,041h	; aa9b
	defb 005h,048h,00ch,00bh,035h,041h	; aaa1
	defb 005h,000h,0f8h,00bh,036h,046h	; aaa7

; ----------------------------------------------------------------------
; DATOS sonidos: Las 33 musicas y efectos: cuatro pistas de cada uno, en el
;   banco 0x0B (0, ninguna)
;   0xaaad..0xabb5  (264 bytes)
DATA_sonidos:
	defw 0b1c0h,0b1d9h,0b1f0h,00000h	; aaad
	defw 0b20ah,0b21bh,0b22ah,00000h	; aab5
	defw 00000h,00000h,0b23bh,0b248h	; aabd
	defw 00000h,00000h,0b253h,00000h	; aac5
	defw 00000h,00000h,0b261h,00000h	; aacd
	defw 00000h,00000h,0b272h,00000h	; aad5
	defw 00000h,00000h,0b27eh,00000h	; aadd
	defw 00000h,00000h,0b28fh,00000h	; aae5
	defw 00000h,00000h,0b2a4h,00000h	; aaed
	defw 00000h,00000h,0b2afh,00000h	; aaf5
	defw 00000h,00000h,0b2bah,0b2c6h	; aafd
	defw 00000h,00000h,0b2cdh,0b2d6h	; ab05  -> 0x0000 0x0000 DATA_colores_de_barra 0xb2d6
	defw 0b2dch,0b2f0h,0b2fdh,00000h	; ab0d
	defw 0b30ah,0b31dh,0b330h,00000h	; ab15
	defw 00000h,00000h,0b343h,0b352h	; ab1d
	defw 00000h,00000h,0b359h,0b367h	; ab25
	defw 00000h,00000h,0b370h,0b37fh	; ab2d
	defw 00000h,00000h,0b386h,0b396h	; ab35
	defw 00000h,00000h,0b39eh,0b3b6h	; ab3d
	defw 00000h,00000h,0b3c4h,0b3dch	; ab45
	defw 00000h,00000h,0b3e2h,0b3f2h	; ab4d
	defw 00000h,00000h,0b3f8h,0b410h	; ab55
	defw 0b417h,0b48bh,0b517h,00000h	; ab5d
	defw 0b594h,0b65eh,0b72ch,00000h	; ab65
	defw 0b7f8h,0b827h,00000h,00000h	; ab6d
	defw 0b857h,0b8e3h,00000h,00000h	; ab75
	defw 0b967h,0b9adh,00000h,00000h	; ab7d
	defw 0ba03h,0baaah,00000h,00000h	; ab85
	defw 0bb53h,0bbbch,00000h,00000h	; ab8d
	defw 0bc0dh,0bc89h,00000h,00000h	; ab95
	defw 0bcc5h,0bd55h,00000h,00000h	; ab9d
	defw 0bdf7h,0be79h,00000h,00000h	; aba5
	defw 0bef5h,0bf67h,0bf80h,00000h	; abad

; ----------------------------------------------------------------------
; DATOS registros_de_sprites: R#5, R#6 y R#11 de cada pagina: valor y registro
;   0xabb5..0xabc1  (12 bytes)
DATA_registros_de_sprites:
	defb 03dh,086h,0cfh,085h,003h,08bh	; abb5
	defb 03fh,086h,0efh,085h,003h,08bh	; abbb

; ----------------------------------------------------------------------
; DATOS lados: De los nueve rumbos de la BIOS, a un bit por lado
;   0xabc1..0xabca  (9 bytes)
DATA_lados:
	defb 000h,008h,009h,001h,005h,004h,006h,002h,00ah	; abc1  .........

; ----------------------------------------------------------------------
; DATOS capas: De cada capa del mapa: bloques y mapa, en el banco 0x0C
;   0xabca..0xabea  (32 bytes)
DATA_capas:
	defw 0a000h,0a6dch	; abca  -> deshace_b1 0xa6dc
	defw 0a07ch,0a71ch	; abce
	defw 0a22ch,0ab1ch	; abd2
	defw 0a2c8h,0ae5ch	; abd6
	defw 0a41ch,0b25ch	; abda
	defw 0a524h,0b65ch	; abde
	defw 0a56ch,0ba5ch	; abe2
	defw 0a56ch,0be5ch	; abe6

; ----------------------------------------------------------------------
; DATOS casillas_de_capa: De cada capa: banco de sus 112 casillas propias y
;   desde cual
;   0xabea..0xac02  (24 bytes)
DATA_casillas_de_capa:
	defb 005h,0e0h,000h	; abea
	defb 005h,070h,000h	; abed
	defb 005h,000h,000h	; abf0
	defb 005h,0e0h,000h	; abf3
	defb 005h,0e0h,000h	; abf6
	defb 005h,050h,001h	; abf9
	defb 006h,000h,000h	; abfc
	defb 006h,000h,000h	; abff

; ----------------------------------------------------------------------
; DATOS letreros_del_marcador: LIFE, FRUITE, ITEM y TIME: columna, fila,
;   letras y 0
;   0xac02..0xac20  (30 bytes)
DATA_letreros_del_marcador:
	defb 019h,002h,01bh,018h,015h,014h,000h	; ac02
	defb 018h,006h,015h,021h,024h,018h,023h,014h,000h	; ac09  ...!$.#..
	defb 019h,00ah,018h,023h,014h,01ch,000h	; ac12
	defb 019h,010h,023h,018h,01ch,014h,000h	; ac19

; ----------------------------------------------------------------------
; DATOS enemigos: Lista de fotogramas de cada enemigo, en el banco 0x0D
;   0xac20..0xac32  (18 bytes)
DATA_enemigos:
	defw 0adb9h,0adc1h,0adc9h,0add1h,0add9h,0ade1h,0ade9h,0adf1h,0adf9h	; ac20

; ----------------------------------------------------------------------
; DATOS paletas: Las 20 paletas: dieciseis colores de dos bytes (rojo y azul;
;   verde)
;   0xac32..0xaeb2  (640 bytes)
DATA_paletas:
	defb 000h,000h,000h,000h,051h,003h,077h,007h,027h,003h,011h,004h,040h,001h,070h,000h,033h,007h,000h,002h,070h,007h,017h,001h,060h,002h,020h,001h,073h,003h,027h,005h	; ac32  ....Q.w.'...@.p.3...p...`. .s.'.
	defb 000h,000h,000h,000h,051h,003h,077h,007h,027h,003h,011h,004h,040h,001h,070h,000h,033h,007h,000h,002h,070h,007h,017h,001h,044h,004h,022h,002h,073h,003h,027h,005h	; ac52  ....Q.w.'...@.p.3...p...D.".s.'.
	defb 000h,000h,000h,000h,051h,003h,077h,007h,027h,003h,011h,004h,040h,001h,070h,000h,033h,007h,000h,002h,070h,007h,017h,001h,060h,002h,020h,001h,073h,003h,027h,005h	; ac72  ....Q.w.'...@.p.3...p...`. .s.'.
	defb 000h,000h,000h,000h,051h,003h,077h,007h,027h,003h,011h,004h,040h,001h,070h,000h,033h,007h,000h,002h,070h,007h,017h,001h,060h,002h,020h,001h,073h,003h,027h,005h	; ac92  ....Q.w.'...@.p.3...p...`. .s.'.
	defb 000h,000h,000h,000h,051h,003h,077h,007h,027h,003h,011h,004h,040h,001h,070h,000h,033h,007h,000h,002h,070h,007h,017h,001h,060h,002h,020h,001h,073h,003h,027h,005h	; acb2  ....Q.w.'...@.p.3...p...`. .s.'.
	defb 000h,000h,000h,000h,051h,003h,077h,007h,027h,003h,011h,004h,040h,001h,070h,000h,033h,007h,000h,002h,070h,007h,017h,001h,044h,004h,022h,002h,073h,003h,027h,005h	; acd2  ....Q.w.'...@.p.3...p...D.".s.'.
	defb 000h,000h,000h,000h,051h,003h,077h,007h,027h,003h,011h,004h,040h,001h,070h,000h,033h,007h,000h,002h,070h,007h,017h,001h,003h,000h,020h,001h,073h,003h,027h,005h	; acf2  ....Q.w.'...@.p.3...p..... .s.'.
	defb 000h,000h,000h,000h,051h,003h,077h,007h,027h,003h,011h,004h,040h,001h,070h,000h,033h,007h,000h,002h,070h,007h,017h,001h,003h,000h,020h,001h,073h,003h,027h,005h	; ad12  ....Q.w.'...@.p.3...p..... .s.'.
	defb 002h,000h,000h,000h,040h,002h,007h,003h,011h,004h,074h,005h,047h,007h,074h,000h,033h,007h,000h,002h,071h,001h,017h,001h,077h,007h,020h,001h,073h,003h,027h,005h	; ad32  ....@.....t.G.t.3...q...w. .s.'.
	defb 002h,000h,000h,000h,040h,002h,007h,003h,011h,004h,074h,005h,047h,007h,074h,000h,033h,007h,000h,002h,071h,001h,017h,001h,077h,007h,020h,001h,073h,003h,027h,005h	; ad52  ....@.....t.G.t.3...q...w. .s.'.
	defb 000h,000h,000h,000h,040h,002h,007h,003h,011h,004h,074h,005h,047h,007h,074h,000h,000h,000h,000h,000h,071h,001h,000h,000h,077h,007h,020h,001h,073h,003h,027h,005h	; ad72  ....@.....t.G.t.....q...w. .s.'.
	defb 002h,000h,000h,000h,040h,002h,007h,003h,011h,004h,074h,005h,047h,007h,074h,000h,077h,007h,027h,005h,071h,001h,004h,001h,077h,007h,020h,001h,073h,003h,027h,005h	; ad92  ....@.....t.G.t.w.'.q...w. .s.'.
	defb 002h,000h,000h,000h,040h,002h,007h,003h,011h,004h,074h,005h,047h,007h,074h,000h,011h,001h,027h,005h,071h,001h,004h,001h,077h,007h,020h,001h,073h,003h,027h,005h	; adb2  ....@.....t.G.t...'.q...w. .s.'.
	defb 002h,000h,000h,000h,040h,002h,007h,003h,011h,004h,074h,005h,047h,007h,074h,000h,033h,007h,000h,002h,071h,001h,004h,001h,077h,007h,020h,001h,073h,003h,027h,005h	; add2  ....@.....t.G.t.3...q...w. .s.'.
	defb 017h,001h,000h,000h,020h,001h,007h,003h,011h,004h,074h,005h,037h,007h,074h,001h,033h,007h,000h,002h,071h,001h,000h,000h,077h,007h,000h,001h,000h,000h,000h,000h	; adf2  .... .....t.7.t.3...q...w.......
	defb 017h,001h,000h,000h,020h,001h,007h,003h,011h,004h,074h,005h,037h,007h,074h,001h,033h,007h,000h,002h,071h,001h,000h,000h,077h,007h,000h,001h,000h,000h,000h,000h	; ae12  .... .....t.7.t.3...q...w.......
	defb 000h,000h,000h,000h,074h,005h,067h,007h,003h,001h,070h,000h,040h,001h,072h,003h,004h,002h,002h,000h,074h,001h,017h,003h,006h,002h,017h,004h,020h,001h,027h,005h	; ae32  ....t.g...p.@.r.....t....... .'.
	defb 024h,002h,000h,000h,032h,001h,077h,007h,053h,003h,052h,003h,062h,002h,072h,002h,071h,001h,005h,000h,074h,005h,017h,001h,007h,005h,020h,001h,055h,005h,042h,002h	; ae52  $...2.w.S.R.b.r.q...t..... .U.B.
	defb 000h,000h,071h,001h,074h,005h,077h,007h,070h,007h,070h,000h,031h,001h,072h,003h,017h,001h,015h,001h,067h,007h,027h,006h,007h,003h,074h,001h,000h,000h,021h,007h	; ae72  ..q.t.w.p.p.1.r.....g.'...t...!.
	defb 000h,000h,000h,000h,040h,003h,067h,007h,003h,001h,011h,004h,040h,001h,070h,000h,033h,007h,002h,000h,070h,007h,017h,003h,006h,002h,000h,000h,031h,002h,027h,005h	; ae92  ....@.g.....@.p.3...p.......1.'.

; ----------------------------------------------------------------------
; DATOS letreros_de_la_fase_0: Los dos letreros, de dos renglones de diez
;   letras
;   0xaeb2..0xaede  (44 bytes)
DATA_letreros_de_la_fase_0:
	defb 040h,036h,004h,06ah,06ah,06ah,06ah,06ah,06ah,06ah,0ffh	; aeb2  @6.jjjjjjj.
	defb 049h,046h,042h,04ch,06ah,06ah,06ah,06ah,06ah,06ah,0ffh	; aebd  IFBLjjjjjj.
	defb 04eh,04fh,03fh,066h,07fh,03dh,04ch,066h,052h,05fh,0ffh	; aec8  NO?f.=LfR_.
	defb 05dh,05bh,04ch,06ah,06ah,06ah,06ah,06ah,06ah,06ah,0ffh	; aed3  ][Ljjjjjjj.

; ----------------------------------------------------------------------
; DATOS copia_del_bicho: La copia de 48 x 32 que cruza la fase 0
;   0xaede..0xaeed  (15 bytes)
DATA_copia_del_bicho:
	defb 000h,000h,040h,003h,070h,000h,058h,000h,030h,000h,020h,000h,000h,000h,098h	; aede  ..@.p.X.0. ....

; ----------------------------------------------------------------------
; DATOS principio_de_fase: De cada fase: capa, sala, X e Y
;   0xaeed..0xaf05  (24 bytes)
DATA_principio_de_fase:
	defb 000h,000h,058h,060h	; aeed
	defb 001h,000h,058h,060h	; aef1
	defb 002h,000h,020h,060h	; aef5
	defb 003h,000h,058h,058h	; aef9
	defb 004h,000h,058h,060h	; aefd
	defb 005h,000h,058h,060h	; af01

; ----------------------------------------------------------------------
; DATOS ella_en_la_tabla: Las 4 x 4 casillas de la capa 2 con ella
;   0xaf05..0xaf15  (16 bytes)
DATA_ella_en_la_tabla:
	defb 000h,084h,085h,000h	; af05
	defb 086h,087h,088h,000h	; af09
	defb 089h,08ah,08bh,08ch	; af0d
	defb 000h,08dh,08eh,08fh	; af11

; ----------------------------------------------------------------------
; DATOS musica_de_fase: Musica de cada fase
;   0xaf15..0xaf1b  (6 bytes)
DATA_musica_de_fase:
	defb 01bh,01ch,01dh,01eh,01eh,01fh	; af15

; ----------------------------------------------------------------------
; DATOS robot_del_fondo: De cada fase: banco, fila de la VRAM y el dibujo, en
;   el banco 0x0D
;   0xaf1b..0xaf33  (24 bytes)
DATA_robot_del_fondo:
	defb 007h,069h,026h,0ach	; af1b
	defb 007h,072h,037h,0ach	; af1f
	defb 007h,070h,037h,0ach	; af23
	defb 007h,070h,059h,0ach	; af27
	defb 007h,070h,059h,0ach	; af2b
	defb 008h,068h,067h,0ach	; af2f

; ----------------------------------------------------------------------
; DATOS copias_de_ventana: Las seis copias de la ventana: quieta, a la derecha
;   y a la izquierda, para cada pagina
;   0xaf33..0xaf93  (96 bytes)
DATA_copias_de_ventana:
	defb 020h,000h,008h,000h,020h,000h,008h,001h,080h,000h,080h,000h,000h,000h,0d0h,000h	; af33   ... ...........
	defb 020h,000h,008h,001h,020h,000h,008h,000h,080h,000h,080h,000h,000h,000h,0d0h,000h	; af43   ... ...........
	defb 028h,000h,008h,000h,020h,000h,008h,001h,078h,000h,080h,000h,000h,000h,0d0h,000h	; af53  (... ...x.......
	defb 028h,000h,008h,001h,020h,000h,008h,000h,078h,000h,080h,000h,000h,000h,0d0h,000h	; af63  (... ...x.......
	defb 020h,000h,008h,000h,028h,000h,008h,001h,078h,000h,080h,000h,000h,000h,0d0h,000h	; af73   ...(...x.......
	defb 020h,000h,008h,001h,028h,000h,008h,000h,078h,000h,080h,000h,000h,000h,0d0h,000h	; af83   ...(...x.......

; ----------------------------------------------------------------------
; DATOS pasos_de_ventana: De las mismas: cuanto corre el mapa, que columna
;   entra y donde se pinta
;   0xaf93..0xafb7  (36 bytes)
DATA_pasos_de_ventana:
	defw 00000h,00000h,00421h	; af93
	defw 00000h,00000h,00401h	; af99
	defw 00010h,000f0h,01321h	; af9f
	defw 00010h,000f0h,01301h	; afa5
	defw 0fff0h,00000h,00421h	; afab
	defw 0fff0h,00000h,00401h	; afb1

; ----------------------------------------------------------------------
; DATOS topes_de_capa: Hasta donde corre el mapa de cada capa
;   0xafb7..0xafc7  (16 bytes)
DATA_topes_de_capa:
	defw 0c060h,0cf60h,0cc60h,0cf60h,0cf60h,0cf60h,0c060h,0c060h	; afb7

; ----------------------------------------------------------------------
; DATOS finales_de_capa: Primera casilla de fuera de cada capa
;   0xafc7..0xafd7  (16 bytes)
DATA_finales_de_capa:
	defw 0c060h,0cf50h,0d000h,0cfe0h,0cfc0h,0cfe0h,0e060h,0e060h	; afc7

; ----------------------------------------------------------------------
; DATOS solidas_de_capa: Lista de casillas solidas de cada capa
;   0xafd7..0xafe7  (16 bytes)
DATA_solidas_de_capa:
	defw 0afe7h,0aff4h,0affdh,0b006h,0b013h,0b020h,0b02ch,0b041h	; afd7

; ----------------------------------------------------------------------
; DATOS solidas_0: Casillas que no se atraviesan: cuantas y cuales
;   0xafe7..0xaff4  (13 bytes)
DATA_solidas_0:
	defb 00ch,03ch,043h,048h,04bh,069h,06eh,06fh,0b0h,0b1h,0beh,0c7h,0c8h	; afe7  .<CHKino.....

; ----------------------------------------------------------------------
; DATOS solidas_1: Casillas que no se atraviesan: cuantas y cuales
;   0xaff4..0xaffd  (9 bytes)
DATA_solidas_1:
	defb 008h,03ch,043h,048h,04bh,069h,06eh,06fh,0d0h	; aff4  .<CHKino.

; ----------------------------------------------------------------------
; DATOS solidas_2: Casillas que no se atraviesan: cuantas y cuales
;   0xaffd..0xb006  (9 bytes)
DATA_solidas_2:
	defb 008h,03ch,043h,048h,04bh,069h,06eh,06fh,083h	; affd  .<CHKino.

; ----------------------------------------------------------------------
; DATOS solidas_3: Casillas que no se atraviesan: cuantas y cuales
;   0xb006..0xb013  (13 bytes)
DATA_solidas_3:
	defb 00ch,03ch,043h,048h,04bh,069h,06eh,06fh,0b0h,0b1h,0beh,0c7h,0c8h	; b006  .<CHKino.....

; ----------------------------------------------------------------------
; DATOS solidas_4: Casillas que no se atraviesan: cuantas y cuales
;   0xb013..0xb020  (13 bytes)
DATA_solidas_4:
	defb 00ch,03ch,043h,048h,04bh,069h,06eh,06fh,0b0h,0b1h,0beh,0c7h,0c8h	; b013  .<CHKino.....

; ----------------------------------------------------------------------
; DATOS solidas_5: Casillas que no se atraviesan: cuantas y cuales
;   0xb020..0xb02c  (12 bytes)
DATA_solidas_5:
	defb 00bh,03ch,043h,048h,04bh,069h,06eh,06fh,014h,015h,084h,085h	; b020  .<CHKino....

; ----------------------------------------------------------------------
; DATOS solidas_6: Casillas que no se atraviesan: cuantas y cuales
;   0xb02c..0xb041  (21 bytes)
DATA_solidas_6:
	defb 014h,03ch,043h,048h,04bh,069h,06eh,06fh,09fh,0a0h,0a1h,0b7h,0b8h,0bbh,0bdh,0c7h,0c8h,0cfh,0d0h,0d3h,0d4h	; b02c  .<CHKino.............

; ----------------------------------------------------------------------
; DATOS solidas_7: Casillas que no se atraviesan: cuantas y cuales
;   0xb041..0xb056  (21 bytes)
DATA_solidas_7:
	defb 014h,03ch,043h,048h,04bh,069h,06eh,06fh,09fh,0a0h,0a1h,0b7h,0b8h,0bbh,0bdh,0c7h,0c8h,0cfh,0d0h,0d3h,0d4h	; b041  .<CHKino.............

; ----------------------------------------------------------------------
; DATOS botes_del_enemigo_0: Paso en Y de cada uno de sus 16 pasos, por dos;
;   el bit 0, las patas
;   0xb056..0xb066  (16 bytes)
DATA_botes_del_enemigo_0:
	defb 0fbh,0fbh,0fdh,0fdh,0ffh,0ffh,001h,001h,003h,003h,005h,005h,006h,006h,000h,000h	; b056  ................

; ----------------------------------------------------------------------
; DATOS armas: Fotogramas del matamoscas, el barutan y el spray
;   0xb066..0xb06c  (6 bytes)
DATA_armas:
	defw 0ae01h,0ae09h,0ae11h	; b066

; ----------------------------------------------------------------------
; DATOS sonido_de_armas: Efecto de cada arma
;   0xb06c..0xb06f  (3 bytes)
DATA_sonido_de_armas:
	defb 00bh,004h,00ch	; b06c

; ----------------------------------------------------------------------
; DATOS vuelo_en_y: Enemigo 1: paso en Y de cada tramo
;   0xb06f..0xb075  (6 bytes)
DATA_vuelo_en_y:
	defb 000h,002h,002h,0feh,0feh,000h	; b06f

; ----------------------------------------------------------------------
; DATOS vuelo_en_x: Enemigo 1: paso en X de cada tramo
;   0xb075..0xb087  (18 bytes)
DATA_vuelo_en_x:
	defb 0feh,002h,0feh,0feh,002h,0feh,0feh,002h,0feh,002h,0feh,002h,002h,0feh,002h,002h,0feh,002h	; b075  ..................

; ----------------------------------------------------------------------
; DATOS salto: El salto del recorrido: 16, 16, 16, 16, 8 y 8 puntos, y 0
;   0xb087..0xb08e  (7 bytes)
DATA_salto:
	defb 010h,010h,010h,010h,008h,008h,000h	; b087

; ----------------------------------------------------------------------
; DATOS pasos: Los cuatro dibujos al andar
;   0xb08e..0xb092  (4 bytes)
DATA_pasos:
	defb 000h,002h,000h,004h	; b08e

; ----------------------------------------------------------------------
; DATOS copias_del_texto: Sube el texto 16 lineas, en cada pagina
;   0xb092..0xb0b0  (30 bytes)
DATA_copias_del_texto:
	defb 018h,000h,0a8h,000h,018h,000h,098h,000h,088h,000h,010h,000h,000h,000h,0d0h	; b092  ...............
	defb 018h,000h,0a8h,001h,018h,000h,098h,001h,088h,000h,010h,000h,000h,000h,0d0h	; b0a1  ...............

; ----------------------------------------------------------------------
; DATOS broche_encendido: Las 4 x 2 casillas del centro del broche del
;   marcador, encendido: salen con los cinco corazones
;   0xb0b0..0xb0b8  (8 bytes)
DATA_broche_encendido:
	defb 0b9h,0bah,0bah,0bbh	; b0b0
	defb 0bch,0bdh,0bdh,0beh	; b0b4

; ----------------------------------------------------------------------
; DATOS llegadas: Columna del mapa en que acaba cada fase (0, 1, 2...)
;   0xb0b8..0xb0c8  (16 bytes)
DATA_llegadas:
	defw 0c060h,0cf30h,0cce0h,0cfc0h,0cfa0h,0cfc0h,0e060h,0e060h	; b0b8

; ----------------------------------------------------------------------
; DATOS columnas_de_dibujos: Columna de la VRAM de cada dibujo de la
;   transformacion
;   0xb0c8..0xb0d1  (9 bytes)
DATA_columnas_de_dibujos:
	defb 000h,004h,008h,00ch,010h,014h,018h,01ch,000h	; b0c8  .........

; ----------------------------------------------------------------------
; DATOS transformacion: Sus 61 copias: origen X e Y, destino X e Y, dos bytes
;   cada uno
;   0xb0d1..0xb2b9  (488 bytes)
DATA_transformacion:
	defw 00010h,00240h,00008h,0009bh	; b0d1
	defw 00030h,00240h,0000ah,0009bh	; b0d9
	defw 00010h,00240h,0000ch,0009bh	; b0e1
	defw 00050h,00240h,0000eh,0009bh	; b0e9
	defw 00010h,00240h,00010h,0009bh	; b0f1
	defw 00030h,00240h,00012h,0009bh	; b0f9
	defw 00010h,00240h,00014h,0009bh	; b101
	defw 00050h,00240h,00016h,0009bh	; b109
	defw 00020h,00258h,00018h,0009bh	; b111
	defw 00020h,00258h,0001ch,00090h	; b119
	defw 00020h,00258h,00020h,00085h	; b121
	defw 00020h,00258h,00024h,0007ah	; b129
	defw 00020h,00258h,00028h,0006fh	; b131
	defw 00020h,00258h,0002ch,00066h	; b139
	defw 00020h,00258h,00030h,0005dh	; b141
	defw 00020h,00258h,00034h,00054h	; b149
	defw 00020h,00258h,00038h,0004ch	; b151
	defw 00020h,00258h,0003ch,00044h	; b159
	defw 00020h,00258h,00040h,0003dh	; b161
	defw 00020h,00258h,00044h,00036h	; b169
	defw 00020h,00258h,00048h,00030h	; b171
	defw 00020h,00258h,0004ch,0002ah	; b179
	defw 00020h,00258h,00050h,00024h	; b181
	defw 00020h,00258h,00054h,00020h	; b189
	defw 00020h,00258h,00058h,0001ch	; b191
	defw 00020h,00258h,0005ch,00018h	; b199
	defw 00040h,00258h,00060h,00015h	; b1a1
	defw 00040h,00258h,00064h,00012h	; b1a9
	defw 00040h,00258h,00068h,00010h	; b1b1
	defw 00080h,00258h,00068h,0000ah	; b1b9
	defw 00080h,00258h,0006ch,00011h	; b1c1
	defw 00060h,00258h,00070h,00008h	; b1c9
	defw 00060h,00258h,00074h,00010h	; b1d1
	defw 00080h,00258h,00078h,0000ah	; b1d9
	defw 00080h,00258h,0007ch,00011h	; b1e1
	defw 00060h,00258h,00080h,0000ah	; b1e9
	defw 00060h,00258h,00084h,00014h	; b1f1
	defw 000a0h,00258h,00084h,0000eh	; b1f9
	defw 000a0h,00258h,00088h,00011h	; b201
	defw 000a0h,00258h,0008ch,00014h	; b209
	defw 000c0h,00258h,00090h,00018h	; b211
	defw 000c0h,00258h,00094h,0001ch	; b219
	defw 000c0h,00258h,00098h,00020h	; b221
	defw 000c0h,00258h,0009ch,00026h	; b229
	defw 000c0h,00258h,000a0h,00024h	; b231
	defw 000c0h,00258h,000a4h,0002ah	; b239
	defw 000c0h,00258h,000a8h,00031h	; b241
	defw 000e0h,00258h,000ach,00038h	; b249
	defw 000e0h,00258h,000b0h,00040h	; b251
	defw 000e0h,00258h,000b4h,00048h	; b259
	defw 000e0h,00258h,000b8h,00051h	; b261
	defw 000e0h,00258h,000bch,0005ah	; b269
	defw 000e0h,00258h,000c0h,00063h	; b271
	defw 000e0h,00258h,000c4h,0006eh	; b279
	defw 000e0h,00258h,000c8h,00079h	; b281
	defw 00000h,00278h,000cch,00084h	; b289
	defw 00000h,00000h,000bch,0005ah	; b291
	defw 00000h,00000h,000c0h,00063h	; b299
	defw 00000h,00000h,000c4h,0006eh	; b2a1
	defw 00000h,00000h,000c8h,00079h	; b2a9
	defw 00000h,00000h,000cch,00084h	; b2b1

; ----------------------------------------------------------------------
; DATOS dibujos_de_fase: Los cuatro dibujos comprimidos del banco 0x0F
;   0xb2b9..0xb2c1  (8 bytes)
DATA_dibujos_de_fase:
	defw 0a000h,0a420h,0a848h,0ad88h	; b2b9  -> deshace_b1 0xa420 0xa848 0xad88

; ----------------------------------------------------------------------
; DATOS prepara_robot: Rutina que situa el robot de cada fase
;   0xb2c1..0xb2cd  (12 bytes)
DATA_prepara_robot:
	defw 07408h,07414h,07414h,07420h,0742ch,07438h	; b2c1

; ----------------------------------------------------------------------
; DATOS colores_de_barra: Colores por linea de las dos barras
;   0xb2cd..0xb2dd  (16 bytes)
DATA_colores_de_barra:
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,000h,00ch,00ch,00ch,00ch,00ch,00ch,00ch,000h	; b2cd  ................

; ----------------------------------------------------------------------
; DATOS energia_de_robot_vieja: 60, 70, 80, 90, 100 y 110: energia de cada
;   robot, que b03:A1E3 cambia enseguida por la de 0xBF8E
;   0xb2dd..0xb2e3  (6 bytes)
DATA_energia_de_robot_vieja:
	defb 03ch,046h,050h,05ah,064h,06eh	; b2dd

; ----------------------------------------------------------------------
; DATOS musica_de_pelea: Musica de cada pelea
;   0xb2e3..0xb2e9  (6 bytes)
DATA_musica_de_pelea:
	defb 019h,019h,019h,019h,019h,01ah	; b2e3

; ----------------------------------------------------------------------
; DATOS trozos_de_robot: Lista de trozos de cada pelea
;   0xb2e9..0xb2f5  (12 bytes)
DATA_trozos_de_robot:
	defw 0b2f5h,0b33eh,0b33eh,0b38dh,0b3d6h,0b41fh	; b2e9

; ----------------------------------------------------------------------
; DATOS trozos_0: Cuantos y, de cada uno: dibujo (banco 0x0D), fila, columna,
;   fila y columna de su espejo
;   0xb2f5..0xb33e  (73 bytes)
DATA_trozos_0:
	defb 00ch	; b2f5
	defb 013h,0a2h,040h,004h,040h,01bh	; b2f6
	defb 0b6h,0a2h,042h,004h,042h,01bh	; b2fc
	defb 0cah,0a3h,047h,00ah,047h,015h	; b302
	defb 013h,0a2h,048h,004h,048h,01bh	; b308
	defb 001h,0a3h,04ah,004h,04ah,01bh	; b30e
	defb 0d3h,0a3h,04fh,00ah,04fh,015h	; b314
	defb 013h,0a2h,050h,004h,050h,01bh	; b31a
	defb 04ch,0a3h,052h,002h,052h,01dh	; b320
	defb 0cah,0a3h,057h,00ah,057h,015h	; b326
	defb 0dch,0a3h,058h,004h,058h,01bh	; b32c
	defb 0dch,0a3h,060h,004h,060h,01bh	; b332
	defb 0afh,0a3h,062h,006h,062h,019h	; b338

; ----------------------------------------------------------------------
; DATOS trozos_1: Cuantos y, de cada uno: dibujo (banco 0x0D), fila, columna,
;   fila y columna de su espejo
;   0xb33e..0xb38d  (79 bytes)
DATA_trozos_1:
	defb 00dh	; b33e
	defb 05fh,0a4h,040h,001h,040h,01eh	; b33f
	defb 0d2h,0a4h,044h,001h,044h,01eh	; b345
	defb 05fh,0a4h,048h,001h,048h,01eh	; b34b
	defb 0d2h,0a4h,04ch,001h,04ch,01eh	; b351
	defb 0abh,0a5h,048h,001h,048h,01eh	; b357
	defb 05fh,0a4h,050h,001h,050h,01eh	; b35d
	defb 0d2h,0a4h,054h,001h,054h,01eh	; b363
	defb 078h,0a5h,050h,001h,050h,01eh	; b369
	defb 045h,0a5h,058h,006h,058h,019h	; b36f
	defb 0d2h,0a4h,05ch,001h,05ch,01eh	; b375
	defb 05fh,0a4h,060h,001h,060h,01eh	; b37b
	defb 0d2h,0a4h,064h,001h,064h,01eh	; b381
	defb 0deh,0a5h,060h,008h,060h,017h	; b387

; ----------------------------------------------------------------------
; DATOS trozos_2: Cuantos y, de cada uno: dibujo (banco 0x0D), fila, columna,
;   fila y columna de su espejo
;   0xb38d..0xb3d6  (73 bytes)
DATA_trozos_2:
	defb 00ch	; b38d
	defb 0edh,0a5h,041h,002h,041h,01dh	; b38e
	defb 06dh,0a6h,049h,003h,049h,01ch	; b394
	defb 0edh,0a5h,04eh,002h,04eh,01dh	; b39a
	defb 090h,0a6h,056h,003h,056h,01ch	; b3a0
	defb 0edh,0a5h,05bh,002h,05bh,01dh	; b3a6
	defb 040h,0a6h,05bh,001h,05bh,01eh	; b3ac
	defb 06dh,0a6h,063h,003h,063h,01ch	; b3b2
	defb 0edh,0a5h,068h,002h,068h,01dh	; b3b8
	defb 0b3h,0a6h,070h,003h,070h,01ch	; b3be
	defb 0edh,0a5h,068h,00ah,068h,015h	; b3c4
	defb 040h,0a6h,068h,009h,068h,016h	; b3ca
	defb 0b3h,0a6h,070h,00bh,070h,014h	; b3d0

; ----------------------------------------------------------------------
; DATOS trozos_3: Cuantos y, de cada uno: dibujo (banco 0x0D), fila, columna,
;   fila y columna de su espejo
;   0xb3d6..0xb41f  (73 bytes)
DATA_trozos_3:
	defb 00ch	; b3d6
	defb 0d6h,0a6h,041h,002h,041h,01dh	; b3d7
	defb 06dh,0a6h,049h,003h,049h,01ch	; b3dd
	defb 0d6h,0a6h,04eh,002h,04eh,01dh	; b3e3
	defb 090h,0a6h,056h,003h,056h,01ch	; b3e9
	defb 0d6h,0a6h,05bh,002h,05bh,01dh	; b3ef
	defb 040h,0a6h,05bh,001h,05bh,01eh	; b3f5
	defb 06dh,0a6h,063h,003h,063h,01ch	; b3fb
	defb 0d6h,0a6h,068h,002h,068h,01dh	; b401
	defb 0b3h,0a6h,070h,003h,070h,01ch	; b407
	defb 0d6h,0a6h,068h,00ah,068h,015h	; b40d
	defb 040h,0a6h,068h,009h,068h,016h	; b413
	defb 0b3h,0a6h,070h,00bh,070h,014h	; b419

; ----------------------------------------------------------------------
; DATOS trozos_4: Cuantos y, de cada uno: dibujo (banco 0x0D), fila, columna,
;   fila y columna de su espejo
;   0xb41f..0xb43e  (31 bytes)
DATA_trozos_4:
	defb 005h	; b41f
	defb 029h,0a7h,040h,002h,000h,000h	; b420
	defb 029h,0a7h,040h,00bh,000h,000h	; b426
	defb 0deh,0a8h,055h,00ah,000h,000h	; b42c
	defb 029h,0a7h,040h,014h,000h,000h	; b432
	defb 031h,0a9h,056h,017h,000h,000h	; b438

; ----------------------------------------------------------------------
; DATOS suelos: El suelo de cada pelea
;   0xb43e..0xb44a  (12 bytes)
DATA_suelos:
	defw 0b44ah,0b4c2h,0b53ah,0b53ah,0b5b2h,0b62ah	; b43e

; ----------------------------------------------------------------------
; DATOS suelo_0: Ocho lineas de quince bytes: se empieza en uno de los siete
;   primeros
;   0xb44a..0xb4c2  (120 bytes)
DATA_suelo_0:
	defb 011h,081h,011h,081h,084h,014h,011h,081h,011h,081h,011h,081h,084h,014h,011h	; b44a  ...............
	defb 011h,081h,048h,088h,011h,088h,048h,018h,011h,081h,048h,088h,011h,088h,048h	; b459  ..H...H...H...H
	defb 088h,088h,018h,084h,088h,088h,041h,041h,088h,088h,018h,084h,088h,088h,041h	; b468  ......AA......A
	defb 084h,088h,048h,044h,088h,014h,088h,081h,084h,088h,048h,044h,088h,014h,088h	; b477  ..HD......HD...
	defb 018h,014h,084h,099h,084h,044h,084h,041h,018h,014h,084h,099h,084h,044h,084h	; b486  .....D.A.....D.
	defb 084h,089h,099h,094h,049h,089h,049h,094h,084h,089h,099h,094h,049h,089h,049h	; b495  ....I.I.....I.I
	defb 049h,094h,099h,099h,098h,099h,044h,099h,049h,094h,099h,099h,098h,099h,044h	; b4a4  I.....D.I.....D
	defb 099h,099h,099h,099h,099h,099h,099h,099h,099h,099h,099h,099h,099h,099h,099h	; b4b3  ...............

; ----------------------------------------------------------------------
; DATOS suelo_1: Ocho lineas de quince bytes: se empieza en uno de los siete
;   primeros
;   0xb4c2..0xb53a  (120 bytes)
DATA_suelo_1:
	defb 013h,0f3h,013h,0ffh,0ffh,011h,013h,0f1h,013h,0f3h,013h,0ffh,0ffh,011h,013h	; b4c2  ...............
	defb 0f1h,031h,031h,033h,0ffh,0ffh,011h,013h,0f1h,031h,031h,033h,0ffh,0ffh,011h	; b4d1  .113.....113...
	defb 0ffh,011h,03fh,011h,033h,0ffh,0f1h,03fh,0ffh,011h,03fh,011h,033h,0ffh,0f1h	; b4e0  ..?.3..?..?.3..
	defb 0f3h,011h,03fh,0f1h,013h,033h,033h,013h,0f3h,011h,03fh,0f1h,013h,033h,033h	; b4ef  ..?..33...?..33
	defb 033h,011h,013h,03fh,011h,033h,031h,013h,033h,011h,013h,03fh,011h,033h,031h	; b4fe  3..?.31.3..?.31
	defb 011h,03fh,0f1h,033h,011h,011h,011h,031h,011h,03fh,0f1h,033h,011h,011h,011h	; b50d  .?.3...1.?.3...
	defb 033h,013h,033h,011h,03fh,011h,033h,0ffh,033h,013h,033h,011h,03fh,011h,033h	; b51c  3.3.?.3.3.3.?.3
	defb 0ffh,031h,011h,033h,033h,013h,0ffh,0ffh,0ffh,031h,011h,033h,033h,013h,0ffh	; b52b  .1.33....1.33..

; ----------------------------------------------------------------------
; DATOS suelo_2: Ocho lineas de quince bytes: se empieza en uno de los siete
;   primeros
;   0xb53a..0xb5b2  (120 bytes)
DATA_suelo_2:
	defb 088h,088h,088h,081h,011h,011h,088h,088h,088h,088h,088h,081h,011h,011h,088h	; b53a  ...............
	defb 044h,044h,044h,048h,081h,088h,044h,044h,044h,044h,044h,048h,081h,088h,044h	; b549  DDDH..DDDDDH..D
	defb 099h,099h,099h,099h,098h,084h,049h,099h,099h,099h,099h,099h,098h,084h,049h	; b558  ......I.......I
	defb 099h,099h,099h,088h,084h,044h,099h,099h,099h,099h,099h,088h,084h,044h,099h	; b567  .....D.......D.
	defb 099h,098h,088h,084h,044h,044h,099h,099h,099h,098h,088h,084h,044h,044h,099h	; b576  ....DD......DD.
	defb 098h,088h,044h,044h,044h,099h,099h,099h,098h,088h,044h,044h,044h,099h,099h	; b585  ..DDD.....DDD..
	defb 088h,044h,044h,099h,099h,099h,099h,099h,088h,044h,044h,099h,099h,099h,099h	; b594  .DD......DD....
	defb 044h,049h,099h,099h,099h,099h,099h,099h,044h,049h,099h,099h,099h,099h,099h	; b5a3  DI......DI.....

; ----------------------------------------------------------------------
; DATOS suelo_3: Ocho lineas de quince bytes: se empieza en uno de los siete
;   primeros
;   0xb5b2..0xb62a  (120 bytes)
DATA_suelo_3:
	defb 012h,0e2h,012h,0eeh,0eeh,011h,012h,0e1h,012h,0e2h,012h,0eeh,0eeh,011h,012h	; b5b2  ...............
	defb 0e1h,021h,021h,022h,0eeh,0eeh,011h,012h,0e1h,021h,021h,022h,0eeh,0eeh,011h	; b5c1  .!!".....!!"...
	defb 0eeh,011h,02eh,011h,022h,0eeh,0e1h,02eh,0eeh,011h,02eh,011h,022h,0eeh,0e1h	; b5d0  ...."......."..
	defb 0e2h,011h,02eh,0e1h,012h,022h,022h,012h,0e2h,011h,02eh,0e1h,012h,022h,022h	; b5df  .....""......""
	defb 022h,011h,012h,02eh,011h,022h,021h,012h,022h,011h,012h,02eh,011h,022h,021h	; b5ee  "...."!."...."!
	defb 011h,02eh,0e1h,022h,011h,011h,011h,021h,011h,02eh,0e1h,022h,011h,011h,011h	; b5fd  ..."...!..."...
	defb 022h,012h,022h,011h,02eh,011h,022h,0eeh,022h,012h,022h,011h,02eh,011h,022h	; b60c  "."..."."."..."
	defb 0eeh,021h,011h,022h,022h,012h,0eeh,0eeh,0eeh,021h,011h,022h,022h,012h,0eeh	; b61b  .!.""....!.""..

; ----------------------------------------------------------------------
; DATOS suelo_4: Ocho lineas de quince bytes: se empieza en uno de los siete
;   primeros
;   0xb62a..0xb6a2  (120 bytes)
DATA_suelo_4:
	defb 011h,0f1h,011h,0f1h,0f3h,013h,011h,0f1h,011h,0f1h,011h,0f1h,0f3h,013h,011h	; b62a  ...............
	defb 011h,0f1h,03fh,0ffh,011h,0ffh,03fh,01fh,011h,0f1h,03fh,0ffh,011h,0ffh,03fh	; b639  ..?...?...?...?
	defb 0ffh,0ffh,01fh,0f3h,0ffh,0ffh,031h,031h,0ffh,0ffh,01fh,0f3h,0ffh,0ffh,031h	; b648  ......11......1
	defb 0f3h,0ffh,03fh,033h,0ffh,013h,0ffh,0f1h,0f3h,0ffh,03fh,033h,0ffh,013h,0ffh	; b657  ..?3......?3...
	defb 01fh,013h,0f3h,0bbh,0f3h,033h,0f3h,031h,01fh,013h,0f3h,0bbh,0f3h,033h,0f3h	; b666  .....3.1.....3.
	defb 0f3h,0fbh,0bbh,0b3h,03bh,0fbh,03bh,0b3h,0f3h,0fbh,0bbh,0b3h,03bh,0fbh,03bh	; b675  ...............
	defb 03bh,0b3h,0bbh,0bbh,0bfh,0bbh,033h,0bbh,03bh,0b3h,0bbh,0bbh,0bfh,0bbh,033h	; b684  ......3.......3
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; b693  ...............

; ----------------------------------------------------------------------
; DATOS velocidad_de_salto: Velocidad con que salta segun el nivel, de 0 a 5:
;   11,7 a 18,75 puntos por vuelta
;   0xb6a2..0xb6ae  (12 bytes)
DATA_velocidad_de_salto:
	defw 0f448h,0f34eh,0f254h,0f15ah,0f060h,0ed40h	; b6a2

; ----------------------------------------------------------------------
; DATOS cajas_de_robot: Donde se le puede dar a cada robot
;   0xb6ae..0xb6ba  (12 bytes)
DATA_cajas_de_robot:
	defw 0b7bah,0b7e2h,0b866h,0b80ah,0b832h,0b85ah	; b6ae

; ----------------------------------------------------------------------
; DATOS cajas_de_golpe: De cada fotograma de ella: izquierda, arriba, derecha
;   y abajo de lo que pega (0: nada)
;   0xb6ba..0xb7ba  (256 bytes)
DATA_cajas_de_golpe:
	defb 000h,000h,000h,000h	; b6ba
	defb 000h,000h,000h,000h	; b6be
	defb 000h,000h,000h,000h	; b6c2
	defb 000h,000h,000h,000h	; b6c6
	defb 000h,000h,000h,000h	; b6ca
	defb 000h,000h,000h,000h	; b6ce
	defb 000h,000h,000h,000h	; b6d2
	defb 000h,000h,000h,000h	; b6d6
	defb 000h,000h,000h,000h	; b6da
	defb 000h,000h,000h,000h	; b6de
	defb 000h,000h,000h,000h	; b6e2
	defb 000h,000h,000h,000h	; b6e6
	defb 000h,000h,000h,000h	; b6ea
	defb 000h,000h,000h,000h	; b6ee
	defb 000h,000h,000h,000h	; b6f2
	defb 000h,000h,000h,000h	; b6f6
	defb 000h,000h,000h,000h	; b6fa
	defb 000h,000h,000h,000h	; b6fe
	defb 000h,000h,000h,000h	; b702
	defb 000h,000h,000h,000h	; b706
	defb 000h,000h,000h,000h	; b70a
	defb 000h,000h,000h,000h	; b70e
	defb 000h,000h,000h,000h	; b712
	defb 000h,000h,000h,000h	; b716
	defb 030h,018h,038h,01bh	; b71a
	defb 018h,018h,020h,01bh	; b71e
	defb 030h,018h,04ch,01bh	; b722
	defb 008h,018h,020h,01bh	; b726
	defb 000h,000h,000h,000h	; b72a
	defb 000h,000h,000h,000h	; b72e
	defb 000h,000h,000h,000h	; b732
	defb 000h,000h,000h,000h	; b736
	defb 030h,020h,048h,027h	; b73a
	defb 008h,020h,020h,027h	; b73e
	defb 030h,020h,048h,027h	; b742
	defb 008h,020h,020h,027h	; b746
	defb 000h,000h,000h,000h	; b74a
	defb 000h,000h,000h,000h	; b74e
	defb 000h,000h,000h,000h	; b752
	defb 000h,000h,000h,000h	; b756
	defb 030h,028h,038h,02ah	; b75a
	defb 018h,028h,020h,02ah	; b75e
	defb 030h,028h,04ch,02ah	; b762
	defb 008h,028h,020h,02ah	; b766
	defb 030h,038h,040h,040h	; b76a
	defb 010h,038h,020h,040h	; b76e
	defb 030h,038h,040h,040h	; b772
	defb 010h,038h,020h,040h	; b776
	defb 000h,000h,000h,000h	; b77a
	defb 000h,000h,000h,000h	; b77e
	defb 000h,000h,000h,000h	; b782
	defb 000h,000h,000h,000h	; b786
	defb 030h,018h,038h,01bh	; b78a
	defb 018h,018h,020h,01bh	; b78e
	defb 030h,018h,04ch,01bh	; b792
	defb 008h,018h,020h,01bh	; b796
	defb 030h,020h,040h,028h	; b79a
	defb 010h,020h,020h,028h	; b79e
	defb 030h,020h,040h,028h	; b7a2
	defb 010h,020h,020h,028h	; b7a6
	defb 000h,000h,000h,000h	; b7aa
	defb 000h,000h,000h,000h	; b7ae
	defb 000h,000h,000h,000h	; b7b2
	defb 000h,000h,000h,000h	; b7b6

; ----------------------------------------------------------------------
; DATOS caja_robot_0: De cada pose, donde se le puede dar (0: en ningun sitio)
;   0xb7ba..0xb7e2  (40 bytes)
DATA_caja_robot_0:
	defb 000h,000h,000h,000h	; b7ba
	defb 000h,000h,000h,000h	; b7be
	defb 000h,000h,000h,000h	; b7c2
	defb 000h,000h,000h,000h	; b7c6
	defb 010h,018h,027h,027h	; b7ca
	defb 048h,018h,05fh,027h	; b7ce
	defb 000h,000h,000h,000h	; b7d2
	defb 000h,000h,000h,000h	; b7d6
	defb 038h,018h,03fh,02fh	; b7da
	defb 040h,018h,047h,02fh	; b7de

; ----------------------------------------------------------------------
; DATOS caja_robot_1: Igual
;   0xb7e2..0xb80a  (40 bytes)
DATA_caja_robot_1:
	defb 040h,000h,057h,00fh	; b7e2
	defb 028h,000h,03fh,00fh	; b7e6
	defb 040h,000h,057h,00fh	; b7ea
	defb 028h,000h,03fh,00fh	; b7ee
	defb 040h,000h,057h,00fh	; b7f2
	defb 028h,000h,03fh,00fh	; b7f6
	defb 040h,000h,037h,00fh	; b7fa
	defb 030h,000h,03fh,00fh	; b7fe
	defb 000h,000h,000h,000h	; b802
	defb 000h,000h,000h,000h	; b806

; ----------------------------------------------------------------------
; DATOS caja_robot_3: Igual
;   0xb80a..0xb832  (40 bytes)
DATA_caja_robot_3:
	defb 030h,028h,037h,03fh	; b80a
	defb 008h,028h,00fh,03fh	; b80e
	defb 030h,028h,037h,03fh	; b812
	defb 008h,028h,037h,03fh	; b816
	defb 030h,028h,027h,03fh	; b81a
	defb 008h,028h,037h,03fh	; b81e
	defb 030h,028h,027h,03fh	; b822
	defb 008h,028h,037h,03fh	; b826
	defb 030h,028h,027h,03fh	; b82a
	defb 008h,028h,037h,03fh	; b82e

; ----------------------------------------------------------------------
; DATOS caja_robot_4: Igual
;   0xb832..0xb85a  (40 bytes)
DATA_caja_robot_4:
	defb 020h,018h,02fh,027h	; b832
	defb 010h,018h,01fh,027h	; b836
	defb 020h,018h,02fh,027h	; b83a
	defb 010h,018h,01fh,027h	; b83e
	defb 020h,018h,02fh,027h	; b842
	defb 010h,018h,01fh,027h	; b846
	defb 020h,018h,02fh,027h	; b84a
	defb 010h,018h,01fh,027h	; b84e
	defb 020h,018h,02fh,027h	; b852
	defb 010h,018h,01fh,027h	; b856

; ----------------------------------------------------------------------
; DATOS caja_robot_5: Igual
;   0xb85a..0xb866  (12 bytes)
DATA_caja_robot_5:
	defb 018h,038h,027h,057h	; b85a
	defb 018h,038h,027h,057h	; b85e
	defb 018h,038h,027h,057h	; b862

; ----------------------------------------------------------------------
; DATOS cabeza_de_robot: Rutina de cada robot
;   0xb866..0xb872  (12 bytes)
DATA_cabeza_de_robot:
	defw 07fbdh,0819ah,0819ah,08360h,0852fh,0858ah	; b866

; ----------------------------------------------------------------------
; DATOS poses_de_robot: Poses de cada robot
;   0xb872..0xb87e  (12 bytes)
DATA_poses_de_robot:
	defw 0b87eh,0b8d2h,0b996h,0b926h,0b926h,0b97ah	; b872

; ----------------------------------------------------------------------
; DATOS poses_0: Ancho, alto y, de cada pose, X e Y en la VRAM y la caja con
;   que hace danio
;   0xb87e..0xb8d2  (84 bytes)
DATA_poses_0:
	defb 080h,000h,040h,000h	; b87e
	defb 000h,000h,000h,002h,000h,000h,000h,000h	; b882  ........
	defb 080h,000h,000h,002h,000h,000h,000h,000h	; b88a  ........
	defb 000h,000h,040h,002h,000h,000h,000h,000h	; b892  ..@.....
	defb 080h,000h,040h,002h,000h,000h,000h,000h	; b89a  ..@.....
	defb 000h,000h,080h,002h,010h,018h,027h,027h	; b8a2  ......''
	defb 080h,000h,080h,002h,048h,018h,05fh,027h	; b8aa  ....H._'
	defb 000h,000h,0c0h,002h,000h,000h,000h,000h	; b8b2  ........
	defb 080h,000h,0c0h,002h,000h,000h,000h,000h	; b8ba  ........
	defb 000h,000h,000h,003h,038h,018h,03fh,02fh	; b8c2  ....8.?/
	defb 080h,000h,000h,003h,040h,018h,047h,02fh	; b8ca  ....@.G/

; ----------------------------------------------------------------------
; DATOS poses_1: Ancho, alto y, de cada pose, X e Y en la VRAM y la caja con
;   que hace danio
;   0xb8d2..0xb926  (84 bytes)
DATA_poses_1:
	defb 080h,000h,040h,000h	; b8d2
	defb 000h,000h,000h,002h,000h,000h,000h,000h	; b8d6  ........
	defb 080h,000h,000h,002h,000h,000h,000h,000h	; b8de  ........
	defb 000h,000h,040h,002h,000h,000h,000h,000h	; b8e6  ..@.....
	defb 080h,000h,040h,002h,000h,000h,000h,000h	; b8ee  ..@.....
	defb 000h,000h,080h,002h,000h,000h,000h,000h	; b8f6  ........
	defb 080h,000h,080h,002h,000h,000h,000h,000h	; b8fe  ........
	defb 000h,000h,0c0h,002h,000h,000h,000h,000h	; b906  ........
	defb 080h,000h,0c0h,002h,000h,000h,000h,000h	; b90e  ........
	defb 000h,000h,000h,003h,000h,000h,000h,000h	; b916  ........
	defb 080h,000h,000h,003h,000h,000h,000h,000h	; b91e  ........

; ----------------------------------------------------------------------
; DATOS poses_3: Ancho, alto y, de cada pose, X e Y en la VRAM y la caja con
;   que hace danio
;   0xb926..0xb97a  (84 bytes)
DATA_poses_3:
	defb 040h,000h,070h,000h	; b926
	defb 000h,000h,000h,002h,010h,008h,018h,020h	; b92a  .......
	defb 0c0h,000h,000h,002h,028h,008h,030h,020h	; b932  ....(.0
	defb 000h,000h,068h,002h,010h,008h,018h,020h	; b93a  ..h....
	defb 0c0h,000h,068h,002h,028h,008h,030h,020h	; b942  ..h.(.0
	defb 000h,000h,0d0h,002h,008h,038h,018h,040h	; b94a  .....8.@
	defb 0c0h,000h,0d0h,002h,028h,038h,038h,040h	; b952  ....(88@
	defb 000h,000h,038h,003h,010h,008h,018h,020h	; b95a  ..8....
	defb 0c0h,000h,038h,003h,028h,008h,030h,020h	; b962  ..8.(.0
	defb 040h,000h,038h,003h,008h,038h,018h,040h	; b96a  @.8..8.@
	defb 080h,000h,038h,003h,028h,038h,038h,040h	; b972  ..8.(88@

; ----------------------------------------------------------------------
; DATOS poses_5: Ancho, alto y, de cada pose, X e Y en la VRAM y la caja con
;   que hace danio
;   0xb97a..0xb996  (28 bytes)
DATA_poses_5:
	defb 050h,000h,0f8h,000h	; b97a
	defb 000h,000h,000h,002h,000h,000h,000h,000h	; b97e  ........
	defb 048h,000h,000h,002h,010h,0b0h,027h,0f7h	; b986  H.....'.
	defb 090h,000h,000h,002h,028h,0b0h,03fh,0f7h	; b98e  ....(.?.

; ----------------------------------------------------------------------
; DATOS arco_del_robot: Paso en Y de cada vuelta de su salto
;   0xb996..0xb9ab  (21 bytes)
DATA_arco_del_robot:
	defb 0fch,0fch,0fch,0fch,0fdh,0fdh,0fdh,0feh,0feh,0ffh,000h,001h,002h,002h,003h,003h,003h,004h,004h,004h,004h	; b996  .....................

; ----------------------------------------------------------------------
; DATOS viaje_de_la_pinza: Un 0 y los cuatro tramos de la pinza: vueltas, paso
;   en X y en Y; 0, el final
;   0xb9ab..0xb9b9  (14 bytes)
DATA_viaje_de_la_pinza:
	defb 000h	; b9ab
	defb 010h,0ffh,001h	; b9ac
	defb 018h,002h,000h	; b9af
	defb 010h,0ffh,0ffh	; b9b2
	defb 010h,0ffh,000h	; b9b5
	defb 000h	; b9b8

; ----------------------------------------------------------------------
; DATOS letra_a_numero: De las letras 3Ah a 9Dh, a su numero en la clave (58h:
;   no vale)
;   0xb9b9..0xba1d  (100 bytes)
DATA_letra_a_numero:
	defb 000h,001h,002h,003h,004h,005h,006h,007h,008h,009h,00ah,00bh,00ch,00dh,00eh,00fh	; b9b9  ................
	defb 010h,011h,012h,013h,014h,015h,016h,017h,018h,019h,01ah,01bh,01ch,01dh,01eh,01fh	; b9c9  ................
	defb 020h,021h,022h,023h,024h,025h,026h,027h,028h,029h,02ah,058h,02bh,058h,058h,058h	; b9d9   !"#$%&'()*X+XXX
	defb 058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h	; b9e9  XXXXXXXXXXXXXXXX
	defb 058h,058h,058h,058h,058h,02ch,02dh,02eh,02fh,030h,031h,032h,033h,034h,035h,036h	; b9f9  XXXXX,-./0123456
	defb 037h,038h,039h,03ah,058h,058h,058h,058h,058h,03bh,03ch,03dh,03eh,03fh,058h,058h	; ba09  789:XXXXX.<=>?XX
	defb 058h,058h,058h,058h	; ba19

; ----------------------------------------------------------------------
; DATOS letreros_del_nombre: WORD, NAME y "ponga su nombre", acabados en FFh
;   0xba1d..0xba34  (23 bytes)
DATA_letreros_del_nombre:
	defb 026h,01eh,021h,013h,0ffh	; ba1d
	defb 01dh,010h,01ch,014h,0ffh	; ba22
	defb 04eh,058h,03dh,035h,03bh,063h,04ch,041h,089h,044h,03bh,030h,0ffh	; ba27  NX=5.cLA.D.0.

; ----------------------------------------------------------------------
; DATOS teclado_pintado: Los nueve renglones del teclado
;   0xba34..0xbb0c  (216 bytes)
DATA_teclado_pintado:
	defb 02bh,06ah,03ah,06ah,03bh,06ah,03ch,06ah,03dh,06ah,03eh,06ah,06ah,07fh,06ah,080h,06ah,081h,06ah,082h,06ah,083h,06ah,02bh	; ba34  +j:j.j<j=j>jj.j.j.j.j.j+
	defb 02bh,06ah,03fh,06ah,040h,06ah,041h,06ah,042h,06ah,043h,06ah,06ah,084h,06ah,085h,06ah,086h,06ah,087h,06ah,088h,06ah,02bh	; ba4c  +j?j@jAjBjCjj.j.j.j.j.j+
	defb 02bh,06ah,044h,06ah,045h,06ah,046h,06ah,047h,06ah,048h,06ah,06ah,089h,06ah,08ah,06ah,08bh,06ah,08ch,06ah,08dh,06ah,02bh	; ba64  +jDjEjFjGjHjj.j.j.j.j.j+
	defb 02bh,06ah,049h,06ah,04ah,06ah,04bh,06ah,04ch,06ah,04dh,06ah,06ah,093h,06ah,094h,06ah,095h,06ah,096h,06ah,097h,06ah,02bh	; ba7c  +jIjJjKjLjMjj.j.j.j.j.j+
	defb 02bh,06ah,04eh,06ah,04fh,06ah,050h,06ah,051h,06ah,052h,06ah,06ah,0d3h,06ah,0d4h,06ah,0d5h,06ah,0d6h,06ah,0d7h,06ah,02bh	; ba94  +jNjOjPjQjRjj.j.j.j.j.j+
	defb 02bh,06ah,053h,06ah,054h,06ah,055h,06ah,056h,06ah,057h,06ah,06ah,036h,06ah,037h,06ah,038h,06ah,039h,06ah,06ah,06ah,02bh	; baac  +jSjTjUjVjWjj6j7j8j9jjj+
	defb 02bh,06ah,058h,06ah,059h,06ah,05ah,06ah,05bh,06ah,05ch,06ah,06ah,03eh,065h,061h,06ah,06ah,06ah,06ah,06ah,06ah,06ah,02bh	; bac4  +jXjYjZj[j\jj>eajjjjjjj+
	defb 02bh,06ah,060h,06ah,061h,06ah,062h,06ah,063h,06ah,064h,06ah,06ah,046h,046h,05ah,06ah,06ah,06ah,06ah,06ah,06ah,06ah,02bh	; badc  +j`jajbjcjdjjFFZjjjjjjj+
	defb 02bh,06ah,05dh,06ah,05eh,06ah,05fh,06ah,065h,06ah,066h,06ah,06ah,05ch,08dh,062h,06ah,06ah,06ah,06ah,06ah,06ah,06ah,02bh	; baf4  +j]j^j_jejfjj\.bjjjjjjj+

; ----------------------------------------------------------------------
; DATOS teclado_resto: Restos de otros dos renglones: nadie los lee
;   0xbb0c..0xbb2c  (32 bytes)
DATA_teclado_resto:
	defb 04ah,06ah,04bh,06ah,04ch,06ah,04dh,06ah,06ah,093h,06ah,094h,06ah,095h,06ah,096h	; bb0c  JjKjLjMjj.j.j.j.
	defb 04fh,06ah,050h,06ah,051h,06ah,052h,06ah,06ah,0d3h,06ah,0d4h,06ah,0d5h,06ah,0d6h	; bb1c  OjPjQjRjj.j.j.j.

; ----------------------------------------------------------------------
; DATOS teclado_letras: Que letra es cada tecla; 14h acaba, 15h avanza y 11h
;   vuelve
;   0xbb2c..0xbb86  (90 bytes)
DATA_teclado_letras:
	defb 03ah,03bh,03ch,03dh,03eh,07fh,080h,081h,082h,083h	; bb2c  :.<=>.....
	defb 03fh,040h,041h,042h,043h,084h,085h,086h,087h,088h	; bb36  ?@ABC.....
	defb 044h,045h,046h,047h,048h,089h,08ah,08bh,08ch,08dh	; bb40  DEFGH.....
	defb 049h,04ah,04bh,04ch,04dh,093h,094h,095h,096h,097h	; bb4a  IJKLM.....
	defb 04eh,04fh,050h,051h,052h,0d3h,0d4h,0d5h,0d6h,0d7h	; bb54  NOPQR.....
	defb 053h,054h,055h,056h,057h,036h,037h,038h,039h,06ah	; bb5e  STUVW6789j
	defb 058h,059h,05ah,05bh,05ch,014h,014h,014h,014h,014h	; bb68  XYZ[\.....
	defb 060h,061h,062h,063h,064h,015h,015h,015h,015h,015h	; bb72  `abcd.....
	defb 05dh,05eh,05fh,065h,066h,011h,011h,011h,011h,011h	; bb7c  ]^_ef.....

; ----------------------------------------------------------------------
; DATOS copias_del_teclado: Tres copias
;   0xbb86..0xbbb3  (45 bytes)
DATA_copias_del_teclado:
	defb 040h,000h,040h,000h,000h,000h,028h,001h,080h,000h,028h,000h,000h,000h,090h	; bb86  @.@...(...(....
	defb 000h,000h,000h,001h,040h,000h,040h,000h,080h,000h,028h,000h,000h,000h,090h	; bb95  ....@.@...(....
	defb 07fh,000h,04fh,001h,0bfh,000h,067h,000h,080h,000h,028h,000h,000h,00ch,090h	; bba4  ..O...g...(....

; ----------------------------------------------------------------------
; DATOS letreros_de_la_clave: PASSWORD, "ponga la clave" y "la clave no es
;   esa"
;   0xbbb3..0xbbd8  (37 bytes)
DATA_letreros_de_la_clave:
	defb 01fh,010h,022h,022h,026h,01eh,021h,013h,0ffh	; bbb3  ..""&.!..
	defb 0d3h,046h,065h,004h,08dh,035h,03bh,063h,04ch,041h,089h,044h,03bh,030h,0ffh	; bbbc  .Fe..5.cLA.D.0.
	defb 0d3h,046h,065h,004h,08dh,07fh,04ah,07fh,03bh,058h,046h,002h,0ffh	; bbcb  .Fe...J..XF..

; ----------------------------------------------------------------------
; DATOS copias_de_la_clave: Cuatro copias
;   0xbbd8..0xbc14  (60 bytes)
DATA_copias_de_la_clave:
	defb 020h,000h,040h,000h,000h,000h,028h,001h,090h,000h,028h,000h,000h,000h,090h	; bbd8   .@...(...(....
	defb 000h,000h,000h,001h,020h,000h,040h,000h,090h,000h,028h,000h,000h,000h,090h	; bbe7  .... .@...(....
	defb 08fh,000h,04fh,001h,0afh,000h,067h,000h,090h,000h,028h,000h,000h,00ch,090h	; bbf6  ..O...g...(....
	defb 000h,000h,080h,001h,028h,000h,040h,000h,080h,000h,028h,000h,000h,000h,090h	; bc05  ....(.@...(....

; ----------------------------------------------------------------------
; DATOS mascara_de_la_clave: Doce bytes: se combinan (XOR) con la clave
;   0xbc14..0xbc20  (12 bytes)
DATA_mascara_de_la_clave:
	defb 01ah,04eh,035h,061h,049h,016h,047h,021h,006h,04eh,051h,0bah	; bc14  .N5aI.G!.NQ.

; ----------------------------------------------------------------------
; DATOS numero_a_letra: De 0 a 63, su letra
;   0xbc20..0xbc60  (64 bytes)
DATA_numero_a_letra:
	defb 03ah,03bh,03ch,03dh,03eh,03fh,040h,041h,042h,043h,044h,045h,046h,047h,048h,049h	; bc20  :.<=>?@ABCDEFGHI
	defb 04ah,04bh,04ch,04dh,04eh,04fh,050h,051h,052h,053h,054h,055h,056h,057h,058h,059h	; bc30  JKLMNOPQRSTUVWXY
	defb 05ah,05bh,05ch,05dh,05eh,05fh,060h,061h,062h,063h,064h,066h,07fh,080h,081h,082h	; bc40  Z[\]^_`abcdf....
	defb 083h,084h,085h,086h,087h,088h,089h,08ah,08bh,08ch,08dh,093h,094h,095h,096h,097h	; bc50  ................

; ----------------------------------------------------------------------
; DATOS copias_de_la_portada: Cuatro copias
;   0xbc60..0xbc9c  (60 bytes)
DATA_copias_de_la_portada:
	defb 040h,000h,0b8h,003h,040h,000h,018h,002h,078h,000h,048h,000h,000h,000h,098h	; bc60  @...@...x.H....
	defb 040h,000h,0b8h,003h,040h,000h,0b8h,001h,078h,000h,048h,000h,000h,000h,098h	; bc6f  @...@...x.H....
	defb 000h,000h,000h,002h,000h,000h,000h,000h,000h,001h,000h,001h,000h,000h,090h	; bc7e  ...............
	defb 000h,000h,000h,002h,000h,000h,000h,001h,000h,001h,000h,001h,000h,000h,090h	; bc8d  ...............

; ----------------------------------------------------------------------
; DATOS mar_de_la_portada: Las dos casillas de cada una de las 64 filas
;   0xbc9c..0xbd1c  (128 bytes)
DATA_mar_de_la_portada:
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,002h,003h,004h,004h	; bc9c  ................
	defb 004h,004h,004h,004h,005h,006h,007h,007h,007h,007h,008h,009h,00ah,00ah,00bh,00ch	; bcac  ................
	defb 00dh,00dh,00eh,00fh,010h,011h,012h,013h,014h,015h,016h,017h,018h,019h,01ah,01bh	; bcbc  ................
	defb 01ch,01dh,01eh,01fh,01ch,01dh,01eh,01fh,01ch,01dh,01eh,01fh,01ch,01dh,01eh,01fh	; bccc  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; bcdc  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; bcec  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; bcfc  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; bd0c  ................

; ----------------------------------------------------------------------
; DATOS bocadillos: El letrero de la clave y el de despedida, por renglones
;   0xbd1c..0xbd68  (76 bytes)
DATA_bocadillos:
	defb 02ch,02ah,02ah,02ah,02ah,02ah,02ah,02dh,0ffh	; bd1c  ,******-.
	defb 02bh,0d3h,046h,065h,004h,08dh,053h,02bh,0ffh	; bd25  +.Fe..S+.
	defb 02eh,02ah,02ah,02ah,02ah,02ah,02ah,02fh,0ffh	; bd2e  .******/.
	defb 02bh,06ah,06ah,06ah,06ah,06ah,06ah,02bh,0ffh	; bd37  +jjjjjj+.
	defb 02ch,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02dh,0ffh	; bd40  ,*******-.
	defb 02bh,07fh,066h,093h,039h,04ch,051h,002h,02bh,0ffh	; bd4a  +.f.9LQ.+.
	defb 02eh,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02fh,0ffh	; bd54  .*******/.
	defb 02bh,06ah,06ah,06ah,06ah,06ah,06ah,06ah,02bh,0ffh	; bd5e  +jjjjjjj+.

; ----------------------------------------------------------------------
; DATOS adornos_de_la_clave: Casillas del marco, de las cenefas y del suelo
;   0xbd68..0xbdb3  (75 bytes)
DATA_adornos_de_la_clave:
	defb 011h,00fh,017h,017h,017h,017h,017h,017h,012h,013h,000h	; bd68  ...........
	defb 015h,014h,018h,018h,018h,018h,018h,018h,010h,016h,000h	; bd73  ...........
	defb 010h,019h,019h,019h,019h,019h,019h,012h	; bd7e  ........
	defb 014h,01ah,01ah,01ah,01ah,01ah,01ah,00fh	; bd86  ........
	defb 00bh,00ch,00dh,00eh	; bd8e
	defb 001h,002h,000h,001h,002h,000h,001h,002h,000h,02ch,02dh	; bd92  .........,-
	defb 003h,004h,000h,003h,004h,000h,003h,004h,000h,02eh,02fh	; bd9d  ........../
	defb 005h,006h,000h,007h,008h,000h,009h,00ah,000h,030h,031h	; bda8  .........01

; ----------------------------------------------------------------------
; DATOS emblema: Banco, direccion, ancho, alto y sus 6 x 4 casillas
;   0xbdb3..0xbdd0  (29 bytes)
DATA_emblema:
	defb 00eh,000h,0b8h,006h,004h	; bdb3
	defb 000h,000h,01bh,01ch,000h,000h	; bdb8
	defb 000h,01dh,01eh,01fh,000h,000h	; bdbe
	defb 020h,021h,022h,023h,024h,025h	; bdc4
	defb 026h,027h,028h,029h,02ah,02bh	; bdca

; ----------------------------------------------------------------------
; DATOS emblema_vacio: Lo mismo, en blanco
;   0xbdd0..0xbded  (29 bytes)
DATA_emblema_vacio:
	defb 00eh,000h,0b8h,006h,004h	; bdd0
	defb 000h,000h,000h,000h,000h,000h	; bdd5
	defb 000h,000h,000h,000h,000h,000h	; bddb
	defb 000h,000h,000h,000h,000h,000h	; bde1
	defb 000h,000h,000h,000h,000h,000h	; bde7

; ----------------------------------------------------------------------
; DATOS copias_del_final: Diez copias
;   0xbded..0xbe83  (150 bytes)
DATA_copias_del_final:
	defb 060h,000h,080h,000h,000h,000h,030h,001h,040h,000h,030h,000h,000h,000h,0d0h	; bded  `.....0.@.0....
	defb 060h,000h,080h,000h,040h,000h,030h,001h,040h,000h,030h,000h,000h,000h,0d0h	; bdfc  `...@.0.@.0....
	defb 060h,000h,080h,000h,080h,000h,030h,001h,040h,000h,030h,000h,000h,000h,0d0h	; be0b  `.....0.@.0....
	defb 000h,000h,000h,001h,000h,000h,030h,001h,040h,000h,030h,000h,000h,000h,098h	; be1a  ......0.@.0....
	defb 040h,000h,000h,001h,040h,000h,030h,001h,040h,000h,030h,000h,000h,000h,098h	; be29  @...@.0.@.0....
	defb 080h,000h,000h,001h,080h,000h,030h,001h,040h,000h,030h,000h,000h,000h,098h	; be38  ......0.@.0....
	defb 000h,000h,030h,001h,060h,000h,080h,000h,040h,000h,030h,000h,000h,000h,0d0h	; be47  ..0.`...@.0....
	defb 040h,000h,030h,001h,060h,000h,080h,000h,040h,000h,030h,000h,000h,000h,0d0h	; be56  @.0.`...@.0....
	defb 080h,000h,030h,001h,060h,000h,080h,000h,040h,000h,030h,000h,000h,000h,0d0h	; be65  ..0.`...@.0....
	defb 000h,000h,080h,001h,000h,000h,080h,000h,000h,001h,040h,000h,000h,000h,0d0h	; be74  ..........@....

; ----------------------------------------------------------------------
; DATOS piezas_del_estallido: Fotogramas de las ocho piezas: los de los
;   enemigos 0 y 2 a 8
;   0xbe83..0xbe93  (16 bytes)
DATA_piezas_del_estallido:
	defw 0adb9h,0adc9h,0add1h,0add9h,0ade1h,0ade9h,0adf1h,0adf9h	; be83

; ----------------------------------------------------------------------
; DATOS creditos_texto: Los nombres: columna, fila y letras hasta FFh; 80h,
;   otra pagina; dos FFh, el final
;   0xbe93..0xbf57  (196 bytes)
DATA_creditos_texto:
	defb 00eh,012h,03fh,066h,045h,037h,03ch,0ffh,00ch,014h,03fh,07fh,065h,06ah,041h,04fh	; be93  ..?fE7<...?.ejAO
	defb 054h,043h,0ffh,080h,00eh,012h,0d5h,064h,081h,060h,05ah,0ffh,00ch,014h,046h,086h	; bea3  TC.....d.`Z...F.
	defb 040h,06ah,054h,043h,052h,061h,0ffh,080h,00eh,012h,0d5h,064h,081h,060h,05ah,0ffh	; beb3  @jTCRa.....d.`Z.
	defb 00ch,014h,054h,060h,045h,058h,06ah,058h,044h,05eh,040h,0ffh,080h,00eh,012h,03eh	; bec3  ..T`EXjXD^@....>
	defb 066h,07fh,041h,0ffh,00dh,014h,03fh,065h,03bh,06ah,042h,066h,085h,0ffh,080h,00dh	; bed3  f.A...?e.jBf....
	defb 012h,081h,060h,055h,06ch,039h,041h,0ffh,00ch,014h,055h,062h,053h,045h,06ah,054h	; bee3  ..`Ul9A...UbSEjT
	defb 08ch,05eh,040h,0ffh,080h,00dh,012h,03ah,045h,046h,049h,066h,04dh,0ffh,00ch,014h	; bef3  .^@....:EFIfM...
	defb 049h,08dh,043h,064h,06ah,054h,064h,04eh,061h,0ffh,080h,00dh,012h,03ah,045h,046h	; bf03  I.CdjTdNa....:EF
	defb 049h,066h,04dh,0ffh,00ch,014h,03bh,04dh,03ch,06ah,058h,044h,052h,095h,0ffh,080h	; bf13  IfM....M<jXDR...
	defb 00eh,012h,06fh,006h,00eh,00dh,00dh,0ffh,00ah,014h,01ah,034h,01ah,034h,03eh,07fh	; bf23  ..o........4.4>.
	defb 065h,05ch,08ch,061h,066h,081h,0ffh,080h,00eh,012h,06fh,006h,00eh,00dh,00dh,0ffh	; bf33  e\.af.....o.....
	defb 008h,014h,01fh,01eh,01dh,028h,06ah,012h,010h,01dh,028h,01eh,01dh,06ah,018h,01dh	; bf43  .....(j...(..j..
	defb 012h,034h,0ffh,0ffh	; bf53

; ----------------------------------------------------------------------
; DATOS letreros_de_game_over: GAME OVER, START y CONTINUE
;   0xbf57..0xbf71  (26 bytes)
DATA_letreros_de_game_over:
	defb 016h,010h,01ch,014h,06ah,06ah,01eh,025h,014h,021h,0ffh	; bf57  ....jj.%.!.
	defb 022h,023h,010h,021h,023h,0ffh	; bf62
	defb 012h,01eh,01dh,023h,018h,01dh,024h,014h,0ffh	; bf68  ...#..$..

; ----------------------------------------------------------------------
; DATOS push_button: PUSH BUTTON: nadie lo escribe
;   0xbf71..0xbf7d  (12 bytes)
DATA_push_button:
	defb 01fh,024h,022h,017h,06ah,011h,024h,023h,023h,01eh,01dh,0ffh	; bf71  .$".j.$##...

; ----------------------------------------------------------------------
; DATOS letrero_clave: "La clave es"
;   0xbf7d..0xbf84  (7 bytes)
DATA_letrero_clave:
	defb 0d3h,046h,065h,004h,08dh,053h,0ffh	; bf7d

; ----------------------------------------------------------------------
; DATOS danio_de_patada: Lo que quita la patada segun el nivel, de 0 a 4
;   0xbf84..0xbf89  (5 bytes)
DATA_danio_de_patada:
	defb 001h,001h,002h,003h,004h	; bf84

; ----------------------------------------------------------------------
; DATOS danio_de_golpe: Lo que quita el golpe segun el nivel; con la espada,
;   dos mas
;   0xbf89..0xbf8e  (5 bytes)
DATA_danio_de_golpe:
	defb 001h,001h,002h,003h,004h	; bf89

; ----------------------------------------------------------------------
; DATOS energia_de_robot: Energia de cada robot: 10, 30, 0, 50, 80 y 112
;   0xbf8e..0xbf94  (6 bytes)
DATA_energia_de_robot:
	defb 00ah,01eh,000h,032h,050h,070h	; bf8e

; ----------------------------------------------------------------------
; DATOS danio_de_robot: Lo que quita cada robot: 4, 5, 0, 6, 8 y 12
;   0xbf94..0xbf9a  (6 bytes)
DATA_danio_de_robot:
	defb 004h,005h,000h,006h,008h,00ch	; bf94

; ----------------------------------------------------------------------
; DATOS relleno_3: Bytes FFh hasta el final del banco
;   0xbf9a..0xc000  (102 bytes)
DATA_relleno_3:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf9a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfaa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfba  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfca  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfda  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfea  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bffa
