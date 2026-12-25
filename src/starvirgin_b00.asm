; ==========================================================================
; Star Virgin - Pony Canyon - MSX2 - MegaROM de 128 KB (ASCII 8 KB) - banco 00
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04000


; ----------------------------------------------------------------------
; DATOS cabecera: Cabecera de cartucho: "AB", INIT en 0x4010 y lo demas a cero
;   0x4000..0x4010  (16 bytes)

; ----------------------------------------------------------------------
; ===== BANCO 0: siempre en 0x4000. Arranque, VDP, musica, casillas, mando y el recorrido =====
; ----------------------------------------------------------------------
DATA_cabecera:
	defb 041h,042h,010h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4000  AB.@............

; ======================================================================
; CODIGO 0x4010..0x44cb  (1211 bytes)
; ======================================================================


init:		; Lo primero que corre: ranuras, bancos, musica y al titulo
	di			;4010   ; sin interrupciones
	ld sp,0f37fh		;4011   ; la pila, justo debajo de las variables de la BIOS
	call 00138h		;4014   ; BIOS RSLREG - Reads the primary slot register | que ranura hay en la pagina 1: la del cartucho
	rrca			;4017   ; bits 3-2 de RSLREG
	rrca			;4018
	and 003h		;4019
	ld c,a			;401b
	ld b,000h		;401c
	ld hl,0fcc1h		;401e   ; la ranura, expandida?
	add hl,bc			;4021
	ld c,a			;4022   ; primaria
	ld a,(hl)			;4023
	and 080h		;4024
	or c			;4026
	ld c,a			;4027
	inc hl			;4028
	inc hl			;4029
	inc hl			;402a
	inc hl			;402b
	ld a,(hl)			;402c
	and 00ch		;402d   ; si lo es, la secundaria de la pagina 1
	or c			;402f
	ld h,080h		;4030   ; la misma en 0x8000-0xBFFF
	call 00024h		;4032   ; BIOS ENASLT - Switches to specified slot and page definitively | ENASLT
	di			;4035   ; sin interrupciones
	xor a			;4036   ; banco 0 en 0x4000
	ld (06000h),a		;4037
	inc a			;403a
	ld (06800h),a		;403b   ; banco 1 en 0x6000
	inc a			;403e
	ld (07000h),a		;403f   ; banco 2 en 0x8000: estos tres ya no se cambian
	ld a,005h		;4042   ; SCREEN 5
	call cambia_modo		;4044   ; cambia_modo: Modo de pantalla A, con la SUB-ROM
	im 1		;4047
	di			;4049   ; sin interrupciones
	ld hl,0c000h		;404a   ; 7 KB de variables a cero
	ld de,0c001h		;404d   ; 0xC001 de paso: la Y del texto o un alto
	ld bc,01d6bh		;4050
	xor a			;4053
	ld (hl),a			;4054
	ldir		;4055
	ld a,003h		;4057   ; banco 3 en 0xA000, el de casa
	ld (07800h),a		;4059
	ld (0c01eh),a		;405c   ; 0xC01E banco que hay en 0xA000
	call arranca_sonido		;405f   ; arranca_sonido: Prepara el PSG y borra todos los canales
	call prepara_pantalla		;4062   ; prepara_pantalla: Apaga, borra la VRAM y deja a cero la orden, las cosas y la paleta
	ld a,017h		;4065   ; musica de la portada
	call pon_musica		;4067   ; pon_musica: Calla y pone la musica A
bucle_portada:		; Portada y demostracion, hasta que se aprieta algo
	ld a,001h		;406a
	ld (0d8d4h),a		;406c   ; se esta en la demostracion
	xor a			;406f
	ld (0d062h),a		;4070   ; 0xD062 como acaba: 0 sigue, 1 muerta, 2 fase hecha
	ld (0d8a7h),a		;4073   ; fase 0
	call 093d6h		;4076   ; la portada
	call apaga_colores		;4079   ; apaga los colores
	ld a,(0d474h)		;407c   ; 0xD474 el mando: derecha, izquierda, abajo, arriba, B, A (bits 0 a 5)
	or a			;407f   ; algo apretado: a jugar
	jr nz,a_jugar		;4080   ; a_jugar: Se ha apretado algo
	call recorrido		;4082   ; si no, la escena de la fase 0, sola
	call apaga_colores		;4085   ; apaga_colores: Baja los colores a negro, en siete pasos
	ld a,(0d474h)		;4088   ; 0xD474 el mando: derecha, izquierda, abajo, arriba, B, A (bits 0 a 5)
	or a			;408b
	jr z,bucle_portada		;408c   ; bucle_portada: Portada y demostracion, hasta que se aprieta algo
a_jugar:		; Se ha apretado algo: menu
	ld a,020h		;408e   ; musica 32: el menu y el nombre
	call pon_musica		;4090   ; pon_musica: Calla y pone la musica A
	call 09ab7h		;4093   ; menu: START o CONTINUE
	xor a			;4096
	ld (0d8d4h),a		;4097   ; 0xD8D4 se esta en la demostracion
otra_fase:		; Juega la fase 0xD8A7
	xor a			;409a
	ld (0d062h),a		;409b   ; 0xD062 como acaba: 0 sigue, 1 muerta, 2 fase hecha
	call recorrido		;409e   ; el recorrido
	call apaga_colores		;40a1   ; apaga_colores: Baja los colores a negro, en siete pasos
	ld a,(0d062h)		;40a4   ; 0xD062 como acaba: 0 sigue, 1 muerta, 2 fase hecha
	cp 002h		;40a7   ; acaba con 2: hecha
	jr z,fase_hecha		;40a9   ; fase_hecha: Hecha la fase
	call 0a08ah		;40ab   ; si no, GAME OVER
	jr muerta		;40ae   ; muerta: Tras el GAME OVER, a donde diga la clave
fase_hecha:		; Hecha la fase
	ld a,(0d8a7h)		;40b0   ; 0xD8A7 fase (0 a 5)
	cp 002h		;40b3   ; la 2 es el mar y no tiene robot
	jr nz,a_por_el_robot		;40b5   ; a_por_el_robot: La transformacion y la pelea
	inc a			;40b7
	ld (0d8a7h),a		;40b8   ; a la fase 3
	jr otra_fase		;40bb   ; otra_fase: Juega la fase 0xD8A7
a_por_el_robot:		; La transformacion y la pelea
	call 06e60h		;40bd   ; b01 transforma: La transformacion, antes de cada pelea. La ensenia sin ropa
	call apaga_colores		;40c0   ; la transformacion
	xor a			;40c3
	ld (0d062h),a		;40c4   ; 0xD062 como acaba: 0 sigue, 1 muerta, 2 fase hecha
	call 07275h		;40c7   ; la pelea
	call apaga_colores		;40ca   ; apaga_colores: Baja los colores a negro, en siete pasos
	ld a,(0d062h)		;40cd   ; 0xD062 como acaba: 0 sigue, 1 muerta, 2 fase hecha
	cp 002h		;40d0   ; 2: robot vencido
	jr z,robot_vencido		;40d2   ; robot_vencido: Fase siguiente, o el final
muerta:		; Tras el GAME OVER, a donde diga la clave
	ld a,(0d8a7h)		;40d4   ; 0xD8A7 fase (0 a 5)
	or a			;40d7
	jr z,otra_fase		;40d8   ; en la fase 0 no hay clave que leer
	call 08859h		;40da   ; relee la clave: la fase y los niveles
	jr otra_fase		;40dd   ; otra_fase: Juega la fase 0xD8A7
robot_vencido:		; Fase siguiente, o el final
	ld a,(0d8a7h)		;40df   ; 0xD8A7 fase (0 a 5)
	inc a			;40e2
	ld (0d8a7h),a		;40e3   ; 0xD8A7 fase (0 a 5)
	cp 006h		;40e6   ; seis fases: la 6 es el final
	ld a,021h		;40e8
	call nz,pon_musica		;40ea   ; pon_musica: Calla y pone la musica A
	call nz,0971fh		;40ed   ; la pantalla de la clave
	ld a,(0d8a7h)		;40f0   ; 0xD8A7 fase (0 a 5)
	cp 006h		;40f3
	jp nz,otra_fase		;40f5   ; otra_fase: Juega la fase 0xD8A7
	ld a,018h		;40f8   ; musica 24: el final
	call pon_musica		;40fa   ; pon_musica: Calla y pone la musica A
	call 09be5h		;40fd   ; el final
fin:		; Aqui se queda: solo se sale apagando
	jr fin		;4100   ; fin: Aqui se queda
azar:		; Un numero al azar en HL, de 0 a HL-1; con HL = 0 solo pone la semilla a cero
	push af			;4102
	push bc			;4103
	push de			;4104
	ld a,h			;4105
	or l			;4106   ; HL = 0: semilla a cero
	jr nz,L_410E		;4107
	ld (0d060h),hl		;4109   ; 0xD060 semilla del azar
	jr L_4144		;410c
L_410E:
	ld d,h			;410e   ; DE = el tope
	ld e,l			;410f
	ld bc,(0d060h)		;4110   ; 0xD060 semilla del azar
	ld hl,(0d060h)		;4114   ; 0xD060 semilla del azar
	add hl,hl			;4117   ; la semilla, por 3
	add hl,bc			;4118   ; y sigue multiplicando
	add hl,hl			;4119
	add hl,bc			;411a
	add hl,hl			;411b
	add hl,bc			;411c
	add hl,hl			;411d   ; por 4
	add hl,hl			;411e
	add hl,bc			;411f
	add hl,hl			;4120   ; por 32
	add hl,hl			;4121
	add hl,hl			;4122
	add hl,hl			;4123
	add hl,hl			;4124
	add hl,bc			;4125
	add hl,hl			;4126   ; por 8
	add hl,hl			;4127
	add hl,hl			;4128
	add hl,bc			;4129
	dec hl			;412a   ; menos uno
	ld (0d060h),hl		;412b   ; semilla nueva
	ld b,h			;412e
	ld c,l			;412f
	ld hl,00000h		;4130
	ld a,010h		;4133   ; dieciseis bits
L_4135:
	add hl,hl			;4135   ; el tope por la semilla
	ex de,hl			;4136
	adc hl,hl		;4137
	ex de,hl			;4139
	jr nc,L_4140		;413a
	add hl,bc			;413c
	jr nc,L_4140		;413d
	inc de			;413f
L_4140:
	dec a			;4140
	jr nz,L_4135		;4141   ; lo alto del producto: de 0 al tope
	ex de,hl			;4143
L_4144:
	pop de			;4144
	pop bc			;4145
	pop af			;4146
	ret			;4147
cambia_modo:		; Modo de pantalla A, con la SUB-ROM
	ld ix,001b5h		;4148   ; CHGMOD de la SUB-ROM
	jp 0015fh		;414c   ; BIOS EXTROM - Calls a routine in SUB-ROM. Most common way | EXTROM
enciende:		; Enciende la pantalla (R#1, bit 6)
	push af			;414f
	push bc			;4150
	ld a,(00007h)		;4151   ; puerto del VDP para escribir
	inc a			;4154   ; el de los registros
	ld c,a			;4155
	di			;4156   ; sin interrupciones
	ld a,(0f3e0h)		;4157   ; 0xF3E0 copia de R#1
	or 040h		;415a   ; bit 6
	ld (0f3e0h),a		;415c   ; 0xF3E0 copia de R#1
	out (c),a		;415f
	ld a,081h		;4161   ; R#1
	out (c),a		;4163
	ei			;4165   ; ya pueden entrar interrupciones
	pop bc			;4166
	pop af			;4167
	ret			;4168
apaga:		; Apaga la pantalla y las interrupciones de barrido
	push af			;4169
	push bc			;416a
	ld a,(00007h)		;416b   ; puerto del VDP para escribir
	inc a			;416e   ; el de los registros
	ld c,a			;416f
	di			;4170   ; sin interrupciones
	ld a,(0f3e0h)		;4171   ; 0xF3E0 copia de R#1
	and 0beh		;4174   ; fuera el bit 6 y el 0
	ld (0f3e0h),a		;4176   ; 0xF3E0 copia de R#1
	out (c),a		;4179
	ld a,081h		;417b   ; R#1
	out (c),a		;417d
	ei			;417f   ; ya pueden entrar interrupciones
	pop bc			;4180
	pop af			;4181
	ret			;4182
lineas:		; Con A = 0, 192 lineas (R#9)
	push af			;4183
	push bc			;4184
	ld b,000h		;4185
	rra			;4187   ; el bit 0 de A, al 7 de B
	rr b		;4188
	ld a,(00007h)		;418a   ; puerto del VDP para escribir
	inc a			;418d   ; el de los registros
	ld c,a			;418e
	di			;418f   ; sin interrupciones
	ld a,(0ffe8h)		;4190   ; 0xFFE8 copia de R#9
	and 07fh		;4193
	or b			;4195
	ld (0ffe8h),a		;4196   ; 0xFFE8 copia de R#9
	out (c),a		;4199
	ld a,089h		;419b   ; R#9
	out (c),a		;419d
	ei			;419f   ; ya pueden entrar interrupciones
	pop bc			;41a0
	pop af			;41a1
	ret			;41a2
ve_pagina:		; Ensenia la pagina A (R#2)
	push af			;41a3
	push bc			;41a4
	and 003h		;41a5   ; cuatro paginas
	or 0f8h		;41a7
	rlca			;41a9
	rlca			;41aa
	rlca			;41ab
	rlca			;41ac
	rlca			;41ad
	ld b,a			;41ae
	ld a,(00007h)		;41af   ; puerto del VDP para escribir
	inc a			;41b2   ; el de los registros
	ld c,a			;41b3
	di			;41b4   ; sin interrupciones
	out (c),b		;41b5
	ld a,082h		;41b7   ; R#2
	out (c),a		;41b9
	ei			;41bb   ; ya pueden entrar interrupciones
	pop bc			;41bc
	pop af			;41bd
	ret			;41be
pon_scroll:		; La pantalla empieza en la linea A (R#23)
	push af			;41bf
	push bc			;41c0
	ld b,a			;41c1
	ld a,(00007h)		;41c2   ; puerto del VDP para escribir
	inc a			;41c5   ; el de los registros
	ld c,a			;41c6
	di			;41c7   ; sin interrupciones
	out (c),b		;41c8
	ld a,097h		;41ca   ; R#23
	out (c),a		;41cc
	ei			;41ce   ; ya pueden entrar interrupciones
	pop bc			;41cf
	pop af			;41d0
	ret			;41d1
sprites_16:		; Sprites de 16 x 16 si A = 1 (R#1, bit 1)
	push af			;41d2
	push bc			;41d3
	and 001h		;41d4
	rlca			;41d6
	ld b,a			;41d7
	ld a,(00007h)		;41d8   ; puerto del VDP para escribir
	inc a			;41db   ; el de los registros
	ld c,a			;41dc
	di			;41dd   ; sin interrupciones
	ld a,(0f3e0h)		;41de   ; 0xF3E0 copia de R#1
	and 0fdh		;41e1
	or b			;41e3
	ld (0f3e0h),a		;41e4   ; 0xF3E0 copia de R#1
	out (c),a		;41e7
	ld a,081h		;41e9   ; R#1
	out (c),a		;41eb
	ei			;41ed   ; ya pueden entrar interrupciones
	pop bc			;41ee
	pop af			;41ef
	ret			;41f0
sprites_dobles:		; Sprites ampliados si A = 1 (R#1, bit 0)
	push af			;41f1
	push bc			;41f2
	and 001h		;41f3
	ld b,a			;41f5
	ld a,(00007h)		;41f6   ; puerto del VDP para escribir
	inc a			;41f9   ; el de los registros
	ld c,a			;41fa
	di			;41fb   ; sin interrupciones
	ld a,(0f3e0h)		;41fc   ; 0xF3E0 copia de R#1
	and 0feh		;41ff
	or b			;4201
	ld (0f3e0h),a		;4202   ; 0xF3E0 copia de R#1
	out (c),a		;4205
	ld a,081h		;4207   ; R#1
	out (c),a		;4209
	ei			;420b   ; ya pueden entrar interrupciones
	pop bc			;420c
	pop af			;420d
	ret			;420e
sprites_si:		; Enciende los sprites (R#8, bit 1 a cero)
	push af			;420f
	push bc			;4210
	ld a,(00007h)		;4211   ; puerto del VDP para escribir
	inc a			;4214   ; el de los registros
	ld c,a			;4215
	di			;4216   ; sin interrupciones
	ld a,(0ffe7h)		;4217   ; 0xFFE7 copia de R#8
	and 0fdh		;421a
	ld (0ffe7h),a		;421c   ; 0xFFE7 copia de R#8
	out (c),a		;421f
	ld a,088h		;4221   ; R#8
	out (c),a		;4223
	ei			;4225   ; ya pueden entrar interrupciones
	pop bc			;4226
	pop af			;4227
	ret			;4228
sprites_no:		; Apaga los sprites (R#8, bit 1)
	push af			;4229
	push bc			;422a
	ld a,(00007h)		;422b   ; puerto del VDP para escribir
	inc a			;422e   ; el de los registros
	ld c,a			;422f
	di			;4230   ; sin interrupciones
	ld a,(0ffe7h)		;4231   ; 0xFFE7 copia de R#8
	or 002h		;4234
	ld (0ffe7h),a		;4236   ; 0xFFE7 copia de R#8
	out (c),a		;4239
	ld a,088h		;423b   ; R#8
	out (c),a		;423d
	ei			;423f   ; ya pueden entrar interrupciones
	pop bc			;4240
	pop af			;4241
	ret			;4242
tablas_sprites:		; Tablas de sprites de la pagina A: 0 en 0x1E, 1 en 0x1F
	push af			;4243
	push bc			;4244
	push hl			;4245
	ld hl,0abb5h		;4246   ; R#5, R#6 y R#11
	or a			;4249
	jr z,L_424F		;424a
	ld hl,0abbbh		;424c
L_424F:
	di			;424f   ; sin interrupciones
	ld a,(00007h)		;4250   ; puerto del VDP para escribir
	inc a			;4253   ; las de la pagina 1
	ld c,a			;4254
	ld b,006h		;4255   ; tres registros
	otir		;4257   ; a la VRAM, B bytes
	ei			;4259   ; ya pueden entrar interrupciones
	pop hl			;425a
	pop bc			;425b
	pop af			;425c
	ret			;425d
color_0:		; El color 0, solido si A = 1 (R#8, bit 5)
	push af			;425e
	push bc			;425f
	and 001h		;4260
	rrca			;4262
	rrca			;4263
	rrca			;4264
	ld b,a			;4265
	ld a,(00007h)		;4266   ; puerto del VDP para escribir
	inc a			;4269   ; el de los registros
	ld c,a			;426a
	di			;426b   ; sin interrupciones
	ld a,(0ffe7h)		;426c   ; 0xFFE7 copia de R#8
	and 0dfh		;426f
	or b			;4271
	ld (0ffe7h),a		;4272   ; 0xFFE7 copia de R#8
	out (c),a		;4275
	ld a,088h		;4277   ; R#8
	out (c),a		;4279
	ei			;427b   ; ya pueden entrar interrupciones
	pop bc			;427c
	pop af			;427d
	ret			;427e
pon_color:		; Color A de la paleta = HL
	push af			;427f
	push bc			;4280
	and 00fh		;4281
	ld b,a			;4283
	ld a,(00007h)		;4284   ; puerto del VDP para escribir
	inc a			;4287   ; el de los registros
	ld c,a			;4288
	di			;4289   ; sin interrupciones
	out (c),b		;428a   ; R#16
	ld a,090h		;428c
	out (c),a		;428e
	inc c			;4290   ; rojo y azul
	ld a,h			;4291
	and 077h		;4292
	out (c),a		;4294
	ld a,l			;4296
	and 007h		;4297   ; verde
	out (c),a		;4299
	ei			;429b   ; ya pueden entrar interrupciones
	pop bc			;429c
	pop af			;429d
	ret			;429e
manda_paleta:		; Los 16 colores de HL, al VDP
	push af			;429f
	push bc			;42a0
	push hl			;42a1
	ld a,(00007h)		;42a2   ; puerto del VDP para escribir
	inc a			;42a5   ; el de los registros
	ld c,a			;42a6
	xor a			;42a7
	di			;42a8   ; R#16 = 0
	out (c),a		;42a9
	ld a,090h		;42ab
	out (c),a		;42ad
	inc c			;42af
	ld b,020h		;42b0   ; 32 bytes
	otir		;42b2   ; a la VRAM, B bytes
	ei			;42b4   ; ya pueden entrar interrupciones
	pop hl			;42b5
	pop bc			;42b6
	pop af			;42b7
	ret			;42b8
pon_borde:		; Color del borde = A (R#7)
	push af			;42b9
	push bc			;42ba
	and 00fh		;42bb
	ld b,a			;42bd
	ld a,(00007h)		;42be   ; puerto del VDP para escribir
	inc a			;42c1   ; el de los registros
	ld c,a			;42c2
	di			;42c3   ; sin interrupciones
	out (c),b		;42c4   ; R#7
	ld a,087h		;42c6
	out (c),a		;42c8
	ei			;42ca   ; ya pueden entrar interrupciones
	pop bc			;42cb
	pop af			;42cc
	ret			;42cd
orden_vdp:		; Manda al VDP la orden de HL (R#32 a R#46)
	push af			;42ce
	push bc			;42cf
	push hl			;42d0
	ld a,(00007h)		;42d1   ; puerto del VDP para escribir
	inc a			;42d4   ; el de los registros
	ld c,a			;42d5
	di			;42d6   ; sin interrupciones
	ld a,020h		;42d7   ; R#17 = 32, con avance
	out (c),a		;42d9
	ld a,091h		;42db   ; R#17: seguidos
	out (c),a		;42dd
	inc c			;42df
	inc c			;42e0
	ld b,00fh		;42e1   ; los quince registros
	otir		;42e3   ; a la VRAM, B bytes
	ei			;42e5   ; ya pueden entrar interrupciones
	pop hl			;42e6
	pop bc			;42e7
	pop af			;42e8
	ret			;42e9
para_orden:		; Para la orden del VDP (R#46 = 0). No la llama nadie
	push af			;42ea
	push bc			;42eb
	ld a,(00007h)		;42ec   ; puerto del VDP para escribir
	inc a			;42ef   ; el de los registros
	ld c,a			;42f0   ; R#46
	di			;42f1   ; sin interrupciones
	xor a			;42f2
	out (c),a		;42f3
	ld a,0aeh		;42f5
	out (c),a		;42f7
	ei			;42f9   ; ya pueden entrar interrupciones
	pop bc			;42fa
	pop af			;42fb
	ret			;42fc
vram_escribe:		; Prepara el VDP para escribir en HL, primeros 64 KB
	push af			;42fd
	push bc			;42fe
	ld a,(00007h)		;42ff   ; puerto del VDP para escribir
	inc a			;4302   ; el de los registros
	ld c,a			;4303
	di			;4304   ; sin interrupciones
	xor a			;4305   ; R#45 = 0: VRAM del ordenador
	out (c),a		;4306
	ld a,0adh		;4308
	out (c),a		;430a
	ld a,h			;430c
	and 0c0h		;430d   ; A15 y A14
	rlca			;430f
	rlca			;4310
	out (c),a		;4311
	ld a,08eh		;4313   ; R#14
	out (c),a		;4315
	ld a,l			;4317
	out (c),a		;4318
	ld a,h			;431a
	and 03fh		;431b   ; bit 6: escribir
	or 040h		;431d
	out (c),a		;431f
	ei			;4321   ; ya pueden entrar interrupciones
	pop bc			;4322
	pop af			;4323
	ret			;4324
vram_escribe_alta:		; Lo mismo en los otros 64 KB
	push af			;4325
	push bc			;4326
	ld a,(00007h)		;4327   ; puerto del VDP para escribir
	inc a			;432a   ; el de los registros
	ld c,a			;432b
	di			;432c   ; sin interrupciones
	xor a			;432d
	out (c),a		;432e
	ld a,0adh		;4330
	out (c),a		;4332
	ld a,h			;4334
	and 0c0h		;4335
	rlca			;4337
	rlca			;4338
	or 004h		;4339   ; A16
	out (c),a		;433b
	ld a,08eh		;433d
	out (c),a		;433f
	ld a,l			;4341
	out (c),a		;4342
	ld a,h			;4344
	and 03fh		;4345
	or 040h		;4347
	out (c),a		;4349
	ei			;434b   ; ya pueden entrar interrupciones
	pop bc			;434c
	pop af			;434d
	ret			;434e
vram_lee:		; Prepara el VDP para leer de HL, primeros 64 KB
	push af			;434f
	push bc			;4350
	ld a,(00007h)		;4351   ; puerto del VDP para escribir
	inc a			;4354   ; el de los registros
	ld c,a			;4355
	di			;4356   ; sin interrupciones
	xor a			;4357
	out (c),a		;4358
	ld a,0adh		;435a
	out (c),a		;435c
	ld a,h			;435e
	and 0c0h		;435f
	rlca			;4361
	rlca			;4362
	out (c),a		;4363
	ld a,08eh		;4365   ; R#14
	out (c),a		;4367
	ld a,l			;4369
	out (c),a		;436a
	ld a,h			;436c
	and 03fh		;436d   ; sin bit 6: leer
	out (c),a		;436f
	ei			;4371   ; ya pueden entrar interrupciones
	pop bc			;4372
	pop af			;4373
	ret			;4374
vram_lee_alta:		; Lo mismo en los otros 64 KB
	push af			;4375
	push bc			;4376
	ld a,(00007h)		;4377   ; puerto del VDP para escribir
	inc a			;437a   ; el de los registros
	ld c,a			;437b
	di			;437c   ; sin interrupciones
	xor a			;437d
	out (c),a		;437e
	ld a,0adh		;4380
	out (c),a		;4382
	ld a,h			;4384
	and 0c0h		;4385
	rlca			;4387
	rlca			;4388
	or 004h		;4389   ; A16
	out (c),a		;438b   ; R#14
	ld a,08eh		;438d
	out (c),a		;438f
	ld a,l			;4391
	out (c),a		;4392
	ld a,h			;4394
	and 03fh		;4395
	out (c),a		;4397
	ei			;4399   ; ya pueden entrar interrupciones
	pop bc			;439a
	pop af			;439b
	ret			;439c
musica:		; Pone la musica A (0: calla), en los cuatro primeros canales
	di			;439d   ; sin interrupciones
	push af			;439e   ; se guarda todo
	push bc			;439f
	push de			;43a0
	push hl			;43a1
	push ix		;43a2
	push iy		;43a4
	call borra_musica		;43a6   ; borra los canales
	ld b,a			;43a9
	ld a,(0dc5ch)		;43aa   ; 0xDC5C canales que suenan: 7-4 musica, 3-0 efectos
	and 00fh		;43ad   ; fuera los de la musica
	ld (0dc5ch),a		;43af   ; 0xDC5C canales que suenan: 7-4 musica, 3-0 efectos
	ld a,b			;43b2
	ld c,080h		;43b3   ; bit del canal
	ld ix,0dacch		;43b5   ; 0xDACC canales de la musica
	or a			;43b9   ; 0: a callar
	jp nz,pon_pistas		;43ba   ; pon_pistas: Ocho bytes de la tabla 0xAAAD por cada musica
	ld a,0bfh		;43bd
	ld (0dc6ah),a		;43bf   ; 0xDC6A mezclador (R7)
	ld e,a			;43c2
	ld a,007h		;43c3
	call 00093h		;43c5   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	jp pistas_puestas		;43c8   ; pistas_puestas: Listo
pon_pistas:		; Ocho bytes de la tabla 0xAAAD por cada musica: cuatro pistas
	ld de,0aaadh		;43cb   ; tabla sonidos
	dec a			;43ce   ; desde 1
	ld l,a			;43cf
	ld h,000h		;43d0   ; el indice, en 16 bits
	add hl,hl			;43d2   ; por 8
	add hl,hl			;43d3
	add hl,hl			;43d4
	add hl,de			;43d5
	ld b,004h		;43d6   ; cuatro canales
pon_pista:		; Una pista
	ld a,(hl)			;43d8
	ld e,a			;43d9
	inc hl			;43da
	ld d,(hl)			;43db
	inc hl			;43dc
	or d			;43dd
	jp z,sin_pista		;43de   ; vacia?
	ld a,(0dc5ch)		;43e1   ; este canal suena
	or c			;43e4
	ld (0dc5ch),a		;43e5   ; 0xDC5C canales que suenan: 7-4 musica, 3-0 efectos
	push de			;43e8
	push ix		;43e9   ; la pila del canal, en su ficha
	pop iy		;43eb
	ld de,0001dh		;43ed
	add iy,de		;43f0
	push iy		;43f2   ; y donde empieza
	pop de			;43f4
	ld (ix+003h),e		;43f5   ; +0x03 pila (baja)
	ld (ix+002h),d		;43f8   ; +0x02 pila (alta)
	pop de			;43fb
sin_pista:		; Apunta la pista y va al canal siguiente
	srl c		;43fc
	ld (ix+001h),e		;43fe   ; donde empieza (o 0)
	ld (ix+000h),d		;4401   ; +0x00 pista (alta)
	ld de,00032h		;4404   ; una ficha: 0x32 bytes
	add ix,de		;4407   ; la siguiente
	djnz pon_pista		;4409   ; pon_pista: Una pista
pistas_puestas:		; Listo
	xor a			;440b
	ld (0dc5dh),a		;440c   ; 0xDC5D marcas del sonido
	ld a,001h		;440f   ; hay que mandar el mezclador
	ld (0dc5eh),a		;4411   ; 0xDC5E hay que escribir el mezclador
	pop iy		;4414
	pop ix		;4416
	pop hl			;4418   ; se recupera todo
	pop de			;4419
	pop bc			;441a
	pop af			;441b
	ei			;441c   ; ya pueden entrar interrupciones
	ret			;441d
ret_suelto_1:		; Un `ret` detras de otro. Nadie llega
	ret			;441e
efecto_directo:		; Pone el efecto A en los cuatro canales de efectos
	di			;441f   ; sin interrupciones
	push af			;4420   ; se guarda todo
	push bc			;4421
	push de			;4422
	push hl			;4423
	push ix		;4424
	push iy		;4426   ; borra los canales de efectos
	call borra_efectos		;4428   ; borra_efectos: Borra los cuatro canales de los efectos
	ld b,a			;442b
	ld a,(0dc5ch)		;442c   ; fuera los de efectos
	and 0f0h		;442f
	ld (0dc5ch),a		;4431   ; 0xDC5C canales que suenan: 7-4 musica, 3-0 efectos
	ld a,b			;4434
	ld c,008h		;4435
	ld ix,0db94h		;4437   ; 0xDB94 canales de los efectos
	or a			;443b
	jp nz,pon_pistas		;443c   ; pon_pistas: Ocho bytes de la tabla 0xAAAD por cada musica
	ld a,007h		;443f   ; mezclador: todo callado
	ld e,0bfh		;4441
	call 00093h		;4443   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	jp pistas_puestas		;4446   ; pistas_puestas: Listo
ret_suelto_2:		; Otro `ret` suelto. Nadie llega
	ret			;4449
arranca_sonido:		; Prepara el PSG y borra todos los canales
	di			;444a   ; sin interrupciones
	push af			;444b   ; se guarda todo
	push bc			;444c
	push de			;444d
	push hl			;444e
	push ix		;444f
	push iy		;4451
	call 00090h		;4453   ; BIOS GICINI - Initialises PSG and sets initial value for the PLAY statement | el PSG, como lo deja la BIOS
	di			;4456   ; sin interrupciones
	ld hl,0dacch		;4457   ; 0xDACC canales de la musica
	ld de,0dacdh		;445a   ; 0xDACD canales de la musica
	ld bc,001a6h		;445d   ; 423 bytes
	xor a			;4460
	ld (hl),a			;4461
	ldir		;4462
	ld a,0bfh		;4464   ; todo callado
	ld (0dc6ah),a		;4466   ; 0xDC6A mezclador (R7)
	pop iy		;4469
	pop ix		;446b
	pop hl			;446d   ; se recupera todo
	pop de			;446e
	pop bc			;446f
	pop af			;4470
	ei			;4471   ; ya pueden entrar interrupciones
	ret			;4472
canal_suena:		; En A, lo que hay en 0xDC5C + A. No la llama nadie
	push hl			;4473
	push de			;4474
	ld d,000h		;4475
	ld e,a			;4477
	ld hl,0dc5ch		;4478   ; 0xDC5C canales que suenan: 7-4 musica, 3-0 efectos
	add hl,de			;447b
	ld a,(hl)			;447c
	pop de			;447d
	pop hl			;447e
	ret			;447f
cuadro_de_musica:		; Un cuadro de musica: ocho canales y los registros del PSG
	ld a,(0dc5dh)		;4480   ; 0xDC5D marcas del sonido
	or a			;4483   ; en pausa?
	ret m			;4484
	ld a,001h		;4485
	ld (0dc62h),a		;4487   ; 0xDC62 bit del canal
	ld a,(0dc5ch)		;448a   ; 0xDC5C canales que suenan: 7-4 musica, 3-0 efectos
	ld ix,0dacch		;448d   ; 0xDACC canales de la musica
	ld b,002h		;4491   ; dos tandas: musica y efectos
tanda:		; Cuatro canales
	ld hl,0dc60h		;4493   ; 0xDC60 1 musica, 0 efectos
	ld (hl),b			;4496
	dec (hl)			;4497
	push bc			;4498
	ld b,004h		;4499   ; canales 0 a 3
	ld c,000h		;449b
un_canal:		; Un canal
	sla a		;449d   ; suena?
	push bc			;449f
	push af			;44a0
	ld a,c			;44a1
	ld (0dc5fh),a		;44a2   ; 0xDC5F canal del PSG
	call c,toca_canal		;44a5   ; lo toca
	ld hl,0dc62h		;44a8   ; 0xDC62 bit del canal
	sla (hl)		;44ab   ; su bit
	ld de,00032h		;44ad   ; la ficha siguiente
	add ix,de		;44b0
	pop af			;44b2
	pop bc			;44b3
	inc c			;44b4
	djnz un_canal		;44b5   ; un_canal: Un canal
	ld (hl),001h		;44b7   ; ahora, los efectos
	pop bc			;44b9
	djnz tanda		;44ba   ; tanda: Cuatro canales
	call al_psg		;44bc   ; a los registros
	ld a,(0dc5dh)		;44bf   ; 0xDC5D marcas del sonido
	and 040h		;44c2   ; ha acabado y hay que repetir?
	ld a,(0dc61h)		;44c4   ; (siempre 0: nadie lo escribe)
	jp nz,musica		;44c7   ; musica: Pone la musica A
	ret			;44ca

; ----------------------------------------------------------------------
; DATOS tonos: Periodo del PSG de las 96 notas, de grave a aguda (la primera,
;   0x0D5D)
;   0x44cb..0x458b  (192 bytes)
DATA_tonos:
	defw 00d5dh,00c9ch,00be7h,00b3ch,00a9bh,00a02h,00973h,0008eh,0086bh,007f2h,00780h,00714h	; 44cb
	defw 006afh,0064eh,005f4h,0059eh,0054eh,00501h,004bah,00476h,00436h,003f9h,003c0h,0038ah	; 44e3
	defw 00357h,00327h,002fah,002cfh,002a7h,00281h,0025dh,0023bh,0021bh,001fdh,001e0h,001c5h	; 44fb
	defw 001ach,00194h,0017dh,00168h,00153h,00140h,0012eh,0011dh,0010dh,000feh,000f0h,000e3h	; 4513
	defw 000d6h,000cah,000beh,000b4h,000aah,000a0h,00097h,0008fh,00087h,0007fh,00078h,00071h	; 452b
	defw 0006bh,00065h,0005fh,0005ah,00055h,00050h,0004ch,00047h,00043h,00040h,0003ch,00039h	; 4543
	defw 00035h,00032h,00030h,0002dh,0002ah,00028h,00026h,00024h,00022h,00020h,0001eh,0001ch	; 455b
	defw 0001bh,00019h,00018h,00016h,00015h,00014h,00013h,00012h,00011h,00010h,0000fh,0000eh	; 4573

; ----------------------------------------------------------------------
; DATOS duraciones: Cuadros de las figuras 0 a 12: de 96 a 1
;   0x458b..0x4598  (13 bytes)
DATA_duraciones:
	defb 060h,040h,030h,020h,018h,010h,00ch,008h,006h,004h,003h,002h,001h	; 458b  `@0 .........

; ======================================================================
; CODIGO 0x4598..0x4708  (368 bytes)
; ======================================================================


toca_canal:		; Un cuadro del canal IX
	ld l,(ix+001h)		;4598   ; +0x01 pista (baja)
	ld h,(ix+000h)		;459b   ; +0x00 pista (alta)
	push hl			;459e
	pop iy		;459f
	ld a,(ix+004h)		;45a1   ; +0x04 lo que le queda a la nota
	or a			;45a4
	call z,lee_orden		;45a5   ; se ha acabado la nota: la siguiente
	call avanza_nota		;45a8   ; avanza_nota: El compas
	call desliza		;45ab   ; desliza: Deslizamiento del tono
	call vibra		;45ae   ; vibra: Vibrato
	call pon_ruido		;45b1   ; pon_ruido: Quita del mezclador el ruido si no toca
	call pon_volumen		;45b4   ; al volumen
	jp abre_tono		;45b7   ; abre_tono: Pone el canal en el mezclador y lo calla si la nota se ha cortado
avanza_nota:		; El compas: cuando rebosa la fraccion, un paso menos de nota y de corte
	ld a,(ix+007h)		;45ba   ; +0x07 compas
	add a,(ix+006h)		;45bd   ; +0x06 fraccion del compas
	ld (ix+006h),a		;45c0   ; +0x06 fraccion del compas
	ret nc			;45c3   ; un paso cada vez que rebosa
	dec (ix+004h)		;45c4   ; +0x04 lo que le queda a la nota
	dec (ix+008h)		;45c7   ; +0x08 pasos hasta que se corta
	ret p			;45ca
	ld (ix+008h),000h		;45cb   ; no baja de cero
	ret			;45cf
pon_ruido:		; Quita del mezclador el ruido si no toca
	ld a,(0dc5fh)		;45d0   ; 0xDC5F canal del PSG
	cp 003h		;45d3   ; el canal 3 no es del PSG
	ret z			;45d5
	ld a,(0dc62h)		;45d6   ; 0xDC62 bit del canal
	sla a		;45d9   ; el bit del ruido
	sla a		;45db
	sla a		;45dd
	ld b,a			;45df
	ld hl,0dc6ah		;45e0   ; 0xDC6A mezclador (R7)
	or (hl)			;45e3
	ld (hl),a			;45e4
	ld a,b			;45e5   ; suena ruido?
	bit 0,(ix+00ah)		;45e6   ; +0x0A ruido puesto
	ret z			;45ea
	cpl			;45eb   ; fuera del mezclador
	and (hl)			;45ec
	ld (hl),a			;45ed
	ret			;45ee
ret_suelto_3:		; Otro `ret` suelto. Nadie llega
	ret			;45ef
pon_volumen:		; El volumen del canal, con su envolvente
	ld a,(0dc5fh)		;45f0   ; 0xDC5F canal del PSG
	cp 003h		;45f3
	ret z			;45f5
	bit 7,(ix+01ah)		;45f6   ; en silencio?
	ret nz			;45fa
	ld l,a			;45fb
	ld h,000h		;45fc   ; el indice, en 16 bits
	ld de,0dc6bh		;45fe   ; a su sitio
	add hl,de			;4601
	push hl			;4602
	pop bc			;4603
	ld a,(ix+01ah)		;4604   ; +0x1A volumen (bit 7: silencio)
	and 00fh		;4607
	ld (hl),a			;4609
	bit 0,(ix+00fh)		;460a   ; lleva envolvente?
	ret z			;460e
	ld l,(ix+010h)		;460f   ; +0x10 envolvente (baja)
	ld h,(ix+011h)		;4612   ; +0x11 envolvente (alta)
	ld e,(ix+012h)		;4615   ; +0x12 paso de la envolvente
	srl e		;4618   ; dos pasos en cada byte
	ld d,000h		;461a
	add hl,de			;461c
	ld a,(ix+012h)		;461d   ; +0x12 paso de la envolvente
	rrca			;4620
	ld a,(hl)			;4621
	jp c,pon_paso		;4622   ; el alto, el primero
	rrca			;4625
	rrca			;4626
	rrca			;4627
	rrca			;4628
pon_paso:		; El paso de la envolvente, de volumen
	and 00fh		;4629
	ld (bc),a			;462b
	ld a,(ix+012h)		;462c   ; +0x12 paso de la envolvente
	cp 03fh		;462f   ; se queda en el ultimo de 64
	ret z			;4631
	inc a			;4632
	ld (ix+012h),a		;4633   ; +0x12 paso de la envolvente
	ret			;4636
desliza:		; Deslizamiento del tono
	ld a,(0dc5fh)		;4637   ; 0xDC5F canal del PSG
	cp 003h		;463a
	ret z			;463c
	bit 0,(ix+018h)		;463d   ; puesto?
	ret z			;4641
	ld a,(ix+019h)		;4642   ; +0x19 deslizamiento: cuanto
	or a			;4645
	ld d,000h		;4646
	jp p,L_464D		;4648   ; con signo
	ld d,0ffh		;464b
L_464D:
	ld e,a			;464d
	ld l,(ix+01ch)		;464e   ; +0x1C tono (bajo)
	ld h,(ix+01bh)		;4651   ; +0x1B tono (alto)
	add hl,de			;4654
	ld (ix+01ch),l		;4655   ; +0x1C tono (bajo)
	ld (ix+01bh),h		;4658   ; el tono nuevo
	push hl			;465b
	pop bc			;465c
	ld a,(0dc5fh)		;465d   ; 0xDC5F canal del PSG
	add a,a			;4660
	ld l,a			;4661
	ld h,000h		;4662   ; el indice, en 16 bits
	ld de,0dc63h		;4664   ; 0xDC63 los registros del PSG
	add hl,de			;4667
	ld (hl),c			;4668
	inc hl			;4669
	ld (hl),b			;466a
	ret			;466b
vibra:		; Vibrato
	ld a,(0dc5fh)		;466c   ; 0xDC5F canal del PSG
	cp 003h		;466f
	ret z			;4671
	bit 0,(ix+013h)		;4672   ; puesto?
	ret z			;4676
	ld a,(ix+014h)		;4677   ; +0x14 vibrato: cuanto
	or a			;467a
	ld d,000h		;467b
	jp p,L_4682		;467d   ; con signo
	ld d,0ffh		;4680
L_4682:
	ld e,a			;4682
	ld l,(ix+01ch)		;4683   ; +0x1C tono (bajo)
	ld h,(ix+01bh)		;4686   ; +0x1B tono (alto)
	add hl,de			;4689
	ld (ix+01ch),l		;468a   ; +0x1C tono (bajo)
	ld (ix+01bh),h		;468d   ; +0x1B tono (alto)
	push hl			;4690
	pop bc			;4691
	ld a,(0dc5fh)		;4692   ; 0xDC5F canal del PSG
	add a,a			;4695
	ld l,a			;4696
	ld h,000h		;4697   ; el indice, en 16 bits
	ld de,0dc63h		;4699   ; 0xDC63 los registros del PSG
	add hl,de			;469c
	ld (hl),c			;469d
	inc hl			;469e
	ld (hl),b			;469f
	dec (ix+017h)		;46a0   ; cada tantos cuadros
	ret nz			;46a3
	ld a,(ix+016h)		;46a4   ; +0x16 vibrato: cada cuantos
	ld (ix+017h),a		;46a7   ; +0x17 vibrato: cuadros que faltan
	ld a,(ix+014h)		;46aa   ; +0x14 vibrato: cuanto
	neg		;46ad   ; cambia de lado
	ld (ix+014h),a		;46af   ; +0x14 vibrato: cuanto
	ret			;46b2
abre_tono:		; Pone el canal en el mezclador y lo calla si la nota se ha cortado
	ld a,(0dc5fh)		;46b3   ; 0xDC5F canal del PSG
	cp 003h		;46b6
	ret z			;46b8
	ld b,a			;46b9
	ld hl,0dc6ah		;46ba   ; 0xDC6A mezclador (R7)
	ld a,(0dc62h)		;46bd   ; el bit del tono
	cpl			;46c0
	and (hl)			;46c1
	ld (hl),a			;46c2
	ld a,(ix+008h)		;46c3   ; +0x08 pasos hasta que se corta
	or a			;46c6   ; corte agotado: volumen 0
	ret nz			;46c7
	ld hl,0dc6bh		;46c8   ; 0xDC6B los volumenes
	ld e,b			;46cb
	ld d,000h		;46cc
	add hl,de			;46ce
	ld (hl),a			;46cf
	ret			;46d0
lee_orden:		; Lee la pista: figuras, notas, volumenes y ordenes
	ld a,(iy+000h)		;46d1   ; +0x00 la orden
	cp 00dh		;46d4   ; 0 a 12: figura
	jp c,orden_figura		;46d6   ; orden_figura: Figura
	cp 06dh		;46d9   ; 13 a 0x6C: nota
	jp c,orden_nota		;46db   ; orden_nota: Nota
	cp 07dh		;46de   ; 0x6D a 0x7C: volumen
	jp c,orden_volumen		;46e0   ; orden_volumen: Volumen, 0 a 15
	cp 09dh		;46e3   ; 0x7D a 0x9C: ruido
	jp c,orden_ruido		;46e5   ; orden_ruido: Ruido de tono 0 a 31
	cp 0a1h		;46e8   ; 0x9D a 0xA0: corte
	jp c,orden_corte		;46ea   ; orden_corte: Corte
	cp 0ffh		;46ed   ; FFh: nada
	jp z,orden_nada		;46ef   ; orden_nada: FFh
	cp 0feh		;46f2   ; FEh: fin de la pista
	jp z,orden_fin		;46f4   ; orden_fin: Fin de la pista
	sub 0a1h		;46f7   ; 0xA1 y mas: orden
	cp 017h		;46f9
	ld l,a			;46fb
	ld h,000h		;46fc   ; el indice, en 16 bits
	ld de,04708h		;46fe   ; tabla ordenes_de_musica
	add hl,hl			;4701
	add hl,de			;4702
	ld e,(hl)			;4703   ; la palabra de la tabla
	inc hl			;4704
	ld d,(hl)			;4705
	ex de,hl			;4706
	jp (hl)			;4707   ; a la rutina de la orden

; ----------------------------------------------------------------------
; DATOS ordenes_de_musica: Rutina de cada orden de la musica, de 0xA1 a 0xB7
;   0x4708..0x4736  (46 bytes)
DATA_ordenes_de_musica:
	defw 04865h,04887h,04893h,0489fh,048a2h,048a5h,048a8h,048afh	; 4708
	defw 048b6h,048cdh,048d4h,048dbh,048e6h,048edh,048f4h,0490dh	; 4718
	defw 04916h,04970h,0498dh,04934h,04959h,04928h,049adh	; 4728

; ======================================================================
; CODIGO 0x4736..0x6000  (6346 bytes)
; ======================================================================


salta_3:		; Avanza tres y sigue leyendo
	inc iy		;4736
salta_2:		; Avanza dos y sigue leyendo
	inc iy		;4738
salta_1:		; Avanza uno y sigue leyendo
	inc iy		;473a
sigue:		; Avanza la orden y lee la siguiente
	inc iy		;473c
sigue_en_iy:		; Sigue leyendo en IY
	push iy		;473e
	pop hl			;4740
	ld (ix+001h),l		;4741   ; apunta por donde va
	ld (ix+000h),h		;4744   ; +0x00 pista (alta)
	jp lee_orden		;4747   ; lee_orden: Lee la pista
sigue_luego:		; Avanza la orden y espera al cuadro que toque
	inc iy		;474a
	push iy		;474c
	pop hl			;474e
	ld (ix+001h),l		;474f   ; +0x01 pista (baja)
	ld (ix+000h),h		;4752   ; +0x00 pista (alta)
	ret			;4755
orden_figura:		; Figura: lo que duran las notas que siguen
	ld l,a			;4756
	ld h,000h		;4757   ; el indice, en 16 bits
	ld de,0458bh		;4759   ; tabla duraciones
	add hl,de			;475c   ; la entrada que toca
	ld a,(hl)			;475d   ; lo que pone la tabla
	ld (ix+005h),a		;475e   ; +0x05 lo que dura cada nota
	jp sigue		;4761   ; sigue: Avanza la orden y lee la siguiente
orden_nota:		; Nota
	sub 00dh		;4764
	ld l,a			;4766
	ld h,000h		;4767   ; el indice, en 16 bits
	ld de,044cbh		;4769   ; tabla tonos
	add hl,hl			;476c
	add hl,de			;476d
	ld e,(hl)			;476e   ; la palabra de la tabla
	inc hl			;476f
	ld d,(hl)			;4770
	ld a,(0dc5fh)		;4771   ; 0xDC5F canal del PSG
	add a,a			;4774   ; dos bytes por canal
	ld l,a			;4775
	ld h,000h		;4776   ; el indice, en 16 bits
	ld bc,0dc63h		;4778   ; 0xDC63 los registros del PSG
	add hl,bc			;477b
	ld (hl),e			;477c
	ld (ix+01ch),e		;477d   ; +0x1C tono (bajo)
	inc hl			;4780
	ld (hl),d			;4781
	ld (ix+01bh),d		;4782   ; +0x1B tono (alto)
	xor a			;4785   ; la envolvente, desde el principio
	ld (ix+012h),a		;4786   ; +0x12 paso de la envolvente
	ld (ix+017h),a		;4789   ; +0x17 vibrato: cuadros que faltan
	ld a,(ix+005h)		;478c   ; +0x05 lo que dura cada nota
	ld (ix+004h),a		;478f   ; +0x04 lo que le queda a la nota
	ld d,a			;4792   ; el corte: tantos cuartos de la nota
	ld e,000h		;4793
	srl d		;4795
	rr e		;4797
	srl d		;4799
	rr e		;479b
	ld b,(ix+009h)		;479d   ; +0x09 corte: cuartos de nota, menos uno
	inc b			;47a0
	ld hl,00000h		;47a1   ; de 1 a 4 cuartos
L_47A4:
	add hl,de			;47a4
	djnz L_47A4		;47a5
	inc h			;47a7
	ld (ix+008h),h		;47a8   ; +0x08 pasos hasta que se corta
	ld a,(0dc62h)		;47ab   ; cuando se cortara
	cpl			;47ae
	ld b,a			;47af   ; abre el tono en el mezclador
	ld a,(0dc6ah)		;47b0   ; 0xDC6A mezclador (R7)
	and b			;47b3
	ld (0dc6ah),a		;47b4   ; 0xDC6A mezclador (R7)
	ld a,(ix+015h)		;47b7   ; +0x15 vibrato: cuanto, al empezar
	ld (ix+014h),a		;47ba   ; el vibrato, desde la mitad
	ld a,(ix+016h)		;47bd   ; +0x16 vibrato: cada cuantos
	srl a		;47c0
	ld (ix+017h),a		;47c2   ; +0x17 vibrato: cuadros que faltan
	res 7,(ix+01ah)		;47c5   ; ya no esta en silencio
	jp sigue_luego		;47c9   ; sigue_luego: Avanza la orden y espera al cuadro que toque
orden_volumen:		; Volumen, 0 a 15
	sub 06dh		;47cc
	ld b,a			;47ce
	ld a,(0dc5fh)		;47cf   ; 0xDC5F canal del PSG
	ld l,a			;47d2
	ld h,000h		;47d3   ; el indice, en 16 bits
	ld de,0dc6bh		;47d5   ; 0xDC6B los volumenes
	add hl,de			;47d8
	ld (hl),b			;47d9
	ld (ix+01ah),b		;47da   ; +0x1A volumen (bit 7: silencio)
	jp sigue		;47dd   ; sigue: Avanza la orden y lee la siguiente
orden_ruido:		; Ruido de tono 0 a 31
	sub 07dh		;47e0
	ld (0dc69h),a		;47e2   ; 0xDC69 tono del ruido
	xor a			;47e5
	ld (ix+012h),a		;47e6   ; +0x12 paso de la envolvente
	ld (ix+017h),a		;47e9   ; +0x17 vibrato: cuadros que faltan
	ld a,(ix+005h)		;47ec   ; +0x05 lo que dura cada nota
	ld (ix+004h),a		;47ef   ; +0x04 lo que le queda a la nota
	jp sigue_luego		;47f2   ; sigue_luego: Avanza la orden y espera al cuadro que toque
orden_corte:		; Corte: cuantos cuartos suena la nota
	sub 09dh		;47f5
	ld (ix+009h),a		;47f7   ; +0x09 corte: cuartos de nota, menos uno
	jp sigue		;47fa   ; sigue: Avanza la orden y lee la siguiente
orden_nada:		; FFh: nada
	jp sigue		;47fd   ; sigue: Avanza la orden y lee la siguiente
orden_fin:		; Fin de la pista: el canal se calla
	ld a,(0dc5fh)		;4800   ; 0xDC5F canal del PSG
	cp 003h		;4803
	jp z,L_4810		;4805
	ld a,(0dc62h)		;4808   ; 0xDC62 bit del canal
	ld hl,0dc6ah		;480b   ; cierra el tono
	or (hl)			;480e
	ld (hl),a			;480f
L_4810:
	ld a,(0dc60h)		;4810   ; musica o efecto?
	or a			;4813
	ld a,00fh		;4814
	jp nz,L_481B		;4816   ; fuera de los que suenan
	ld a,0f0h		;4819
L_481B:
	ld hl,0dc5ch		;481b   ; 0xDC5C canales que suenan: 7-4 musica, 3-0 efectos
	and (hl)			;481e
	ld (hl),a			;481f   ; sin ruido, envolvente, vibrato ni deslizamiento
	res 0,(ix+00ah)		;4820   ; +0x0A ruido puesto
	res 0,(ix+00bh)		;4824   ; +0x0B marca sin lector
	res 0,(ix+00fh)		;4828   ; +0x0F envolvente puesta
	res 0,(ix+013h)		;482c   ; +0x13 vibrato puesto
	res 0,(ix+018h)		;4830   ; +0x18 deslizamiento puesto
	ld a,001h		;4834
	ld (0dc5eh),a		;4836   ; 0xDC5E hay que escribir el mezclador
	ld a,(0dc5ch)		;4839   ; los que quedan, de musica o de efectos
	ld b,a			;483c
	rrca			;483d
	rrca			;483e
	rrca			;483f
	rrca			;4840
	or b			;4841
	and 0e0h		;4842
	rla			;4844
	rr b		;4845
	rla			;4847
	rr b		;4848
	rla			;484a
	rr b		;484b
	ld a,b			;484d
	and 0e0h		;484e
	rra			;4850   ; a los tres bits bajos del mezclador
	rra			;4851
	rra			;4852
	rra			;4853
	rra			;4854
	cpl			;4855
	and 007h		;4856
	ld b,a			;4858
	ld a,(0dc6ah)		;4859   ; 0xDC6A mezclador (R7)
	and 0f8h		;485c
	or b			;485e
	ld (0dc6ah),a		;485f   ; 0xDC6A mezclador (R7)
	jp sigue_luego		;4862   ; sigue_luego: Avanza la orden y espera al cuadro que toque
orden_silencio:		; A1h: un silencio
	ld a,(0dc5fh)		;4865   ; 0xDC5F canal del PSG
	cp 003h		;4868
	ret z			;486a
	ld hl,0dc6bh		;486b   ; 0xDC6B los volumenes
	ld e,a			;486e   ; volumen a cero
	ld d,000h		;486f
	add hl,de			;4871
	ld (hl),d			;4872
	xor a			;4873
	ld (ix+012h),a		;4874   ; +0x12 paso de la envolvente
	ld (ix+017h),a		;4877   ; +0x17 vibrato: cuadros que faltan
	set 7,(ix+01ah)		;487a   ; en silencio
	ld a,(ix+005h)		;487e   ; +0x05 lo que dura cada nota
	ld (ix+004h),a		;4881   ; +0x04 lo que le queda a la nota
	jp sigue_luego		;4884   ; sigue_luego: Avanza la orden y espera al cuadro que toque
orden_ruido_si:		; A2h: suena ruido
	set 0,(ix+00ah)		;4887   ; +0x0A ruido puesto
	ld a,001h		;488b
	ld (0dc5eh),a		;488d   ; 0xDC5E hay que escribir el mezclador
	jp sigue		;4890   ; sigue: Avanza la orden y lee la siguiente
orden_ruido_no:		; A3h: deja de sonar ruido
	res 0,(ix+00ah)		;4893   ; +0x0A ruido puesto
	ld a,001h		;4897
	ld (0dc5eh),a		;4899   ; 0xDC5E hay que escribir el mezclador
	jp sigue		;489c   ; sigue: Avanza la orden y lee la siguiente
orden_a4:		; A4h: nada
	jp sigue		;489f   ; sigue: Avanza la orden y lee la siguiente
orden_a5:		; A5h: nada
	jp sigue		;48a2   ; sigue: Avanza la orden y lee la siguiente
orden_a6:		; A6h: se salta dos datos
	jp salta_3		;48a5   ; salta_3: Avanza tres y sigue leyendo
orden_env_si:		; A7h: con envolvente
	set 0,(ix+00fh)		;48a8   ; +0x0F envolvente puesta
	jp sigue		;48ac   ; sigue: Avanza la orden y lee la siguiente
orden_env_no:		; A8h: sin envolvente
	res 0,(ix+00fh)		;48af   ; +0x0F envolvente puesta
	jp sigue		;48b3   ; sigue: Avanza la orden y lee la siguiente
orden_envolvente:		; A9h n: envolvente n, 32 bytes en 0xB000 del banco 0x0B
	ld l,(iy+001h)		;48b6   ; +0x01 su primer dato
	dec l			;48b9   ; desde 1
	ld h,000h		;48ba
	ld de,0b000h		;48bc
	add hl,hl			;48bf   ; por 16
	add hl,hl			;48c0
	add hl,hl			;48c1
	add hl,hl			;48c2
	add hl,de			;48c3
	ld (ix+010h),l		;48c4   ; +0x10 envolvente (baja)
	ld (ix+011h),h		;48c7   ; +0x11 envolvente (alta)
	jp salta_1		;48ca   ; salta_1: Avanza uno y sigue leyendo
orden_desliza_si:		; AAh: con deslizamiento
	set 0,(ix+018h)		;48cd   ; +0x18 deslizamiento puesto
	jp sigue		;48d1   ; sigue: Avanza la orden y lee la siguiente
orden_desliza_no:		; ABh: sin deslizamiento
	res 0,(ix+018h)		;48d4   ; +0x18 deslizamiento puesto
	jp sigue		;48d8   ; sigue: Avanza la orden y lee la siguiente
orden_desliza:		; ACh n: cuanto se desliza
	ld a,(iy+001h)		;48db   ; +0x01 su primer dato
	neg		;48de   ; el PSG va al reves: mas periodo, mas grave
	ld (ix+019h),a		;48e0   ; +0x19 deslizamiento: cuanto
	jp salta_1		;48e3   ; salta_1: Avanza uno y sigue leyendo
orden_vibra_si:		; ADh: con vibrato
	set 0,(ix+013h)		;48e6   ; +0x13 vibrato puesto
	jp sigue		;48ea   ; sigue: Avanza la orden y lee la siguiente
orden_vibra_no:		; AEh: sin vibrato
	res 0,(ix+013h)		;48ed   ; +0x13 vibrato puesto
	jp sigue		;48f1   ; sigue: Avanza la orden y lee la siguiente
orden_vibra:		; AFh n m: vibrato de n, cada m cuadros
	ld a,(iy+001h)		;48f4   ; +0x01 su primer dato
	neg		;48f7   ; cambia de signo
	ld (ix+014h),a		;48f9   ; +0x14 vibrato: cuanto
	ld (ix+015h),a		;48fc   ; +0x15 vibrato: cuanto, al empezar
	ld a,(iy+002h)		;48ff   ; +0x02 su segundo dato
	ld (ix+016h),a		;4902   ; +0x16 vibrato: cada cuantos
	srl a		;4905
	ld (ix+017h),a		;4907   ; +0x17 vibrato: cuadros que faltan
	jp salta_2		;490a   ; salta_2: Avanza dos y sigue leyendo
orden_compas:		; B0h n: compas: n / 256 pasos por cuadro
	ld a,(iy+001h)		;490d   ; +0x01 su primer dato
	ld (ix+007h),a		;4910   ; +0x07 compas
	jp salta_1		;4913   ; salta_1: Avanza uno y sigue leyendo
orden_aviso:		; B1h: pide repetir, si 0xDC61 no es 0
	ld a,(0dc61h)		;4916   ; 0xDC61 sin escritor: siempre 0
	or a			;4919   ; es cero?
	jp z,sigue		;491a   ; sigue: Avanza la orden y lee la siguiente
	ld a,(0dc5dh)		;491d   ; 0xDC5D marcas del sonido
	or 040h		;4920
	ld (0dc5dh),a		;4922   ; 0xDC5D marcas del sonido
	jp sigue		;4925   ; sigue: Avanza la orden y lee la siguiente
orden_ve:		; B6h: sigue en otra direccion
	ld l,(iy+001h)		;4928   ; +0x01 su primer dato
	ld h,(iy+002h)		;492b   ; +0x02 su segundo dato
	push hl			;492e
	pop iy		;492f
	jp sigue_en_iy		;4931   ; sigue_en_iy: Sigue leyendo en IY
orden_llama:		; B4h: va a otra direccion y luego vuelve
	push iy		;4934
	pop de			;4936
	inc de			;4937
	inc de			;4938   ; la vuelta, detras de los dos datos
	inc de			;4939
	ld l,(ix+003h)		;493a   ; +0x03 pila (baja)
	ld h,(ix+002h)		;493d   ; +0x02 pila (alta)
	ld (hl),e			;4940
	inc hl			;4941   ; a la pila del canal
	ld (hl),d			;4942
	inc hl			;4943
	ld (hl),000h		;4944   ; un cero de tope
	inc hl			;4946
	ld (ix+003h),l		;4947   ; +0x03 pila (baja)
	ld (ix+002h),h		;494a   ; +0x02 pila (alta)
	ld l,(iy+001h)		;494d   ; +0x01 su primer dato
	ld h,(iy+002h)		;4950   ; +0x02 su segundo dato
	push hl			;4953
	pop iy		;4954
	jp sigue_en_iy		;4956   ; sigue_en_iy: Sigue leyendo en IY
orden_vuelve:		; B5h: vuelve
	ld l,(ix+003h)		;4959   ; +0x03 pila (baja)
	ld h,(ix+002h)		;495c   ; +0x02 pila (alta)
	dec hl			;495f
	dec hl			;4960
	ld d,(hl)			;4961
	dec hl			;4962
	ld e,(hl)			;4963
	ld (ix+003h),l		;4964   ; +0x03 pila (baja)
	ld (ix+002h),h		;4967   ; +0x02 pila (alta)
	push de			;496a
	pop iy		;496b
	jp sigue_en_iy		;496d   ; sigue_en_iy: Sigue leyendo en IY
orden_repite:		; B2h n: repite n veces lo que sigue
	push iy		;4970
	pop de			;4972
	inc de			;4973
	inc de			;4974
	ld l,(ix+003h)		;4975   ; +0x03 pila (baja)
	ld h,(ix+002h)		;4978   ; +0x02 pila (alta)
	ld (hl),e			;497b
	inc hl			;497c
	ld (hl),d			;497d
	inc hl			;497e
	ld a,(iy+001h)		;497f   ; cuantas veces
	ld (hl),a			;4982
	inc hl			;4983
	ld (ix+003h),l		;4984   ; +0x03 pila (baja)
	ld (ix+002h),h		;4987   ; +0x02 pila (alta)
	jp salta_1		;498a   ; salta_1: Avanza uno y sigue leyendo
orden_fin_repite:		; B3h: hasta aqui se repite
	ld l,(ix+003h)		;498d   ; +0x03 pila (baja)
	ld h,(ix+002h)		;4990   ; +0x02 pila (alta)
	dec hl			;4993
	dec (hl)			;4994   ; una menos
	jp z,repetido		;4995   ; repetido: Ya no quedan
	dec hl			;4998
	ld d,(hl)			;4999
	dec hl			;499a
	ld e,(hl)			;499b
	push de			;499c
	pop iy		;499d
	jp sigue_en_iy		;499f   ; sigue_en_iy: Sigue leyendo en IY
repetido:		; Ya no quedan: la quita de la pila
	dec hl			;49a2
	dec hl			;49a3
	ld (ix+003h),l		;49a4   ; +0x03 pila (baja)
	ld (ix+002h),h		;49a7   ; +0x02 pila (alta)
	jp sigue		;49aa   ; sigue: Avanza la orden y lee la siguiente
orden_figura_doble:		; B7h a b: figura suma de dos
	ld a,(iy+001h)		;49ad   ; +0x01 su primer dato
	ld l,a			;49b0
	ld h,000h		;49b1   ; el indice, en 16 bits
	ld de,0458bh		;49b3   ; tabla duraciones
	add hl,de			;49b6   ; la entrada que toca
	ld a,(hl)			;49b7   ; lo que pone la tabla
	ld (ix+005h),a		;49b8   ; +0x05 lo que dura cada nota
	ld a,(iy+002h)		;49bb   ; +0x02 su segundo dato
	ld l,a			;49be
	ld h,000h		;49bf   ; el indice, en 16 bits
	add hl,de			;49c1
	ld a,(hl)			;49c2
	add a,(ix+005h)		;49c3   ; +0x05 lo que dura cada nota
	ld (ix+005h),a		;49c6   ; +0x05 lo que dura cada nota
	jp salta_2		;49c9   ; salta_2: Avanza dos y sigue leyendo
al_psg:		; Los once registros, al PSG
	ld a,(0dc6ah)		;49cc   ; 0xDC6A mezclador (R7)
	ld hl,0dc6bh		;49cf   ; 0xDC6B los volumenes
	ld c,000h		;49d2   ; canales sin tono: volumen a cero
	ld b,003h		;49d4
L_49D6:
	rrca			;49d6
	jp nc,al_psg_otro		;49d7   ; al_psg_otro: El siguiente
	ld (hl),c			;49da
al_psg_otro:		; El siguiente
	inc hl			;49db
	djnz L_49D6		;49dc
	xor a			;49de
	ld b,007h		;49df
	ld hl,0dc63h		;49e1   ; R0 a R6
al_psg_tonos:		; Uno
	ld e,(hl)			;49e4
	call 00093h		;49e5   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	inc a			;49e8
	inc hl			;49e9
	djnz al_psg_tonos		;49ea   ; al_psg_tonos: Uno
	ld e,(hl)			;49ec
	ld a,(0dc5eh)		;49ed   ; 0xDC5E hay que escribir el mezclador
	or a			;49f0
	ld a,007h		;49f1   ; el mezclador, solo si ha cambiado
	call nz,00093h		;49f3   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	inc hl			;49f6
	inc a			;49f7
	ld b,003h		;49f8   ; R8 a R10
al_psg_volumenes:		; Uno
	ld e,(hl)			;49fa
	call 00093h		;49fb   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	inc a			;49fe
	inc hl			;49ff
	djnz al_psg_volumenes		;4a00   ; al_psg_volumenes: Uno
	ld a,0bfh		;4a02   ; mezclador cerrado hasta el cuadro siguiente
	ld (0dc6ah),a		;4a04   ; 0xDC6A mezclador (R7)
	xor a			;4a07
	ld (0dc5eh),a		;4a08   ; 0xDC5E hay que escribir el mezclador
	ret			;4a0b
borra_musica:		; Borra los cuatro canales de la musica
	ld hl,0dacch		;4a0c   ; 0xDACC canales de la musica
	ld de,0dacdh		;4a0f   ; 0xDACD canales de la musica
	ld bc,000c7h		;4a12
	ld (hl),000h		;4a15
	ldir		;4a17
	ret			;4a19
borra_efectos:		; Borra los cuatro canales de los efectos
	ld hl,0db94h		;4a1a   ; 0xDB94 canales de los efectos
	ld de,0db95h		;4a1d   ; 0xDB95 canales de los efectos
	ld bc,000c7h		;4a20
	ld (hl),000h		;4a23
	ldir		;4a25
	ret			;4a27
gancho_musica:		; Gancho de la interrupcion: solo musica (0x4AC4)
	push af			;4a28
	push hl			;4a29
	di			;4a2a   ; sin interrupciones
	ld a,0c3h		;4a2b   ; `jp`
	ld hl,interrupcion_corta		;4a2d
	ld (0fd9ah),a		;4a30   ; 0xFD9A H.KEYI
	ld (0fd9bh),hl		;4a33   ; 0xFD9B a donde salta H.KEYI
	ei			;4a36   ; ya pueden entrar interrupciones
	pop hl			;4a37
	pop af			;4a38
	ret			;4a39
gancho_entero:		; Gancho de la interrupcion: pagina, linea, paleta y musica (0x4A64)
	push af			;4a3a
	push hl			;4a3b
	di			;4a3c   ; sin interrupciones
	ld a,0c3h		;4a3d
	ld hl,interrupcion		;4a3f
	ld (0fd9ah),a		;4a42   ; 0xFD9A H.KEYI
	ld (0fd9bh),hl		;4a45   ; 0xFD9B a donde salta H.KEYI
	ei			;4a48   ; ya pueden entrar interrupciones
	pop hl			;4a49
	pop af			;4a4a
	ret			;4a4b
pon_musica:		; Calla y pone la musica A
	push af			;4a4c
	xor a			;4a4d
	call musica		;4a4e   ; musica: Pone la musica A
	call banco_casa		;4a51   ; banco_casa: Banco 3 en 0xA000, apuntado
	pop af			;4a54
	jp musica		;4a55   ; musica: Pone la musica A
efecto:		; Calla el efecto que haya y pone el A
	push af			;4a58
	xor a			;4a59
	call efecto_directo		;4a5a   ; efecto_directo: Pone el efecto A en los cuatro canales de efectos
	call banco_casa		;4a5d   ; banco_casa: Banco 3 en 0xA000, apuntado
	pop af			;4a60
	jp efecto_directo		;4a61   ; efecto_directo: Pone el efecto A en los cuatro canales de efectos
interrupcion:		; La interrupcion entera
	ld a,003h		;4a64   ; banco 3
	ld (07800h),a		;4a66
	di			;4a69   ; sin interrupciones
	ld a,(00007h)		;4a6a   ; puerto del VDP para escribir
	ld c,a			;4a6d   ; en C
	inc c			;4a6e
	ld a,002h		;4a6f   ; S#2
	out (c),a		;4a71
	ld a,08fh		;4a73
	out (c),a		;4a75
	ld a,(00006h)		;4a77   ; puerto del VDP para leer
	inc a			;4a7a   ; el de estado
	ld c,a			;4a7b
	in a,(c)		;4a7c
	and 001h		;4a7e   ; bit 0: el VDP sigue con una orden
	ld (0d478h),a		;4a80   ; 0xD478 el VDP, ocupado
	ld a,(00007h)		;4a83   ; puerto del VDP para escribir
	ld c,a			;4a86   ; en C
	inc c			;4a87
	xor a			;4a88
	out (c),a		;4a89   ; S#0
	ld a,08fh		;4a8b
	out (c),a		;4a8d
	ld a,(00006h)		;4a8f   ; puerto del VDP para leer
	ld c,a			;4a92   ; en C
	inc c			;4a93
	in a,(c)		;4a94   ; lee S#0 y quita el aviso
	ld a,(0d473h)		;4a96   ; hay dibujo nuevo que ensenar?
	or a			;4a99
	jr z,L_4AB4		;4a9a
	ld a,(0d479h)		;4a9c   ; 0xD479 pagina que se ve
	xor 001h		;4a9f   ; cambia de pagina
	call ve_pagina		;4aa1   ; ve_pagina: Ensenia la pagina A
	call tablas_sprites		;4aa4   ; tablas_sprites: Tablas de sprites de la pagina A
	ld (0d479h),a		;4aa7   ; 0xD479 pagina que se ve
	ld a,(0dc93h)		;4aaa   ; 0xDC93 linea en que empieza la pantalla
	call pon_scroll		;4aad   ; la linea en que empieza
	xor a			;4ab0
	ld (0d473h),a		;4ab1   ; 0xD473 pide cambiar de pagina
L_4AB4:
	ld a,(0d49ah)		;4ab4   ; hay paleta que mandar?
	or a			;4ab7
	jr z,interrupcion_corta		;4ab8   ; interrupcion_corta: Lo que se hace siempre
	ld hl,0d47ah		;4aba   ; 0xD47A la paleta puesta
	call manda_paleta		;4abd   ; manda_paleta: Los 16 colores de HL, al VDP
	xor a			;4ac0
	ld (0d49ah),a		;4ac1   ; 0xD49A pide mandar la paleta
interrupcion_corta:		; Lo que se hace siempre: la musica y la cuenta
	di			;4ac4   ; sin interrupciones
	ld a,(00007h)		;4ac5   ; puerto del VDP para escribir
	ld c,a			;4ac8   ; en C
	inc c			;4ac9
	xor a			;4aca
	out (c),a		;4acb
	ld a,08fh		;4acd
	out (c),a		;4acf
	ld a,(00006h)		;4ad1   ; puerto del VDP para leer
	ld c,a			;4ad4   ; en C
	inc c			;4ad5
	in a,(c)		;4ad6   ; lee S#0
	ld a,00bh		;4ad8   ; la musica esta en el banco 0x0B
	ld (07800h),a		;4ada
	call cuadro_de_musica		;4add   ; cuadro_de_musica: Un cuadro de musica
	ld a,(0c01eh)		;4ae0   ; el banco que habia
	ld (07800h),a		;4ae3
	ld hl,0dc92h		;4ae6   ; una mas
	inc (hl)			;4ae9
	pop af			;4aea   ; lo que guardo la BIOS al entrar
	pop ix		;4aeb
	pop iy		;4aed
	pop af			;4aef
	pop bc			;4af0
	pop de			;4af1
	pop hl			;4af2
	ex af,af'			;4af3
	exx			;4af4
	pop af			;4af5
	pop bc			;4af6
	pop de			;4af7
	pop hl			;4af8
	ei			;4af9   ; ya pueden entrar interrupciones
	reti		;4afa
casilla_robot:		; Monta la casilla HL (0 a 1023) de los robots y su espejo
	push af			;4afc
	push hl			;4afd
	ld a,h			;4afe
	srl a		;4aff   ; bancos 7 y 8: 512 casillas por banco
	add a,007h		;4b01
	call pon_banco		;4b03   ; pon_banco: Banco A en 0xA000, apuntado
	ld a,h			;4b06
	and 001h		;4b07
	ld h,a			;4b09   ; el resto
	call monta_casilla		;4b0a   ; monta_casilla: Monta en 0xC01F la casilla HL del banco puesto
	call espejo_casilla		;4b0d   ; espejo_casilla: El espejo de 0xC01F, en 0xC03F
	call banco_casa		;4b10   ; banco_casa: Banco 3 en 0xA000, apuntado
	pop hl			;4b13
	pop af			;4b14
	ret			;4b15
letra:		; Pinta la letra A en la columna H, fila L. Los signos de las sonoras van en la fila de encima
	push af			;4b16   ; se guarda todo
	push bc			;4b17
	push de			;4b18
	push hl			;4b19
	push af			;4b1a
	ld a,006h		;4b1b   ; banco 0x06
	call pon_banco		;4b1d   ; las letras estan en el banco 6
	pop af			;4b20
	ex de,hl			;4b21
	push de			;4b22
	dec e			;4b23
	cp 0b0h		;4b24   ; una fila mas arriba
	ld hl,00148h		;4b26   ; B0h y mas: con circulito (pa, pi, pu...)
	jr c,con_comillas		;4b29   ; con_comillas: 70h a AFh
	call monta_casilla		;4b2b   ; monta_casilla: Monta en 0xC01F la casilla HL del banco puesto
	ld hl,0c01fh		;4b2e   ; 0xC01F la casilla montada (32 bytes)
	call pinta_casilla		;4b31   ; el circulito, encima
	sub 080h		;4b34   ; y la letra sin el
	jr pinta_letra		;4b36   ; pinta_letra: La letra
con_comillas:		; 70h a AFh: con dos rayitas (ga, gi, gu...)
	cp 070h		;4b38
	ld hl,00147h		;4b3a
	jr c,pinta_letra		;4b3d   ; pinta_letra: La letra
	call monta_casilla		;4b3f   ; monta_casilla: Monta en 0xC01F la casilla HL del banco puesto
	ld hl,0c01fh		;4b42   ; 0xC01F la casilla montada (32 bytes)
	call pinta_casilla		;4b45   ; pinta_casilla: Los 32 bytes de HL, en la columna D, fila E
	sub 040h		;4b48   ; la letra sin ellas
pinta_letra:		; La letra
	pop de			;4b4a
	ld l,a			;4b4b
	ld h,000h		;4b4c   ; el indice, en 16 bits
	ld bc,000e0h		;4b4e   ; desde la casilla 0xE0
	add hl,bc			;4b51
	call monta_casilla		;4b52   ; monta_casilla: Monta en 0xC01F la casilla HL del banco puesto
	ld hl,0c01fh		;4b55   ; 0xC01F la casilla montada (32 bytes)
	call pinta_casilla		;4b58   ; pinta_casilla: Los 32 bytes de HL, en la columna D, fila E
	call banco_casa		;4b5b   ; banco_casa: Banco 3 en 0xA000, apuntado
	pop hl			;4b5e   ; se recupera todo
	pop de			;4b5f
	pop bc			;4b60
	pop af			;4b61
	ret			;4b62
pinta_casilla:		; Los 32 bytes de HL, en la columna D, fila E (0 a 127: cuatro paginas de 32)
	push af			;4b63   ; se guarda todo
	push bc			;4b64
	push de			;4b65
	push hl			;4b66
	ld a,e			;4b67
	cp 040h		;4b68   ; paginas 0 y 1, o 2 y 3?
	jr nc,pinta_casilla_alta		;4b6a   ; pinta_casilla_alta: Lo mismo en las paginas 2 y 3
	add a,a			;4b6c
	add a,a			;4b6d
	ld h,a			;4b6e
	ld a,d			;4b6f
	add a,a			;4b70
	add a,a			;4b71
	ld l,a			;4b72
	pop de			;4b73
	push de			;4b74
	ld a,(00007h)		;4b75   ; puerto del VDP para escribir
	ld c,a			;4b78   ; en C
	ld b,008h		;4b79   ; ocho lineas
pinta_casilla_linea:		; Una linea
	push bc			;4b7b
	call vram_escribe_ya		;4b7c   ; vram_escribe_ya: Deja solo la musica en la interrupcion y prepara la escritura en HL
	ex de,hl			;4b7f
	ld b,004h		;4b80   ; cuatro bytes: ocho puntos
	otir		;4b82   ; a la VRAM, B bytes
	ex de,hl			;4b84
	ld bc,00080h		;4b85   ; una linea: 128 bytes
	add hl,bc			;4b88   ; ocho puntos mas abajo
	pop bc			;4b89
	djnz pinta_casilla_linea		;4b8a   ; pinta_casilla_linea: Una linea
	call gancho_entero		;4b8c   ; gancho_entero: Gancho de la interrupcion
	pop hl			;4b8f   ; se recupera todo
	pop de			;4b90
	pop bc			;4b91
	pop af			;4b92
	ret			;4b93
pinta_casilla_alta:		; Lo mismo en las paginas 2 y 3
	sub 040h		;4b94
	add a,a			;4b96
	add a,a			;4b97
	ld h,a			;4b98
	ld a,d			;4b99
	add a,a			;4b9a
	add a,a			;4b9b
	ld l,a			;4b9c
	pop de			;4b9d
	push de			;4b9e
	ld a,(00007h)		;4b9f   ; puerto del VDP para escribir
	ld c,a			;4ba2   ; en C
	ld b,008h		;4ba3   ; ocho lineas
pinta_casilla_alta_linea:		; Una linea
	push bc			;4ba5
	call vram_escribe_alta_ya		;4ba6   ; vram_escribe_alta_ya: Lo mismo en los segundos 64 KB
	ex de,hl			;4ba9
	ld b,004h		;4baa   ; cuatro bytes: ocho puntos
	otir		;4bac   ; a la VRAM, B bytes
	ex de,hl			;4bae
	ld bc,00080h		;4baf   ; una linea: 128 bytes
	add hl,bc			;4bb2   ; ocho puntos mas abajo
	pop bc			;4bb3
	djnz pinta_casilla_alta_linea		;4bb4   ; pinta_casilla_alta_linea: Una linea
	call gancho_entero		;4bb6   ; gancho_entero: Gancho de la interrupcion
	pop hl			;4bb9   ; se recupera todo
	pop de			;4bba
	pop bc			;4bbb
	pop af			;4bbc
	ret			;4bbd
espejo_casilla:		; El espejo de 0xC01F, en 0xC03F
	push af			;4bbe   ; se guarda todo
	push bc			;4bbf
	push de			;4bc0
	push hl			;4bc1
	ld hl,0c01fh		;4bc2   ; 0xC01F la casilla montada (32 bytes)
	ld (0c01ch),hl		;4bc5   ; 0xC01C de paso: otra direccion
	ld hl,0c042h		;4bc8   ; desde el final de la fila
	ld (0c01ah),hl		;4bcb   ; 0xC01A de paso: una direccion
	ld b,008h		;4bce   ; ocho filas
espejo_fila:		; Una fila
	push bc			;4bd0
	ld hl,(0c01ch)		;4bd1   ; 0xC01C de paso: otra direccion
	ld de,(0c01ah)		;4bd4   ; 0xC01A de paso: una direccion
	ld b,004h		;4bd8
espejo_par:		; Dos puntos: se cambian de sitio
	ld a,(hl)			;4bda
	and 0f0h		;4bdb
	srl a		;4bdd   ; entre 8
	srl a		;4bdf
	srl a		;4be1
	srl a		;4be3
	ld c,a			;4be5
	ld a,(hl)			;4be6
	and 00fh		;4be7
	sla a		;4be9
	sla a		;4beb
	sla a		;4bed
	sla a		;4bef
	or c			;4bf1
	ld (de),a			;4bf2
	inc hl			;4bf3
	dec de			;4bf4
	djnz espejo_par		;4bf5   ; espejo_par: Dos puntos
	ld de,00004h		;4bf7
	ld hl,(0c01ch)		;4bfa   ; 0xC01C de paso: otra direccion
	add hl,de			;4bfd
	ld (0c01ch),hl		;4bfe   ; 0xC01C de paso: otra direccion
	ld hl,(0c01ah)		;4c01   ; 0xC01A de paso: una direccion
	add hl,de			;4c04   ; la fila siguiente
	ld (0c01ah),hl		;4c05   ; 0xC01A de paso: una direccion
	pop bc			;4c08
	djnz espejo_fila		;4c09   ; espejo_fila: Una fila
	pop hl			;4c0b   ; se recupera todo
	pop de			;4c0c
	pop bc			;4c0d
	pop af			;4c0e
	ret			;4c0f
monta_casilla:		; Monta en 0xC01F la casilla HL del banco puesto: 16 bytes de dibujo y 2 con sus cuatro colores
	push af			;4c10   ; se guarda todo
	push bc			;4c11
	push de			;4c12
	push hl			;4c13
	ld de,0a000h		;4c14   ; el dibujo: 0xA000 + 16 x HL
	add hl,hl			;4c17
	ld (0c01ah),hl		;4c18   ; 0xC01A de paso: una direccion
	add hl,hl			;4c1b   ; por 8
	add hl,hl			;4c1c
	add hl,hl			;4c1d
	add hl,de			;4c1e
	ld (0c01ch),hl		;4c1f   ; 0xC01C de paso: otra direccion
	ld hl,0bc00h		;4c22   ; los colores: 0xBC00 + 2 x HL
	ld de,(0c01ah)		;4c25   ; 0xC01A de paso: una direccion
	add hl,de			;4c29
	ld (0c01ah),hl		;4c2a   ; 0xC01A de paso: una direccion
	ld hl,0c01fh		;4c2d   ; 32 bytes a cero
	ld de,0c020h		;4c30   ; 0xC020 la casilla montada
	ld bc,00020h		;4c33
	xor a			;4c36
	ld (hl),a			;4c37
	ldir		;4c38
	ld hl,(0c01ah)		;4c3a   ; 0xC01A de paso: una direccion
	ld a,(hl)			;4c3d
	and 0f0h		;4c3e   ; color 0, para el punto izquierdo
	ld (0c03fh),a		;4c40   ; 0xC03F sus cuatro colores, o el espejo
	ld a,(hl)			;4c43
	and 00fh		;4c44
	add a,a			;4c46   ; color 1
	add a,a			;4c47
	add a,a			;4c48
	add a,a			;4c49
	ld (0c040h),a		;4c4a   ; 0xC040 segundo color
	inc hl			;4c4d
	ld a,(hl)			;4c4e
	and 0f0h		;4c4f
	ld (0c041h),a		;4c51   ; color 2
	ld a,(hl)			;4c54
	and 00fh		;4c55   ; color 3
	add a,a			;4c57
	add a,a			;4c58
	add a,a			;4c59
	add a,a			;4c5a
	ld (0c042h),a		;4c5b   ; 0xC042 cuarto color, o fin de la fila del espejo
	ld b,040h		;4c5e   ; 64 puntos
	ld c,000h		;4c60
monta_punto:		; Un punto
	push bc			;4c62
	ld hl,(0c01ch)		;4c63   ; 0xC01C de paso: otra direccion
	ld e,c			;4c66
	srl e		;4c67   ; cuatro puntos en cada byte
	srl e		;4c69
	ld d,000h		;4c6b
	add hl,de			;4c6d
	ld a,c			;4c6e
	and 003h		;4c6f   ; que pareja de bits
	ld b,a			;4c71
	ld d,a			;4c72
	ld a,0c0h		;4c73
	jr z,monta_pareja		;4c75   ; monta_pareja: La pareja de bits
monta_mascara:		; La mascara, a su sitio
	srl a		;4c77
	srl a		;4c79
	djnz monta_mascara		;4c7b   ; monta_mascara: La mascara, a su sitio
monta_pareja:		; La pareja de bits
	and (hl)			;4c7d
	ld c,a			;4c7e
	ld a,003h		;4c7f
	sub d			;4c81
	ld b,a			;4c82
	ld a,c			;4c83
	jr z,monta_color		;4c84   ; monta_color: El color que le toca
monta_baja:		; Bajarla a los bits 1-0
	srl a		;4c86
	srl a		;4c88
	djnz monta_baja		;4c8a   ; monta_baja: Bajarla a los bits 1-0
monta_color:		; El color que le toca
	pop bc			;4c8c
	push bc			;4c8d
	ld d,000h		;4c8e
	ld e,a			;4c90
	ld hl,0c03fh		;4c91   ; 0xC03F sus cuatro colores, o el espejo
	add hl,de			;4c94
	ld a,(hl)			;4c95
	ld d,a			;4c96
	ld a,c			;4c97
	and 001h		;4c98
	jr z,monta_pon		;4c9a   ; impar: medio byte bajo
	srl d		;4c9c
	srl d		;4c9e
	srl d		;4ca0
	srl d		;4ca2
monta_pon:		; Lo mete en la casilla
	srl c		;4ca4
	ld b,000h		;4ca6
	ld hl,0c01fh		;4ca8   ; 0xC01F la casilla montada (32 bytes)
	add hl,bc			;4cab
	ld a,(hl)			;4cac
	or d			;4cad
	ld (hl),a			;4cae
	pop bc			;4caf
	inc c			;4cb0
	djnz monta_punto		;4cb1   ; monta_punto: Un punto
	pop hl			;4cb3   ; se recupera todo
	pop de			;4cb4
	pop bc			;4cb5
	pop af			;4cb6
	ret			;4cb7
vram_escribe_ya:		; Deja solo la musica en la interrupcion y prepara la escritura en HL
	call gancho_musica		;4cb8   ; gancho_musica: Gancho de la interrupcion
	jp vram_escribe		;4cbb   ; vram_escribe: Prepara el VDP para escribir en HL, primeros 64 KB
vram_escribe_alta_ya:		; Lo mismo en los segundos 64 KB
	call gancho_musica		;4cbe   ; gancho_musica: Gancho de la interrupcion
	jp vram_escribe_alta		;4cc1   ; vram_escribe_alta: Lo mismo en los otros 64 KB
pon_banco:		; Banco A en 0xA000, apuntado
	di			;4cc4   ; sin interrupciones
	ld (0c01eh),a		;4cc5   ; 0xC01E banco que hay en 0xA000
	ld (07800h),a		;4cc8
	ei			;4ccb   ; ya pueden entrar interrupciones
	ret			;4ccc
banco_casa:		; Banco 3 en 0xA000, apuntado
	di			;4ccd   ; sin interrupciones
	push af			;4cce
	ld a,003h		;4ccf
	ld (0c01eh),a		;4cd1   ; 0xC01E banco que hay en 0xA000
	ld (07800h),a		;4cd4
	pop af			;4cd7
	ei			;4cd8   ; ya pueden entrar interrupciones
	ret			;4cd9
lee_mando:		; Lee cursores, mando 1, espacio y GRAPH
	push af			;4cda   ; se guarda todo
	push bc			;4cdb
	push de			;4cdc
	push hl			;4cdd
	ld a,000h		;4cde   ; cursores
	call 000d5h		;4ce0   ; BIOS GTSTCK - Returns the joystick status | GTSTCK
	ld hl,0abc1h		;4ce3   ; de 0-8 a un bit por lado
	ld e,a			;4ce6
	ld d,000h		;4ce7
	add hl,de			;4ce9
	ld a,(hl)			;4cea
	ld (0d475h),a		;4ceb   ; 0xD475 recien apretado
	ld a,001h		;4cee   ; mando 1
	call 000d5h		;4cf0   ; BIOS GTSTCK - Returns the joystick status | GTSTCK
	ld hl,0abc1h		;4cf3   ; tabla lados
	ld e,a			;4cf6
	ld d,000h		;4cf7
	add hl,de			;4cf9
	ld a,(hl)			;4cfa
	ld hl,0d475h		;4cfb   ; 0xD475 recien apretado
	or (hl)			;4cfe
	ld (hl),a			;4cff
	ld a,000h		;4d00   ; espacio
	call 000d8h		;4d02   ; BIOS GTTRIG - Returns current trigger status | GTTRIG
	and 020h		;4d05   ; bit 5: boton A
	or (hl)			;4d07
	ld (hl),a			;4d08
	ld a,001h		;4d09   ; boton A del mando
	call 000d8h		;4d0b   ; BIOS GTTRIG - Returns current trigger status | GTTRIG
	and 020h		;4d0e
	or (hl)			;4d10
	ld (hl),a			;4d11
	ld a,006h		;4d12   ; fila 6 del teclado
	call 00141h		;4d14   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | SNSMAT
	cpl			;4d17
	rlca			;4d18   ; GRAPH, al bit 4: boton B
	rlca			;4d19
	and 010h		;4d1a
	or (hl)			;4d1c
	ld (hl),a			;4d1d
	ld a,003h		;4d1e   ; boton B del mando
	call 000d8h		;4d20   ; BIOS GTTRIG - Returns current trigger status | GTTRIG
	and 010h		;4d23
	or (hl)			;4d25
	ld (hl),a			;4d26
	ld a,(0d474h)		;4d27   ; lo mismo que antes?
	cp (hl)			;4d2a
	jr z,mando_igual		;4d2b   ; mando_igual: Una vuelta mas con lo mismo
	xor a			;4d2d
	ld (0d477h),a		;4d2e   ; 0xD477 vueltas con lo mismo apretado
	jr mando_nuevo		;4d31   ; mando_nuevo: Lo que se acaba de apretar
mando_igual:		; Una vuelta mas con lo mismo
	ld hl,0d477h		;4d33   ; 0xD477 vueltas con lo mismo apretado
	inc (hl)			;4d36
mando_nuevo:		; Lo que se acaba de apretar
	ld a,(0d475h)		;4d37   ; 0xD475 recien apretado
	ld (0d474h),a		;4d3a   ; 0xD474 el mando: derecha, izquierda, abajo, arriba, B, A (bits 0 a 5)
	ld a,(0d477h)		;4d3d   ; 0xD477 vueltas con lo mismo apretado
	or a			;4d40
	ld a,(0d474h)		;4d41   ; 0xD474 el mando: derecha, izquierda, abajo, arriba, B, A (bits 0 a 5)
	jr z,mando_repite		;4d44   ; solo la primera vuelta
	xor a			;4d46
mando_repite:		; Con repeticion
	ld (0d475h),a		;4d47   ; 0xD475 recien apretado
	ld a,(0d477h)		;4d4a   ; 0xD477 vueltas con lo mismo apretado
	or a			;4d4d   ; treinta vueltas
	jr z,mando_vale		;4d4e   ; mando_vale: Vale lo apretado
	cp 01eh		;4d50
	ld a,000h		;4d52
	jr nz,mando_pon		;4d54   ; mando_pon: Lo apunta
	ld hl,0d477h		;4d56   ; 0xD477 vueltas con lo mismo apretado
	dec (hl)			;4d59
mando_vale:		; Vale lo apretado
	ld a,(0d474h)		;4d5a   ; 0xD474 el mando: derecha, izquierda, abajo, arriba, B, A (bits 0 a 5)
mando_pon:		; Lo apunta
	ld (0d476h),a		;4d5d   ; 0xD476 apretado, con repeticion
	pop hl			;4d60   ; se recupera todo
	pop de			;4d61
	pop bc			;4d62
	pop af			;4d63
	ret			;4d64
espera_vdp:		; Espera a que el VDP acabe la orden
	push af			;4d65
espera_vdp_otra:		; Un cuadro mas
	halt			;4d66   ; un cuadro
	ld a,(0d478h)		;4d67   ; 0xD478 el VDP, ocupado
	or a			;4d6a
	jr nz,espera_vdp_otra		;4d6b   ; espera_vdp_otra: Un cuadro mas
	pop af			;4d6d
	ret			;4d6e
abre_mapa:		; Descomprime el mapa de la capa A en 0xC060: 128 columnas de 8 bloques de 2 x 2 casillas
	push af			;4d6f   ; se guarda todo
	push bc			;4d70
	push de			;4d71
	push hl			;4d72
	push ix		;4d73
	ld l,a			;4d75
	ld h,000h		;4d76   ; el indice, en 16 bits
	ld de,0abcah		;4d78   ; bloques y mapa de la capa
	add hl,hl			;4d7b   ; por 4
	add hl,hl			;4d7c
	add hl,de			;4d7d
	ld e,(hl)			;4d7e   ; la palabra de la tabla
	inc hl			;4d7f
	ld d,(hl)			;4d80
	inc hl			;4d81
	push de			;4d82
	ld e,(hl)			;4d83   ; la palabra de la tabla
	inc hl			;4d84
	ld d,(hl)			;4d85
	ex de,hl			;4d86
	pop de			;4d87
	ld ix,0c060h		;4d88   ; 0xC060 el mapa: 256 columnas de 16 casillas
	ld a,00ch		;4d8c   ; los mapas estan en el banco 0x0C
	call pon_banco		;4d8e   ; pon_banco: Banco A en 0xA000, apuntado
	ld b,080h		;4d91   ; 128 columnas
abre_columna:		; Una columna
	push bc			;4d93
	ld b,008h		;4d94   ; ocho bloques
abre_bloque:		; Un bloque: cuatro casillas
	push hl			;4d96
	ld l,(hl)			;4d97
	ld h,000h		;4d98   ; cuatro bytes
	add hl,hl			;4d9a   ; por 4
	add hl,hl			;4d9b
	add hl,de			;4d9c
	ld a,(hl)			;4d9d
	ld (ix+000h),a		;4d9e
	inc hl			;4da1
	ld a,(hl)			;4da2
	ld (ix+010h),a		;4da3   ; la de abajo, en el mapa por columnas
	inc hl			;4da6
	ld a,(hl)			;4da7
	ld (ix+001h),a		;4da8
	inc hl			;4dab
	ld a,(hl)			;4dac
	ld (ix+011h),a		;4dad
	pop hl			;4db0
	inc hl			;4db1
	inc ix		;4db2
	inc ix		;4db4
	djnz abre_bloque		;4db6   ; abre_bloque: Un bloque
	ld bc,00010h		;4db8
	add ix,bc		;4dbb   ; y la segunda columna del bloque
	pop bc			;4dbd
	djnz abre_columna		;4dbe   ; abre_columna: Una columna
	call banco_casa		;4dc0   ; banco_casa: Banco 3 en 0xA000, apuntado
	pop ix		;4dc3
	pop hl			;4dc5   ; se recupera todo
	pop de			;4dc6
	pop bc			;4dc7
	pop af			;4dc8
	ret			;4dc9
monta_escena:		; Monta la calle o la sala: apaga los sprites, abre el mapa y pinta la ventana de 16 x 16 casillas
	push af			;4dca   ; se guarda todo
	push bc			;4dcb
	push de			;4dcc
	push hl			;4dcd
	push ix		;4dce
	push iy		;4dd0
	ld a,(00007h)		;4dd2   ; puerto del VDP para escribir
	ld c,a			;4dd5   ; en C
	call sprites_no		;4dd6   ; sprites_no: Apaga los sprites
	ld a,0d8h		;4dd9   ; 216: ningun sprite
	ld hl,0e600h		;4ddb
	call vram_escribe_alta_ya		;4dde   ; vram_escribe_alta_ya: Lo mismo en los segundos 64 KB
	out (c),a		;4de1
	ld hl,0f600h		;4de3
	call vram_escribe_alta_ya		;4de6   ; vram_escribe_alta_ya: Lo mismo en los segundos 64 KB
	out (c),a		;4de9   ; la ventana, a negro
	ld hl,00410h		;4deb
	ld b,080h		;4dee   ; 128 lineas
	xor a			;4df0
borra_linea:		; Una linea
	call vram_escribe_ya		;4df1   ; vram_escribe_ya: Deja solo la musica en la interrupcion y prepara la escritura en HL
	push bc			;4df4
	ld b,040h		;4df5
borra_byte:		; Dos puntos
	out (c),a		;4df7
	djnz borra_byte		;4df9   ; borra_byte: Dos puntos
	ld bc,00080h		;4dfb   ; una linea: 128 bytes
	add hl,bc			;4dfe   ; ocho puntos mas abajo
	pop bc			;4dff
	djnz borra_linea		;4e00   ; borra_linea: Una linea
	call gancho_entero		;4e02   ; gancho_entero: Gancho de la interrupcion
	ld a,001h		;4e05   ; se ve la otra pagina
	ld (0d479h),a		;4e07   ; 0xD479 pagina que se ve
	ld (0d473h),a		;4e0a   ; 0xD473 pide cambiar de pagina
	halt			;4e0d   ; un cuadro
	ld a,(0c05fh)		;4e0e   ; 0xC05F capa del mapa (0 a 7)
	call abre_mapa		;4e11   ; abre_mapa: Descomprime el mapa de la capa A en 0xC060
	ld de,00000h		;4e14
	ld a,(0c05fh)		;4e17   ; 0xC05F capa del mapa (0 a 7)
	cp 006h		;4e1a   ; 6 y 7: salas
	jr z,es_sala		;4e1c   ; es_sala: Salas
	cp 007h		;4e1e
	jr nz,pinta_ventana		;4e20   ; pinta_ventana: Pinta la ventana, casilla a casilla
es_sala:		; Salas: 16 columnas de la tira
	ld a,(0d8a6h)		;4e22   ; 0xD8A6 sala dentro de la tira
	ld h,a			;4e25
	ld l,000h		;4e26   ; 256 bytes por sala
	ld de,0c060h		;4e28   ; 0xC060 el mapa: 256 columnas de 16 casillas
	add hl,de			;4e2b
	ld bc,00100h		;4e2c
	ldir		;4e2f
	ld de,08000h		;4e31
pinta_ventana:		; Pinta la ventana, casilla a casilla
	ld a,(0c05fh)		;4e34   ; 0xC05F capa del mapa (0 a 7)
	ld (0c009h),a		;4e37   ; 0xC009 de paso: capa, columna o fotograma
	ld hl,(0d49bh)		;4e3a   ; 0xD49B casilla del mapa en la columna izquierda
	ld (0c018h),hl		;4e3d   ; 0xC018 de paso: en que casilla va, o X de origen
	ld hl,00421h		;4e40   ; columna 4, fila 1 de la pagina 1
	ld (0c016h),hl		;4e43   ; 0xC016 de paso: donde se pinta, o Y de origen
	ld (0c014h),de		;4e46   ; 0xC014 de paso: de que pagina, o X en la pantalla
	ld b,010h		;4e4a   ; 16 columnas
pinta_ventana_columna:		; Una columna
	push bc			;4e4c
	ld b,010h		;4e4d   ; 16 casillas
pinta_ventana_casilla:		; Una casilla, copiada de la VRAM donde estan montadas
	push bc			;4e4f
	ld hl,(0c018h)		;4e50   ; 0xC018 de paso: en que casilla va, o X de origen
	ld de,(0c014h)		;4e53   ; 0xC014 de paso: de que pagina, o X en la pantalla
	ld l,(hl)			;4e57
	ld h,000h		;4e58   ; el indice, en 16 bits
	add hl,hl			;4e5a   ; por 32
	add hl,hl			;4e5b
	add hl,hl			;4e5c
	add hl,hl			;4e5d
	add hl,hl			;4e5e
	add hl,de			;4e5f
	call gancho_musica		;4e60   ; gancho_musica: Gancho de la interrupcion
	call vram_lee_alta		;4e63   ; vram_lee_alta: Lo mismo en los otros 64 KB
	ld hl,0c01fh		;4e66   ; 0xC01F la casilla montada (32 bytes)
	ld b,020h		;4e69
	ld a,(00006h)		;4e6b   ; puerto del VDP para leer
	ld c,a			;4e6e   ; en C
	inir		;4e6f   ; de la VRAM, B bytes
	ld hl,0c01fh		;4e71   ; 0xC01F la casilla montada (32 bytes)
	ld de,(0c016h)		;4e74   ; 0xC016 de paso: donde se pinta, o Y de origen
	call pinta_casilla		;4e78   ; pinta_casilla: Los 32 bytes de HL, en la columna D, fila E
	inc e			;4e7b
	ld (0c016h),de		;4e7c   ; 0xC016 de paso: donde se pinta, o Y de origen
	ld hl,(0c018h)		;4e80   ; 0xC018 de paso: en que casilla va, o X de origen
	inc hl			;4e83
	ld (0c018h),hl		;4e84   ; 0xC018 de paso: en que casilla va, o X de origen
	pop bc			;4e87
	djnz pinta_ventana_casilla		;4e88   ; pinta_ventana_casilla: Una casilla, copiada de la VRAM donde estan montadas
	inc d			;4e8a
	ld a,e			;4e8b
	sub 010h		;4e8c
	ld e,a			;4e8e
	ld (0c016h),de		;4e8f   ; 0xC016 de paso: donde se pinta, o Y de origen
	pop bc			;4e93   ; los personajes del sitio
	djnz pinta_ventana_columna		;4e94   ; pinta_ventana_columna: Una columna
	call banco_casa		;4e96   ; banco_casa: Banco 3 en 0xA000, apuntado
	call pinta_gente		;4e99   ; lo que hay debajo de ella
	xor a			;4e9c
	ld (0d479h),a		;4e9d   ; 0xD479 pagina que se ve
	call guarda_ella		;4ea0   ; guarda_ella: Guarda lo que hay donde se va a pintar
	ld a,(0d8a7h)		;4ea3   ; 0xD8A7 fase (0 a 5)
	or a			;4ea6   ; y ella
	call nz,pinta_ella		;4ea7   ; pinta_ella: La pinta
	ld a,001h		;4eaa
	ld (0d473h),a		;4eac   ; 0xD473 pide cambiar de pagina
	halt			;4eaf   ; un cuadro
	call sprites_si		;4eb0   ; sprites_si: Enciende los sprites
	pop iy		;4eb3
	pop ix		;4eb5
	pop hl			;4eb7   ; se recupera todo
	pop de			;4eb8
	pop bc			;4eb9
	pop af			;4eba
	ret			;4ebb
pinta_gente:		; Pinta la gente que se ve de esta fase y esta sala
	ld hl,(0d49bh)		;4ebc   ; 0xD49B casilla del mapa en la columna izquierda
	ld de,0c060h		;4ebf   ; 0xC060 el mapa: 256 columnas de 16 casillas
	or a			;4ec2
	sbc hl,de		;4ec3   ; distancia al principio del mapa
	srl h		;4ec5   ; entre 16: en columnas
	rr l		;4ec7   ; en columnas
	srl h		;4ec9
	rr l		;4ecb
	srl h		;4ecd
	rr l		;4ecf
	srl h		;4ed1
	rr l		;4ed3
	ld a,l			;4ed5
	ld (0c009h),a		;4ed6   ; 0xC009 de paso: capa, columna o fotograma
	ld b,049h		;4ed9   ; 73 personas
	ld iy,0d464h		;4edb   ; 0xD464 la orden del VDP
	ld ix,0a8f7h		;4edf   ; tabla gente
	ld de,00006h		;4ee3
pinta_persona:		; Una
	ld a,(0d8a7h)		;4ee6   ; 0xD8A7 fase (0 a 5)
	cp (ix+000h)		;4ee9   ; +0x00 fase
	jr nz,otra_persona		;4eec   ; otra_persona: La siguiente
	ld a,(0d8a8h)		;4eee   ; su sala
	cp (ix+001h)		;4ef1   ; +0x01 sala
	jr nz,otra_persona		;4ef4   ; otra_persona: La siguiente
	ld a,(0c009h)		;4ef6   ; su columna, contra la izquierda de lo que se ve
	dec a			;4ef9
	cp (ix+002h)		;4efa   ; +0x02 columna
	jr z,persona_izquierda		;4efd   ; medio retrato, por la izquierda
	add a,010h		;4eff
	cp (ix+002h)		;4f01   ; +0x02 columna
	jr z,persona_derecha		;4f04   ; medio, por la derecha
	sub 00fh		;4f06
	cp (ix+002h)		;4f08   ; +0x02 columna
	jr z,persona_entera		;4f0b   ; persona_entera: Entera
	jr nc,otra_persona		;4f0d   ; dentro
	add a,00eh		;4f0f
	cp (ix+002h)		;4f11   ; +0x02 columna
	jr nc,persona_entera		;4f14   ; persona_entera: Entera
otra_persona:		; La siguiente
	add ix,de		;4f16   ; la siguiente
	djnz pinta_persona		;4f18   ; pinta_persona: Una
	ret			;4f1a
persona_entera:		; Entera
	push bc			;4f1b
	push de			;4f1c
	call orden_persona		;4f1d   ; orden_persona: Prepara la copia de un retrato de 16 x 24
	ld hl,0d464h		;4f20   ; 0xD464 la orden del VDP
	call espera_vdp		;4f23   ; espera_vdp: Espera a que el VDP acabe la orden
	call orden_vdp		;4f26   ; orden_vdp: Manda al VDP la orden de HL
	pop de			;4f29
	pop bc			;4f2a
	jr otra_persona		;4f2b   ; otra_persona: La siguiente
persona_derecha:		; Solo su mitad izquierda, en el borde derecho
	push bc			;4f2d
	push de			;4f2e
	call orden_persona		;4f2f   ; orden_persona: Prepara la copia de un retrato de 16 x 24
	ld (iy+008h),008h		;4f32   ; 8 puntos de ancho
	ld (iy+009h),000h		;4f36   ; +0x09 ancho (R#41)
	ld hl,0d464h		;4f3a   ; 0xD464 la orden del VDP
	call espera_vdp		;4f3d   ; espera_vdp: Espera a que el VDP acabe la orden
	call orden_vdp		;4f40   ; orden_vdp: Manda al VDP la orden de HL
	pop de			;4f43
	pop bc			;4f44
	jr otra_persona		;4f45   ; otra_persona: La siguiente
persona_izquierda:		; Solo su mitad derecha, en el borde izquierdo
	push bc			;4f47
	push de			;4f48
	call orden_persona		;4f49   ; orden_persona: Prepara la copia de un retrato de 16 x 24
	ld de,00008h		;4f4c
	ld l,(iy+000h)		;4f4f   ; ocho puntos a la derecha en el origen y en el destino
	ld h,(iy+001h)		;4f52   ; +0x01 origen X (R#33)
	add hl,de			;4f55
	ld (iy+000h),l		;4f56   ; +0x00 origen X (R#32)
	ld (iy+001h),h		;4f59   ; +0x01 origen X (R#33)
	ld l,(iy+004h)		;4f5c   ; +0x04 destino X (R#36)
	ld h,(iy+005h)		;4f5f   ; +0x05 destino X (R#37)
	add hl,de			;4f62
	ld (iy+004h),l		;4f63   ; +0x04 destino X (R#36)
	ld (iy+005h),h		;4f66   ; +0x05 destino X (R#37)
	ld (iy+008h),e		;4f69   ; +0x08 ancho (R#40)
	ld (iy+009h),d		;4f6c   ; +0x09 ancho (R#41)
	ld hl,0d464h		;4f6f   ; 0xD464 la orden del VDP
	call espera_vdp		;4f72   ; espera_vdp: Espera a que el VDP acabe la orden
	call orden_vdp		;4f75   ; orden_vdp: Manda al VDP la orden de HL
	pop de			;4f78
	pop bc			;4f79
	jr otra_persona		;4f7a   ; otra_persona: La siguiente
orden_persona:		; Prepara la copia de un retrato de 16 x 24
	ld a,(ix+004h)		;4f7c   ; +0x04 retrato
	ld b,a			;4f7f
	and 00fh		;4f80   ; dieciseis por fila
	rlca			;4f82
	rlca			;4f83
	rlca			;4f84
	rlca			;4f85
	ld (iy+000h),a		;4f86   ; +0x00 origen X (R#32)
	ld (iy+001h),000h		;4f89   ; +0x01 origen X (R#33)
	ld a,b			;4f8d
	and 0f0h		;4f8e   ; la fila de retratos
	rrca			;4f90
	ld b,a			;4f91
	add a,a			;4f92
	add a,b			;4f93
	ld l,a			;4f94   ; 24 puntos cada una
	ld h,000h		;4f95   ; el indice, en 16 bits
	ld de,00258h		;4f97   ; desde la linea 0x258 (pagina 2)
	add hl,de			;4f9a
	ld (iy+002h),l		;4f9b   ; +0x02 origen Y (R#34)
	ld (iy+003h),h		;4f9e   ; +0x03 origen Y (R#35)
	ld a,(0c009h)		;4fa1   ; 0xC009 de paso: capa, columna o fotograma
	ld b,a			;4fa4
	ld a,(ix+002h)		;4fa5   ; +0x02 columna
	add a,004h		;4fa8   ; su columna en la ventana
	sub b			;4faa
	add a,a			;4fab
	add a,a			;4fac
	add a,a			;4fad
	ld (iy+004h),a		;4fae   ; +0x04 destino X (R#36)
	ld (iy+005h),000h		;4fb1   ; +0x05 destino X (R#37)
	ld a,(ix+003h)		;4fb5   ; +0x03 fila
	inc a			;4fb8
	add a,a			;4fb9
	add a,a			;4fba
	add a,a			;4fbb
	ld (iy+006h),a		;4fbc   ; +0x06 destino Y (R#38)
	ld (iy+007h),001h		;4fbf   ; la pagina de atras
	ld (iy+008h),010h		;4fc3   ; +0x08 ancho (R#40)
	ld (iy+009h),000h		;4fc7   ; +0x09 ancho (R#41)
	ld (iy+00ah),018h		;4fcb   ; +0x0A alto (R#42)
	ld (iy+00bh),000h		;4fcf   ; 98h: copia dejando ver lo que hay donde vale 0
	ld (iy+00ch),000h		;4fd3   ; +0x0C color (R#44)
	ld (iy+00dh),000h		;4fd7   ; +0x0D argumento (R#45)
	ld (iy+00eh),098h		;4fdb   ; +0x0E orden (R#46)
	ret			;4fdf
pinta_columna:		; Pinta la columna de 16 casillas de HL en DE, capa A
	push af			;4fe0   ; se guarda todo
	push bc			;4fe1
	push de			;4fe2
	push hl			;4fe3
	ld (0c009h),a		;4fe4   ; 0xC009 de paso: capa, columna o fotograma
	ld (0c018h),hl		;4fe7   ; 0xC018 de paso: en que casilla va, o X de origen
	ld (0c016h),de		;4fea   ; 0xC016 de paso: donde se pinta, o Y de origen
	ld hl,00000h		;4fee
	cp 006h		;4ff1   ; salas
	jr z,columna_sala		;4ff3   ; columna_sala: Las casillas de las salas estan en la segunda mitad
	cp 007h		;4ff5
	jr nz,columna_pon		;4ff7   ; columna_pon: Dieciseis casillas
columna_sala:		; Las casillas de las salas estan en la segunda mitad
	ld hl,08000h		;4ff9
columna_pon:		; Dieciseis casillas
	ld (0c014h),hl		;4ffc   ; 0xC014 de paso: de que pagina, o X en la pantalla
	ld b,010h		;4fff
columna_casilla:		; Una
	push bc			;5001
	ld hl,(0c018h)		;5002   ; 0xC018 de paso: en que casilla va, o X de origen
	ld de,(0c014h)		;5005   ; 0xC014 de paso: de que pagina, o X en la pantalla
	ld a,(hl)			;5009
	ld l,a			;500a
	ld h,000h		;500b   ; el indice, en 16 bits
	add hl,hl			;500d   ; por 32
	add hl,hl			;500e
	add hl,hl			;500f
	add hl,hl			;5010
	add hl,hl			;5011
	add hl,de			;5012
	call gancho_musica		;5013   ; gancho_musica: Gancho de la interrupcion
	call vram_lee_alta		;5016   ; vram_lee_alta: Lo mismo en los otros 64 KB
	ld hl,0c01fh		;5019   ; 0xC01F la casilla montada (32 bytes)
	ld b,020h		;501c
	ld a,(00006h)		;501e   ; puerto del VDP para leer
	ld c,a			;5021   ; en C
	inir		;5022   ; de la VRAM, B bytes
	ld hl,0c01fh		;5024   ; 0xC01F la casilla montada (32 bytes)
	ld de,(0c016h)		;5027   ; 0xC016 de paso: donde se pinta, o Y de origen
	call pinta_casilla		;502b   ; pinta_casilla: Los 32 bytes de HL, en la columna D, fila E
	inc e			;502e
	ld (0c016h),de		;502f   ; 0xC016 de paso: donde se pinta, o Y de origen
	ld hl,(0c018h)		;5033   ; 0xC018 de paso: en que casilla va, o X de origen
	inc hl			;5036
	ld (0c018h),hl		;5037   ; 0xC018 de paso: en que casilla va, o X de origen
	pop bc			;503a
	djnz columna_casilla		;503b   ; columna_casilla: Una
	call banco_casa		;503d   ; banco_casa: Banco 3 en 0xA000, apuntado
	pop hl			;5040   ; se recupera todo
	pop de			;5041
	pop bc			;5042
	pop af			;5043
	ret			;5044
sube_salas:		; Monta en la VRAM las 224 casillas de las salas
	push af			;5045   ; se guarda todo
	push bc			;5046
	push de			;5047
	push hl			;5048
	ld (0c009h),a		;5049   ; 0xC009 de paso: capa, columna o fotograma
	ld hl,08000h		;504c
	call vram_escribe_alta_ya		;504f   ; vram_escribe_alta_ya: Lo mismo en los segundos 64 KB
	jr sube_casillas		;5052   ; sube_casillas: 224 casillas
sube_capa:		; Monta en la VRAM las 224 casillas de la capa A
	push af			;5054   ; se guarda todo
	push bc			;5055
	push de			;5056
	push hl			;5057
	ld (0c009h),a		;5058   ; 0xC009 de paso: capa, columna o fotograma
	ld hl,00000h		;505b   ; pagina 2
	call vram_escribe_alta_ya		;505e   ; vram_escribe_alta_ya: Lo mismo en los segundos 64 KB
sube_casillas:		; 224 casillas
	ld bc,0e000h		;5061
sube_casilla:		; Una
	push bc			;5064
	ld a,c			;5065   ; las 112 primeras son de todas las capas
	cp 070h		;5066
	jr nc,sube_propia		;5068   ; sube_propia: Las otras 112, del banco y sitio de la capa
	ld l,a			;506a
	ld h,000h		;506b   ; del banco 6, desde la 0x70
	ld bc,00070h		;506d
	add hl,bc			;5070
	ld a,006h		;5071   ; banco 0x06
	call pon_banco		;5073   ; pon_banco: Banco A en 0xA000, apuntado
	jr sube_monta		;5076   ; sube_monta: Monta la casilla y la sube
sube_propia:		; Las otras 112, del banco y sitio de la capa
	sub 070h		;5078
	ld l,a			;507a
	ld h,000h		;507b   ; el indice, en 16 bits
	push hl			;507d
	ld a,(0c009h)		;507e   ; 0xC009 de paso: capa, columna o fotograma
	ld l,a			;5081
	ld h,000h		;5082   ; el indice, en 16 bits
	push hl			;5084
	add hl,hl			;5085
	pop de			;5086
	add hl,de			;5087   ; tres bytes por capa
	ld de,0abeah		;5088   ; tabla casillas_de_capa
	add hl,de			;508b   ; la entrada que toca
	call banco_casa		;508c   ; banco_casa: Banco 3 en 0xA000, apuntado
	ld a,(hl)			;508f
	inc hl			;5090
	ld e,(hl)			;5091   ; la palabra de la tabla
	inc hl			;5092
	ld d,(hl)			;5093
	pop hl			;5094
	add hl,de			;5095
	call pon_banco		;5096   ; pon_banco: Banco A en 0xA000, apuntado
sube_monta:		; Monta la casilla y la sube
	call monta_casilla		;5099   ; monta_casilla: Monta en 0xC01F la casilla HL del banco puesto
	ld hl,0c01fh		;509c   ; 0xC01F la casilla montada (32 bytes)
	ld b,020h		;509f
	ld a,(00007h)		;50a1   ; puerto del VDP para escribir
	ld c,a			;50a4   ; en C
	otir		;50a5   ; a la VRAM, B bytes
	pop bc			;50a7
	inc c			;50a8
	djnz sube_casilla		;50a9   ; sube_casilla: Una
	call banco_casa		;50ab   ; banco_casa: Banco 3 en 0xA000, apuntado
	call gancho_entero		;50ae   ; gancho_entero: Gancho de la interrupcion
	pop hl			;50b1   ; se recupera todo
	pop de			;50b2
	pop bc			;50b3
	pop af			;50b4
	ret			;50b5
pinta_marco:		; Pinta el marco: 24 x 32 casillas comprimidas (cuantas, cual), y los letreros
	push af			;50b6   ; se guarda todo
	push bc			;50b7
	push de			;50b8
	push hl			;50b9
	ld hl,00000h		;50ba
	ld (0c018h),hl		;50bd   ; 0xC018 de paso: en que casilla va, o X de origen
	ld ix,0a000h		;50c0   ; el mapa del marco esta en el banco 0x0E
marco_racha:		; Una racha
	ld a,00eh		;50c4   ; banco 0x0E
	call pon_banco		;50c6   ; pon_banco: Banco A en 0xA000, apuntado
	ld b,(ix+000h)		;50c9   ; cuantas
	ld l,(ix+001h)		;50cc
	inc ix		;50cf
	inc ix		;50d1
	ld h,000h		;50d3
	add hl,hl			;50d5   ; por 32
	add hl,hl			;50d6
	add hl,hl			;50d7
	add hl,hl			;50d8
	add hl,hl			;50d9
	ld de,0a000h		;50da
	add hl,de			;50dd   ; sus dibujos, en el banco 4
	ld a,004h		;50de   ; banco 0x04
	call pon_banco		;50e0   ; pon_banco: Banco A en 0xA000, apuntado
marco_casilla:		; Una, en las dos paginas
	ld de,(0c018h)		;50e3   ; 0xC018 de paso: en que casilla va, o X de origen
	call pinta_casilla		;50e7   ; pinta_casilla: Los 32 bytes de HL, en la columna D, fila E
	ld a,e			;50ea
	add a,020h		;50eb
	ld e,a			;50ed
	call pinta_casilla		;50ee   ; pinta_casilla: Los 32 bytes de HL, en la columna D, fila E
	ld de,(0c018h)		;50f1   ; 0xC018 de paso: en que casilla va, o X de origen
	inc e			;50f5
	ld a,e			;50f6   ; 24 columnas
	cp 018h		;50f7
	jr nz,marco_sigue		;50f9   ; marco_sigue: La siguiente
	ld e,000h		;50fb
	inc d			;50fd
marco_sigue:		; La siguiente
	ld (0c018h),de		;50fe   ; 0xC018 de paso: en que casilla va, o X de origen
	djnz marco_casilla		;5102   ; marco_casilla: Una, en las dos paginas
	ld a,d			;5104   ; 32 filas
	cp 020h		;5105
	jr nz,marco_racha		;5107   ; marco_racha: Una racha
	call banco_casa		;5109   ; banco_casa: Banco 3 en 0xA000, apuntado
	ld hl,0ac02h		;510c   ; tabla letreros_del_marcador
	ld b,004h		;510f   ; cuatro letreros: STAGE no, los del marcador
marco_letrero:		; Un letrero: columna, fila y letras hasta un 0
	ld d,(hl)			;5111
	inc hl			;5112
	ld e,(hl)			;5113
	inc hl			;5114
marco_letra:		; Una letra, en las dos paginas
	ld a,(hl)			;5115
	or a			;5116
	jr z,marco_otro		;5117   ; marco_otro: El siguiente
	ex de,hl			;5119
	ld c,a			;511a
	call letra		;511b   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	ld a,l			;511e
	add a,020h		;511f
	ld l,a			;5121
	ld a,c			;5122
	call letra		;5123   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	ld a,l			;5126
	sub 020h		;5127
	ld l,a			;5129
	inc h			;512a
	ex de,hl			;512b
	inc hl			;512c
	jr marco_letra		;512d   ; marco_letra: Una letra, en las dos paginas
marco_otro:		; El siguiente
	inc hl			;512f
	djnz marco_letrero		;5130   ; marco_letrero: Un letrero
	call 06e09h		;5132   ; la barra de energia
	call 06cb9h		;5135   ; los niveles
	call 09a5eh		;5138   ; el emblema
	pop hl			;513b   ; se recupera todo
	pop de			;513c
	pop bc			;513d
	pop af			;513e
	ret			;513f
pon_cosas:		; Prepara las cosas de esta fase y esta sala: enemigos y capsulas
	push af			;5140   ; se guarda todo
	push bc			;5141
	push de			;5142
	push hl			;5143
	push ix		;5144
	push iy		;5146
	ld hl,0d064h		;5148   ; 0xD064 las cosas: tapa izquierda, o ella en la pelea
	ld de,0d065h		;514b   ; 0xD065 ella en la pelea: X
	ld bc,002ffh		;514e   ; 40 fichas a cero
	xor a			;5151
	ld (hl),a			;5152
	ldir		;5153
	ld ix,0d064h		;5155   ; las tapas de los dos bordes
	ld (ix+005h),091h		;5159   ; +0x05 lista de fotogramas (baja)
	ld (ix+006h),0adh		;515d   ; +0x06 lista de fotogramas (alta)
	ld ix,0d077h		;5161   ; 0xD077 la tapa derecha
	ld (ix+005h),093h		;5165   ; +0x05 lista de fotogramas (baja)
	ld (ix+006h),0adh		;5169   ; +0x06 lista de fotogramas (alta)
	ld a,00dh		;516d   ; las listas estan en el banco 0x0D
	call pon_banco		;516f   ; pon_banco: Banco A en 0xA000, apuntado
	ld a,(0d8a7h)		;5172   ; la fase 2 va aparte
	cp 002h		;5175   ; `ld a,(D8A8)`: en la calle o en una sala?
	jp z,cosas_mar		;5177   ; cosas_mar: Fase 2
	ld a,(0d8a8h)		;517a   ; 0xD8A8 sala (0: la calle)
	or a			;517d
	jr z,cosas_calle		;517e   ; cada sala tiene su lista
	dec a			;5180
	ld l,a			;5181
	ld h,000h		;5182   ; el indice, en 16 bits
	ld de,0baddh		;5184
	add hl,hl			;5187
	add hl,de			;5188
	jr cosas_lista		;5189   ; cosas_lista: HL = la lista
cosas_calle:		; La lista de la calle
	ld a,(0d8a7h)		;518b   ; 0xD8A7 fase (0 a 5)
	ld l,a			;518e
	ld h,000h		;518f   ; el indice, en 16 bits
	ld de,0bad1h		;5191
	add hl,hl			;5194
	add hl,de			;5195
cosas_lista:		; HL = la lista
	ld e,(hl)			;5196   ; la palabra de la tabla
	inc hl			;5197
	ld d,(hl)			;5198
	ex de,hl			;5199
cosas_otra:		; Una cosa: que es, X (2 bytes) e Y; FFh, el final
	ld a,00dh		;519a   ; banco 0x0D
	call pon_banco		;519c   ; pon_banco: Banco A en 0xA000, apuntado
	ld a,(hl)			;519f
	cp 0ffh		;51a0   ; FFh: no hay, o se acaba
	jp z,cosas_fin		;51a2   ; cosas_fin: Listo
	ld b,a			;51a5
	ld c,a			;51a6
	ld de,0004ch		;51a7
	ld ix,0d0b0h		;51aa   ; 0xD0B0 enemigos 0
	or a			;51ae
	jr z,cosas_que_es		;51af   ; cuatro huecos por enemigo
cosas_tipo:		; Los huecos de su tipo
	add ix,de		;51b1   ; la siguiente
	djnz cosas_tipo		;51b3   ; cosas_tipo: Los huecos de su tipo
cosas_que_es:		; 9 y mas: capsula
	cp 009h		;51b5
	jr c,cosas_hueco		;51b7   ; cosas_hueco: Enemigo
	ld b,00ah		;51b9
	ld iy,0d8cah		;51bb   ; se cogio ya la de esta sala?
	ld a,(0d8a8h)		;51bf   ; 0xD8A8 sala (0: la calle)
cosas_cogida:		; Mira la lista
	cp (iy+000h)		;51c2
	jr z,cosas_salta		;51c5   ; cosas_salta: Ya se cogio
	inc iy		;51c7
	djnz cosas_cogida		;51c9   ; cosas_cogida: Mira la lista
	ld a,c			;51cb
	ld ix,0d09dh		;51cc   ; 0xD09D las capsulas
	sub 009h		;51d0   ; 9 patada, 10 salto, 11 golpe, 12 espada
	add a,a			;51d2
	ld (ix+000h),080h		;51d3   ; +0x00 estado: bit 7 existe, bit 6 se ve, 0-5 cuadros parado
	ld (ix+009h),a		;51d7   ; +0x09 que fotograma
	ld (ix+005h),095h		;51da   ; +0x05 lista de fotogramas (baja)
	ld (ix+006h),0adh		;51de   ; +0x06 lista de fotogramas (alta)
	jr cosas_sitio		;51e2   ; cosas_sitio: X e Y en el mapa
cosas_salta:		; Ya se cogio: se la salta
	inc hl			;51e4
	inc hl			;51e5
	inc hl			;51e6
	inc hl			;51e7
	jr cosas_otra		;51e8   ; cosas_otra: Una cosa
cosas_hueco:		; Enemigo: busca un hueco
	ld de,00013h		;51ea   ; una cosa: 0x13 bytes
cosas_libre:		; Este?
	ld a,(ix+000h)		;51ed   ; +0x00 estado: bit 7 existe, bit 6 se ve, 0-5 cuadros parado
	or a			;51f0
	jr z,cosas_pon		;51f1   ; cosas_pon: Lo pone
	add ix,de		;51f3
	jr cosas_libre		;51f5   ; cosas_libre: Este?
cosas_pon:		; Lo pone
	call banco_casa		;51f7   ; banco_casa: Banco 3 en 0xA000, apuntado
	push hl			;51fa
	ld (ix+000h),080h		;51fb   ; +0x00 estado: bit 7 existe, bit 6 se ve, 0-5 cuadros parado
	ld l,c			;51ff
	ld h,000h		;5200   ; el indice, en 16 bits
	ld de,0ac20h		;5202   ; los fotogramas de su tipo
	add hl,hl			;5205
	add hl,de			;5206
	ld a,(hl)			;5207
	ld (ix+005h),a		;5208   ; +0x05 lista de fotogramas (baja)
	inc hl			;520b
	ld a,(hl)			;520c
	ld (ix+006h),a		;520d   ; +0x06 lista de fotogramas (alta)
	pop hl			;5210
	ld a,00dh		;5211   ; banco 0x0D
	call pon_banco		;5213   ; pon_banco: Banco A en 0xA000, apuntado
cosas_sitio:		; X e Y en el mapa
	inc hl			;5216
	ld e,(hl)			;5217   ; la palabra de la tabla
	inc hl			;5218
	ld d,(hl)			;5219
	inc hl			;521a
	ld (ix+00ch),e		;521b   ; +0x0C X en el mapa (baja)
	ld (ix+00dh),d		;521e   ; +0x0D X en el mapa (alta)
	ld a,(hl)			;5221
	inc hl			;5222
	ld (ix+00eh),a		;5223   ; +0x0E Y en el mapa
	jp cosas_otra		;5226   ; cosas_otra: Una cosa
cosas_fin:		; Listo
	call banco_casa		;5229   ; banco_casa: Banco 3 en 0xA000, apuntado
	pop iy		;522c
	pop ix		;522e
	pop hl			;5230   ; se recupera todo
	pop de			;5231
	pop bc			;5232
	pop af			;5233
	ret			;5234
cosas_mar:		; Fase 2: la fruta, una ficha detras de otra
	ld ix,0d09dh		;5235   ; 0xD09D las capsulas
	ld a,(0d8a7h)		;5239   ; 0xD8A7 fase (0 a 5)
	ld l,a			;523c
	ld h,000h		;523d   ; el indice, en 16 bits
	ld de,0bad1h		;523f
	add hl,hl			;5242
	add hl,de			;5243
	ld e,(hl)			;5244   ; la palabra de la tabla
	inc hl			;5245
	ld d,(hl)			;5246
	ex de,hl			;5247
cosas_mar_otra:		; Uno
	ld a,(hl)			;5248
	cp 0ffh		;5249   ; FFh: no hay, o se acaba
	jp z,cosas_fin		;524b   ; cosas_fin: Listo
	inc hl			;524e
	ld e,(hl)			;524f   ; la palabra de la tabla
	inc hl			;5250
	ld d,(hl)			;5251
	inc hl			;5252
	ld c,(hl)			;5253
	inc hl			;5254
	ld (ix+000h),080h		;5255   ; +0x00 estado: bit 7 existe, bit 6 se ve, 0-5 cuadros parado
	ld (ix+009h),a		;5259   ; a la vez, que dibujo y como se mueve
	ld (ix+005h),095h		;525c   ; +0x05 lista de fotogramas (baja)
	ld (ix+006h),0adh		;5260   ; +0x06 lista de fotogramas (alta)
	ld (ix+00ch),e		;5264   ; +0x0C X en el mapa (baja)
	ld (ix+00dh),d		;5267   ; +0x0D X en el mapa (alta)
	ld (ix+00eh),c		;526a   ; +0x0E Y en el mapa
	ld bc,00013h		;526d
	add ix,bc		;5270
	jr cosas_mar_otra		;5272   ; cosas_mar_otra: Uno
sube_ella:		; Pinta en la pagina 2 los ocho dibujos de ella andando, de 16 x 24, y sus espejos
	push af			;5274   ; se guarda todo
	push bc			;5275
	push de			;5276
	push hl			;5277
	ld de,00048h		;5278   ; fila 0x48: la pagina 2
	ld hl,0a96ah		;527b
	ld b,008h		;527e   ; ocho dibujos
sube_ella_dibujo:		; Uno
	push bc			;5280
	push de			;5281
	ld b,003h		;5282   ; tres casillas de alto
sube_ella_fila:		; Dos casillas
	push de			;5284
	ld a,00dh		;5285   ; banco 0x0D
	call pon_banco		;5287   ; pon_banco: Banco A en 0xA000, apuntado
	ld a,(hl)			;528a
	call sube_ella_casilla		;528b   ; sube_ella_casilla: La casilla A y su espejo
	inc d			;528e
	inc hl			;528f
	ld a,00dh		;5290   ; banco 0x0D
	call pon_banco		;5292   ; pon_banco: Banco A en 0xA000, apuntado
	ld a,(hl)			;5295
	call sube_ella_casilla		;5296   ; sube_ella_casilla: La casilla A y su espejo
	pop de			;5299
	inc e			;529a
	inc hl			;529b
	djnz sube_ella_fila		;529c   ; sube_ella_fila: Dos casillas
	pop de			;529e
	pop bc			;529f
	ld a,d			;52a0
	add a,004h		;52a1
	ld d,a			;52a3
	djnz sube_ella_dibujo		;52a4   ; sube_ella_dibujo: Uno
	call banco_casa		;52a6   ; banco_casa: Banco 3 en 0xA000, apuntado
	pop hl			;52a9   ; se recupera todo
	pop de			;52aa
	pop bc			;52ab
	pop af			;52ac
	ret			;52ad
sube_ella_casilla:		; La casilla A y su espejo
	push af			;52ae
	push bc			;52af
	push hl			;52b0
	push de			;52b1
	ld l,a			;52b2
	ld h,000h		;52b3   ; el indice, en 16 bits
	add hl,hl			;52b5   ; por 32
	add hl,hl			;52b6
	add hl,hl			;52b7
	add hl,hl			;52b8
	add hl,hl			;52b9
	ld de,0a000h		;52ba
	add hl,de			;52bd
	ld a,004h		;52be   ; banco 4
	call pon_banco		;52c0   ; pon_banco: Banco A en 0xA000, apuntado
	ld de,0c01fh		;52c3   ; 0xC01F la casilla montada (32 bytes)
	ld bc,00020h		;52c6
	ldir		;52c9
	call espejo_casilla		;52cb   ; el espejo
	pop de			;52ce
	push de			;52cf
	ld hl,0c01fh		;52d0   ; 0xC01F la casilla montada (32 bytes)
	call pinta_casilla		;52d3   ; pinta_casilla: Los 32 bytes de HL, en la columna D, fila E
	inc d			;52d6
	ld a,d			;52d7   ; el orden de las dos columnas, al reves
	and 001h		;52d8
	jr z,sube_ella_espejo		;52da   ; sube_ella_espejo: El espejo, a su lado
	inc d			;52dc
	inc d			;52dd
sube_ella_espejo:		; El espejo, a su lado
	ld hl,0c03fh		;52de   ; 0xC03F sus cuatro colores, o el espejo
	call pinta_casilla		;52e1   ; pinta_casilla: Los 32 bytes de HL, en la columna D, fila E
	pop de			;52e4
	pop hl			;52e5
	pop bc			;52e6
	pop af			;52e7
	ret			;52e8
sube_gente:		; Pinta en la pagina 2 los 54 retratos
	push af			;52e9   ; se guarda todo
	push bc			;52ea
	push de			;52eb
	push hl			;52ec
	ld hl,0aa72h		;52ed
	ld de,0004bh		;52f0   ; fila 0x4B
	ld b,036h		;52f3
sube_retrato:		; Uno
	push bc			;52f5
	call retrato		;52f6   ; retrato: Pinta un retrato
	pop bc			;52f9
	inc d			;52fa
	inc d			;52fb
	ld a,d			;52fc
	cp 020h		;52fd   ; dieciseis por fila
	jr nz,sube_retrato_otro		;52ff   ; sube_retrato_otro: El siguiente
	ld d,000h		;5301
	inc e			;5303
	inc e			;5304
	inc e			;5305
sube_retrato_otro:		; El siguiente
	djnz sube_retrato		;5306   ; sube_retrato: Uno
	call banco_casa		;5308   ; banco_casa: Banco 3 en 0xA000, apuntado
	pop hl			;530b   ; se recupera todo
	pop de			;530c
	pop bc			;530d
	pop af			;530e
	ret			;530f
retrato:		; Pinta un retrato: 2 x 3 casillas del banco 8
	push de			;5310
	ld b,003h		;5311   ; tres filas
retrato_fila:		; Una fila
	push bc			;5313
	ld a,00dh		;5314   ; banco 0x0D
	call pon_banco		;5316   ; pon_banco: Banco A en 0xA000, apuntado
	ld a,(hl)			;5319
	push hl			;531a
	ld l,a			;531b
	ld h,000h		;531c   ; el indice, en 16 bits
	ld bc,000e0h		;531e   ; los retratos empiezan en la casilla 0xE0
	add hl,bc			;5321
	ld a,008h		;5322   ; banco 0x08
	call pon_banco		;5324   ; pon_banco: Banco A en 0xA000, apuntado
	call monta_casilla		;5327   ; monta_casilla: Monta en 0xC01F la casilla HL del banco puesto
	ld hl,0c01fh		;532a   ; 0xC01F la casilla montada (32 bytes)
	call pinta_casilla		;532d   ; pinta_casilla: Los 32 bytes de HL, en la columna D, fila E
	pop hl			;5330
	inc hl			;5331
	inc d			;5332
	ld a,00dh		;5333   ; banco 0x0D
	call pon_banco		;5335   ; pon_banco: Banco A en 0xA000, apuntado
	ld a,(hl)			;5338
	push hl			;5339
	ld l,a			;533a
	ld h,000h		;533b   ; el indice, en 16 bits
	ld bc,000e0h		;533d
	add hl,bc			;5340
	ld a,008h		;5341   ; banco 0x08
	call pon_banco		;5343   ; pon_banco: Banco A en 0xA000, apuntado
	call monta_casilla		;5346   ; monta_casilla: Monta en 0xC01F la casilla HL del banco puesto
	ld hl,0c01fh		;5349   ; 0xC01F la casilla montada (32 bytes)
	call pinta_casilla		;534c   ; pinta_casilla: Los 32 bytes de HL, en la columna D, fila E
	pop hl			;534f
	inc hl			;5350
	dec d			;5351
	inc e			;5352
	pop bc			;5353
	djnz retrato_fila		;5354   ; retrato_fila: Una fila
	pop de			;5356
	ret			;5357
prepara_pantalla:		; Apaga, borra la VRAM y deja a cero la orden, las cosas y la paleta
	call apaga		;5358   ; apaga: Apaga la pantalla y las interrupciones de barrido
	call sprites_no		;535b   ; sprites_no: Apaga los sprites
	xor a			;535e
	call lineas		;535f   ; lineas: Con A = 0, 192 lineas
	ld (0d479h),a		;5362   ; 0xD479 pagina que se ve
	call ve_pagina		;5365   ; ve_pagina: Ensenia la pagina A
	call tablas_sprites		;5368   ; tablas_sprites: Tablas de sprites de la pagina A
	ld (0dc93h),a		;536b   ; 0xDC93 linea en que empieza la pantalla
	call pon_scroll		;536e   ; pon_scroll: La pantalla empieza en la linea A
	call sprites_dobles		;5371   ; sprites_dobles: Sprites ampliados si A = 1
	call pon_borde		;5374   ; pon_borde: Color del borde = A
	ld hl,0d47ah		;5377   ; 0xD47A la paleta puesta
	ld de,0d47bh		;537a   ; 0xD47B la paleta puesta
	ld bc,0001fh		;537d   ; la paleta, a negro
	ld (hl),a			;5380
	ldir		;5381
	ld hl,0d064h		;5383   ; 0xD064 las cosas: tapa izquierda, o ella en la pelea
	ld de,0d065h		;5386   ; 0xD065 ella en la pelea: X
	ld bc,002ffh		;5389   ; las cosas, a cero
	ld (hl),a			;538c
	ldir		;538d
	ld a,001h		;538f   ; el color 0 se pinta
	call color_0		;5391   ; color_0: El color 0, solido si A = 1
	call sprites_16		;5394   ; sprites_16: Sprites de 16 x 16 si A = 1
	ld (0d49ah),a		;5397   ; 0xD49A pide mandar la paleta
	call borra_vram		;539a   ; borra_vram: Los 128 KB de VRAM a cero
	halt			;539d   ; un cuadro
	jp enciende		;539e   ; enciende: Enciende la pantalla
borra_vram:		; Los 128 KB de VRAM a cero
	push af			;53a1   ; un cuadro, y enciende
	push bc			;53a2
	push de			;53a3
	push hl			;53a4
	ld hl,00000h		;53a5
	call vram_escribe_ya		;53a8   ; vram_escribe_ya: Deja solo la musica en la interrupcion y prepara la escritura en HL
	ld a,(00007h)		;53ab   ; puerto del VDP para escribir
	ld c,a			;53ae   ; en C
	xor a			;53af
	ld b,000h		;53b0
borra_vram_256:		; 256 bytes
	push bc			;53b2
	ld b,000h		;53b3
borra_vram_uno:		; Uno
	out (c),a		;53b5
	djnz borra_vram_uno		;53b7   ; borra_vram_uno: Uno
	pop bc			;53b9
	djnz borra_vram_256		;53ba   ; borra_vram_256: 256 bytes
	call vram_escribe_alta_ya		;53bc   ; los otros 64 KB
	ld b,000h		;53bf
borra_vram_alta:		; 256 bytes
	push bc			;53c1
	ld b,000h		;53c2
borra_vram_alta_uno:		; Uno
	out (c),a		;53c4
	djnz borra_vram_alta_uno		;53c6   ; borra_vram_alta_uno: Uno
	pop bc			;53c8
	djnz borra_vram_alta		;53c9   ; borra_vram_alta: 256 bytes
	call gancho_entero		;53cb   ; gancho_entero: Gancho de la interrupcion
	pop hl			;53ce   ; se recupera todo
	pop de			;53cf
	pop bc			;53d0
	pop af			;53d1
	ret			;53d2
pon_paleta:		; Pone la paleta A de golpe. No la llama nadie
	push af			;53d3   ; se guarda todo
	push bc			;53d4
	push de			;53d5
	push hl			;53d6
	ld l,a			;53d7
	ld h,000h		;53d8   ; el indice, en 16 bits
	ld bc,0ac32h		;53da   ; tabla paletas
	add hl,hl			;53dd   ; por 32
	add hl,hl			;53de   ; 32 bytes cada una
	add hl,hl			;53df
	add hl,hl			;53e0
	add hl,hl			;53e1
	add hl,bc			;53e2
	ld de,0d47ah		;53e3   ; 0xD47A la paleta puesta
	ld bc,00020h		;53e6
	ldir		;53e9
	ld a,001h		;53eb
	ld (0d49ah),a		;53ed   ; 0xD49A pide mandar la paleta
	halt			;53f0   ; un cuadro
	pop hl			;53f1   ; se recupera todo
	pop de			;53f2
	pop bc			;53f3
	pop af			;53f4
	ret			;53f5
funde_a:		; Sube los colores desde el negro hasta la paleta A, en siete pasos
	push af			;53f6   ; se guarda todo
	push bc			;53f7
	push de			;53f8
	push hl			;53f9
	push af			;53fa
	ld hl,0d47ah		;53fb   ; 0xD47A la paleta puesta
	ld de,0d47bh		;53fe   ; 0xD47B la paleta puesta
	ld bc,0001fh		;5401
	xor a			;5404
	ld (hl),a			;5405
	ldir		;5406
	pop af			;5408   ; 32 bytes cada una
	ld l,a			;5409
	ld h,000h		;540a   ; el indice, en 16 bits
	add hl,hl			;540c   ; por 32
	add hl,hl			;540d
	add hl,hl			;540e
	add hl,hl			;540f
	add hl,hl			;5410
	ld de,0ac32h		;5411   ; tabla paletas
	add hl,de			;5414   ; la entrada que toca
	ld de,0d47ah		;5415   ; 0xD47A la paleta puesta
	ld b,007h		;5418   ; siete pasos
funde_paso:		; Un paso
	push bc			;541a
	push de			;541b
	push hl			;541c
	ld c,b			;541d
	ld b,010h		;541e   ; dieciseis colores
funde_color:		; Uno: rojo, azul y verde
	ld a,(hl)			;5420
	and 0f0h		;5421
	rrca			;5423
	rrca			;5424
	rrca			;5425
	rrca			;5426
	cp c			;5427   ; llega ya?
	jr c,funde_azul		;5428   ; funde_azul: Azul
	ld a,(de)			;542a
	add a,010h		;542b   ; rojo, uno mas
	ld (de),a			;542d
funde_azul:		; Azul
	ld a,(hl)			;542e
	and 00fh		;542f
	cp c			;5431
	jr c,funde_verde		;5432   ; funde_verde: Verde
	ld a,(de)			;5434
	inc a			;5435
	ld (de),a			;5436
funde_verde:		; Verde
	inc hl			;5437
	inc de			;5438
	ld a,(hl)			;5439
	cp c			;543a
	jr c,funde_otro		;543b   ; funde_otro: El siguiente
	ld a,(de)			;543d
	inc a			;543e
	ld (de),a			;543f
funde_otro:		; El siguiente
	inc hl			;5440
	inc de			;5441
	djnz funde_color		;5442   ; funde_color: Uno
	ld a,001h		;5444   ; que la mande la interrupcion
	ld (0d49ah),a		;5446   ; 0xD49A pide mandar la paleta
	halt			;5449   ; tres cuadros por paso
	halt			;544a   ; un cuadro
	halt			;544b   ; un cuadro
	pop hl			;544c
	pop de			;544d
	pop bc			;544e
	djnz funde_paso		;544f   ; funde_paso: Un paso
	pop hl			;5451   ; se recupera todo
	pop de			;5452
	pop bc			;5453
	pop af			;5454
	ret			;5455
apaga_colores:		; Baja los colores a negro, en siete pasos
	push af			;5456
	push bc			;5457
	push hl			;5458
	ld hl,0d47ah		;5459   ; 0xD47A la paleta puesta
	ld b,007h		;545c   ; siete
apaga_paso:		; Un paso
	push bc			;545e
	push hl			;545f
	ld b,010h		;5460
apaga_color:		; Uno
	ld a,(hl)			;5462
	and 0f0h		;5463
	jr z,apaga_azul		;5465   ; rojo, uno menos
	sub 010h		;5467
	ld c,a			;5469
	ld a,(hl)			;546a
	and 00fh		;546b
	or c			;546d
	ld (hl),a			;546e
apaga_azul:		; Azul
	ld a,(hl)			;546f
	and 00fh		;5470
	jr z,apaga_verde		;5472   ; apaga_verde: Verde
	dec a			;5474
	ld c,a			;5475
	ld a,(hl)			;5476
	and 0f0h		;5477
	or c			;5479
	ld (hl),a			;547a
apaga_verde:		; Verde
	inc hl			;547b
	ld a,(hl)			;547c
	or a			;547d
	jr z,apaga_otro		;547e   ; apaga_otro: El siguiente
	dec a			;5480
	ld (hl),a			;5481
apaga_otro:		; El siguiente
	inc hl			;5482
	djnz apaga_color		;5483   ; apaga_color: Uno
	ld a,001h		;5485   ; que la mande la interrupcion
	ld (0d49ah),a		;5487   ; 0xD49A pide mandar la paleta
	halt			;548a   ; dos cuadros por paso
	halt			;548b   ; un cuadro
	pop hl			;548c
	pop bc			;548d
	djnz apaga_paso		;548e   ; apaga_paso: Un paso
	pop hl			;5490
	pop bc			;5491
	pop af			;5492
	ret			;5493
recorrido:		; Juega el recorrido de la fase: el bucle principal
	call prepara_fase		;5494   ; prepara la fase
	ld a,00dh		;5497   ; banco 0x0D
	call pon_banco		;5499   ; pon_banco: Banco A en 0xA000, apuntado
	call 0be6ch		;549c   ; el reloj
	call banco_casa		;549f   ; banco_casa: Banco 3 en 0xA000, apuntado
vuelta:		; Una vuelta del recorrido
	ld a,00dh		;54a2   ; banco 0x0D
	call pon_banco		;54a4   ; pon_banco: Banco A en 0xA000, apuntado
	call 0beb2h		;54a7   ; descuenta el reloj
	call banco_casa		;54aa   ; banco_casa: Banco 3 en 0xA000, apuntado
	call 06b3dh		;54ad   ; capsulas, golpes, armas y fin de fase
	call lee_mando		;54b0   ; el mando
	ld a,(0d062h)		;54b3   ; 0xD062 como acaba: 0 sigue, 1 muerta, 2 fase hecha
	cp 001h		;54b6   ; muerta: el mando ya no cuenta
	jr nz,vuelta_sigue		;54b8   ; vuelta_sigue: Lo demas
	xor a			;54ba
	ld (0d474h),a		;54bb   ; 0xD474 el mando: derecha, izquierda, abajo, arriba, B, A (bits 0 a 5)
	ld (0d475h),a		;54be   ; 0xD475 recien apretado
	ld (0d476h),a		;54c1   ; 0xD476 apretado, con repeticion
vuelta_sigue:		; Lo demas
	call 066cfh		;54c4   ; puertas
	call 0678ah		;54c7   ; hablar
	call anda		;54ca   ; andar y mover el mapa
	call mueve_cosas		;54cd   ; mover las cosas y sus sprites
	call gente_que_entra		;54d0   ; la gente que entra por los lados
	call 06485h		;54d3   ; colores de los sprites
	call borra_ella		;54d6   ; borra a ella
	ld a,00fh		;54d9   ; banco 0x0F
	call pon_banco		;54db   ; pon_banco: Banco A en 0xA000, apuntado
	call 0b288h		;54de   ; el robot del fondo
	call banco_casa		;54e1   ; banco_casa: Banco 3 en 0xA000, apuntado
	call 064f2h		;54e4   ; altura: caer, escaleras y salto
	call guarda_ella		;54e7   ; guarda lo que hay debajo
	call pinta_ella		;54ea   ; y la pinta
	call 06408h		;54ed   ; atributos de los sprites
	ld a,001h		;54f0
	ld (0d473h),a		;54f2   ; cambia de pagina en la interrupcion
	halt			;54f5   ; un cuadro
	ld a,(0d8a7h)		;54f6   ; 0xD8A7 fase (0 a 5)
	or a			;54f9
	jr z,bicho		;54fa   ; bicho: Fase 0
	ld a,(0d062h)		;54fc   ; muerta: espera a un boton
	cp 001h		;54ff
	jr nz,vuelta_fin		;5501   ; vuelta_fin: Hecha la fase?
	call lee_mando		;5503   ; lee_mando: Lee cursores, mando 1, espacio y GRAPH
	ld a,(0d474h)		;5506   ; 0xD474 el mando: derecha, izquierda, abajo, arriba, B, A (bits 0 a 5)
	and 030h		;5509
	ret nz			;550b
vuelta_fin:		; Hecha la fase?
	ld a,(0d062h)		;550c   ; 0xD062 como acaba: 0 sigue, 1 muerta, 2 fase hecha
	cp 002h		;550f
	jr nz,vuelta		;5511   ; vuelta: Una vuelta del recorrido
	ld a,(0d8a7h)		;5513   ; 0xD8A7 fase (0 a 5)
	or a			;5516
	jr z,bicho		;5517   ; bicho: Fase 0
	ret			;5519
bicho:		; Fase 0: el bicho que cruza la jungla
	ld hl,0aedeh		;551a   ; tabla copia_del_bicho
	ld de,0d464h		;551d   ; la orden: copiar el bicho
	ld bc,0000fh		;5520
	ldir		;5523
	call bicho_guarda		;5525   ; guarda lo de debajo
	call 06afah		;5528   ; enciende el broche del marcador
	ld b,050h		;552b   ; 80 vueltas
bicho_vuelta:		; Una vuelta del bicho
	push bc			;552d
	call lee_mando		;552e   ; lee_mando: Lee cursores, mando 1, espacio y GRAPH
	call bicho_borra		;5531   ; bicho_borra: Devuelve lo que habia
	call bicho_anda		;5534   ; bicho_anda: Dos puntos a la izquierda cada cuatro vueltas
	call bicho_guarda		;5537   ; bicho_guarda: Guarda lo que hay debajo del bicho
	call bicho_pinta		;553a   ; bicho_pinta: Lo pinta en la pagina de atras
	pop bc			;553d
	ld a,001h		;553e
	ld (0d473h),a		;5540   ; 0xD473 pide cambiar de pagina
	halt			;5543   ; un cuadro
	ld a,(0d8d4h)		;5544   ; en la demostracion se sale con cualquier tecla
	or a			;5547
	jr z,bicho_habla		;5548   ; bicho_habla: Con otra tecla cambia el texto
	ld a,(0d474h)		;554a   ; 0xD474 el mando: derecha, izquierda, abajo, arriba, B, A (bits 0 a 5)
	and 03fh		;554d
	ret nz			;554f
bicho_habla:		; Con otra tecla cambia el texto
	ld a,(0d475h)		;5550   ; 0xD475 recien apretado
	and 03fh		;5553
	call nz,bicho_texto		;5555   ; bicho_texto: Cambia lo que grita ella
	djnz bicho_vuelta		;5558   ; bicho_vuelta: Una vuelta del bicho
	ret			;555a
bicho_guarda:		; Guarda lo que hay debajo del bicho
	ld a,(0d46ah)		;555b   ; 0xD46A la orden: destino Y
	ld h,000h		;555e
	ld l,a			;5560
	ld a,(0d479h)		;5561   ; 0xD479 pagina que se ve
	xor 001h		;5564
	ld h,a			;5566
	add hl,hl			;5567   ; por 32
	add hl,hl			;5568
	add hl,hl			;5569
	add hl,hl			;556a
	add hl,hl			;556b
	add hl,hl			;556c   ; por 4
	add hl,hl			;556d
	ld a,(0d468h)		;556e   ; 0xD468 la orden: destino X
	ld d,000h		;5571
	srl a		;5573
	ld e,a			;5575
	add hl,de			;5576
	ld de,0d49dh		;5577   ; 0xD49D lo que habia debajo de ella
	ld a,(00006h)		;557a   ; puerto del VDP para leer
	ld c,a			;557d   ; en C
	call gancho_musica		;557e   ; gancho_musica: Gancho de la interrupcion
	ld b,020h		;5581
bicho_guarda_linea:		; Una linea
	push bc			;5583
	call vram_lee		;5584   ; vram_lee: Prepara el VDP para leer de HL, primeros 64 KB
	ex de,hl			;5587   ; 26 bytes: 52 puntos
	ld b,01ah		;5588
	inir		;558a   ; de la VRAM, B bytes
	ex de,hl			;558c
	ld bc,00080h		;558d   ; una linea: 128 bytes
	add hl,bc			;5590   ; ocho puntos mas abajo
	pop bc			;5591
	djnz bicho_guarda_linea		;5592   ; bicho_guarda_linea: Una linea
	jp gancho_entero		;5594   ; gancho_entero: Gancho de la interrupcion
bicho_borra:		; Devuelve lo que habia
	ld a,(0d46ah)		;5597   ; 0xD46A la orden: destino Y
	ld h,000h		;559a
	ld l,a			;559c
	ld a,(0d479h)		;559d   ; 0xD479 pagina que se ve
	xor 001h		;55a0
	ld h,a			;55a2
	add hl,hl			;55a3   ; por 32
	add hl,hl			;55a4
	add hl,hl			;55a5
	add hl,hl			;55a6
	add hl,hl			;55a7
	add hl,hl			;55a8   ; por 4
	add hl,hl			;55a9
	ld a,(0d468h)		;55aa   ; 0xD468 la orden: destino X
	ld d,000h		;55ad
	srl a		;55af
	ld e,a			;55b1
	add hl,de			;55b2
	ld de,0d49dh		;55b3   ; 0xD49D lo que habia debajo de ella
	ld a,(00007h)		;55b6   ; puerto del VDP para escribir
	ld c,a			;55b9   ; en C
	ld b,020h		;55ba
bicho_borra_linea:		; Una linea
	push bc			;55bc
	call vram_escribe_ya		;55bd   ; vram_escribe_ya: Deja solo la musica en la interrupcion y prepara la escritura en HL
	ex de,hl			;55c0
	ld b,01ah		;55c1
	otir		;55c3   ; a la VRAM, B bytes
	ex de,hl			;55c5
	ld bc,00080h		;55c6   ; una linea: 128 bytes
	add hl,bc			;55c9   ; ocho puntos mas abajo
	pop bc			;55ca
	djnz bicho_borra_linea		;55cb   ; bicho_borra_linea: Una linea
	jp gancho_entero		;55cd   ; gancho_entero: Gancho de la interrupcion
bicho_anda:		; Dos puntos a la izquierda cada cuatro vueltas
	ld a,(0d89ch)		;55d0   ; 0xD89C cuenta del bicho
	inc a			;55d3
	ld (0d89ch),a		;55d4   ; 0xD89C cuenta del bicho
	and 003h		;55d7
	ret nz			;55d9
	ld hl,(0d468h)		;55da   ; 0xD468 la orden: destino X
	dec hl			;55dd
	dec hl			;55de
	ld (0d468h),hl		;55df   ; 0xD468 la orden: destino X
	ret			;55e2
bicho_pinta:		; Lo pinta en la pagina de atras
	ld a,(0d46ah)		;55e3   ; 0xD46A la orden: destino Y
	ld l,a			;55e6
	ld a,(0d479h)		;55e7   ; 0xD479 pagina que se ve
	xor 001h		;55ea
	ld h,a			;55ec
	ld (0d46ah),hl		;55ed   ; 0xD46A la orden: destino Y
	ld hl,0d464h		;55f0   ; orden en 0xD464
	call orden_vdp		;55f3   ; orden_vdp: Manda al VDP la orden de HL
	jp espera_vdp		;55f6   ; espera_vdp: Espera a que el VDP acabe la orden
bicho_texto:		; Cambia lo que grita ella
	ld a,(0c007h)		;55f9   ; 0xC007 de paso: columna, turno del texto o tecla
	and 001h		;55fc
	xor 001h		;55fe
	ld (0c007h),a		;5600   ; 0xC007 de paso: columna, turno del texto o tecla
	jp z,bicho_texto_2		;5603   ; bicho_texto_2: El otro texto
	ld a,06ah		;5606   ; borra el sitio del signo
	ld hl,00713h		;5608   ; columna 0x07, fila 0x13
	call letra		;560b   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	ld hl,00733h		;560e   ; columna 0x07, fila 0x33
	call letra		;5611   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	ld hl,00314h		;5614   ; columna 0x03, fila 0x14
	ld ix,0aeb2h		;5617   ; texto en 0xAEB2
	ld a,(ix+000h)		;561b
	call 08ef2h		;561e   ; b02 rotulo: Escribe el texto de IX hasta FFh
	ld hl,00316h		;5621   ; columna 0x03, fila 0x16
	ld ix,0aebdh		;5624   ; texto en 0xAEBD
	ld a,(ix+000h)		;5628
	call 08ef2h		;562b   ; b02 rotulo: Escribe el texto de IX hasta FFh
	ld hl,00334h		;562e   ; columna 0x03, fila 0x34
	ld ix,0aeb2h		;5631   ; texto en 0xAEB2
	ld a,(ix+000h)		;5635
	call 08ef2h		;5638   ; b02 rotulo: Escribe el texto de IX hasta FFh
	ld hl,00336h		;563b
	ld ix,0aebdh		;563e
	ld a,(ix+000h)		;5642
	jp 08ef2h		;5645   ; b02 rotulo: Escribe el texto de IX hasta FFh
bicho_texto_2:		; El otro texto
	ld hl,00314h		;5648   ; columna 0x03, fila 0x14
	ld ix,0aec8h		;564b   ; texto en 0xAEC8
	ld a,(ix+000h)		;564f
	call 08ef2h		;5652   ; b02 rotulo: Escribe el texto de IX hasta FFh
	ld hl,00316h		;5655   ; columna 0x03, fila 0x16
	ld ix,0aed3h		;5658   ; texto en 0xAED3
	ld a,(ix+000h)		;565c
	call 08ef2h		;565f   ; b02 rotulo: Escribe el texto de IX hasta FFh
	ld hl,00334h		;5662   ; columna 0x03, fila 0x34
	ld ix,0aec8h		;5665   ; texto en 0xAEC8
	ld a,(ix+000h)		;5669
	call 08ef2h		;566c   ; b02 rotulo: Escribe el texto de IX hasta FFh
	ld hl,00336h		;566f
	ld ix,0aed3h		;5672
	ld a,(ix+000h)		;5676
	jp 08ef2h		;5679   ; b02 rotulo: Escribe el texto de IX hasta FFh
prepara_fase:		; Todo a cero, el marco, las casillas, la escena y las cosas de la fase
	ld hl,0d8aah		;567c   ; 0xD8AA marcas de la fase, o estrellas
	ld de,0d8abh		;567f   ; marcas a cero
	ld bc,00016h		;5682
	xor a			;5685
	ld (hl),a			;5686
	ldir		;5687
	ld hl,0d8cah		;5689   ; 0xD8CA salas cuya capsula ya se cogio (10)
	ld de,0d8cbh		;568c   ; ninguna capsula cogida
	ld bc,00009h		;568f
	xor a			;5692
	ld (hl),a			;5693
	ldir		;5694
	ld (0d8c1h),a		;5696   ; ni corazones, ni frutas, ni espada
	ld (0d8a8h),a		;5699   ; 0xD8A8 sala (0: la calle)
	ld (0d8c7h),a		;569c   ; 0xD8C7 lleva el platano
	ld (0d8c8h),a		;569f   ; 0xD8C8 lleva la uva
	ld (0d8c9h),a		;56a2   ; 0xD8C9 lleva el melon
	ld (0d8c6h),a		;56a5   ; 0xD8C6 tiene la espada
	ld (0dc72h),a		;56a8   ; 0xDC72 le han dado (pelea: bit 0 cae, 1 vuela, 2 hacia que lado, 3 fuerte, 4 toca suelo)
	ld (0dc76h),a		;56ab   ; ni arma
	ld (0d063h),a		;56ae   ; 0xD063 arma que lleva (0 a 3)
	ld h,000h		;56b1   ; la musica de la fase
	ld a,(0d8a7h)		;56b3   ; 0xD8A7 fase (0 a 5)
	ld l,a			;56b6
	ld de,0af15h		;56b7   ; tabla musica_de_fase
	add hl,de			;56ba   ; la entrada que toca
	ld b,(hl)			;56bb
	ld a,(0d8d4h)		;56bc   ; en la demostracion no cambia
	or a			;56bf
	ld a,b			;56c0
	call z,pon_musica		;56c1   ; pon_musica: Calla y pone la musica A
	ld h,000h		;56c4
	ld a,(0d8a7h)		;56c6   ; 0xD8A7 fase (0 a 5)
	ld l,a			;56c9
	add hl,hl			;56ca   ; cuatro bytes: capa, sala, X e Y
	add hl,hl			;56cb
	ld de,0aeedh		;56cc   ; tabla principio_de_fase
	add hl,de			;56cf   ; la entrada que toca
	ld a,(hl)			;56d0   ; lo que pone la tabla
	ld (0c05fh),a		;56d1   ; 0xC05F capa del mapa (0 a 7)
	inc hl			;56d4
	ld a,(hl)			;56d5
	ld (0d8a6h),a		;56d6   ; 0xD8A6 sala dentro de la tira
	inc hl			;56d9
	ld a,(hl)			;56da
	ld (0d89eh),a		;56db   ; 0xD89E X de ella
	inc hl			;56de
	ld a,(hl)			;56df
	ld (0d89fh),a		;56e0   ; 0xD89F Y de ella
	ld a,001h		;56e3
	ld (0d89dh),a		;56e5   ; mira a la derecha
	ld hl,0c060h		;56e8   ; 0xC060 el mapa: 256 columnas de 16 casillas
	ld (0d49bh),hl		;56eb   ; 0xD49B casilla del mapa en la columna izquierda
	ld a,(0d8a7h)		;56ee   ; 0xD8A7 fase (0 a 5)
	cp 003h		;56f1
	jr z,prepara_fase_2		;56f3   ; la fase 3 sigue con la energia del mar
	ld a,014h		;56f5   ; las demas empiezan con 20
	ld (0d8c2h),a		;56f7   ; 0xD8C2 energia
prepara_fase_2:		; La pantalla
	call prepara_pantalla		;56fa   ; prepara_pantalla: Apaga, borra la VRAM y deja a cero la orden, las cosas y la paleta
	call pinta_marco		;56fd   ; pinta_marco: Pinta el marco
	call enciende		;5700   ; enciende: Enciende la pantalla
	ld a,(0c05fh)		;5703   ; 0xC05F capa del mapa (0 a 7)
	call funde_a		;5706   ; funde_a: Sube los colores desde el negro hasta la paleta A, en siete pasos
	ld a,(0d8a7h)		;5709   ; el mar y la fase 0 no tienen salas
	or a			;570c
	jr z,prepara_fase_3		;570d   ; prepara_fase_3: La capa y la escena
	cp 002h		;570f
	jr z,prepara_fase_3		;5711   ; prepara_fase_3: La capa y la escena
	call sube_ella		;5713   ; sube_ella: Pinta en la pagina 2 los ocho dibujos de ella andando, de 16 x 24, y s
	call sube_gente		;5716   ; sube_gente: Pinta en la pagina 2 los 54 retratos
	ld a,006h		;5719
	call sube_salas		;571b   ; sube_salas: Monta en la VRAM las 224 casillas de las salas
prepara_fase_3:		; La capa y la escena
	ld a,(0c05fh)		;571e   ; 0xC05F capa del mapa (0 a 7)
	call sube_capa		;5721   ; sube_capa: Monta en la VRAM las 224 casillas de la capa A
	call monta_escena		;5724   ; monta_escena: Monta la calle o la sala
	ld a,(0d8a7h)		;5727   ; 0xD8A7 fase (0 a 5)
	cp 002h		;572a
	call z,sube_tabla		;572c   ; sube_tabla: Fase 2
	ld a,(0d8a7h)		;572f   ; 0xD8A7 fase (0 a 5)
	or a			;5732
	call z,070b1h		;5733   ; b01 pon_el_cuadro: Fase 0
	call sube_robot		;5736   ; sube_robot: Pinta en la pagina 3 el robot que espera al fondo de la fase
	jp pon_cosas		;5739   ; pon_cosas: Prepara las cosas de esta fase y esta sala
sube_tabla:		; Fase 2: ella en la tabla, 4 x 4 casillas de la capa
	ld ix,0af05h		;573c   ; tabla ella_en_la_tabla
	ld de,00048h		;5740
	ld b,004h		;5743   ; cuatro filas
tabla_fila:		; Una fila
	push bc			;5745
	ld b,004h		;5746
tabla_casilla:		; Una casilla
	push bc			;5748
	ld l,(ix+000h)		;5749
	ld a,l			;574c
	or a			;574d
	jr z,tabla_otra		;574e   ; tabla_otra: La siguiente
	ld h,000h		;5750
	add hl,hl			;5752   ; por 32
	add hl,hl			;5753
	add hl,hl			;5754
	add hl,hl			;5755
	add hl,hl			;5756
	call gancho_musica		;5757   ; gancho_musica: Gancho de la interrupcion
	call vram_lee_alta		;575a   ; vram_lee_alta: Lo mismo en los otros 64 KB
	ld a,(00006h)		;575d   ; puerto del VDP para leer
	ld c,a			;5760   ; en C
	ld b,020h		;5761
	ld hl,0c01fh		;5763   ; 0xC01F la casilla montada (32 bytes)
	inir		;5766   ; de la VRAM, B bytes
	call gancho_entero		;5768   ; gancho_entero: Gancho de la interrupcion
	ld hl,0c01fh		;576b   ; 0xC01F la casilla montada (32 bytes)
	call pinta_casilla		;576e   ; pinta_casilla: Los 32 bytes de HL, en la columna D, fila E
tabla_otra:		; La siguiente
	pop bc			;5771
	inc d			;5772
	inc ix		;5773
	djnz tabla_casilla		;5775   ; tabla_casilla: Una casilla
	pop bc			;5777
	ld a,d			;5778
	sub 004h		;5779
	ld d,a			;577b
	inc e			;577c
	djnz tabla_fila		;577d   ; tabla_fila: Una fila
	ret			;577f
sube_robot:		; Pinta en la pagina 3 el robot que espera al fondo de la fase
	ld a,(0c05fh)		;5780   ; 0xC05F capa del mapa (0 a 7)
	add a,a			;5783   ; cuatro bytes: banco, fila y donde esta
	add a,a			;5784
	ld l,a			;5785
	ld h,000h		;5786   ; el indice, en 16 bits
	ld de,0af1bh		;5788   ; tabla robot_del_fondo
	add hl,de			;578b   ; la entrada que toca
	push hl			;578c
	pop ix		;578d
	ld l,(ix+002h)		;578f
	ld h,(ix+003h)		;5792
	push hl			;5795
	pop iy		;5796
	ld d,000h		;5798
	ld e,(ix+001h)		;579a
	ld a,00dh		;579d   ; banco 0x0D
	call pon_banco		;579f   ; pon_banco: Banco A en 0xA000, apuntado
	ld a,(iy+000h)		;57a2
	ex af,af'			;57a5
	ld b,(iy+001h)		;57a6
	call banco_casa		;57a9   ; banco_casa: Banco 3 en 0xA000, apuntado
robot_fila:		; Una fila
	push bc			;57ac
	push de			;57ad
	ex af,af'			;57ae
	ld b,a			;57af
	ex af,af'			;57b0
robot_casilla:		; Una casilla
	ld a,00dh		;57b1   ; banco 0x0D
	call pon_banco		;57b3   ; pon_banco: Banco A en 0xA000, apuntado
	ld a,(iy+002h)		;57b6
	call banco_casa		;57b9   ; banco_casa: Banco 3 en 0xA000, apuntado
	or a			;57bc   ; 0: hueco
	jr z,robot_otra		;57bd   ; robot_otra: La siguiente
	ld l,a			;57bf
	ld h,000h		;57c0   ; el indice, en 16 bits
	ld a,(ix+000h)		;57c2
	call pon_banco		;57c5   ; pon_banco: Banco A en 0xA000, apuntado
	call monta_casilla		;57c8   ; monta_casilla: Monta en 0xC01F la casilla HL del banco puesto
	call banco_casa		;57cb   ; banco_casa: Banco 3 en 0xA000, apuntado
	ld hl,0c01fh		;57ce   ; 0xC01F la casilla montada (32 bytes)
	call pinta_casilla		;57d1   ; pinta_casilla: Los 32 bytes de HL, en la columna D, fila E
robot_otra:		; La siguiente
	inc iy		;57d4
	inc d			;57d6
	djnz robot_casilla		;57d7   ; robot_casilla: Una casilla
	pop de			;57d9
	pop bc			;57da
	inc e			;57db
	djnz robot_fila		;57dc   ; robot_fila: Una fila
	ret			;57de
anda:		; Andar y correr el mapa, de 8 en 8 puntos
	push af			;57df   ; se guarda todo
	push bc			;57e0
	push de			;57e1
	push hl			;57e2
	xor a			;57e3
	ld (0d8a0h),a		;57e4   ; 0xD8A0 ha andado
	ld (0d8a4h),a		;57e7   ; 0xD8A4 sube un escalon, o cae
	ld a,(0d8a7h)		;57ea   ; 0xD8A7 fase (0 a 5)
	cp 002h		;57ed
	jr nz,anda_golpe		;57ef   ; anda_golpe: Recien golpeada, retrocede sola
	ld a,(0d474h)		;57f1   ; en el mar va sola a la derecha
	and 038h		;57f4
	or 001h		;57f6
	ld (0d474h),a		;57f8   ; 0xD474 el mando: derecha, izquierda, abajo, arriba, B, A (bits 0 a 5)
	jr anda_mando		;57fb   ; anda_mando: Que lado?
anda_golpe:		; Recien golpeada, retrocede sola
	ld a,(0dc76h)		;57fd   ; 0xDC76 vueltas sin que le den
	cp 011h		;5800
	jr c,anda_mando		;5802   ; anda_mando: Que lado?
	ld a,(0d8a9h)		;5804   ; 0xD8A9 hacia donde mira (1: derecha)
	ld b,001h		;5807
	or a			;5809   ; hacia el lado contrario
	jr nz,anda_golpe_2		;580a   ; anda_golpe_2: Como si lo apretara
	ld b,002h		;580c
anda_golpe_2:		; Como si lo apretara
	ld a,b			;580e
	ld (0d474h),a		;580f   ; 0xD474 el mando: derecha, izquierda, abajo, arriba, B, A (bits 0 a 5)
anda_mando:		; Que lado?
	ld a,(0d474h)		;5812   ; 0xD474 el mando: derecha, izquierda, abajo, arriba, B, A (bits 0 a 5)
	and 003h		;5815   ; los dos a la vez: ninguno
	cp 003h		;5817
	jp z,no_corre		;5819   ; no_corre: No corre
	ld a,(0d474h)		;581c   ; 0xD474 el mando: derecha, izquierda, abajo, arriba, B, A (bits 0 a 5)
	and 001h		;581f
	jr nz,anda_derecha		;5821   ; anda_derecha: Derecha
	ld a,(0d474h)		;5823   ; 0xD474 el mando: derecha, izquierda, abajo, arriba, B, A (bits 0 a 5)
	and 002h		;5826
	jp z,no_corre		;5828   ; no_corre: No corre
	ld a,(0d8a9h)		;582b   ; miraba a la derecha: solo se gira
	or a			;582e   ; es cero?
	jp z,anda_izquierda		;582f   ; anda_izquierda: Izquierda
	ld a,001h		;5832
	ld (0d8a9h),a		;5834   ; 0xD8A9 hacia donde mira (1: derecha)
	jp no_corre		;5837   ; no_corre: No corre
anda_izquierda:		; Izquierda: mira las tres casillas de al lado
	call casilla_de_ella		;583a   ; casilla_de_ella: HL = casilla del mapa donde tiene la cabeza
	ld de,0fff0h		;583d   ; casillas de la columna de la izquierda: a sus pies, y dos encima
	call choca		;5840   ; choca: Acarreo si la casilla HL + DE no se atraviesa
	jp c,no_corre		;5843   ; no_corre: No corre
	ld de,0fff1h		;5846   ; casilla a 0xFFF1 de ella
	call choca		;5849   ; choca: Acarreo si la casilla HL + DE no se atraviesa
	jp c,no_corre		;584c   ; no_corre: No corre
	ld de,0fff2h		;584f   ; casilla a 0xFFF2 de ella
	call choca		;5852   ; choca: Acarreo si la casilla HL + DE no se atraviesa
	jp nc,izquierda_ventana		;5855   ; izquierda_ventana: En la mitad derecha de la ventana anda ella
	ld a,001h		;5858   ; un escalon: sube
	ld (0d8a4h),a		;585a   ; 0xD8A4 sube un escalon, o cae
izquierda_ventana:		; En la mitad derecha de la ventana anda ella
	ld a,(0d89eh)		;585d   ; 0xD89E X de ella
	cp 060h		;5860
	jp c,izquierda_mapa		;5862   ; ocho puntos
	sub 008h		;5865
	ld (0d89eh),a		;5867   ; 0xD89E X de ella
	ld a,001h		;586a
	ld (0d8a0h),a		;586c   ; 0xD8A0 ha andado
	jp no_corre		;586f   ; no_corre: No corre
izquierda_mapa:		; Si no, corre el mapa, si queda
	ld hl,(0d49bh)		;5872   ; 0xD49B casilla del mapa en la columna izquierda
	ld de,0c060h		;5875   ; 0xC060 el mapa: 256 columnas de 16 casillas
	or a			;5878
	sbc hl,de		;5879
	ld a,001h		;587b
	ld (0d8a0h),a		;587d   ; 0xD8A0 ha andado
	jp nz,corre_mapa		;5880   ; corre_mapa: Corre el mapa
	ld a,(0d89eh)		;5883   ; 0xD89E X de ella
	cp 020h		;5886   ; el borde
	ld a,000h		;5888
	ld (0d8a0h),a		;588a   ; 0xD8A0 ha andado
	jp z,no_corre		;588d   ; no_corre: No corre
	ld a,(0d89eh)		;5890   ; 0xD89E X de ella
	sub 008h		;5893
	ld (0d89eh),a		;5895   ; 0xD89E X de ella
	ld a,001h		;5898
	ld (0d8a0h),a		;589a   ; 0xD8A0 ha andado
	jp no_corre		;589d   ; no_corre: No corre
anda_derecha:		; Derecha
	ld a,(0d8a9h)		;58a0   ; 0xD8A9 hacia donde mira (1: derecha)
derecha_gira:		; Miraba a la izquierda: solo se gira
	or a			;58a3   ; es cero?
	jp nz,derecha_mira		;58a4   ; derecha_mira: Las tres casillas del otro lado
	xor a			;58a7
	ld (0d8a9h),a		;58a8   ; 0xD8A9 hacia donde mira (1: derecha)
	jp no_corre		;58ab   ; no_corre: No corre
derecha_mira:		; Las tres casillas del otro lado
	call casilla_de_ella		;58ae   ; casilla_de_ella: HL = casilla del mapa donde tiene la cabeza
	ld de,00020h		;58b1   ; casilla a 0x0020 de ella
	call choca		;58b4   ; choca: Acarreo si la casilla HL + DE no se atraviesa
	jr c,no_corre		;58b7   ; no_corre: No corre
	ld de,00021h		;58b9   ; casilla a 0x0021 de ella
	call choca		;58bc   ; choca: Acarreo si la casilla HL + DE no se atraviesa
	jr c,no_corre		;58bf   ; no_corre: No corre
	ld de,00022h		;58c1   ; casilla a 0x0022 de ella
	call choca		;58c4   ; choca: Acarreo si la casilla HL + DE no se atraviesa
	jr nc,derecha_ventana		;58c7   ; derecha_ventana: En la mitad izquierda de la ventana anda ella
	ld a,001h		;58c9
	ld (0d8a4h),a		;58cb   ; 0xD8A4 sube un escalon, o cae
derecha_ventana:		; En la mitad izquierda de la ventana anda ella
	ld a,(0d89eh)		;58ce   ; 0xD89E X de ella
	cp 058h		;58d1
	jr nc,derecha_mapa		;58d3   ; derecha_mapa: Si no, corre el mapa, si queda
	add a,008h		;58d5
	ld (0d89eh),a		;58d7   ; 0xD89E X de ella
	ld a,001h		;58da
	ld (0d8a0h),a		;58dc   ; 0xD8A0 ha andado
	jr no_corre		;58df   ; no_corre: No corre
derecha_mapa:		; Si no, corre el mapa, si queda
	ld a,(0c05fh)		;58e1   ; 0xC05F capa del mapa (0 a 7)
	ld l,a			;58e4
	ld h,000h		;58e5   ; el indice, en 16 bits
	add hl,hl			;58e7   ; hasta donde llega cada capa
	ld de,0afb7h		;58e8   ; tabla topes_de_capa
	add hl,de			;58eb   ; la entrada que toca
	ld e,(hl)			;58ec   ; la palabra de la tabla
	inc hl			;58ed
	ld d,(hl)			;58ee
	ld hl,(0d49bh)		;58ef   ; 0xD49B casilla del mapa en la columna izquierda
	sbc hl,de		;58f2
	ld a,001h		;58f4
	ld (0d8a0h),a		;58f6   ; 0xD8A0 ha andado
	jr nz,corre_mapa		;58f9   ; corre_mapa: Corre el mapa
	ld a,(0d8a7h)		;58fb   ; 0xD8A7 fase (0 a 5)
	cp 002h		;58fe
	jr nz,derecha_borde		;5900   ; derecha_borde: El borde de la ventana
	ld a,(0d89eh)		;5902   ; 0xD89E X de ella
	cp 060h		;5905
	jr derecha_borde_2		;5907   ; derecha_borde_2: Ha llegado?
derecha_borde:		; El borde de la ventana
	ld a,(0d89eh)		;5909   ; 0xD89E X de ella
	cp 090h		;590c
derecha_borde_2:		; Ha llegado?
	ld a,000h		;590e
	ld (0d8a0h),a		;5910   ; 0xD8A0 ha andado
	jr z,no_corre		;5913   ; no_corre: No corre
	ld a,(0d89eh)		;5915   ; 0xD89E X de ella
	add a,008h		;5918
	ld (0d89eh),a		;591a   ; 0xD89E X de ella
	ld a,001h		;591d
	ld (0d8a0h),a		;591f   ; 0xD8A0 ha andado
	jr no_corre		;5922   ; no_corre: No corre
corre_mapa:		; Corre el mapa
	ld a,(0d474h)		;5924   ; 0xD474 el mando: derecha, izquierda, abajo, arriba, B, A (bits 0 a 5)
	and 003h		;5927
	cp 003h		;5929
	jr nz,copia_ventana		;592b   ; copia_ventana: Copia la ventana de una pagina a otra, corrida o no, y pinta la column
no_corre:		; No corre
	xor a			;592d
copia_ventana:		; Copia la ventana de una pagina a otra, corrida o no, y pinta la columna que entra
	ld l,a			;592e
	ld h,000h		;592f   ; dos ordenes por lado: una por pagina
	add hl,hl			;5931
	ld a,(0d479h)		;5932   ; 0xD479 pagina que se ve
	ld e,a			;5935
	ld d,000h		;5936
	add hl,de			;5938
	push hl			;5939
	add hl,hl			;593a   ; por 16
	add hl,hl			;593b   ; 16 bytes cada una
	add hl,hl			;593c
	add hl,hl			;593d
	ld de,0af33h		;593e   ; tabla copias_de_ventana
	add hl,de			;5941   ; la entrada que toca
	call orden_vdp		;5942   ; orden_vdp: Manda al VDP la orden de HL
	pop hl			;5945
	add hl,hl			;5946
	push hl			;5947
	add hl,hl			;5948
	pop de			;5949
	add hl,de			;594a
	ld de,0af93h		;594b   ; tabla pasos_de_ventana
	add hl,de			;594e   ; la entrada que toca
	push hl			;594f
	pop ix		;5950
	ld hl,(0d49bh)		;5952   ; 0xD49B casilla del mapa en la columna izquierda
	ld e,(ix+000h)		;5955   ; +0x00 cuanto corre el mapa
	ld d,(ix+001h)		;5958   ; +0x01 cuanto corre el mapa (alto)
	add hl,de			;595b
	ld (0d49bh),hl		;595c   ; 0xD49B casilla del mapa en la columna izquierda
	ld e,(ix+002h)		;595f   ; +0x02 que columna entra
	ld d,(ix+003h)		;5962   ; la columna del mapa que entra
	add hl,de			;5965
	ld e,(ix+004h)		;5966   ; +0x04 donde se pinta: fila
	ld d,(ix+005h)		;5969   ; +0x05 donde se pinta: columna
	ld a,(0c05fh)		;596c   ; 0xC05F capa del mapa (0 a 7)
	call pinta_columna		;596f   ; pinta_columna: Pinta la columna de 16 casillas de HL en DE, capa A
	pop hl			;5972   ; y la pinta
	pop de			;5973
	pop bc			;5974
	pop af			;5975
	ret			;5976
casilla_de_ella:		; HL = casilla del mapa donde tiene la cabeza
	push af			;5977
	push de			;5978
	ld a,(0d89eh)		;5979   ; 0xD89E X de ella
	sub 020h		;597c   ; en la ventana
	and 0f8h		;597e
	ld l,a			;5980
	ld h,000h		;5981   ; 16 casillas por columna
	add hl,hl			;5983
	ld a,(0d89fh)		;5984   ; 0xD89F Y de ella
	sub 008h		;5987
	srl a		;5989   ; entre 8
	srl a		;598b
	srl a		;598d
	ld e,a			;598f
	ld d,000h		;5990
	add hl,de			;5992
	ld de,(0d49bh)		;5993   ; 0xD49B casilla del mapa en la columna izquierda
	add hl,de			;5997
	pop de			;5998
	pop af			;5999
	ret			;599a
choca:		; Acarreo si la casilla HL + DE no se atraviesa
	push af			;599b   ; se guarda todo
	push bc			;599c
	push de			;599d
	push hl			;599e
	push de			;599f
	push hl			;59a0
	add hl,de			;59a1
	push hl			;59a2
	ld a,(0c05fh)		;59a3   ; 0xC05F capa del mapa (0 a 7)
	add a,a			;59a6
	ld l,a			;59a7
	ld h,000h		;59a8   ; el final del mapa
	ld de,0afc7h		;59aa   ; tabla finales_de_capa
	add hl,de			;59ad   ; la entrada que toca
	ld e,(hl)			;59ae   ; la palabra de la tabla
	inc hl			;59af
	ld d,(hl)			;59b0
	pop hl			;59b1
	ld a,l			;59b2
	and 0f0h		;59b3
	ld l,a			;59b5
	sbc hl,de		;59b6   ; fuera del mapa: choca
	pop hl			;59b8
	pop de			;59b9
	jr z,choca_fin		;59ba   ; choca_fin: Resultado
	add hl,de			;59bc
	ld a,(hl)			;59bd
	push af			;59be
	ld a,(0c05fh)		;59bf   ; 0xC05F capa del mapa (0 a 7)
	ld l,a			;59c2
	ld h,000h		;59c3   ; el indice, en 16 bits
	add hl,hl			;59c5   ; las casillas solidas de la capa
	ld de,0afd7h		;59c6   ; tabla solidas_de_capa
	add hl,de			;59c9   ; la entrada que toca
	ld e,(hl)			;59ca   ; la palabra de la tabla
	inc hl			;59cb
	ld d,(hl)			;59cc
	ex de,hl			;59cd
	pop af			;59ce
	ld c,(hl)			;59cf
	ld b,000h		;59d0
	inc hl			;59d2   ; esta en la lista?
	cpir		;59d3
choca_fin:		; Resultado
	pop hl			;59d5
	pop de			;59d6
	pop bc			;59d7
	jr z,choca_si		;59d8   ; choca_si: Choca
	pop af			;59da
	or a			;59db
	ret			;59dc
choca_si:		; Choca
	pop af			;59dd
	scf			;59de
	ret			;59df
gente_que_entra:		; Repinta a la gente al correr el mapa, por mitades
	push af			;59e0   ; se guarda todo
	push bc			;59e1
	push de			;59e2
	push hl			;59e3
	push ix		;59e4
	push iy		;59e6
	ld hl,(0d49bh)		;59e8   ; 0xD49B casilla del mapa en la columna izquierda
	ld de,0c060h		;59eb   ; 0xC060 el mapa: 256 columnas de 16 casillas
	or a			;59ee
	sbc hl,de		;59ef   ; distancia al principio del mapa
	srl h		;59f1   ; entre 16: en columnas
	rr l		;59f3
	srl h		;59f5
	rr l		;59f7
	srl h		;59f9
	rr l		;59fb
	srl h		;59fd
	rr l		;59ff
	ld a,l			;5a01
	ld (0c009h),a		;5a02   ; 0xC009 de paso: capa, columna o fotograma
	ld b,049h		;5a05   ; 73 personas
	ld iy,0d464h		;5a07   ; 0xD464 la orden del VDP
	ld ix,0a8f7h		;5a0b   ; tabla gente
	ld de,00006h		;5a0f
gente_otra:		; Una
	ld a,(0d8a7h)		;5a12   ; 0xD8A7 fase (0 a 5)
	cp (ix+000h)		;5a15   ; +0x00 fase
	jr nz,gente_sigue		;5a18   ; gente_sigue: La siguiente
	ld a,(0d8a8h)		;5a1a   ; 0xD8A8 sala (0: la calle)
	cp (ix+001h)		;5a1d   ; +0x01 sala
	jr nz,gente_sigue		;5a20   ; gente_sigue: La siguiente
	ld a,(0c009h)		;5a22   ; 0xC009 de paso: capa, columna o fotograma
	dec a			;5a25   ; justo en un borde?
	cp (ix+002h)		;5a26   ; +0x02 columna
	jr z,gente_mitad_d		;5a29   ; gente_mitad_d: Su mitad derecha
	inc a			;5a2b
	cp (ix+002h)		;5a2c   ; +0x02 columna
	jr z,gente_mitad_i		;5a2f   ; gente_mitad_i: Su mitad izquierda
	add a,00eh		;5a31
	cp (ix+002h)		;5a33   ; +0x02 columna
	jr z,gente_mitad_d		;5a36   ; gente_mitad_d: Su mitad derecha
	inc a			;5a38
	cp (ix+002h)		;5a39   ; +0x02 columna
	jr z,gente_mitad_i		;5a3c   ; gente_mitad_i: Su mitad izquierda
gente_sigue:		; La siguiente
	add ix,de		;5a3e   ; la siguiente
	djnz gente_otra		;5a40   ; gente_otra: Una
	pop iy		;5a42
	pop ix		;5a44
	pop hl			;5a46   ; se recupera todo
	pop de			;5a47
	pop bc			;5a48
	pop af			;5a49
	ret			;5a4a
gente_mitad_i:		; Su mitad izquierda
	push bc			;5a4b
	push de			;5a4c
	call orden_gente		;5a4d   ; orden_gente: La copia de medio retrato, de 8 x 24
	ld hl,0d464h		;5a50   ; orden en 0xD464
	call orden_vdp		;5a53   ; orden_vdp: Manda al VDP la orden de HL
	pop de			;5a56
	pop bc			;5a57
	jr gente_sigue		;5a58   ; gente_sigue: La siguiente
gente_mitad_d:		; Su mitad derecha
	push bc			;5a5a
	push de			;5a5b
	call orden_gente		;5a5c   ; orden_gente: La copia de medio retrato, de 8 x 24
	ld de,00008h		;5a5f
	ld l,(iy+000h)		;5a62   ; +0x00 origen X (R#32)
	ld h,(iy+001h)		;5a65   ; +0x01 origen X (R#33)
	add hl,de			;5a68
	ld (iy+000h),l		;5a69   ; +0x00 origen X (R#32)
	ld (iy+001h),h		;5a6c   ; +0x01 origen X (R#33)
	ld l,(iy+004h)		;5a6f   ; +0x04 destino X (R#36)
	ld h,(iy+005h)		;5a72   ; +0x05 destino X (R#37)
	add hl,de			;5a75
	ld (iy+004h),l		;5a76   ; +0x04 destino X (R#36)
	ld (iy+005h),h		;5a79   ; +0x05 destino X (R#37)
	ld hl,0d464h		;5a7c   ; orden en 0xD464
	call orden_vdp		;5a7f   ; orden_vdp: Manda al VDP la orden de HL
	pop de			;5a82
	pop bc			;5a83
	jr gente_sigue		;5a84   ; gente_sigue: La siguiente
orden_gente:		; La copia de medio retrato, de 8 x 24
	ld a,(ix+004h)		;5a86   ; +0x04 retrato
	ld b,a			;5a89
	and 00fh		;5a8a
	rlca			;5a8c
	rlca			;5a8d
	rlca			;5a8e
	rlca			;5a8f
	ld (iy+000h),a		;5a90   ; +0x00 origen X (R#32)
	ld (iy+001h),000h		;5a93   ; +0x01 origen X (R#33)
	ld a,b			;5a97
	and 0f0h		;5a98
	rrca			;5a9a
	ld b,a			;5a9b
	add a,a			;5a9c
	add a,b			;5a9d
	ld l,a			;5a9e
	ld de,00258h		;5a9f
	add hl,de			;5aa2
	ld (iy+002h),l		;5aa3   ; +0x02 origen Y (R#34)
	ld (iy+003h),h		;5aa6   ; +0x03 origen Y (R#35)
	ld a,(0c009h)		;5aa9   ; 0xC009 de paso: capa, columna o fotograma
	ld b,a			;5aac
	ld a,(ix+002h)		;5aad   ; +0x02 columna
	add a,004h		;5ab0
	sub b			;5ab2
	add a,a			;5ab3
	add a,a			;5ab4
	add a,a			;5ab5
	ld (iy+004h),a		;5ab6   ; +0x04 destino X (R#36)
	ld (iy+005h),000h		;5ab9   ; +0x05 destino X (R#37)
	ld a,(ix+003h)		;5abd   ; +0x03 fila
	inc a			;5ac0
	add a,a			;5ac1
	add a,a			;5ac2
	add a,a			;5ac3
	ld (iy+006h),a		;5ac4   ; +0x06 destino Y (R#38)
	ld a,(0d479h)		;5ac7   ; 0xD479 pagina que se ve
	xor 001h		;5aca
	ld (iy+007h),a		;5acc   ; +0x07 destino Y (R#39)
	ld (iy+008h),008h		;5acf   ; +0x08 ancho (R#40)
	ld (iy+009h),000h		;5ad3   ; +0x09 ancho (R#41)
	ld (iy+00ah),018h		;5ad7   ; +0x0A alto (R#42)
	ld (iy+00bh),000h		;5adb   ; +0x0B alto (R#43)
	ld (iy+00ch),000h		;5adf   ; +0x0C color (R#44)
	ld (iy+00dh),000h		;5ae3   ; +0x0D argumento (R#45)
	ld (iy+00eh),098h		;5ae7   ; +0x0E orden (R#46)
	ret			;5aeb
borra_ella:		; Devuelve lo que habia debajo de ella
	push af			;5aec   ; se guarda todo
	push bc			;5aed
	push de			;5aee
	push hl			;5aef
	ld a,(0d479h)		;5af0   ; 0xD479 pagina que se ve
	xor 001h		;5af3   ; la pagina de atras
	rrca			;5af5
	ld d,a			;5af6
	ld e,000h		;5af7
	ld a,(0d89fh)		;5af9   ; 0xD89F Y de ella
	ld l,000h		;5afc
	ld h,a			;5afe
	srl h		;5aff
	rr l		;5b01
	add hl,de			;5b03
	ld a,(0d8a0h)		;5b04   ; 0xD8A0 ha andado
	or a			;5b07
	ld b,000h		;5b08   ; si el mapa ha corrido, 8 puntos mas alla
	jr z,borra_ella_2		;5b0a   ; borra_ella_2: Donde
	ld a,(0d474h)		;5b0c   ; 0xD474 el mando: derecha, izquierda, abajo, arriba, B, A (bits 0 a 5)
	and 003h		;5b0f
	jr z,borra_ella_2		;5b11   ; borra_ella_2: Donde
	and 002h		;5b13
	ld b,0f8h		;5b15
	jr z,borra_ella_2		;5b17   ; borra_ella_2: Donde
	ld b,008h		;5b19
borra_ella_2:		; Donde
	ld a,(0d89eh)		;5b1b   ; 0xD89E X de ella
	add a,b			;5b1e
	ld e,a			;5b1f
	srl e		;5b20
	ld d,000h		;5b22
	add hl,de			;5b24
	ld de,0d49dh		;5b25   ; 0xD49D lo que habia debajo de ella
	ld a,(00007h)		;5b28   ; puerto del VDP para escribir
	ld c,a			;5b2b   ; en C
	ld b,018h		;5b2c   ; 24 lineas
	ld a,(0d8a7h)		;5b2e   ; 0xD8A7 fase (0 a 5)
	cp 002h		;5b31
	jr nz,borra_ella_linea		;5b33   ; borra_ella_linea: Una linea
	ld b,020h		;5b35   ; en el mar, 32 de 32
borra_ella_mar:		; Una linea
	push bc			;5b37
	call vram_escribe_ya		;5b38   ; vram_escribe_ya: Deja solo la musica en la interrupcion y prepara la escritura en HL
	ex de,hl			;5b3b
	ld b,010h		;5b3c
	otir		;5b3e   ; a la VRAM, B bytes
	ex de,hl			;5b40
	ld bc,00080h		;5b41   ; una linea: 128 bytes
	add hl,bc			;5b44   ; ocho puntos mas abajo
	pop bc			;5b45
	djnz borra_ella_mar		;5b46   ; borra_ella_mar: Una linea
	jr borra_ella_fin		;5b48   ; borra_ella_fin: Listo
borra_ella_linea:		; Una linea
	push bc			;5b4a
	call vram_escribe_ya		;5b4b   ; vram_escribe_ya: Deja solo la musica en la interrupcion y prepara la escritura en HL
	ex de,hl			;5b4e
	ld b,008h		;5b4f
	otir		;5b51   ; a la VRAM, B bytes
	ex de,hl			;5b53
	ld bc,00080h		;5b54   ; una linea: 128 bytes
	add hl,bc			;5b57   ; ocho puntos mas abajo
	pop bc			;5b58
	djnz borra_ella_linea		;5b59   ; borra_ella_linea: Una linea
borra_ella_fin:		; Listo
	call gancho_entero		;5b5b   ; gancho_entero: Gancho de la interrupcion
	pop hl			;5b5e   ; se recupera todo
	pop de			;5b5f
	pop bc			;5b60
	pop af			;5b61
	ret			;5b62
guarda_ella:		; Guarda lo que hay donde se va a pintar
	push af			;5b63   ; se guarda todo
	push bc			;5b64
	push de			;5b65
	push hl			;5b66
	ld a,(0d479h)		;5b67   ; 0xD479 pagina que se ve
	xor 001h		;5b6a
	rrca			;5b6c
	ld d,a			;5b6d
	ld e,000h		;5b6e
	ld a,(0d89fh)		;5b70   ; 0xD89F Y de ella
	ld l,000h		;5b73
	ld h,a			;5b75
	srl h		;5b76
	rr l		;5b78
	add hl,de			;5b7a
	ld a,(0d89eh)		;5b7b   ; 0xD89E X de ella
	ld e,a			;5b7e
	srl e		;5b7f
	ld d,000h		;5b81
	add hl,de			;5b83
	ld de,0d49dh		;5b84   ; 0xD49D lo que habia debajo de ella
	ld a,(00006h)		;5b87   ; puerto del VDP para leer
	ld c,a			;5b8a   ; en C
	call gancho_musica		;5b8b   ; gancho_musica: Gancho de la interrupcion
	ld b,018h		;5b8e
	ld a,(0d8a7h)		;5b90   ; 0xD8A7 fase (0 a 5)
	cp 002h		;5b93
	jr nz,guarda_ella_linea		;5b95   ; guarda_ella_linea: Una linea
	ld b,020h		;5b97
guarda_ella_mar:		; Una linea
	push bc			;5b99
	call vram_lee		;5b9a   ; vram_lee: Prepara el VDP para leer de HL, primeros 64 KB
	ex de,hl			;5b9d
	ld b,010h		;5b9e
	inir		;5ba0   ; de la VRAM, B bytes
	ex de,hl			;5ba2
	ld bc,00080h		;5ba3   ; una linea: 128 bytes
	add hl,bc			;5ba6   ; ocho puntos mas abajo
	pop bc			;5ba7
	djnz guarda_ella_mar		;5ba8   ; guarda_ella_mar: Una linea
	jr guarda_ella_fin		;5baa   ; guarda_ella_fin: Listo
guarda_ella_linea:		; Una linea
	push bc			;5bac
	call vram_lee		;5bad   ; vram_lee: Prepara el VDP para leer de HL, primeros 64 KB
	ex de,hl			;5bb0
	ld b,008h		;5bb1
	inir		;5bb3   ; de la VRAM, B bytes
	ex de,hl			;5bb5
	ld bc,00080h		;5bb6   ; una linea: 128 bytes
	add hl,bc			;5bb9   ; ocho puntos mas abajo
	pop bc			;5bba
	djnz guarda_ella_linea		;5bbb   ; guarda_ella_linea: Una linea
guarda_ella_fin:		; Listo
	call gancho_entero		;5bbd   ; gancho_entero: Gancho de la interrupcion
	pop hl			;5bc0   ; se recupera todo
	pop de			;5bc1
	pop bc			;5bc2
	pop af			;5bc3
	ret			;5bc4
pinta_ella:		; La pinta: 16 x 24, dejando ver el fondo
	push af			;5bc5
	push de			;5bc6
	push hl			;5bc7
	push ix		;5bc8
	ld a,(0d062h)		;5bca   ; 0xD062 como acaba: 0 sigue, 1 muerta, 2 fase hecha
	cp 001h		;5bcd   ; muerta: los dos dibujos del final, alternados
	jr nz,pinta_ella_2		;5bcf   ; pinta_ella_2: Prepara la copia
	ld a,(0dc81h)		;5bd1   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	and 001h		;5bd4
	xor 001h		;5bd6
	or 00ch		;5bd8
	ld (0dc81h),a		;5bda   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	ld (0d89dh),a		;5bdd   ; 0xD89D dibujo de ella
pinta_ella_2:		; Prepara la copia
	ld ix,0d464h		;5be0   ; 0xD464 la orden del VDP
	ld a,(0d89dh)		;5be4   ; 16 puntos por dibujo
	add a,a			;5be7
	add a,a			;5be8
	add a,a			;5be9
	add a,a			;5bea
	ld (ix+000h),a		;5beb   ; +0x00 origen X (R#32)
	ld (ix+001h),000h		;5bee   ; +0x01 origen X (R#33)
	ld hl,00240h		;5bf2   ; fila de los dibujos, en la pagina 2
	ld (ix+002h),l		;5bf5   ; +0x02 origen Y (R#34)
	ld (ix+003h),h		;5bf8   ; +0x03 origen Y (R#35)
	ld a,(0d89eh)		;5bfb   ; 0xD89E X de ella
	ld (ix+004h),a		;5bfe   ; +0x04 destino X (R#36)
	ld (ix+005h),000h		;5c01   ; +0x05 destino X (R#37)
	ld a,(0d89fh)		;5c05   ; 0xD89F Y de ella
	ld l,a			;5c08
	ld h,000h		;5c09   ; el indice, en 16 bits
	ld a,(0d479h)		;5c0b   ; 0xD479 pagina que se ve
	xor 001h		;5c0e
	ld d,a			;5c10
	ld e,000h		;5c11
	add hl,de			;5c13
	ld (ix+006h),l		;5c14   ; +0x06 destino Y (R#38)
	ld (ix+007h),h		;5c17   ; +0x07 destino Y (R#39)
	ld hl,00010h		;5c1a
	ld (ix+008h),l		;5c1d   ; +0x08 ancho (R#40)
	ld (ix+009h),h		;5c20   ; +0x09 ancho (R#41)
	ld hl,00018h		;5c23
	ld (ix+00ah),l		;5c26   ; +0x0A alto (R#42)
	ld (ix+00bh),h		;5c29   ; +0x0B alto (R#43)
	ld (ix+00ch),000h		;5c2c   ; +0x0C color (R#44)
	ld (ix+00dh),000h		;5c30   ; +0x0D argumento (R#45)
	ld a,098h		;5c34
	ld (ix+00eh),a		;5c36   ; +0x0E orden (R#46)
	ld a,(0d8a7h)		;5c39   ; 0xD8A7 fase (0 a 5)
	cp 002h		;5c3c
	jr nz,pinta_ella_3		;5c3e   ; en el mar, 32 x 32
	ld (ix+000h),000h		;5c40   ; +0x00 origen X (R#32)
	ld (ix+008h),020h		;5c44   ; +0x08 ancho (R#40)
	ld (ix+00ah),020h		;5c48   ; +0x0A alto (R#42)
pinta_ella_3:		; La manda
	ld hl,0d464h		;5c4c   ; orden en 0xD464
	or a			;5c4f
	call nz,orden_vdp		;5c50   ; orden_vdp: Manda al VDP la orden de HL
	pop ix		;5c53
	pop hl			;5c55
	pop de			;5c56
	pop af			;5c57
	ret			;5c58
mueve_cosas:		; El arma, los enemigos, sus posiciones y los dibujos de los sprites
	call 06305h		;5c59   ; b01 pon_arma: Pone el arma en su mano, y la usa con el boton B
	call mueve_enemigos		;5c5c   ; mueve_enemigos: Cada clase, con su rutina
	call 061f1h		;5c5f   ; b01 situa_cosas: Donde cae cada cosa en la pantalla y que dibujo le toca
	call 06351h		;5c62   ; b01 colores_sprites: Los dibujos de todos los sprites que se ven, a la tabla de patrones de
	call espera_vdp		;5c65   ; espera_vdp: Espera a que el VDP acabe la orden
	ret			;5c68
mueve_enemigos:		; Cada clase, con su rutina
	ld a,(0d8a7h)		;5c69   ; 0xD8A7 fase (0 a 5)
	cp 002h		;5c6c
	jr z,mueve_mar		;5c6e   ; mueve_mar: Fase 2
	call mueve_0		;5c70   ; mueve_0: Enemigo 0
	call mueve_1		;5c73   ; mueve_1: Enemigo 1
	call mueve_2		;5c76   ; mueve_2: Enemigo 2
	call mueve_3		;5c79   ; mueve_3: Enemigo 3
	call mueve_4		;5c7c   ; mueve_4: Enemigo 4
	call 06067h		;5c7f   ; b01 mueve_5: Enemigo 5
	call 060e7h		;5c82   ; b01 mueve_6: Enemigo 6
	call 0614dh		;5c85   ; b01 mueve_8: Enemigo 8
	jp 061a5h		;5c88   ; b01 mueve_7: Enemigo 7
mueve_mar:		; Fase 2: lo que se mueve en el mar
	ld ix,0d09dh		;5c8b   ; 0xD09D las capsulas
	ld de,00013h		;5c8f   ; una cosa: 0x13 bytes
	ld b,020h		;5c92   ; 37 fichas
mar_una:		; Una
	push bc			;5c94
	push de			;5c95
	ld a,(ix+000h)		;5c96   ; +0x00 estado: bit 7 existe, bit 6 se ve, 0-5 cuadros parado
	and 040h		;5c99   ; solo lo que se ve
	jr z,mar_otra		;5c9b   ; mar_otra: La siguiente
	ld a,(ix+009h)		;5c9d   ; +0x09 que fotograma
	cp 008h		;5ca0
	jr z,mar_salto		;5ca2   ; mar_salto: Dibujo 8
mar_que:		; Que dibujo: 8, 10, 12, 14 o 16
	cp 00ah		;5ca4
	jr z,mar_ocho		;5ca6   ; mar_ocho: Dibujo 10
	cp 00ch		;5ca8
	jp z,mar_cuadro		;5caa   ; mar_cuadro: Dibujo 12
	cp 00eh		;5cad
	jp z,mar_zigzag		;5caf   ; mar_zigzag: Dibujo 14
	cp 010h		;5cb2
	jp z,mar_ola		;5cb4   ; mar_ola: Dibujo 16
mar_otra:		; La siguiente
	pop de			;5cb7
	pop bc			;5cb8
	add ix,de		;5cb9   ; la siguiente
	djnz mar_una		;5cbb   ; mar_una: Una
	ret			;5cbd
mar_salto:		; Dibujo 8: salta en arco, de -8 a +8
	ld a,(ix+00fh)		;5cbe   ; +0x0F cuenta
	or a			;5cc1
	jr nz,mar_salto_2		;5cc2   ; mar_salto_2: Cada vez mas abajo
	ld (ix+00bh),0f8h		;5cc4   ; +0x0B paso en Y
mar_salto_2:		; Cada vez mas abajo
	inc (ix+00bh)		;5cc8   ; +0x0B paso en Y
	ld (ix+00ah),0fdh		;5ccb   ; tres a la izquierda
	ld b,011h		;5ccf
	call cuenta_hasta_b		;5cd1   ; cuenta_hasta_b: Cuenta de 0 a B-1
	jp mar_vuelve		;5cd4   ; mar_vuelve: Vuelve al bucle
mar_ocho:		; Dibujo 10: rizos
	ld a,(ix+012h)		;5cd7   ; +0x12 ya ha empezado
	or a			;5cda
	jr nz,mar_ocho_2		;5cdb   ; mar_ocho_2: Cuatro tramos de cinco
	ld (ix+00ah),0fbh		;5cdd   ; +0x0A paso en X
	ld (ix+011h),0ffh		;5ce1   ; +0x11 cuenta de Y
	ld (ix+012h),001h		;5ce5   ; +0x12 ya ha empezado
mar_ocho_2:		; Cuatro tramos de cinco
	ld a,(ix+00fh)		;5ce9   ; +0x0F cuenta
	cp 000h		;5cec
	jr z,mar_ocho_a		;5cee   ; mar_ocho_a: Hacia la derecha
	cp 005h		;5cf0
	jr z,mar_ocho_b		;5cf2   ; mar_ocho_b: Hacia abajo
	cp 00ah		;5cf4
	jr z,mar_ocho_c		;5cf6   ; mar_ocho_c: Hacia la izquierda
	cp 00fh		;5cf8
	jr z,mar_ocho_d		;5cfa   ; mar_ocho_d: Hacia arriba
	jr mar_ocho_pon		;5cfc   ; mar_ocho_pon: Suma y pone
mar_ocho_a:		; Hacia la derecha
	ld (ix+010h),001h		;5cfe   ; +0x10 cuenta de X
	jr mar_ocho_pon		;5d02   ; mar_ocho_pon: Suma y pone
mar_ocho_b:		; Hacia abajo
	ld (ix+011h),001h		;5d04   ; +0x11 cuenta de Y
	jr mar_ocho_pon		;5d08   ; mar_ocho_pon: Suma y pone
mar_ocho_c:		; Hacia la izquierda
	ld (ix+010h),0ffh		;5d0a   ; +0x10 cuenta de X
	jr mar_ocho_pon		;5d0e   ; mar_ocho_pon: Suma y pone
mar_ocho_d:		; Hacia arriba
	ld (ix+011h),0ffh		;5d10   ; +0x11 cuenta de Y
mar_ocho_pon:		; Suma y pone
	ld a,(ix+00ah)		;5d14   ; +0x0A paso en X
	add a,(ix+010h)		;5d17   ; +0x10 cuenta de X
	add a,0fdh		;5d1a
	ld (ix+00ah),a		;5d1c   ; tres a la izquierda siempre
	ld a,(ix+00bh)		;5d1f   ; +0x0B paso en Y
	add a,(ix+011h)		;5d22   ; +0x11 cuenta de Y
	ld (ix+00bh),a		;5d25   ; +0x0B paso en Y
	ld b,014h		;5d28
	call cuenta_hasta_b		;5d2a   ; cuenta_hasta_b: Cuenta de 0 a B-1
	jp mar_vuelve		;5d2d   ; mar_vuelve: Vuelve al bucle
mar_cuadro:		; Dibujo 12: en cuadro
	ld a,(ix+00fh)		;5d30   ; +0x0F cuenta
	cp 000h		;5d33
	jr z,mar_cuadro_a		;5d35   ; mar_cuadro_a: Arriba
	cp 004h		;5d37
	jr z,mar_cuadro_b		;5d39   ; mar_cuadro_b: Izquierda
	cp 008h		;5d3b
	jr z,mar_cuadro_c		;5d3d   ; mar_cuadro_c: Abajo
	cp 00ch		;5d3f
	jr z,mar_cuadro_d		;5d41   ; mar_cuadro_d: Derecha
	jr mar_cuadro_n		;5d43   ; mar_cuadro_n: Dieciseis pasos
mar_cuadro_a:		; Arriba
	ld (ix+010h),000h		;5d45   ; +0x10 cuenta de X
	ld (ix+011h),0fdh		;5d49   ; +0x11 cuenta de Y
	jr mar_cuadro_pon		;5d4d   ; mar_cuadro_pon: Suma y pone
mar_cuadro_b:		; Izquierda
	ld (ix+010h),0fdh		;5d4f   ; +0x10 cuenta de X
	ld (ix+011h),000h		;5d53   ; +0x11 cuenta de Y
	jr mar_cuadro_pon		;5d57   ; mar_cuadro_pon: Suma y pone
mar_cuadro_c:		; Abajo
	ld (ix+010h),000h		;5d59   ; +0x10 cuenta de X
	ld (ix+011h),003h		;5d5d   ; +0x11 cuenta de Y
	jr mar_cuadro_pon		;5d61   ; mar_cuadro_pon: Suma y pone
mar_cuadro_d:		; Derecha
	ld (ix+010h),003h		;5d63   ; +0x10 cuenta de X
	ld (ix+011h),000h		;5d67   ; +0x11 cuenta de Y
mar_cuadro_pon:		; Suma y pone
	ld a,(ix+010h)		;5d6b   ; +0x10 cuenta de X
	add a,0feh		;5d6e
	ld (ix+00ah),a		;5d70   ; +0x0A paso en X
	ld a,(ix+011h)		;5d73   ; +0x11 cuenta de Y
	ld (ix+00bh),a		;5d76   ; +0x0B paso en Y
mar_cuadro_n:		; Dieciseis pasos
	ld b,010h		;5d79
	call cuenta_hasta_b		;5d7b   ; cuenta_hasta_b: Cuenta de 0 a B-1
	jp mar_vuelve		;5d7e   ; mar_vuelve: Vuelve al bucle
mar_zigzag:		; Dibujo 14: en zigzag, cuatro pasos y cuatro
	ld b,002h		;5d81
	ld a,(ix+00fh)		;5d83   ; +0x0F cuenta
	and 004h		;5d86
	jr z,mar_zigzag_2		;5d88   ; mar_zigzag_2: Lo pone
	ld b,0feh		;5d8a
mar_zigzag_2:		; Lo pone
	ld (ix+00bh),b		;5d8c   ; +0x0B paso en Y
	ld (ix+00ah),0feh		;5d8f   ; +0x0A paso en X
	inc (ix+00fh)		;5d93   ; +0x0F cuenta
	jp mar_vuelve		;5d96   ; mar_vuelve: Vuelve al bucle
mar_ola:		; Dibujo 16: en ola, cada vez mas deprisa
	ld a,(ix+00fh)		;5d99   ; +0x0F cuenta
	cp 000h		;5d9c
	jr z,mar_ola_b		;5d9e   ; mar_ola_b: Acelera
	cp 005h		;5da0
	jr z,mar_ola_a		;5da2   ; mar_ola_a: Frena
	cp 00fh		;5da4
	jr z,mar_ola_b		;5da6   ; mar_ola_b: Acelera
	cp 014h		;5da8
	jr z,mar_ola_c		;5daa   ; mar_ola_c: Vuelve a empezar
	jr mar_ola_pon		;5dac   ; mar_ola_pon: Suma y pone
mar_ola_a:		; Frena
	ld (ix+010h),0ffh		;5dae   ; +0x10 cuenta de X
	jr mar_ola_pon		;5db2   ; mar_ola_pon: Suma y pone
mar_ola_b:		; Acelera
	ld (ix+010h),001h		;5db4   ; +0x10 cuenta de X
	jr mar_ola_pon		;5db8   ; mar_ola_pon: Suma y pone
mar_ola_c:		; Vuelve a empezar
	xor a			;5dba
	ld (ix+00fh),a		;5dbb   ; +0x0F cuenta
mar_ola_pon:		; Suma y pone
	ld a,(ix+00bh)		;5dbe   ; +0x0B paso en Y
	ld b,(ix+010h)		;5dc1   ; +0x10 cuenta de X
	add a,b			;5dc4
	ld (ix+00bh),a		;5dc5   ; +0x0B paso en Y
	ld (ix+00ah),0feh		;5dc8   ; +0x0A paso en X
	inc (ix+00fh)		;5dcc   ; +0x0F cuenta
	jr mar_vuelve		;5dcf   ; mar_vuelve: Vuelve al bucle
cuenta_hasta_b:		; Cuenta de 0 a B-1
	ld a,(ix+00fh)		;5dd1   ; +0x0F cuenta
	inc a			;5dd4
	cp b			;5dd5
	jr nz,cuenta_pon		;5dd6   ; cuenta_pon: La guarda
	xor a			;5dd8
cuenta_pon:		; La guarda
	ld (ix+00fh),a		;5dd9   ; +0x0F cuenta
	ret			;5ddc
mar_vuelve:		; Vuelve al bucle
	jp mar_otra		;5ddd   ; mar_otra: La siguiente
mueve_0:		; Enemigo 0: a saltos, 32 pasos a cada lado
	ld ix,0d0b0h		;5de0   ; 0xD0B0 enemigos 0
	ld de,00013h		;5de4   ; una cosa: 0x13 bytes
	ld b,004h		;5de7
mueve_0_uno:		; Uno
	push bc			;5de9
	push de			;5dea
	xor a			;5deb
	ld (ix+00ah),a		;5dec   ; +0x0A paso en X
	ld (ix+00bh),a		;5def   ; +0x0B paso en Y
	ld a,(ix+000h)		;5df2   ; +0x00 estado: bit 7 existe, bit 6 se ve, 0-5 cuadros parado
	ld b,a			;5df5
	and 03fh		;5df6   ; congelado por el spray?
	jr z,mueve_0_ve		;5df8   ; mueve_0_ve: Solo si se ve
	dec a			;5dfa
	ld c,a			;5dfb   ; un cuadro menos
	ld a,b			;5dfc
	and 0c0h		;5dfd
	or c			;5dff
	ld (ix+000h),a		;5e00   ; +0x00 estado: bit 7 existe, bit 6 se ve, 0-5 cuadros parado
	jr mueve_0_otro		;5e03   ; mueve_0_otro: El siguiente
mueve_0_ve:		; Solo si se ve
	ld a,b			;5e05
	and 040h		;5e06
	call nz,enemigo_0		;5e08   ; enemigo_0: Un paso del enemigo 0
mueve_0_otro:		; El siguiente
	pop de			;5e0b
	pop bc			;5e0c
	add ix,de		;5e0d   ; la siguiente
	djnz mueve_0_uno		;5e0f   ; mueve_0_uno: Uno
	ret			;5e11
enemigo_0:		; Un paso del enemigo 0
	ld a,(ix+00fh)		;5e12   ; +0x0F cuenta
	inc a			;5e15
	and 03fh		;5e16
	ld (ix+00fh),a		;5e18   ; +0x0F cuenta
	and 020h		;5e1b
	ld a,001h		;5e1d
	ld b,0ffh		;5e1f
	jr z,enemigo_0_x		;5e21   ; enemigo_0_x: Un punto a su lado
	xor a			;5e23
	ld b,001h		;5e24
enemigo_0_x:		; Un punto a su lado
	ld (ix+009h),a		;5e26   ; +0x09 que fotograma
	ld (ix+00ah),b		;5e29   ; +0x0A paso en X
	ld a,(ix+00fh)		;5e2c   ; +0x0F cuenta
	and 00fh		;5e2f
	ld l,a			;5e31   ; dieciseis pasos por salto
	ld h,000h		;5e32   ; el indice, en 16 bits
	ld de,0b056h		;5e34   ; tabla botes_del_enemigo_0
	add hl,de			;5e37   ; la entrada que toca
	ld a,(hl)			;5e38   ; lo que pone la tabla
	ld b,a			;5e39
	sra a		;5e3a
	ld (ix+00bh),a		;5e3c   ; +0x0B paso en Y
	ld a,b			;5e3f   ; las patas
	and 001h		;5e40
	rlca			;5e42
	or (ix+009h)		;5e43   ; +0x09 que fotograma
	ld (ix+009h),a		;5e46   ; +0x09 que fotograma
	ret			;5e49
mueve_1:		; Enemigo 1: vuela por tramos
	ld ix,0d0fch		;5e4a   ; 0xD0FC enemigos 1
	ld de,00013h		;5e4e   ; una cosa: 0x13 bytes
	ld b,004h		;5e51
mueve_1_uno:		; Uno
	push bc			;5e53
	push de			;5e54
	xor a			;5e55
	ld (ix+00ah),a		;5e56   ; +0x0A paso en X
	ld (ix+00bh),a		;5e59   ; +0x0B paso en Y
	ld a,(ix+000h)		;5e5c   ; +0x00 estado: bit 7 existe, bit 6 se ve, 0-5 cuadros parado
	ld b,a			;5e5f
	and 03fh		;5e60
	jr z,mueve_1_ve		;5e62   ; mueve_1_ve: Solo si se ve
	dec a			;5e64
	ld c,a			;5e65
	ld a,b			;5e66
	and 0c0h		;5e67
	or c			;5e69
	ld (ix+000h),a		;5e6a   ; +0x00 estado: bit 7 existe, bit 6 se ve, 0-5 cuadros parado
	jr mueve_1_otro		;5e6d   ; mueve_1_otro: El siguiente
mueve_1_ve:		; Solo si se ve
	ld a,b			;5e6f
	and 040h		;5e70
	call nz,enemigo_1		;5e72   ; enemigo_1: Un paso del enemigo 1
mueve_1_otro:		; El siguiente
	pop de			;5e75
	pop bc			;5e76
	add ix,de		;5e77   ; la siguiente
	djnz mueve_1_uno		;5e79   ; mueve_1_uno: Uno
	ret			;5e7b
enemigo_1:		; Un paso del enemigo 1
	inc (ix+00fh)		;5e7c   ; +0x0F cuenta
	ld a,(ix+00fh)		;5e7f   ; +0x0F cuenta
	and 007h		;5e82
	jr nz,enemigo_1_x		;5e84   ; cada 8 pasos cambia la Y
	ld a,(ix+010h)		;5e86   ; +0x10 cuenta de X
	inc a			;5e89
	cp 006h		;5e8a
	jr nz,enemigo_1_y		;5e8c   ; enemigo_1_y: La Y
	xor a			;5e8e
enemigo_1_y:		; La Y
	ld (ix+010h),a		;5e8f   ; +0x10 cuenta de X
enemigo_1_x:		; Cada 16 cambia la X
	ld a,(ix+00fh)		;5e92   ; +0x0F cuenta
	and 00fh		;5e95
	jr nz,enemigo_1_pon		;5e97   ; enemigo_1_pon: De sus dos tablas
	ld a,(ix+011h)		;5e99   ; +0x11 cuenta de Y
	inc a			;5e9c
	cp 012h		;5e9d
	jr nz,enemigo_1_xx		;5e9f   ; enemigo_1_xx: La X
	xor a			;5ea1
enemigo_1_xx:		; La X
	ld (ix+011h),a		;5ea2   ; +0x11 cuenta de Y
enemigo_1_pon:		; De sus dos tablas
	ld l,(ix+010h)		;5ea5   ; +0x10 cuenta de X
	ld h,000h		;5ea8   ; el indice, en 16 bits
	ld de,0b06fh		;5eaa   ; tabla vuelo_en_y
	add hl,de			;5ead   ; la entrada que toca
	ld a,(hl)			;5eae   ; lo que pone la tabla
	ld (ix+00bh),a		;5eaf   ; +0x0B paso en Y
	ld l,(ix+011h)		;5eb2   ; +0x11 cuenta de Y
	ld h,000h		;5eb5   ; el indice, en 16 bits
	ld de,0b075h		;5eb7   ; tabla vuelo_en_x
	add hl,de			;5eba   ; la entrada que toca
	ld a,(hl)			;5ebb   ; lo que pone la tabla
	ld (ix+00ah),a		;5ebc   ; +0x0A paso en X
	ld b,000h		;5ebf
	or a			;5ec1
	jp p,enemigo_1_mira		;5ec2   ; enemigo_1_mira: Hacia donde mira
	ld b,001h		;5ec5   ; si no, el otro lado
enemigo_1_mira:		; Hacia donde mira
	ld (ix+009h),b		;5ec7   ; +0x09 que fotograma
	ld a,(ix+00bh)		;5eca   ; +0x0B paso en Y
	or a			;5ecd
	jp p,enemigo_1_fin		;5ece   ; enemigo_1_fin: Listo
	ld a,(ix+00fh)		;5ed1   ; +0x0F cuenta
	and 001h		;5ed4
	rlca			;5ed6   ; solo bate las alas al subir
	or (ix+009h)		;5ed7   ; +0x09 que fotograma
	ld (ix+009h),a		;5eda   ; +0x09 que fotograma
enemigo_1_fin:		; Listo
	ret			;5edd
mueve_2:		; Enemigo 2: anda, 32 pasos a cada lado
	ld ix,0d148h		;5ede   ; 0xD148 enemigos 2
	ld de,00013h		;5ee2   ; una cosa: 0x13 bytes
	ld b,004h		;5ee5
mueve_2_uno:		; Uno
	push bc			;5ee7
	push de			;5ee8
	xor a			;5ee9
	ld (ix+00ah),a		;5eea   ; +0x0A paso en X
	ld (ix+00bh),a		;5eed   ; +0x0B paso en Y
	ld a,(ix+000h)		;5ef0   ; +0x00 estado: bit 7 existe, bit 6 se ve, 0-5 cuadros parado
	ld b,a			;5ef3
	and 03fh		;5ef4
	jr z,mueve_2_ve		;5ef6   ; mueve_2_ve: Solo si se ve
	dec a			;5ef8
	ld c,a			;5ef9
	ld a,b			;5efa
	and 0c0h		;5efb
	or c			;5efd
	ld (ix+000h),a		;5efe   ; +0x00 estado: bit 7 existe, bit 6 se ve, 0-5 cuadros parado
	jr mueve_2_otro		;5f01   ; mueve_2_otro: El siguiente
mueve_2_ve:		; Solo si se ve
	ld a,b			;5f03
	and 040h		;5f04
	call nz,enemigo_2		;5f06   ; enemigo_2: Un paso del enemigo 2
mueve_2_otro:		; El siguiente
	pop de			;5f09
	pop bc			;5f0a
	add ix,de		;5f0b   ; la siguiente
	djnz mueve_2_uno		;5f0d   ; mueve_2_uno: Uno
	ret			;5f0f
enemigo_2:		; Un paso del enemigo 2
	ld a,(ix+00fh)		;5f10   ; +0x0F cuenta
	inc a			;5f13
	and 03fh		;5f14
	ld (ix+00fh),a		;5f16   ; +0x0F cuenta
	and 020h		;5f19
	ld a,001h		;5f1b
	ld b,0ffh		;5f1d
	jr z,enemigo_2_x		;5f1f   ; enemigo_2_x: Un punto a su lado
	xor a			;5f21
	ld b,001h		;5f22
enemigo_2_x:		; Un punto a su lado
	ld (ix+009h),a		;5f24   ; +0x09 que fotograma
	ld (ix+00ah),b		;5f27   ; +0x0A paso en X
	ld a,(ix+00fh)		;5f2a   ; +0x0F cuenta
	and 002h		;5f2d
	or (ix+009h)		;5f2f   ; +0x09 que fotograma
	ld (ix+009h),a		;5f32   ; +0x09 que fotograma
	ret			;5f35
mueve_3:		; Enemigo 3: al azar, sin salir de un cuadro de 16 pasos
	ld ix,0d194h		;5f36   ; 0xD194 enemigos 3
	ld de,00013h		;5f3a   ; una cosa: 0x13 bytes
	ld b,004h		;5f3d
mueve_3_uno:		; Uno
	push bc			;5f3f
	push de			;5f40
	xor a			;5f41
	ld (ix+00ah),a		;5f42   ; +0x0A paso en X
	ld (ix+00bh),a		;5f45   ; +0x0B paso en Y
	ld a,(ix+000h)		;5f48   ; +0x00 estado: bit 7 existe, bit 6 se ve, 0-5 cuadros parado
	ld b,a			;5f4b
	and 03fh		;5f4c
	jr z,mueve_3_ve		;5f4e   ; mueve_3_ve: Solo si se ve
	dec a			;5f50
	ld c,a			;5f51
	ld a,b			;5f52
	and 0c0h		;5f53
	or c			;5f55
	ld (ix+000h),a		;5f56   ; +0x00 estado: bit 7 existe, bit 6 se ve, 0-5 cuadros parado
	jr mueve_3_otro		;5f59   ; mueve_3_otro: El siguiente
mueve_3_ve:		; Solo si se ve
	ld a,b			;5f5b
	and 040h		;5f5c
	call nz,enemigo_3		;5f5e   ; enemigo_3: Un paso del enemigo 3
mueve_3_otro:		; El siguiente
	pop de			;5f61
	pop bc			;5f62
	add ix,de		;5f63   ; la siguiente
	djnz mueve_3_uno		;5f65   ; mueve_3_uno: Uno
	ret			;5f67
enemigo_3:		; Un paso del enemigo 3
	inc (ix+00fh)		;5f68   ; +0x0F cuenta
	ld hl,00100h		;5f6b   ; de 0 a 0x0100, sin llegar
	call azar		;5f6e   ; azar: Un numero al azar en HL, de 0 a HL-1
	ld a,l			;5f71
	and 007h		;5f72   ; una de cada ocho veces cambia de rumbo
	jr nz,enemigo_3_x		;5f74   ; enemigo_3_x: Cuenta los pasos en X
	ld hl,00003h		;5f76   ; de 0 a 0x0003, sin llegar
	call azar		;5f79   ; azar: Un numero al azar en HL, de 0 a HL-1
	ld a,l			;5f7c
	rlca			;5f7d
	sub 002h		;5f7e   ; -2, 0 o 2
	ld (ix+00ah),a		;5f80   ; +0x0A paso en X
	ld hl,00003h		;5f83   ; de 0 a 0x0003, sin llegar
	call azar		;5f86   ; azar: Un numero al azar en HL, de 0 a HL-1
	ld a,l			;5f89
	rlca			;5f8a
	sub 002h		;5f8b
	ld (ix+00bh),a		;5f8d   ; +0x0B paso en Y
enemigo_3_x:		; Cuenta los pasos en X
	ld a,(ix+00ah)		;5f90   ; +0x0A paso en X
	or a			;5f93
	ld b,000h		;5f94
	jr z,enemigo_3_tope		;5f96   ; enemigo_3_tope: No pasa de 16
	ld b,001h		;5f98
	jp m,enemigo_3_tope		;5f9a   ; enemigo_3_tope: No pasa de 16
	ld b,0ffh		;5f9d
enemigo_3_tope:		; No pasa de 16
	ld a,(ix+010h)		;5f9f   ; +0x10 cuenta de X
	add a,b			;5fa2
	ld b,a			;5fa3
	and 0f0h		;5fa4
	jr z,enemigo_3_y		;5fa6   ; enemigo_3_y: Lo mismo en Y
	xor a			;5fa8
	ld (ix+00ah),a		;5fa9   ; +0x0A paso en X
	ld (ix+00bh),a		;5fac   ; +0x0B paso en Y
	ld b,(ix+010h)		;5faf   ; +0x10 cuenta de X
enemigo_3_y:		; Lo mismo en Y
	ld (ix+010h),b		;5fb2   ; +0x10 cuenta de X
	ld a,(ix+00bh)		;5fb5   ; +0x0B paso en Y
	or a			;5fb8
	ld b,000h		;5fb9
	jr z,enemigo_3_ytope		;5fbb   ; enemigo_3_ytope: No pasa de 16
	ld b,0ffh		;5fbd
	jp m,enemigo_3_ytope		;5fbf   ; enemigo_3_ytope: No pasa de 16
	ld b,001h		;5fc2
enemigo_3_ytope:		; No pasa de 16
	ld a,(ix+011h)		;5fc4   ; +0x11 cuenta de Y
	add a,b			;5fc7
	ld b,a			;5fc8
	and 0f0h		;5fc9
	jr z,enemigo_3_alas		;5fcb   ; enemigo_3_alas: Bate las alas si se mueve
	xor a			;5fcd
	ld (ix+00ah),a		;5fce   ; +0x0A paso en X
	ld (ix+00bh),a		;5fd1   ; +0x0B paso en Y
	ld b,(ix+011h)		;5fd4   ; +0x11 cuenta de Y
enemigo_3_alas:		; Bate las alas si se mueve
	ld (ix+011h),b		;5fd7   ; +0x11 cuenta de Y
	ld a,(ix+00ah)		;5fda   ; +0x0A paso en X
	or (ix+00bh)		;5fdd   ; +0x0B paso en Y
	ld a,000h		;5fe0
	jr z,enemigo_3_fin		;5fe2   ; enemigo_3_fin: Listo
	ld a,(ix+00fh)		;5fe4   ; +0x0F cuenta
	and 001h		;5fe7
	rlca			;5fe9
enemigo_3_fin:		; Listo
	ld (ix+009h),a		;5fea   ; +0x09 que fotograma
	ret			;5fed
mueve_4:		; Enemigo 4: aletea arriba y abajo mientras va y viene. Sigue en el banco 1
	ld ix,0d1e0h		;5fee   ; 0xD1E0 enemigos 4
	ld de,00013h		;5ff2   ; una cosa: 0x13 bytes
	ld b,004h		;5ff5
	push bc			;5ff7
	push de			;5ff8
	xor a			;5ff9
	ld (ix+00ah),a		;5ffa   ; +0x0A paso en X
	defb 0ddh,077h,00bh		;5ffd
