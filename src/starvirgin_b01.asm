; ==========================================================================
; Star Virgin - Pony Canyon - MSX2 - MegaROM de 128 KB (ASCII 8 KB) - banco 01
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x06000


; ======================================================================
; CODIGO 0x6000..0x7b9f  (7071 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== BANCO 1: siempre en 0x6000. Enemigos, puertas, gente, objetos, la transformacion y la pelea =====
; ----------------------------------------------------------------------
mueve_4_uno:		; Sigue de 5FEE: la ficha
	ld a,(ix+000h)		;6000   ; +0x00 estado: bit 7 existe, bit 6 se ve, 0-5 cuadros parado
	ld b,a			;6003
	and 03fh		;6004
	jr z,mueve_4_ve		;6006   ; mueve_4_ve: Solo si se ve
	dec a			;6008
	ld c,a			;6009
	ld a,b			;600a
	and 0c0h		;600b
	or c			;600d
	ld (ix+000h),a		;600e   ; +0x00 estado: bit 7 existe, bit 6 se ve, 0-5 cuadros parado
	jr mueve_4_otro		;6011   ; mueve_4_otro: El siguiente
mueve_4_ve:		; Solo si se ve
	ld a,b			;6013
	and 040h		;6014
	call nz,enemigo_4		;6016   ; enemigo_4: Un paso del enemigo 4
mueve_4_otro:		; El siguiente; el `djnz` salta al banco 0 (5FF7)
	pop de			;6019
	pop bc			;601a
	add ix,de		;601b   ; la siguiente
	djnz $-38		;601d
	ret			;601f
enemigo_4:		; Un paso del enemigo 4
	inc (ix+00fh)		;6020   ; +0x0F cuenta
	ld a,(ix+00fh)		;6023   ; dieciseis pasos bajando y dieciseis subiendo
	and 010h		;6026
	ld b,0ffh		;6028
	jr z,enemigo_4_y		;602a   ; enemigo_4_y: Un punto arriba o abajo
	ld b,001h		;602c
enemigo_4_y:		; Un punto arriba o abajo
	ld (ix+00bh),b		;602e   ; +0x0B paso en Y
	ld a,(ix+010h)		;6031   ; +0x10 cuenta de X
	inc a			;6034   ; 192 pasos en total
	cp 0c0h		;6035
	jr nz,enemigo_4_x		;6037   ; enemigo_4_x: 96 a la izquierda y 96 a la derecha
	xor a			;6039
enemigo_4_x:		; 96 a la izquierda y 96 a la derecha
	ld (ix+010h),a		;603a   ; +0x10 cuenta de X
	cp 060h		;603d
	ld b,001h		;603f
	jr nc,enemigo_4_pon		;6041   ; enemigo_4_pon: Un punto a su lado
	ld b,0ffh		;6043
enemigo_4_pon:		; Un punto a su lado
	ld (ix+00ah),b		;6045   ; +0x0A paso en X
	ld a,b			;6048
	or a			;6049
	ld b,000h		;604a
	jp p,enemigo_4_mira		;604c   ; enemigo_4_mira: Hacia donde mira
	ld b,001h		;604f
enemigo_4_mira:		; Hacia donde mira
	ld (ix+009h),b		;6051   ; +0x09 que fotograma
	ld a,(ix+00bh)		;6054   ; +0x0B paso en Y
	or a			;6057
	jp p,enemigo_4_fin		;6058   ; enemigo_4_fin: Listo
	ld a,(ix+00fh)		;605b   ; solo bate las alas al subir
	and 002h		;605e
	or (ix+009h)		;6060   ; +0x09 que fotograma
	ld (ix+009h),a		;6063   ; +0x09 que fotograma
enemigo_4_fin:		; Listo
	ret			;6066
mueve_5:		; Enemigo 5: va y viene deprisa, con saltos
	ld ix,0d22ch		;6067   ; 0xD22C enemigos 5
	ld de,00013h		;606b   ; una cosa: 0x13 bytes
	ld b,004h		;606e
mueve_5_uno:		; Uno
	push bc			;6070
	push de			;6071
	xor a			;6072
	ld (ix+00ah),a		;6073   ; +0x0A paso en X
	ld (ix+00bh),a		;6076   ; +0x0B paso en Y
	ld a,(ix+000h)		;6079   ; +0x00 estado: bit 7 existe, bit 6 se ve, 0-5 cuadros parado
	ld b,a			;607c
	and 03fh		;607d
	jr z,mueve_5_ve		;607f   ; mueve_5_ve: Solo si se ve
	dec a			;6081
	ld c,a			;6082
	ld a,b			;6083
	and 0c0h		;6084
	or c			;6086
	ld (ix+000h),a		;6087   ; +0x00 estado: bit 7 existe, bit 6 se ve, 0-5 cuadros parado
	jr mueve_5_otro		;608a   ; mueve_5_otro: El siguiente
mueve_5_ve:		; Solo si se ve
	ld a,b			;608c
	and 040h		;608d
	call nz,enemigo_5		;608f   ; enemigo_5: Un paso del enemigo 5
mueve_5_otro:		; El siguiente
	pop de			;6092
	pop bc			;6093
	add ix,de		;6094   ; la siguiente
	djnz mueve_5_uno		;6096   ; mueve_5_uno: Uno
	ret			;6098
enemigo_5:		; Un paso del enemigo 5
	inc (ix+00fh)		;6099   ; +0x0F cuenta
	ld a,(ix+010h)		;609c   ; +0x10 cuenta de X
	inc a			;609f
	cp 060h		;60a0   ; 48 pasos a cada lado
	jr nz,enemigo_5_x		;60a2   ; enemigo_5_x: Dos puntos
	xor a			;60a4
enemigo_5_x:		; Dos puntos
	ld (ix+010h),a		;60a5   ; +0x10 cuenta de X
	ld b,002h		;60a8
	cp 030h		;60aa
	jr nc,enemigo_5_xx		;60ac   ; enemigo_5_xx: A su lado
	ld b,0feh		;60ae
enemigo_5_xx:		; A su lado
	ld (ix+00ah),b		;60b0   ; +0x0A paso en X
	ld a,b			;60b3
	ld b,000h		;60b4
	or a			;60b6
	jp p,enemigo_5_y		;60b7   ; enemigo_5_y: La mitad del tiempo, sube y baja
	ld b,001h		;60ba   ; si no, el otro lado
enemigo_5_y:		; La mitad del tiempo, sube y baja
	ld (ix+009h),b		;60bc   ; +0x09 que fotograma
	ld a,(ix+00fh)		;60bf   ; +0x0F cuenta
	ld b,a			;60c2
	and 010h		;60c3
	jr z,enemigo_5_alas		;60c5   ; enemigo_5_alas: Bate las alas al subir
	ld a,b			;60c7   ; ocho pasos arriba y ocho abajo
	and 008h		;60c8
	ld b,002h		;60ca
	jr z,enemigo_5_yy		;60cc   ; enemigo_5_yy: Dos puntos
	ld b,0feh		;60ce
enemigo_5_yy:		; Dos puntos
	ld (ix+00bh),b		;60d0   ; +0x0B paso en Y
enemigo_5_alas:		; Bate las alas al subir
	ld a,(ix+00bh)		;60d3   ; +0x0B paso en Y
	or a			;60d6
	jp p,enemigo_5_fin		;60d7   ; enemigo_5_fin: Listo
	ld a,(ix+00fh)		;60da   ; +0x0F cuenta
	and 001h		;60dd
	rlca			;60df
	or (ix+009h)		;60e0   ; +0x09 que fotograma
	ld (ix+009h),a		;60e3   ; +0x09 que fotograma
enemigo_5_fin:		; Listo
	ret			;60e6
mueve_6:		; Enemigo 6: se arrastra, 48 pasos a cada lado
	ld ix,0d278h		;60e7   ; 0xD278 enemigos 6
	ld de,00013h		;60eb   ; una cosa: 0x13 bytes
	ld b,004h		;60ee
mueve_6_uno:		; Uno
	push bc			;60f0
	push de			;60f1
	xor a			;60f2
	ld (ix+00ah),a		;60f3   ; +0x0A paso en X
	ld (ix+00bh),a		;60f6   ; +0x0B paso en Y
	ld a,(ix+000h)		;60f9   ; +0x00 estado: bit 7 existe, bit 6 se ve, 0-5 cuadros parado
	ld b,a			;60fc
	and 03fh		;60fd
	jr z,mueve_6_ve		;60ff   ; mueve_6_ve: Solo si se ve
	dec a			;6101
	ld c,a			;6102
	ld a,b			;6103
	and 0c0h		;6104
	or c			;6106
	ld (ix+000h),a		;6107   ; +0x00 estado: bit 7 existe, bit 6 se ve, 0-5 cuadros parado
	jr mueve_6_otro		;610a   ; mueve_6_otro: El siguiente
mueve_6_ve:		; Solo si se ve
	ld a,b			;610c
	and 040h		;610d
	call nz,enemigo_6		;610f   ; enemigo_6: Un paso del enemigo 6
mueve_6_otro:		; El siguiente
	pop de			;6112
	pop bc			;6113
	add ix,de		;6114   ; la siguiente
	djnz mueve_6_uno		;6116   ; mueve_6_uno: Uno
	ret			;6118
enemigo_6:		; Un paso del enemigo 6
	inc (ix+00fh)		;6119   ; +0x0F cuenta
	inc (ix+010h)		;611c   ; +0x10 cuenta de X
	ld a,(ix+010h)		;611f   ; 96 pasos, ida y vuelta
	cp 060h		;6122
	jr nz,enemigo_6_x		;6124   ; enemigo_6_x: Un punto
	xor a			;6126
enemigo_6_x:		; Un punto
	ld (ix+010h),a		;6127   ; +0x10 cuenta de X
	ld b,001h		;612a
	cp 030h		;612c
	jr nc,enemigo_6_xx		;612e   ; enemigo_6_xx: A su lado
	ld b,0ffh		;6130
enemigo_6_xx:		; A su lado
	ld (ix+00ah),b		;6132   ; +0x0A paso en X
	ld a,b			;6135
	or a			;6136
	ld b,000h		;6137
	jp p,enemigo_6_mira		;6139   ; enemigo_6_mira: Hacia donde mira, y las patas
	ld b,001h		;613c
enemigo_6_mira:		; Hacia donde mira, y las patas
	ld (ix+009h),b		;613e   ; +0x09 que fotograma
	ld a,(ix+00fh)		;6141   ; +0x0F cuenta
	and 002h		;6144
	or (ix+009h)		;6146   ; +0x09 que fotograma
	ld (ix+009h),a		;6149   ; +0x09 que fotograma
	ret			;614c
mueve_8:		; Enemigo 8: anda, 32 pasos a cada lado
	ld ix,0d310h		;614d   ; 0xD310 enemigos 8
	ld de,00013h		;6151   ; una cosa: 0x13 bytes
	ld b,004h		;6154
mueve_8_uno:		; Uno
	push bc			;6156
	push de			;6157
	xor a			;6158
	ld (ix+00ah),a		;6159   ; +0x0A paso en X
	ld (ix+00bh),a		;615c   ; +0x0B paso en Y
	ld a,(ix+000h)		;615f   ; +0x00 estado: bit 7 existe, bit 6 se ve, 0-5 cuadros parado
	ld b,a			;6162
	and 03fh		;6163
	jr z,mueve_8_ve		;6165   ; mueve_8_ve: Solo si se ve
	dec a			;6167
	ld c,a			;6168
	ld a,b			;6169
	and 0c0h		;616a
	or c			;616c
	ld (ix+000h),a		;616d   ; +0x00 estado: bit 7 existe, bit 6 se ve, 0-5 cuadros parado
	jr mueve_8_otro		;6170   ; mueve_8_otro: El siguiente
mueve_8_ve:		; Solo si se ve
	ld a,b			;6172
	and 040h		;6173
	call nz,enemigo_8		;6175   ; enemigo_8: Un paso del enemigo 8
mueve_8_otro:		; El siguiente
	pop de			;6178
	pop bc			;6179
	add ix,de		;617a   ; la siguiente
	djnz mueve_8_uno		;617c   ; mueve_8_uno: Uno
	ret			;617e
enemigo_8:		; Un paso del enemigo 8
	ld a,(ix+00fh)		;617f   ; +0x0F cuenta
	inc a			;6182
	and 03fh		;6183
	ld (ix+00fh),a		;6185   ; +0x0F cuenta
	and 020h		;6188
	ld a,001h		;618a
	ld b,0ffh		;618c
	jr z,enemigo_8_x		;618e   ; enemigo_8_x: Un punto a su lado
	xor a			;6190
	ld b,001h		;6191
enemigo_8_x:		; Un punto a su lado
	ld (ix+009h),a		;6193   ; +0x09 que fotograma
	ld (ix+00ah),b		;6196   ; +0x0A paso en X
	ld a,(ix+00fh)		;6199   ; +0x0F cuenta
	and 002h		;619c
	or (ix+009h)		;619e   ; +0x09 que fotograma
	ld (ix+009h),a		;61a1   ; +0x09 que fotograma
	ret			;61a4
mueve_7:		; Enemigo 7: baja y sube, 16 pasos
	ld ix,0d2c4h		;61a5   ; 0xD2C4 enemigos 7
	ld de,00013h		;61a9   ; una cosa: 0x13 bytes
	ld b,004h		;61ac
mueve_7_uno:		; Uno
	push bc			;61ae
	push de			;61af
	xor a			;61b0
	ld (ix+00ah),a		;61b1   ; +0x0A paso en X
	ld (ix+00bh),a		;61b4   ; +0x0B paso en Y
	ld a,(ix+000h)		;61b7   ; +0x00 estado: bit 7 existe, bit 6 se ve, 0-5 cuadros parado
	ld b,a			;61ba
	and 03fh		;61bb
	jr z,mueve_7_ve		;61bd   ; mueve_7_ve: Solo si se ve
	dec a			;61bf
	ld c,a			;61c0
	ld a,b			;61c1
	and 0c0h		;61c2
	or c			;61c4
	ld (ix+000h),a		;61c5   ; +0x00 estado: bit 7 existe, bit 6 se ve, 0-5 cuadros parado
	jr mueve_7_otro		;61c8   ; mueve_7_otro: El siguiente
mueve_7_ve:		; Solo si se ve
	ld a,b			;61ca
	and 040h		;61cb
	call nz,enemigo_7		;61cd   ; enemigo_7: Un paso del enemigo 7
mueve_7_otro:		; El siguiente
	pop de			;61d0
	pop bc			;61d1
	add ix,de		;61d2   ; la siguiente
	djnz mueve_7_uno		;61d4   ; mueve_7_uno: Uno
	ret			;61d6
enemigo_7:		; Un paso del enemigo 7
	inc (ix+00fh)		;61d7   ; +0x0F cuenta
	ld a,(ix+00fh)		;61da   ; +0x0F cuenta
	and 010h		;61dd
	ld b,0ffh		;61df
	jr nz,enemigo_7_y		;61e1   ; enemigo_7_y: Un punto arriba o abajo
	ld b,001h		;61e3
enemigo_7_y:		; Un punto arriba o abajo
	ld (ix+00bh),b		;61e5   ; +0x0B paso en Y
	ld a,(ix+00fh)		;61e8   ; +0x0F cuenta
	and 002h		;61eb
	ld (ix+009h),a		;61ed   ; +0x09 que fotograma
	ret			;61f0
situa_cosas:		; Donde cae cada cosa en la pantalla y que dibujo le toca
	ld a,00dh		;61f1   ; los fotogramas estan en el banco 0x0D
	call 04cc4h		;61f3   ; pon_banco: Banco A en 0xA000, apuntado
	ld ix,0d064h		;61f6   ; 0xD064 las cosas: tapa izquierda, o ella en la pelea
	ld iy,0d064h		;61fa   ; 0xD064 las cosas: tapa izquierda, o ella en la pelea
	ld (ix+000h),0c0h		;61fe   ; +0x00 estado: bit 7 existe, bit 6 se ve, 0-5 cuadros parado
	ld (ix+001h),010h		;6202   ; la tapa izquierda, en X 16
	ld (ix+002h),008h		;6206   ; +0x02 Y en la pantalla
	ld (ix+013h),0c0h		;620a   ; +0x13 la tapa derecha: estado
	ld (ix+014h),0a0h		;620e   ; +0x14 la tapa derecha: X
	ld (ix+015h),008h		;6212   ; +0x15 Y de la tapa derecha
	ld b,003h		;6216   ; las tapas y el arma no estan en el mapa
	ld de,00013h		;6218   ; una cosa: 0x13 bytes
situa_fija:		; Solo el dibujo
	push bc			;621b
	push de			;621c
	call situa_dibujo		;621d   ; situa_dibujo: El fotograma que le toca
	pop de			;6220
	pop bc			;6221
	add ix,de		;6222   ; la siguiente
	djnz situa_fija		;6224   ; situa_fija: Solo el dibujo
	ld hl,(0d49bh)		;6226   ; 0xD49B casilla del mapa en la columna izquierda
	ld de,0c060h		;6229   ; 0xC060 el mapa: 256 columnas de 16 casillas
	or a			;622c
	sbc hl,de		;622d   ; distancia al principio del mapa
	srl h		;622f   ; entre 16: en columnas
	rr l		;6231
	ld de,00010h		;6233
	or a			;6236
	sbc hl,de		;6237   ; X de la ventana, menos 16
	ld (0c00ah),hl		;6239   ; 0xC00A de paso: una direccion o una X
	ld ix,0d09dh		;623c   ; 37 cosas
	ld b,025h		;6240
	ld de,00013h		;6242   ; una cosa: 0x13 bytes
situa_una:		; Una
	push bc			;6245
	push de			;6246
	ld a,(ix+000h)		;6247   ; +0x00 estado: bit 7 existe, bit 6 se ve, 0-5 cuadros parado
	and 080h		;624a
	call nz,situa		;624c   ; situa: X e Y nuevas y si se ve
	pop de			;624f
	pop bc			;6250
	add ix,de		;6251   ; la siguiente
	djnz situa_una		;6253   ; situa_una: Una
	call 04ccdh		;6255   ; banco_casa: Banco 3 en 0xA000, apuntado
	ret			;6258
situa:		; X e Y nuevas y si se ve
	ld a,(ix+00ah)		;6259   ; +0x0A paso en X
	ld e,a			;625c
	ld d,000h		;625d   ; el paso, con signo
	or a			;625f
	jp p,situa_suma		;6260   ; situa_suma: La suma
	ld d,0ffh		;6263
situa_suma:		; La suma
	res 6,(ix+000h)		;6265   ; +0x00 estado: bit 7 existe, bit 6 se ve, 0-5 cuadros parado
	ld l,(ix+00ch)		;6269   ; +0x0C X en el mapa (baja)
	ld h,(ix+00dh)		;626c   ; +0x0D X en el mapa (alta)
	add hl,de			;626f
	ld (ix+00ch),l		;6270   ; +0x0C X en el mapa (baja)
	ld (ix+00dh),h		;6273   ; +0x0D X en el mapa (alta)
	ld a,(ix+00eh)		;6276   ; +0x0E Y en el mapa
	add a,(ix+00bh)		;6279   ; +0x0B paso en Y
	ld (ix+00eh),a		;627c   ; +0x0E Y en el mapa
	ld de,(0c00ah)		;627f   ; 0xC00A de paso: una direccion o una X
	or a			;6283
	sbc hl,de		;6284
	ld a,h			;6286
	or a			;6287
	jr nz,situa_dibujo		;6288   ; situa_dibujo: El fotograma que le toca
	ld a,l			;628a   ; entre -16 y 128
	cp 090h		;628b
	jr nc,situa_dibujo		;628d   ; situa_dibujo: El fotograma que le toca
	set 6,(ix+000h)		;628f   ; +0x00 estado: bit 7 existe, bit 6 se ve, 0-5 cuadros parado
	add a,010h		;6293
	ld (ix+001h),a		;6295   ; +0x01 X en la pantalla
	ld a,(ix+00eh)		;6298   ; +0x0E Y en el mapa
	add a,008h		;629b
	ld (ix+002h),a		;629d   ; cerca de un borde, la tapa se pone a su altura
	ld a,l			;62a0
	cp 010h		;62a1
	jr nc,situa_derecha		;62a3   ; situa_derecha: La tapa de la derecha
	ld a,(ix+002h)		;62a5   ; +0x02 Y en la pantalla
	ld (iy+002h),a		;62a8   ; +0x02 Y en la pantalla
	jr situa_casilla		;62ab   ; situa_casilla: En que casilla del mapa esta
situa_derecha:		; La tapa de la derecha
	cp 081h		;62ad
	jr c,situa_casilla		;62af   ; situa_casilla: En que casilla del mapa esta
	ld a,(ix+002h)		;62b1   ; +0x02 Y en la pantalla
	ld (iy+015h),a		;62b4   ; +0x15 Y de la tapa derecha
situa_casilla:		; En que casilla del mapa esta: con eso se miran los choques
	ld a,(ix+00ch)		;62b7   ; +0x0C X en el mapa (baja)
	ld h,(ix+00dh)		;62ba   ; +0x0D X en el mapa (alta)
	and 0f8h		;62bd
	ld l,a			;62bf
	sla l		;62c0
	rl h		;62c2
	ld e,(ix+00eh)		;62c4   ; +0x0E Y en el mapa
	srl e		;62c7   ; entre 8
	srl e		;62c9
	srl e		;62cb
	ld d,000h		;62cd
	add hl,de			;62cf
	ld de,0c060h		;62d0   ; 0xC060 el mapa: 256 columnas de 16 casillas
	add hl,de			;62d3
	ld (ix+003h),l		;62d4   ; +0x03 casilla del mapa (baja)
	ld (ix+004h),h		;62d7   ; desde 0xC060
situa_dibujo:		; El fotograma que le toca
	ld l,(ix+009h)		;62da   ; +0x09 que fotograma
	ld h,000h		;62dd   ; el indice, en 16 bits
	ld e,(ix+005h)		;62df   ; +0x05 lista de fotogramas (baja)
	ld d,(ix+006h)		;62e2   ; +0x06 lista de fotogramas (alta)
	add hl,hl			;62e5
	add hl,de			;62e6   ; dos bytes cada uno
	ld e,(hl)			;62e7   ; la palabra de la tabla
	inc hl			;62e8
	ld d,(hl)			;62e9
	ld (ix+007h),e		;62ea   ; +0x07 fotograma puesto (baja)
	ld (ix+008h),d		;62ed   ; +0x08 fotograma puesto (alta)
	ret			;62f0
mueve_estrella:		; Suma el paso a la posicion de la pantalla
	ld a,(ix+00ah)		;62f1   ; +0x0A paso en X
	add a,(ix+001h)		;62f4   ; +0x01 X en la pantalla
	ld (ix+001h),a		;62f7   ; +0x01 X en la pantalla
	ld a,(ix+00bh)		;62fa   ; +0x0B paso en Y
	add a,(ix+002h)		;62fd   ; +0x02 Y en la pantalla
	ld (ix+002h),a		;6300   ; +0x02 Y en la pantalla
	jr situa_dibujo		;6303   ; situa_dibujo: El fotograma que le toca
pon_arma:		; Pone el arma en su mano, y la usa con el boton B
	ld ix,0d08ah		;6305   ; 0xD08A el arma
	xor a			;6309
	ld (ix+000h),a		;630a   ; +0x00 estado: bit 7 existe, bit 6 se ve, 0-5 cuadros parado
	ld a,(0d063h)		;630d   ; 0xD063 arma que lleva (0 a 3)
	or a			;6310   ; es cero?
	ret z			;6311
	ld (ix+000h),0c0h		;6312   ; lleva una?
	ld a,(0d8a9h)		;6316   ; 0xD8A9 hacia donde mira (1: derecha)
	xor 001h		;6319
	ld (ix+009h),a		;631b   ; mira a donde ella
	ld a,(0d063h)		;631e   ; 0xD063 arma que lleva (0 a 3)
	dec a			;6321
	add a,a			;6322
	ld l,a			;6323
	ld h,000h		;6324   ; el indice, en 16 bits
	ld de,0b066h		;6326   ; 1 matamoscas, 2 barutan, 3 spray
	add hl,de			;6329
	ld a,(hl)			;632a
	ld (ix+005h),a		;632b   ; +0x05 lista de fotogramas (baja)
	inc hl			;632e
	ld a,(hl)			;632f
	ld (ix+006h),a		;6330   ; +0x06 lista de fotogramas (alta)
	ld a,(0d475h)		;6333   ; 0xD475 recien apretado
	and 010h		;6336
	ret z			;6338
	ld a,(ix+009h)		;6339   ; al usarla, otro fotograma
	or 002h		;633c
	ld (ix+009h),a		;633e   ; +0x09 que fotograma
	ld a,(0d063h)		;6341   ; 0xD063 arma que lleva (0 a 3)
	dec a			;6344
	ld l,a			;6345
	ld h,000h		;6346   ; el indice, en 16 bits
	ld de,0b06ch		;6348   ; tabla sonido_de_armas
	add hl,de			;634b   ; la entrada que toca
	ld a,(hl)			;634c   ; lo que pone la tabla
	call 04a58h		;634d   ; su sonido
	ret			;6350
colores_sprites:		; Los dibujos de todos los sprites que se ven, a la tabla de patrones de la pagina de atras
	ld hl,0f800h		;6351
	ld a,(0d479h)		;6354   ; 0xD479 pagina que se ve
	or a			;6357
	jr z,colores_sprites_2		;6358   ; colores_sprites_2: Prepara la escritura
	ld h,0e8h		;635a
colores_sprites_2:		; Prepara la escritura
	ld a,(00007h)		;635c   ; puerto del VDP para escribir
	ld c,a			;635f   ; en C
	call 04cbeh		;6360   ; vram_escribe_alta_ya: Lo mismo en los segundos 64 KB
	ld ix,0d064h		;6363   ; 0xD064 las cosas: tapa izquierda, o ella en la pelea
	ld b,028h		;6367   ; 40 cosas
dibujos_una:		; Una
	push bc			;6369
	ld a,(ix+000h)		;636a   ; +0x00 estado: bit 7 existe, bit 6 se ve, 0-5 cuadros parado
	and 040h		;636d
	call nz,dibujos		;636f   ; dibujos: Los dibujos de una cosa
	pop bc			;6372
	ld de,00013h		;6373   ; una cosa: 0x13 bytes
	add ix,de		;6376   ; la siguiente
	djnz dibujos_una		;6378   ; dibujos_una: Una
	call 04a3ah		;637a   ; gancho_entero: Gancho de la interrupcion
	ret			;637d
dibujos:		; Los dibujos de una cosa: cada pieza son 32 bytes de patron
	ld a,00dh		;637e   ; banco 0x0D
	call 04cc4h		;6380   ; pon_banco: Banco A en 0xA000, apuntado
	ld l,(ix+007h)		;6383   ; +0x07 fotograma puesto (baja)
	ld h,(ix+008h)		;6386   ; cuantas piezas
	ld b,(hl)			;6389
	inc hl			;638a
	push hl			;638b
	pop iy		;638c
dibujos_pieza:		; Una pieza
	push bc			;638e
	ld a,00dh		;638f   ; banco 0x0D
	call 04cc4h		;6391   ; pon_banco: Banco A en 0xA000, apuntado
	ld a,(ix+009h)		;6394   ; impar: en espejo
	and 001h		;6397
	ld b,a			;6399
	ld l,(iy+000h)		;639a   ; +0x00 direccion del sprite (baja)
	ld h,(iy+001h)		;639d   ; +0x01 direccion del sprite (alta)
	ld a,h			;63a0
	cp 0c0h		;63a1   ; pasa de 0xC000? entonces es del banco 0x0B
	ld a,00ah		;63a3   ; banco 0x0A
	jr c,dibujos_copia		;63a5   ; dibujos_copia: La copia y monta su espejo
	ld a,h			;63a7
	sub 020h		;63a8   ; 8 KB menos
	ld h,a			;63aa
	ld a,00bh		;63ab   ; banco 0x0B
dibujos_copia:		; La copia y monta su espejo
	call 04cc4h		;63ad   ; pon_banco: Banco A en 0xA000, apuntado
	push bc			;63b0
	ld de,0c01fh		;63b1   ; 0xC01F la casilla montada (32 bytes)
	ld bc,00020h		;63b4
	ldir		;63b7
	call espejo_sprite		;63b9   ; espejo_sprite: El espejo de un sprite de 16 x 16
	pop bc			;63bc
	ld a,b			;63bd
	ld b,020h		;63be
	or a			;63c0
	ld hl,0c01fh		;63c1   ; 0xC01F la casilla montada (32 bytes)
	jr z,dibujos_pon		;63c4   ; dibujos_pon: La manda
	ld hl,0c03fh		;63c6   ; 0xC03F sus cuatro colores, o el espejo
dibujos_pon:		; La manda
	otir		;63c9   ; a la VRAM, B bytes
	pop bc			;63cb
	ld de,00004h		;63cc
	add iy,de		;63cf   ; la siguiente
	djnz dibujos_pieza		;63d1   ; dibujos_pieza: Una pieza
	call 04ccdh		;63d3   ; banco_casa: Banco 3 en 0xA000, apuntado
	ret			;63d6
espejo_sprite:		; El espejo de un sprite de 16 x 16: gira los bytes y cambia las dos mitades
	ld hl,0c01fh		;63d7   ; 0xC01F la casilla montada (32 bytes)
	ld de,0c04fh		;63da   ; 0xC04F el sprite en espejo
	call gira_16		;63dd   ; gira_16: Gira 16 bytes
	ld de,0c03fh		;63e0   ; 0xC03F sus cuatro colores, o el espejo
	call gira_16		;63e3   ; gira_16: Gira 16 bytes
	ret			;63e6
gira_16:		; Gira 16 bytes
	ld b,010h		;63e7
gira_byte:		; Uno: del bit 0 al 7
	ld c,(hl)			;63e9
	srl c		;63ea
	rla			;63ec
	srl c		;63ed
	rla			;63ef
	srl c		;63f0
	rla			;63f2
	srl c		;63f3
	rla			;63f5
	srl c		;63f6
	rla			;63f8
	srl c		;63f9
	rla			;63fb
	srl c		;63fc
	rla			;63fe
	srl c		;63ff
	rla			;6401
	ld (de),a			;6402
	inc hl			;6403
	inc de			;6404
	djnz gira_byte		;6405   ; gira_byte: Uno
	ret			;6407
atributos_sprites:		; Y, X y patron de cada sprite
	ld ix,0d08ah		;6408   ; 0xD08A el arma
	ld a,(0d89eh)		;640c   ; el arma va con ella
	ld (ix+001h),a		;640f   ; +0x01 X en la pantalla
	ld a,(0d89fh)		;6412   ; 0xD89F Y de ella
	ld (ix+002h),a		;6415   ; +0x02 Y en la pantalla
	xor a			;6418   ; patron 0
	ld (0dc77h),a		;6419   ; 0xDC77 patron de sprite
	ld hl,0f600h		;641c
	ld a,(0d479h)		;641f   ; 0xD479 pagina que se ve
	or a			;6422
	jr z,atributos_2		;6423   ; atributos_2: Prepara la escritura
	ld h,0e6h		;6425
atributos_2:		; Prepara la escritura
	ld a,(00007h)		;6427   ; puerto del VDP para escribir
	ld c,a			;642a   ; en C
	call 04cbeh		;642b   ; vram_escribe_alta_ya: Lo mismo en los segundos 64 KB
	ld ix,0d064h		;642e   ; 0xD064 las cosas: tapa izquierda, o ella en la pelea
	ld b,028h		;6432   ; 40 cosas
atributos_una:		; Una
	push bc			;6434
	ld a,(ix+000h)		;6435   ; +0x00 estado: bit 7 existe, bit 6 se ve, 0-5 cuadros parado
	and 040h		;6438
	call nz,atributos		;643a   ; atributos: Los de una cosa
	pop bc			;643d
	ld de,00013h		;643e   ; una cosa: 0x13 bytes
	add ix,de		;6441   ; la siguiente
	djnz atributos_una		;6443   ; 216: ya no hay mas
	ld a,0d8h		;6445
	out (c),a		;6447
	call 04a3ah		;6449   ; gancho_entero: Gancho de la interrupcion
	ret			;644c
atributos:		; Los de una cosa
	ld a,00dh		;644d   ; banco 0x0D
	call 04cc4h		;644f   ; pon_banco: Banco A en 0xA000, apuntado
	ld l,(ix+007h)		;6452   ; +0x07 fotograma puesto (baja)
	ld h,(ix+008h)		;6455   ; +0x08 fotograma puesto (alta)
	ld b,(hl)			;6458
	inc hl			;6459
	push hl			;645a
	pop iy		;645b
atributos_pieza:		; Una pieza
	ld a,(ix+002h)		;645d   ; +0x02 Y en la pantalla
	add a,(iy+003h)		;6460   ; +0x03 Y de la pieza
	out (c),a		;6463
	ld a,(ix+001h)		;6465   ; +0x01 X en la pantalla
	add a,(iy+002h)		;6468   ; +0x02 X de la pieza
	out (c),a		;646b
	ld a,(0dc77h)		;646d   ; 0xDC77 patron de sprite
	out (c),a		;6470
	add a,004h		;6472   ; cuatro patrones por sprite de 16 x 16
	ld (0dc77h),a		;6474   ; 0xDC77 patron de sprite
	xor a			;6477
	out (c),a		;6478
	ld de,00004h		;647a
	add iy,de		;647d   ; la siguiente
	djnz atributos_pieza		;647f   ; atributos_pieza: Una pieza
	call 04ccdh		;6481   ; banco_casa: Banco 3 en 0xA000, apuntado
	ret			;6484
lineas_sprites:		; Los colores por linea de cada sprite
	ld hl,0f400h		;6485
	ld a,(0d479h)		;6488   ; 0xD479 pagina que se ve
	or a			;648b
	jr z,lineas_2		;648c   ; lineas_2: Prepara la escritura
	ld h,0e4h		;648e
lineas_2:		; Prepara la escritura
	ld a,(00007h)		;6490   ; puerto del VDP para escribir
	ld c,a			;6493   ; en C
	call 04cbeh		;6494   ; vram_escribe_alta_ya: Lo mismo en los segundos 64 KB
	ld ix,0d064h		;6497   ; 0xD064 las cosas: tapa izquierda, o ella en la pelea
	ld b,028h		;649b
lineas_una:		; Una
	push bc			;649d
	ld a,(ix+000h)		;649e   ; +0x00 estado: bit 7 existe, bit 6 se ve, 0-5 cuadros parado
	and 040h		;64a1
	call nz,lineas_cosa		;64a3   ; lineas_cosa: Los de una cosa
	pop bc			;64a6
	ld de,00013h		;64a7   ; una cosa: 0x13 bytes
	add ix,de		;64aa   ; la siguiente
	djnz lineas_una		;64ac   ; lineas_una: Una
	call 04a3ah		;64ae   ; gancho_entero: Gancho de la interrupcion
	ret			;64b1
lineas_cosa:		; Los de una cosa
	ld l,(ix+007h)		;64b2   ; +0x07 fotograma puesto (baja)
	ld h,(ix+008h)		;64b5   ; +0x08 fotograma puesto (alta)
	ld a,00dh		;64b8   ; banco 0x0D
	call 04cc4h		;64ba   ; pon_banco: Banco A en 0xA000, apuntado
	ld b,(hl)			;64bd
	inc hl			;64be
	push hl			;64bf
	pop iy		;64c0
lineas_pieza:		; Los 16 colores van detras de los 32 bytes de dibujo
	push bc			;64c2
	ld a,00dh		;64c3   ; banco 0x0D
	call 04cc4h		;64c5   ; pon_banco: Banco A en 0xA000, apuntado
	ld l,(iy+000h)		;64c8   ; +0x00 direccion del sprite (baja)
	ld h,(iy+001h)		;64cb   ; +0x01 direccion del sprite (alta)
	ld de,00020h		;64ce
	add hl,de			;64d1
	ld a,h			;64d2
	cp 0c0h		;64d3   ; pasa de 0xC000? entonces es del banco 0x0B
	ld a,00ah		;64d5   ; banco 0x0A
	jr c,lineas_pon		;64d7   ; lineas_pon: Los manda
	ld a,h			;64d9
	sub 020h		;64da   ; 8 KB menos
	ld h,a			;64dc
	ld a,00bh		;64dd   ; banco 0x0B
lineas_pon:		; Los manda
	call 04cc4h		;64df   ; pon_banco: Banco A en 0xA000, apuntado
	ld b,010h		;64e2
	otir		;64e4   ; a la VRAM, B bytes
	pop bc			;64e6
	ld de,00004h		;64e7
	add iy,de		;64ea   ; la siguiente
	djnz lineas_pieza		;64ec   ; lineas_pieza: Los 16 colores van detras de los 32 bytes de dibujo
	call 04ccdh		;64ee   ; banco_casa: Banco 3 en 0xA000, apuntado
	ret			;64f1
altura:		; Caer, escalones, escaleras y salto
	push af			;64f2   ; se guarda todo
	push bc			;64f3
	push de			;64f4
	push hl			;64f5
	ld a,(0d89dh)		;64f6   ; 0xD89D dibujo de ella
	and 001h		;64f9
	ld (0d89dh),a		;64fb   ; 0xD89D dibujo de ella
	ld a,(0d474h)		;64fe   ; 0xD474 el mando: derecha, izquierda, abajo, arriba, B, A (bits 0 a 5)
	and 003h		;6501
	jr z,altura_escalon		;6503   ; altura_escalon: Un escalon
	and 001h		;6505
	ld (0d8a9h),a		;6507   ; mira hacia donde anda
	ld (0d89dh),a		;650a   ; 0xD89D dibujo de ella
altura_escalon:		; Un escalon: 8 puntos arriba
	ld a,(0d8a4h)		;650d   ; 0xD8A4 sube un escalon, o cae
	or a			;6510
	jr z,altura_cae		;6511   ; altura_cae: Hay suelo?
	ld a,(0d89fh)		;6513   ; 0xD89F Y de ella
	sub 008h		;6516
	ld (0d89fh),a		;6518   ; 0xD89F Y de ella
altura_cae:		; Hay suelo?
	xor a			;651b
	ld (0d8a5h),a		;651c   ; 0xD8A5 en la escalera
	ld (0d8a4h),a		;651f   ; 0xD8A4 sube un escalon, o cae
	call 05977h		;6522   ; casilla_de_ella: HL = casilla del mapa donde tiene la cabeza
	ld de,00003h		;6525   ; casilla de debajo, bajo cada pie
	call 0599bh		;6528   ; choca: Acarreo si la casilla HL + DE no se atraviesa
	jr c,altura_suelo		;652b   ; altura_suelo: Hay suelo
	ld de,00013h		;652d   ; casilla a 0x0013 de ella
	call 0599bh		;6530   ; choca: Acarreo si la casilla HL + DE no se atraviesa
	jr c,altura_suelo		;6533   ; altura_suelo: Hay suelo
	ld a,001h		;6535
	ld (0d8a5h),a		;6537   ; 0xD8A5 en la escalera
	ld de,00003h		;653a   ; o el final de una escalera
	call es_escalera		;653d   ; es_escalera: Acarreo si en la casilla HL + DE hay escalera
	jr c,altura_suelo		;6540   ; altura_suelo: Hay suelo
	xor a			;6542
	ld (0d8a5h),a		;6543   ; 0xD8A5 en la escalera
	ld a,(0d89fh)		;6546   ; 0xD89F Y de ella
	add a,008h		;6549   ; no: cae 8 puntos
	ld (0d89fh),a		;654b   ; 0xD89F Y de ella
	ld a,001h		;654e
	ld (0dc75h),a		;6550   ; 0xDC75 esta en el aire
	ld (0d8a4h),a		;6553   ; 0xD8A4 sube un escalon, o cae
	jr altura_escalera_baja		;6556   ; altura_escalera_baja: Esta sobre una escalera
altura_suelo:		; Hay suelo: se acabo el salto
	ld hl,00000h		;6558
	ld (0d8a1h),hl		;655b   ; 0xD8A1 por donde va el salto
	xor a			;655e
	ld (0dc75h),a		;655f   ; 0xDC75 esta en el aire
altura_escalera_baja:		; Esta sobre una escalera
	ld a,(0d8a5h)		;6562   ; 0xD8A5 en la escalera
	or a			;6565
	jr z,altura_escalera		;6566   ; altura_escalera: Hay escalera a la altura de su cuerpo?
	xor a			;6568
	ld (0d8a5h),a		;6569   ; 0xD8A5 en la escalera
	ld a,(0d474h)		;656c   ; 0xD474 el mando: derecha, izquierda, abajo, arriba, B, A (bits 0 a 5)
	and 004h		;656f
	jr z,altura_escalera		;6571   ; abajo: baja 8 puntos
	ld a,(0d89fh)		;6573   ; 0xD89F Y de ella
	add a,008h		;6576
	ld (0d89fh),a		;6578   ; 0xD89F Y de ella
	ld a,001h		;657b
	ld (0d8a5h),a		;657d   ; 0xD8A5 en la escalera
altura_escalera:		; Hay escalera a la altura de su cuerpo?
	call 05977h		;6580   ; casilla_de_ella: HL = casilla del mapa donde tiene la cabeza
	ld de,00000h		;6583   ; casilla a 0x0000 de ella
	call es_escalera		;6586   ; es_escalera: Acarreo si en la casilla HL + DE hay escalera
	jr c,altura_sube		;6589   ; altura_sube: Arriba
	call 05977h		;658b   ; casilla_de_ella: HL = casilla del mapa donde tiene la cabeza
	ld de,00001h		;658e   ; casilla a 0x0001 de ella
	call es_escalera		;6591   ; es_escalera: Acarreo si en la casilla HL + DE hay escalera
	jr c,altura_sube		;6594   ; altura_sube: Arriba
	call 05977h		;6596   ; casilla_de_ella: HL = casilla del mapa donde tiene la cabeza
	ld de,00002h		;6599   ; casilla a 0x0002 de ella
	call es_escalera		;659c   ; es_escalera: Acarreo si en la casilla HL + DE hay escalera
	jr c,altura_sube		;659f   ; altura_sube: Arriba
	jr altura_salta		;65a1   ; altura_salta: Arriba, en el suelo y sin escalera
altura_sube:		; Arriba: sube 8 puntos
	ld a,(0d474h)		;65a3   ; 0xD474 el mando: derecha, izquierda, abajo, arriba, B, A (bits 0 a 5)
	and 008h		;65a6
	jr z,altura_salta		;65a8   ; altura_salta: Arriba, en el suelo y sin escalera
	ld a,(0d89fh)		;65aa   ; 0xD89F Y de ella
	sub 008h		;65ad
	ld (0d89fh),a		;65af   ; 0xD89F Y de ella
	ld a,001h		;65b2
	ld (0d8a5h),a		;65b4   ; 0xD8A5 en la escalera
	ld (0dc75h),a		;65b7   ; 0xDC75 esta en el aire
	ld a,(0d8a4h)		;65ba   ; 0xD8A4 sube un escalon, o cae
	or a			;65bd   ; si estaba cayendo, otros 8
	jr z,altura_salta		;65be   ; altura_salta: Arriba, en el suelo y sin escalera
	ld a,(0d89fh)		;65c0   ; 0xD89F Y de ella
	sub 008h		;65c3
	ld (0d89fh),a		;65c5   ; 0xD89F Y de ella
altura_salta:		; Arriba, en el suelo y sin escalera: salta
	ld a,(0dc75h)		;65c8   ; 0xDC75 esta en el aire
	or a			;65cb
	jr nz,altura_salto		;65cc   ; altura_salto: Sigue el salto?
	ld a,(0d475h)		;65ce   ; 0xD475 recien apretado
	and 008h		;65d1
	jr z,altura_salto		;65d3   ; altura_salto: Sigue el salto?
	ld a,00ah		;65d5   ; efecto 10: salto en el recorrido
	call 04a58h		;65d7   ; efecto: Calla el efecto que haya y pone el A
	ld hl,0b087h		;65da   ; los pasos del salto: cuatro de 16 puntos y dos de 8
	ld (0d8a1h),hl		;65dd   ; 0xD8A1 por donde va el salto
	ld a,001h		;65e0
	ld (0dc75h),a		;65e2   ; 0xDC75 esta en el aire
altura_salto:		; Sigue el salto?
	ld hl,(0d8a1h)		;65e5   ; 0xD8A1 por donde va el salto
	ld a,h			;65e8
	or l			;65e9
	jr z,altura_dibujo		;65ea   ; altura_dibujo: Que dibujo toca
	ld a,(hl)			;65ec
	or a			;65ed
	jr nz,altura_techo		;65ee   ; altura_techo: Si no da con el techo
altura_salto_fin:		; Se acaba
	ld hl,00000h		;65f0
	ld (0d8a1h),hl		;65f3   ; 0xD8A1 por donde va el salto
	jr altura_dibujo		;65f6   ; altura_dibujo: Que dibujo toca
altura_techo:		; Si no da con el techo
	call 05977h		;65f8   ; casilla_de_ella: HL = casilla del mapa donde tiene la cabeza
	ld de,0ffffh		;65fb   ; casilla a 0xFFFF de ella
	call 0599bh		;65fe   ; choca: Acarreo si la casilla HL + DE no se atraviesa
	jr c,altura_salto_fin		;6601   ; altura_salto_fin: Se acaba
	ld de,0000fh		;6603   ; casilla a 0x000F de ella
	call 0599bh		;6606   ; choca: Acarreo si la casilla HL + DE no se atraviesa
	jr c,altura_salto_fin		;6609   ; altura_salto_fin: Se acaba
	ld hl,(0d8a1h)		;660b   ; 0xD8A1 por donde va el salto
	ld b,(hl)			;660e
	ld a,(0d89fh)		;660f   ; 0xD89F Y de ella
	sub b			;6612
	ld (0d89fh),a		;6613   ; 0xD89F Y de ella
	inc hl			;6616
	ld (0d8a1h),hl		;6617   ; 0xD8A1 por donde va el salto
altura_dibujo:		; Que dibujo toca
	ld a,(0d8a5h)		;661a   ; 0xD8A5 en la escalera
	or a			;661d
	jr z,altura_aire		;661e   ; altura_aire: En el aire
	ld a,(0d89dh)		;6620   ; 0xD89D dibujo de ella
	and 001h		;6623
	xor 001h		;6625
	or 00ah		;6627   ; en la escalera, los dos de espaldas
	ld (0d89dh),a		;6629   ; 0xD89D dibujo de ella
	xor a			;662c
	ld (0dc75h),a		;662d   ; 0xDC75 esta en el aire
	ld hl,00000h		;6630
	ld (0d8a1h),hl		;6633   ; 0xD8A1 por donde va el salto
	jr altura_arriba		;6636   ; altura_arriba: Se sale por arriba?
altura_aire:		; En el aire
	ld a,(0d8a9h)		;6638   ; 0xD8A9 hacia donde mira (1: derecha)
	ld (0d89dh),a		;663b   ; 0xD89D dibujo de ella
	ld a,(0dc75h)		;663e   ; 0xDC75 esta en el aire
	or a			;6641
	jr z,altura_anda		;6642   ; altura_anda: Andando
	ld a,(0d89dh)		;6644   ; 0xD89D dibujo de ella
	or 006h		;6647
	ld (0d89dh),a		;6649   ; 0xD89D dibujo de ella
	jr altura_arriba		;664c   ; altura_arriba: Se sale por arriba?
altura_anda:		; Andando: cuatro pasos
	ld a,(0d8a0h)		;664e   ; 0xD8A0 ha andado
	or a			;6651
	jr z,altura_arriba		;6652   ; altura_arriba: Se sale por arriba?
	ld hl,0d8a3h		;6654   ; 0xD8A3 cuenta de los pasos
	inc (hl)			;6657
	ld a,(hl)			;6658
	and 003h		;6659
	ld l,a			;665b
	ld h,000h		;665c   ; el indice, en 16 bits
	ld de,0b08eh		;665e   ; tabla pasos
	add hl,de			;6661   ; la entrada que toca
	ld b,(hl)			;6662
	ld a,(0d89dh)		;6663   ; 0xD89D dibujo de ella
	or b			;6666
	ld (0d89dh),a		;6667   ; 0xD89D dibujo de ella
altura_arriba:		; Se sale por arriba?
	ld a,(0d89fh)		;666a   ; 0xD89F Y de ella
	or a			;666d
	jr z,altura_tope		;666e   ; altura_tope: La deja en 8
	cp 0f8h		;6670
	jr nz,altura_abajo		;6672   ; altura_abajo: Por abajo, en 112
altura_tope:		; La deja en 8
	ld a,008h		;6674
	ld (0d89fh),a		;6676   ; 0xD89F Y de ella
	xor a			;6679
	ld (0dc75h),a		;667a   ; 0xDC75 esta en el aire
	ld hl,00000h		;667d
	ld (0d8a1h),hl		;6680   ; 0xD8A1 por donde va el salto
	ld a,(0d8a9h)		;6683   ; 0xD8A9 hacia donde mira (1: derecha)
	ld (0d89dh),a		;6686   ; 0xD89D dibujo de ella
	jr altura_golpe		;6689   ; altura_golpe: Recien golpeada, el dibujo de dolor
altura_abajo:		; Por abajo, en 112
	cp 070h		;668b
	jr c,altura_golpe		;668d   ; altura_golpe: Recien golpeada, el dibujo de dolor
	ld a,070h		;668f
	ld (0d89fh),a		;6691   ; 0xD89F Y de ella
	ld a,(0d8a9h)		;6694   ; 0xD8A9 hacia donde mira (1: derecha)
	ld (0d89dh),a		;6697   ; 0xD89D dibujo de ella
altura_golpe:		; Recien golpeada, el dibujo de dolor
	ld a,(0dc76h)		;669a   ; 0xDC76 vueltas sin que le den
	cp 011h		;669d
	jr c,altura_invencible		;669f   ; altura_invencible: Cuenta las vueltas sin que le den
	ld a,(0d89dh)		;66a1   ; 0xD89D dibujo de ella
	and 001h		;66a4
	or 00eh		;66a6
	ld (0d89dh),a		;66a8   ; 0xD89D dibujo de ella
altura_invencible:		; Cuenta las vueltas sin que le den
	ld a,(0dc76h)		;66ab   ; 0xDC76 vueltas sin que le den
	or a			;66ae
	jr z,altura_fin		;66af   ; altura_fin: Listo
	dec a			;66b1
	ld (0dc76h),a		;66b2   ; 0xDC76 vueltas sin que le den
	jr nz,altura_fin		;66b5   ; altura_fin: Listo
altura_ya:		; Ya le pueden volver a dar
	ld (0dc72h),a		;66b7   ; 0xDC72 le han dado (pelea: bit 0 cae, 1 vuela, 2 hacia que lado, 3 fuerte, 4 toca suelo)
altura_fin:		; Listo
	pop hl			;66ba   ; se recupera todo
	pop de			;66bb
	pop bc			;66bc
	pop af			;66bd
	ret			;66be
es_escalera:		; Acarreo si en la casilla HL + DE hay escalera (67h)
	push af			;66bf
	push hl			;66c0
	add hl,de			;66c1
	ld a,(hl)			;66c2
	cp 067h		;66c3
	jr z,es_escalera_si		;66c5   ; es_escalera_si: Si la hay
	pop hl			;66c7
	pop af			;66c8
	or a			;66c9
	ret			;66ca
es_escalera_si:		; Si la hay
	pop hl			;66cb
	pop af			;66cc
	scf			;66cd
	ret			;66ce
puertas:		; Mira si esta en una puerta y ha apretado la tecla que pide
	push af			;66cf   ; se guarda todo
	push bc			;66d0
	push de			;66d1
	push hl			;66d2   ; su casilla
	push ix		;66d3
	call 05977h		;66d5   ; casilla_de_ella: HL = casilla del mapa donde tiene la cabeza
	ld (0c01ch),hl		;66d8   ; 0xC01C de paso: otra direccion
	ld de,0a2b6h		;66db   ; cada fase, su lista
	ld a,(0d8a7h)		;66de   ; 0xD8A7 fase (0 a 5)
	ld l,a			;66e1
	ld h,000h		;66e2   ; el indice, en 16 bits
	add hl,hl			;66e4
	add hl,de			;66e5
	ld e,(hl)			;66e6   ; la palabra de la tabla
	inc hl			;66e7
	ld d,(hl)			;66e8
	push de			;66e9
	pop ix		;66ea
	ld a,(ix+000h)		;66ec   ; la fase 0 y el mar no tienen
	or a			;66ef
	jp z,puerta_fin		;66f0   ; puerta_fin: Ninguna
	ld b,a			;66f3
	inc ix		;66f4
	ld de,00009h		;66f6
puerta_mira:		; Una: sala, casilla y tecla
	ld a,(0d8a8h)		;66f9   ; 0xD8A8 sala (0: la calle)
	cp (ix+000h)		;66fc   ; nueve bytes cada una
	jr nz,puerta_otra		;66ff   ; puerta_otra: La siguiente
	ld a,(0c01ch)		;6701   ; 0xC01C de paso: otra direccion
	cp (ix+001h)		;6704   ; +0x01 casilla (baja)
	jr nz,puerta_otra		;6707   ; puerta_otra: La siguiente
	ld a,(0c01dh)		;6709   ; 0xC01D de paso (alta)
	cp (ix+002h)		;670c   ; +0x02 casilla (alta)
	jr nz,puerta_otra		;670f   ; puerta_otra: La siguiente
	ld a,(0d474h)		;6711   ; 0xD474 el mando: derecha, izquierda, abajo, arriba, B, A (bits 0 a 5)
	cp (ix+003h)		;6714   ; +0x03 tecla
	jr z,puerta_entra		;6717   ; puerta_entra: Entra
puerta_otra:		; La siguiente
	add ix,de		;6719   ; la siguiente
	djnz puerta_mira		;671b   ; puerta_mira: Una
puerta_fin:		; Ninguna
	pop ix		;671d
	pop hl			;671f   ; se recupera todo
	pop de			;6720
	pop bc			;6721
	pop af			;6722
	ret			;6723
puerta_entra:		; Entra: sala, X, Y y mapa de llegada
	xor a			;6724
	ld (0dc75h),a		;6725   ; 0xDC75 esta en el aire
	ld (0d474h),a		;6728   ; 0xD474 el mando: derecha, izquierda, abajo, arriba, B, A (bits 0 a 5)
	ld (0d475h),a		;672b   ; 0xD475 recien apretado
	ld (0d476h),a		;672e   ; 0xD476 apretado, con repeticion
	ld l,a			;6731
	ld h,a			;6732
	ld (0d8a1h),hl		;6733   ; 0xD8A1 por donde va el salto
	ld a,(0d8a9h)		;6736   ; 0xD8A9 hacia donde mira (1: derecha)
	ld (0d89dh),a		;6739   ; 0xD89D dibujo de ella
	ld a,(ix+004h)		;673c   ; +0x04 sala a la que lleva
	ld (0d8a8h),a		;673f   ; 0xD8A8 sala (0: la calle)
	ld a,(ix+005h)		;6742   ; +0x05 X al llegar
	ld (0d89eh),a		;6745   ; 0xD89E X de ella
	ld a,(ix+006h)		;6748   ; +0x06 Y al llegar
	ld (0d89fh),a		;674b   ; 0xD89F Y de ella
	ld l,(ix+007h)		;674e   ; +0x07 mapa al llegar (bajo)
	ld h,(ix+008h)		;6751   ; +0x08 mapa al llegar (alto)
	ld (0d49bh),hl		;6754   ; 0xD49B casilla del mapa en la columna izquierda
	ld a,(0d8a8h)		;6757   ; 0xD8A8 sala (0: la calle)
	or a			;675a
	jr nz,puerta_sala		;675b   ; 0: a la calle
	ld (0d8a6h),a		;675d   ; 0xD8A6 sala dentro de la tira
	ld a,(0d8a7h)		;6760   ; 0xD8A7 fase (0 a 5)
	ld (0c05fh),a		;6763   ; 0xC05F capa del mapa (0 a 7)
	call 04dcah		;6766   ; monta_escena: Monta la calle o la sala
	call 05140h		;6769   ; pon_cosas: Prepara las cosas de esta fase y esta sala
	jp puerta_fin		;676c   ; puerta_fin: Ninguna
puerta_sala:		; A una sala: que columna de la tira y que capa
	dec a			;676f
	ld l,a			;6770
	ld h,000h		;6771   ; el indice, en 16 bits
	ld de,0a200h		;6773   ; tabla salas
	add hl,hl			;6776
	add hl,de			;6777
	ld a,(hl)			;6778
	ld (0d8a6h),a		;6779   ; 0xD8A6 sala dentro de la tira
	inc hl			;677c
	ld a,(hl)			;677d
	ld (0c05fh),a		;677e   ; 0xC05F capa del mapa (0 a 7)
	call 04dcah		;6781   ; monta_escena: Monta la calle o la sala
	call 05140h		;6784   ; pon_cosas: Prepara las cosas de esta fase y esta sala
	jp puerta_fin		;6787   ; puerta_fin: Ninguna
habla:		; Boton A, en el suelo: habla con quien tenga delante
	push af			;678a
	ld a,(0dc75h)		;678b   ; 0xDC75 esta en el aire
	or a			;678e
	jr nz,habla_no		;678f   ; habla_no: Nada
	ld a,(0d475h)		;6791   ; 0xD475 recien apretado
	and 020h		;6794
	jr nz,habla_busca		;6796   ; habla_busca: Que casilla tiene delante
habla_no:		; Nada
	pop af			;6798
	ret			;6799
habla_busca:		; Que casilla tiene delante
	push bc			;679a
	push de			;679b
	push hl			;679c
	push ix		;679d
	push iy		;679f
	call 05977h		;67a1   ; casilla_de_ella: HL = casilla del mapa donde tiene la cabeza
	ld a,(0d8a9h)		;67a4   ; 0xD8A9 hacia donde mira (1: derecha)
	or a			;67a7
	ld de,00010h		;67a8   ; mirando a la derecha
	jr nz,habla_donde		;67ab   ; habla_donde: Y otra, una columna mas alla
	ld de,0ffe0h		;67ad
habla_donde:		; Y otra, una columna mas alla
	add hl,de			;67b0
	ld (0c00ah),hl		;67b1   ; delante, a la altura de la cabeza
	ld de,00010h		;67b4
	add hl,de			;67b7
	ld (0c00ch),hl		;67b8   ; 0xC00C de paso: otra direccion
	ld b,049h		;67bb   ; 73 personas
	ld ix,0a8f7h		;67bd   ; tabla gente
	ld de,00006h		;67c1
habla_con:		; Es esta?
	ld a,(0d8a7h)		;67c4   ; 0xD8A7 fase (0 a 5)
	cp (ix+000h)		;67c7   ; +0x00 fase
	jr nz,habla_otra		;67ca   ; habla_otra: La siguiente
	ld a,(0d8a8h)		;67cc   ; 0xD8A8 sala (0: la calle)
	cp (ix+001h)		;67cf   ; +0x01 sala
	jr nz,habla_otra		;67d2   ; habla_otra: La siguiente
	push de			;67d4   ; su casilla: 16 x columna + fila
	ld l,(ix+002h)		;67d5   ; +0x02 columna
	ld h,000h		;67d8   ; el indice, en 16 bits
	add hl,hl			;67da   ; por 16
	add hl,hl			;67db
	add hl,hl			;67dc
	add hl,hl			;67dd
	ld e,(ix+003h)		;67de   ; +0x03 fila
	ld d,000h		;67e1
	add hl,de			;67e3
	ld de,0c060h		;67e4   ; 0xC060 el mapa: 256 columnas de 16 casillas
	add hl,de			;67e7
	pop de			;67e8
	ld a,(0c00ah)		;67e9   ; 0xC00A de paso: una direccion o una X
	cp l			;67ec
	jr nz,habla_con_2		;67ed   ; habla_con_2: Y la otra
	ld a,(0c00bh)		;67ef   ; 0xC00B de paso (alta)
	cp h			;67f2
	jr z,habla_texto		;67f3   ; habla_texto: La conversacion
habla_con_2:		; Y la otra
	ld a,(0c00ch)		;67f5   ; 0xC00C de paso: otra direccion
	cp l			;67f8
	jr nz,habla_otra		;67f9   ; habla_otra: La siguiente
	ld a,(0c00dh)		;67fb   ; 0xC00D de paso (alta)
	cp h			;67fe
	jr z,habla_texto		;67ff   ; habla_texto: La conversacion
habla_otra:		; La siguiente
	add ix,de		;6801   ; la siguiente
	djnz habla_con		;6803   ; habla_con: Es esta?
	pop iy		;6805
	pop ix		;6807
	pop hl			;6809   ; se recupera todo
	pop de			;680a
	pop bc			;680b
	pop af			;680c
	ret			;680d
habla_texto:		; La conversacion
	push bc			;680e
	push de			;680f
	xor a			;6810
	ld (0c004h),a		;6811   ; renglones llenos
	ld a,003h		;6814
	ld (0c001h),a		;6816   ; 0xC001 de paso: la Y del texto o un alto
	ld a,(0d479h)		;6819   ; 0xD479 pagina que se ve
	or a			;681c
	ld b,014h		;681d
	jr z,habla_que		;681f   ; habla_que: Busca que frase toca
	ld b,034h		;6821   ; en la pagina que se ve
habla_que:		; Busca que frase toca
	ld a,b			;6823
	ld (0c000h),a		;6824   ; 0xC000 de paso: la X del texto, un ancho o una cuenta
	ld l,(ix+005h)		;6827   ; +0x05 texto
	ld h,000h		;682a   ; el indice, en 16 bits
	add hl,hl			;682c
	ld de,0a178h		;682d   ; sus frases, en el banco 0x0E
	add hl,de			;6830
	ld a,00eh		;6831   ; banco 0x0E
	call 04cc4h		;6833   ; pon_banco: Banco A en 0xA000, apuntado
	ld e,(hl)			;6836   ; la palabra de la tabla
	inc hl			;6837
	ld d,(hl)			;6838
	push de			;6839
	pop iy		;683a
	ld de,0d8aah		;683c   ; las marcas de la fase
habla_frase:		; Una frase: vale si su marca esta puesta
	ld a,(iy+000h)		;683f   ; +0x00 que marca la activa (14h: siempre)
	cp 014h		;6842   ; 14h: vale siempre
	jr z,habla_esta		;6844   ; habla_esta: Esta
	ld l,a			;6846
	ld h,000h		;6847   ; el indice, en 16 bits
	add hl,de			;6849
	ld a,(hl)			;684a
	or a			;684b
	jr nz,habla_esta		;684c   ; habla_esta: Esta
	ld bc,00006h		;684e
	add iy,bc		;6851
	jr habla_frase		;6853   ; habla_frase: Una frase
habla_esta:		; Esta: que marca pone, que da y que se lleva
	ld a,(iy+001h)		;6855   ; +0x01 que marca pone (14h: ninguna)
	cp 014h		;6858
	push af			;685a
	pop hl			;685b
	ld (0c010h),hl		;685c   ; 0xC010 de paso: la frase, o el ancho que se ve
	ld l,a			;685f
	ld h,000h		;6860   ; el indice, en 16 bits
	add hl,de			;6862
	ld (0c00eh),hl		;6863   ; 0xC00E de paso: la marca que se pone, o el alto
	ld a,(iy+002h)		;6866   ; +0x02 que da (FEh: nada)
	ld (0c002h),a		;6869   ; 0xC002 de paso: lo que da, o una columna
	ld a,(iy+003h)		;686c   ; +0x03 que se lleva (FEh: nada)
	ld (0c003h),a		;686f   ; 0xC003 de paso: lo que gasta, o una fila
	ld e,(iy+004h)		;6872   ; +0x04 texto (bajo)
	ld d,(iy+005h)		;6875   ; +0x05 texto (alto)
habla_renglon:		; Empieza un renglon
	ld hl,(0c000h)		;6878   ; 0xC000 de paso: la X del texto, un ancho o una cuenta
habla_letra:		; Una letra
	call 04ccdh		;687b   ; banco_casa: Banco 3 en 0xA000, apuntado
	call 04cdah		;687e   ; lee_mando: Lee cursores, mando 1, espacio y GRAPH
	ld a,00eh		;6881   ; banco 0x0E
	call 04cc4h		;6883   ; pon_banco: Banco A en 0xA000, apuntado
	ld a,(0d475h)		;6886   ; 0xD475 recien apretado
	and 010h		;6889
	jr nz,habla_borra		;688b   ; boton B: se acabo
	ld a,(de)			;688d
	cp 0ffh		;688e   ; FFh: no hay, o se acaba
	jr z,habla_final		;6890   ; FFh: final
	cp 0fdh		;6892
	jr z,habla_baja		;6894   ; FDh: otro renglon
	call 04ccdh		;6896   ; banco_casa: Banco 3 en 0xA000, apuntado
	cp 06ah		;6899   ; blanco: sin sonido
	jr z,habla_letra_2		;689b   ; habla_letra_2: La siguiente
	call 04b16h		;689d   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	ld a,006h		;68a0   ; efecto 6: una letra del texto
	call 04a58h		;68a2   ; cinco cuadros por letra
	halt			;68a5   ; un cuadro
	halt			;68a6   ; un cuadro
	halt			;68a7   ; un cuadro
	halt			;68a8   ; un cuadro
	halt			;68a9   ; un cuadro
habla_letra_2:		; La siguiente
	inc h			;68aa
	inc de			;68ab
	jr habla_letra		;68ac   ; habla_letra: Una letra
habla_baja:		; Otro renglon
	inc de			;68ae
	ld hl,(0c000h)		;68af   ; 0xC000 de paso: la X del texto, un ancho o una cuenta
	ld a,l			;68b2
	inc a			;68b3   ; dos filas mas abajo
	inc a			;68b4
	cp 018h		;68b5
	jr z,habla_lleno		;68b7   ; habla_lleno: Ventana llena
	cp 038h		;68b9
	jr z,habla_lleno		;68bb   ; habla_lleno: Ventana llena
	ld l,a			;68bd
	ld (0c000h),hl		;68be   ; 0xC000 de paso: la X del texto, un ancho o una cuenta
	jr habla_renglon		;68c1   ; habla_renglon: Empieza un renglon
habla_lleno:		; Ventana llena
	call sube_texto		;68c3   ; sube_texto: Cada dos renglones espera al boton
	ld a,(0d475h)		;68c6   ; 0xD475 recien apretado
	and 010h		;68c9
	jr nz,habla_borra		;68cb   ; habla_borra: Borra el texto
	jr habla_renglon		;68cd   ; habla_renglon: Empieza un renglon
habla_final:		; Se acabo: se lleva lo suyo y da lo suyo
	call 04ccdh		;68cf   ; banco_casa: Banco 3 en 0xA000, apuntado
	call gasta		;68d2   ; gasta: Quita el objeto que pide la frase
	call da		;68d5   ; da: Da lo que toque
	ld hl,(0c010h)		;68d8   ; 0xC010 de paso: la frase, o el ancho que se ve
	push hl			;68db
	pop af			;68dc
	jr z,habla_espera		;68dd   ; habla_espera: Espera una tecla
	ld hl,(0c00eh)		;68df   ; 0xC00E de paso: la marca que se pone, o el alto
	ld a,001h		;68e2
	ld (hl),a			;68e4
	call 04ccdh		;68e5   ; banco_casa: Banco 3 en 0xA000, apuntado
habla_espera:		; Espera una tecla
	call 04cdah		;68e8   ; lee_mando: Lee cursores, mando 1, espacio y GRAPH
	ld a,(0d475h)		;68eb   ; 0xD475 recien apretado
	and 02fh		;68ee
	jr z,habla_espera		;68f0   ; habla_espera: Espera una tecla
habla_borra:		; Borra el texto
	call 04ccdh		;68f2   ; banco_casa: Banco 3 en 0xA000, apuntado
	call borra_texto		;68f5   ; borra_texto: Borra la ventana del texto en las dos paginas
	ld a,(0d8c1h)		;68f8   ; 0xD8C1 corazones de la fase
	cp 005h		;68fb   ; cinco corazones: suena y se enciende el broche del marcador
	call z,ya_estan		;68fd   ; ya_estan: Ya estan los cinco corazones
	pop de			;6900
	pop bc			;6901
	jp habla_otra		;6902   ; habla_otra: La siguiente
borra_texto:		; Borra la ventana del texto en las dos paginas
	push af			;6905   ; se guarda todo
	push bc			;6906
	push de			;6907
	push hl			;6908
	ld a,(00007h)		;6909   ; puerto del VDP para escribir
	ld c,a			;690c   ; en C
	ld b,020h		;690d
	xor a			;690f
	ld de,00080h		;6910   ; una linea: 128 bytes
	ld hl,04c0ch		;6913   ; 32 lineas
borra_texto_1:		; Una linea
	push bc			;6916
	ld b,044h		;6917
	call 04cb8h		;6919   ; vram_escribe_ya: Deja solo la musica en la interrupcion y prepara la escritura en HL
borra_texto_b:		; Dos puntos
	out (c),a		;691c
	djnz borra_texto_b		;691e   ; borra_texto_b: Dos puntos
	pop bc			;6920
	add hl,de			;6921
	djnz borra_texto_1		;6922   ; borra_texto_1: Una linea
	ld b,020h		;6924
	ld hl,0cc0ch		;6926
borra_texto_2:		; Una linea de la otra pagina
	push bc			;6929
	ld b,044h		;692a
	call 04cb8h		;692c   ; vram_escribe_ya: Deja solo la musica en la interrupcion y prepara la escritura en HL
borra_texto_c:		; Dos puntos
	out (c),a		;692f
	djnz borra_texto_c		;6931   ; borra_texto_c: Dos puntos
	pop bc			;6933
	add hl,de			;6934
	djnz borra_texto_2		;6935   ; borra_texto_2: Una linea de la otra pagina
	call 04a3ah		;6937   ; gancho_entero: Gancho de la interrupcion
	call 04cdah		;693a   ; lee_mando: Lee cursores, mando 1, espacio y GRAPH
	pop hl			;693d   ; se recupera todo
	pop de			;693e
	pop bc			;693f
	pop af			;6940
	ret			;6941
sube_texto:		; Cada dos renglones espera al boton; luego sube el texto
	push af			;6942   ; se guarda todo
	push bc			;6943
	push de			;6944
	push hl			;6945
	call 04ccdh		;6946   ; banco_casa: Banco 3 en 0xA000, apuntado
	ld a,(0c004h)		;6949   ; 0xC004 de paso: renglones llenos, o una columna
	inc a			;694c
	ld (0c004h),a		;694d   ; 0xC004 de paso: renglones llenos, o una columna
	and 001h		;6950
	jr z,sube_ya		;6952   ; sube_ya: Sube 16 lineas
sube_espera:		; Espera, y de paso mueve el azar
	call 04cdah		;6954   ; lee_mando: Lee cursores, mando 1, espacio y GRAPH
	ld hl,00001h		;6957   ; de 0 a 0x0001, sin llegar
	call 04102h		;695a   ; azar: Un numero al azar en HL, de 0 a HL-1
	ld a,(0d475h)		;695d   ; 0xD475 recien apretado
	and 010h		;6960
	jr nz,sube_fin		;6962   ; sube_fin: Listo
	ld a,(0d475h)		;6964   ; 0xD475 recien apretado
	and 020h		;6967
	jr z,sube_espera		;6969   ; sube_espera: Espera, y de paso mueve el azar
sube_ya:		; Sube 16 lineas
	ld hl,0b092h		;696b   ; tabla copias_del_texto
	ld a,(0d479h)		;696e   ; 0xD479 pagina que se ve
	or a			;6971
	jr z,sube_copia		;6972   ; sube_copia: Copia
	ld hl,0b0a1h		;6974   ; orden en 0xB0A1
sube_copia:		; Copia
	call 042ceh		;6977   ; orden_vdp: Manda al VDP la orden de HL
	call 04d65h		;697a   ; espera_vdp: Espera a que el VDP acabe la orden
	ld a,(00007h)		;697d   ; puerto del VDP para escribir
	ld c,a			;6980   ; en C
	ld b,010h		;6981
	xor a			;6983
	ld de,00080h		;6984   ; una linea: 128 bytes
	ld hl,0540ch		;6987
sube_borra_1:		; Borra el renglon de abajo
	push bc			;698a
	ld b,044h		;698b
	call 04cb8h		;698d   ; vram_escribe_ya: Deja solo la musica en la interrupcion y prepara la escritura en HL
sube_borra_b:		; Dos puntos
	out (c),a		;6990
	djnz sube_borra_b		;6992   ; sube_borra_b: Dos puntos
	pop bc			;6994
	add hl,de			;6995
	djnz sube_borra_1		;6996   ; sube_borra_1: Borra el renglon de abajo
	ld b,010h		;6998
	ld hl,0d40ch		;699a
sube_borra_2:		; Y en la otra pagina
	push bc			;699d
	ld b,044h		;699e
	call 04cb8h		;69a0   ; vram_escribe_ya: Deja solo la musica en la interrupcion y prepara la escritura en HL
sube_borra_c:		; Dos puntos
	out (c),a		;69a3
	djnz sube_borra_c		;69a5   ; sube_borra_c: Dos puntos
	pop bc			;69a7
	add hl,de			;69a8
	djnz sube_borra_2		;69a9   ; sube_borra_2: Y en la otra pagina
	call 04a3ah		;69ab   ; gancho_entero: Gancho de la interrupcion
sube_fin:		; Listo
	pop hl			;69ae   ; se recupera todo
	pop de			;69af
	pop bc			;69b0
	pop af			;69b1
	ret			;69b2
da:		; Da lo que toque: corazon, fruta, arma u objeto
	ld a,(0c002h)		;69b3   ; 0xC002 de paso: lo que da, o una columna
	cp 0feh		;69b6   ; FEh: nada
	ret z			;69b8
	or a			;69b9
	jp z,da_corazon		;69ba   ; da_corazon: Un corazon mas
	jp m,da_arma		;69bd   ; 80h y mas: arma
	cp 004h		;69c0   ; 4 y mas: objeto
	jp nc,da_objeto		;69c2   ; da_objeto: Objeto
	ld b,a			;69c5
	dec a			;69c6
	ld e,a			;69c7
	ld d,000h		;69c8
	ld hl,0d8c7h		;69ca   ; 1 platano, 2 uva, 3 melon
	add hl,de			;69cd
	ld a,001h		;69ce
	ld (hl),a			;69d0
	ld a,b			;69d1
	add a,a			;69d2
	add a,016h		;69d3
	ld h,a			;69d5   ; su sitio en el marcador
	ld l,007h		;69d6
	ld a,b			;69d8
	add a,00fh		;69d9
	call icono		;69db   ; icono: Pinta el icono A
	ld a,007h		;69de
	jp 04a58h		;69e0   ; efecto: Calla el efecto que haya y pone el A
da_corazon:		; Un corazon mas
	ld a,007h		;69e3   ; efecto 7: coge algo
	call 04a58h		;69e5   ; efecto: Calla el efecto que haya y pone el A
	ld a,(0d8c1h)		;69e8   ; 0xD8C1 corazones de la fase
	inc a			;69eb
	ld (0d8c1h),a		;69ec   ; 0xD8C1 corazones de la fase
	ld a,004h		;69ef   ; banco 0x04
	call 04cc4h		;69f1   ; su dibujo, la casilla 0xB8
	ld l,0b8h		;69f4
	ld h,000h		;69f6   ; el indice, en 16 bits
	add hl,hl			;69f8   ; por 32
	add hl,hl			;69f9
	add hl,hl			;69fa
	add hl,hl			;69fb
	add hl,hl			;69fc
	ld de,0a000h		;69fd
	add hl,de			;6a00
	ld de,0c01fh		;6a01   ; 0xC01F la casilla montada (32 bytes)
	ld bc,00020h		;6a04
	ldir		;6a07
	call 04ccdh		;6a09   ; banco_casa: Banco 3 en 0xA000, apuntado
	ld a,(0d8c1h)		;6a0c   ; 0xD8C1 corazones de la fase
	ld b,a			;6a0f
	ld de,00004h		;6a10   ; tantos como lleve
	ld hl,01062h		;6a13
da_corazon_1:		; Uno
	call pinta_corazon		;6a16   ; pinta_corazon: 8 x 8 puntos en HL
	add hl,de			;6a19
	djnz da_corazon_1		;6a1a   ; da_corazon_1: Uno
	ld a,(0d8c1h)		;6a1c   ; 0xD8C1 corazones de la fase
	ld b,a			;6a1f
	ld de,00004h		;6a20
	ld hl,09062h		;6a23
da_corazon_2:		; Uno, en la otra pagina
	call pinta_corazon		;6a26   ; pinta_corazon: 8 x 8 puntos en HL
	add hl,de			;6a29
	djnz da_corazon_2		;6a2a   ; da_corazon_2: Uno, en la otra pagina
	ret			;6a2c
pinta_corazon:		; 8 x 8 puntos en HL
	push bc			;6a2d
	push de			;6a2e
	push hl			;6a2f
	ld a,(00007h)		;6a30   ; puerto del VDP para escribir
	ld c,a			;6a33   ; en C
	ld de,0c01fh		;6a34   ; 0xC01F la casilla montada (32 bytes)
	ld b,008h		;6a37
pinta_corazon_linea:		; Una linea
	push bc			;6a39
	call 04cb8h		;6a3a   ; vram_escribe_ya: Deja solo la musica en la interrupcion y prepara la escritura en HL
	ld b,004h		;6a3d
	ex de,hl			;6a3f
	otir		;6a40   ; a la VRAM, B bytes
	ex de,hl			;6a42
	ld bc,00080h		;6a43   ; una linea: 128 bytes
	add hl,bc			;6a46   ; ocho puntos mas abajo
	pop bc			;6a47
	djnz pinta_corazon_linea		;6a48   ; pinta_corazon_linea: Una linea
	call 04a3ah		;6a4a   ; gancho_entero: Gancho de la interrupcion
	pop hl			;6a4d
	pop de			;6a4e
	pop bc			;6a4f
	ret			;6a50
da_arma:		; Arma nueva: sustituye a la que llevara
	sub 080h		;6a51
	add a,018h		;6a53
	ld hl,01a0dh		;6a55   ; columna 0x1A, fila 0x0D
	call icono		;6a58   ; icono: Pinta el icono A
	sub 017h		;6a5b
	ld (0d063h),a		;6a5d   ; 0xD063 arma que lleva (0 a 3)
	ld a,007h		;6a60
	jp 04a58h		;6a62   ; efecto: Calla el efecto que haya y pone el A
da_objeto:		; Objeto: al primer hueco de tres
	ld c,a			;6a65
	ld b,003h		;6a66
	ld hl,0d8beh		;6a68   ; 0xD8BE objetos que lleva (3)
da_hueco:		; Este?
	ld a,(hl)			;6a6b
	or a			;6a6c
	jr z,da_objeto_pon		;6a6d   ; da_objeto_pon: Lo apunta y lo dibuja
	inc hl			;6a6f
	djnz da_hueco		;6a70   ; da_hueco: Este?
da_objeto_pon:		; Lo apunta y lo dibuja
	ld (hl),c			;6a72
	ld hl,01c0dh		;6a73   ; columna 0x1C, fila 0x0D
	ld a,c			;6a76
	add a,00fh		;6a77
	call icono		;6a79   ; icono: Pinta el icono A
	ld a,007h		;6a7c
	jp 04a58h		;6a7e   ; efecto: Calla el efecto que haya y pone el A
gasta:		; Quita el objeto que pide la frase
	ld a,(0c003h)		;6a81   ; 0xC003 de paso: lo que gasta, o una fila
	cp 0feh		;6a84
	ret z			;6a86
	ld c,a			;6a87
	ld b,003h		;6a88
	ld hl,0d8beh		;6a8a   ; 0xD8BE objetos que lleva (3)
gasta_busca:		; Este?
	ld a,(hl)			;6a8d
	cp c			;6a8e
	jr z,gasta_quita		;6a8f   ; gasta_quita: Lo quita y deja el hueco vacio
	inc hl			;6a91
	djnz gasta_busca		;6a92   ; gasta_busca: Este?
gasta_quita:		; Lo quita y deja el hueco vacio
	ld (hl),000h		;6a94
	ld hl,01c0dh		;6a96   ; columna 0x1C, fila 0x0D
	ld a,01bh		;6a99
	call icono		;6a9b   ; icono: Pinta el icono A
	ret			;6a9e
icono:		; Pinta el icono A (2 x 2 casillas) en HL, en las dos paginas
	push af			;6a9f   ; se guarda todo
	push bc			;6aa0
	push de			;6aa1
	push hl			;6aa2
	ex de,hl			;6aa3
	ld l,a			;6aa4
	ld h,000h		;6aa5   ; el indice, en 16 bits
	add hl,hl			;6aa7   ; por 4
	add hl,hl			;6aa8
	ld bc,0abb6h		;6aa9   ; cuatro casillas por icono, en el banco 0x0D
	add hl,bc			;6aac
	ld a,00dh		;6aad   ; banco 0x0D
	call 04cc4h		;6aaf   ; pon_banco: Banco A en 0xA000, apuntado
	push de			;6ab2
	ld de,0c01fh		;6ab3   ; 0xC01F la casilla montada (32 bytes)
	ld bc,00004h		;6ab6
	ldir		;6ab9
	pop de			;6abb
	ld hl,0c01fh		;6abc   ; 0xC01F la casilla montada (32 bytes)
	ld b,002h		;6abf
icono_fila:		; Una fila
	push bc			;6ac1
	ld b,002h		;6ac2
icono_casilla:		; Una casilla
	ld a,004h		;6ac4   ; banco 0x04
	call 04cc4h		;6ac6   ; pon_banco: Banco A en 0xA000, apuntado
	ld a,(hl)			;6ac9
	push hl			;6aca
	push de			;6acb
	ld l,a			;6acc
	ld h,000h		;6acd   ; el indice, en 16 bits
	add hl,hl			;6acf   ; por 32
	add hl,hl			;6ad0
	add hl,hl			;6ad1
	add hl,hl			;6ad2
	add hl,hl			;6ad3
	ld de,0a000h		;6ad4
	add hl,de			;6ad7
	pop de			;6ad8
	call 04b63h		;6ad9   ; pinta_casilla: Los 32 bytes de HL, en la columna D, fila E
	ld a,e			;6adc
	add a,020h		;6add
	ld e,a			;6adf
	call 04b63h		;6ae0   ; pinta_casilla: Los 32 bytes de HL, en la columna D, fila E
	ld a,e			;6ae3
	sub 020h		;6ae4
	ld e,a			;6ae6
	pop hl			;6ae7
	inc hl			;6ae8
	inc d			;6ae9
	djnz icono_casilla		;6aea   ; icono_casilla: Una casilla
	inc e			;6aec
	dec d			;6aed
	dec d			;6aee
	pop bc			;6aef
	djnz icono_fila		;6af0   ; icono_fila: Una fila
	call 04ccdh		;6af2   ; banco_casa: Banco 3 en 0xA000, apuntado
	pop hl			;6af5   ; se recupera todo
	pop de			;6af6
	pop bc			;6af7
	pop af			;6af8
	ret			;6af9
ya_estan:		; Ya estan los cinco corazones
	ld a,001h		;6afa
	ld (0d8bdh),a		;6afc   ; pone la marca 13h: la gente dice donde esta el robot
	ld a,(0d8d4h)		;6aff   ; 0xD8D4 se esta en la demostracion
	or a			;6b02
	ld a,008h		;6b03   ; efecto 8: los cinco corazones
	call z,04a58h		;6b05   ; efecto: Calla el efecto que haya y pone el A
	ld ix,0b0b0h		;6b08   ; tabla broche_encendido
	ld de,01915h		;6b0c
	ld b,002h		;6b0f   ; dos filas de cuatro casillas
ya_estan_fila:		; Una fila
	push bc			;6b11
	ld b,004h		;6b12
ya_estan_casilla:		; Una casilla del broche
	push bc			;6b14
	ld l,(ix+000h)		;6b15
	ld h,000h		;6b18   ; el indice, en 16 bits
	add hl,hl			;6b1a   ; por 32
	add hl,hl			;6b1b
	add hl,hl			;6b1c
	add hl,hl			;6b1d
	add hl,hl			;6b1e
	ld bc,0a000h		;6b1f
	add hl,bc			;6b22
	ld a,004h		;6b23   ; banco 0x04
	call 04cc4h		;6b25   ; pon_banco: Banco A en 0xA000, apuntado
	call 04b63h		;6b28   ; pinta_casilla: Los 32 bytes de HL, en la columna D, fila E
	call 04ccdh		;6b2b   ; banco_casa: Banco 3 en 0xA000, apuntado
	inc d			;6b2e
	inc ix		;6b2f
	pop bc			;6b31
	djnz ya_estan_casilla		;6b32   ; ya_estan_casilla: Una casilla del broche
	ld a,d			;6b34
	sub 004h		;6b35
	ld d,a			;6b37
	inc e			;6b38
	pop bc			;6b39
	djnz ya_estan_fila		;6b3a   ; ya_estan_fila: Una fila
	ret			;6b3c
toca:		; Lo que toca: enemigos, capsulas, armas y el final de la fase
	call 05977h		;6b3d   ; casilla_de_ella: HL = casilla del mapa donde tiene la cabeza
	ld de,0ffefh		;6b40
	add hl,de			;6b43
	ld (0c00ah),hl		;6b44   ; 0xC00A de paso: una direccion o una X
	ld de,00010h		;6b47
	add hl,de			;6b4a
	ld (0c00ch),hl		;6b4b   ; 0xC00C de paso: otra direccion
	ld a,(0d8a7h)		;6b4e   ; sus dos casillas
	cp 002h		;6b51
	push af			;6b53
	call z,toca_mar		;6b54   ; toca_mar: Fase 2
	pop af			;6b57
	jr z,toca_fin		;6b58   ; toca_fin: Mira si ha llegado
	call toca_enemigos		;6b5a   ; toca_enemigos: Le toca algun enemigo?
	call toca_capsula		;6b5d   ; toca_capsula: Coge la capsula de la sala
	call usa_arma		;6b60   ; usa_arma: Lo que hace el arma
toca_fin:		; Mira si ha llegado
	jp ha_llegado		;6b63   ; ha_llegado: Ha llegado al final?
toca_enemigos:		; Le toca algun enemigo?
	ld a,(0dc72h)		;6b66   ; 0xDC72 le han dado (pelea: bit 0 cae, 1 vuela, 2 hacia que lado, 3 fuerte, 4 toca suelo)
	or a			;6b69   ; recien golpeada, no
	ret nz			;6b6a
	ld ix,0d0b0h		;6b6b   ; 0xD0B0 enemigos 0
	ld b,024h		;6b6f   ; 36 enemigos
toca_uno:		; Uno
	push bc			;6b71
	ld a,(ix+000h)		;6b72   ; +0x00 estado: bit 7 existe, bit 6 se ve, 0-5 cuadros parado
	or a			;6b75
	jp p,toca_otro		;6b76   ; toca_otro: El siguiente
	ld iy,0c00ah		;6b79   ; 0xC00A de paso: una direccion o una X
	ld b,002h		;6b7d
toca_casilla:		; A menos de cuatro casillas de una de las dos
	ld l,(ix+003h)		;6b7f   ; +0x03 casilla del mapa (baja)
	ld h,(ix+004h)		;6b82   ; +0x04 casilla del mapa (alta)
	ld e,(iy+000h)		;6b85   ; +0x00 estado: bit 7 existe, bit 6 se ve, 0-5 cuadros parado
	ld d,(iy+001h)		;6b88   ; +0x01 X en la pantalla
	or a			;6b8b
	sbc hl,de		;6b8c
	ld a,h			;6b8e
	or a			;6b8f
	jr nz,toca_casilla_2		;6b90   ; toca_casilla_2: La otra
	ld a,l			;6b92
	cp 004h		;6b93
	call c,le_dan		;6b95   ; le_dan: Le dan
toca_casilla_2:		; La otra
	inc iy		;6b98
	inc iy		;6b9a
	djnz toca_casilla		;6b9c   ; toca_casilla: A menos de cuatro casillas de una de las dos
toca_otro:		; El siguiente
	pop bc			;6b9e
	ld de,00013h		;6b9f   ; una cosa: 0x13 bytes
	add ix,de		;6ba2   ; la siguiente
	djnz toca_uno		;6ba4   ; toca_uno: Uno
	ret			;6ba6
le_dan:		; Le dan: cinco menos de energia y 20 vueltas sin que le den
	ld a,005h		;6ba7   ; efecto 5: le han dado
	call 04a58h		;6ba9   ; efecto: Calla el efecto que haya y pone el A
	ld a,001h		;6bac
	ld (0dc72h),a		;6bae   ; 0xDC72 le han dado (pelea: bit 0 cae, 1 vuela, 2 hacia que lado, 3 fuerte, 4 toca suelo)
	ld a,014h		;6bb1
	ld (0dc76h),a		;6bb3   ; 0xDC76 vueltas sin que le den
	ld a,(0d8c2h)		;6bb6   ; 0xD8C2 energia
	sub 005h		;6bb9
	ld (0d8c2h),a		;6bbb   ; 0xD8C2 energia
	jr z,gasta_fruta		;6bbe   ; gasta_fruta: Busca una fruta
	jr c,gasta_fruta		;6bc0   ; se ha quedado sin nada?
	jp pinta_energia		;6bc2   ; pinta_energia: La barra de energia, en las dos paginas
gasta_fruta:		; Busca una fruta: primero el melon (30), luego la uva (20) y el platano (10)
	ld b,003h		;6bc5
	ld c,01eh		;6bc7
	ld hl,0d8c9h		;6bc9   ; 0xD8C9 lleva el melon
gasta_fruta_mira:		; La lleva?
	ld a,(hl)			;6bcc
	or a			;6bcd
	jr nz,gasta_fruta_si		;6bce   ; gasta_fruta_si: Se la come
	ld a,c			;6bd0
	sub 00ah		;6bd1
	ld c,a			;6bd3
	dec hl			;6bd4
	djnz gasta_fruta_mira		;6bd5   ; no lleva ninguna: muerta
	xor a			;6bd7
	ld (0d8c2h),a		;6bd8   ; 0xD8C2 energia
	call pinta_energia		;6bdb   ; pinta_energia: La barra de energia, en las dos paginas
	ld a,001h		;6bde
	ld (0d062h),a		;6be0   ; 0xD062 como acaba: 0 sigue, 1 muerta, 2 fase hecha
	ld a,002h		;6be3   ; GAME OVER
	jp 04a4ch		;6be5   ; pon_musica: Calla y pone la musica A
gasta_fruta_si:		; Se la come
	xor a			;6be8
	ld (hl),a			;6be9
	ld a,(0d8c2h)		;6bea   ; 0xD8C2 energia
	add a,c			;6bed
	ld (0d8c2h),a		;6bee   ; 0xD8C2 energia
	ld a,b			;6bf1
	add a,a			;6bf2
	add a,016h		;6bf3
	ld h,a			;6bf5
	ld l,007h		;6bf6
	ld a,01bh		;6bf8   ; y deja el hueco vacio
	call icono		;6bfa   ; icono: Pinta el icono A
	jp pinta_energia		;6bfd   ; pinta_energia: La barra de energia, en las dos paginas
toca_mar:		; Fase 2: coge fruta
	ld ix,0d09dh		;6c00   ; 0xD09D las capsulas
	ld b,025h		;6c04
toca_mar_uno:		; Uno
	push bc			;6c06
	ld a,(ix+000h)		;6c07   ; +0x00 estado: bit 7 existe, bit 6 se ve, 0-5 cuadros parado
	or a			;6c0a
	jp p,toca_mar_otro		;6c0b   ; toca_mar_otro: El siguiente
	ld iy,0c00ah		;6c0e   ; 0xC00A de paso: una direccion o una X
	ld b,002h		;6c12
toca_mar_casilla:		; A menos de cuatro casillas
	ld l,(ix+003h)		;6c14   ; +0x03 casilla del mapa (baja)
	ld h,(ix+004h)		;6c17   ; +0x04 casilla del mapa (alta)
	ld e,(iy+000h)		;6c1a   ; +0x00 estado: bit 7 existe, bit 6 se ve, 0-5 cuadros parado
	ld d,(iy+001h)		;6c1d   ; +0x01 X en la pantalla
	or a			;6c20
	sbc hl,de		;6c21
	ld a,h			;6c23
	or a			;6c24
	jr nz,toca_mar_2		;6c25   ; toca_mar_2: La otra casilla
	ld a,l			;6c27
	cp 004h		;6c28
	call c,coge_mar		;6c2a   ; coge_mar: Un punto mas de energia
toca_mar_2:		; La otra casilla
	inc iy		;6c2d
	inc iy		;6c2f
	djnz toca_mar_casilla		;6c31   ; toca_mar_casilla: A menos de cuatro casillas
toca_mar_otro:		; El siguiente
	pop bc			;6c33
	ld de,00013h		;6c34   ; una cosa: 0x13 bytes
	add ix,de		;6c37   ; la siguiente
	djnz toca_mar_uno		;6c39   ; toca_mar_uno: Uno
	ret			;6c3b
coge_mar:		; Un punto mas de energia
	ld a,007h		;6c3c   ; efecto 7: coge algo
	call 04a58h		;6c3e   ; efecto: Calla el efecto que haya y pone el A
	xor a			;6c41
	ld (ix+000h),a		;6c42   ; +0x00 estado: bit 7 existe, bit 6 se ve, 0-5 cuadros parado
	ld a,(0d8c2h)		;6c45   ; 0xD8C2 energia
	inc a			;6c48
	ld (0d8c2h),a		;6c49   ; 0xD8C2 energia
	cp 029h		;6c4c
	jr z,coge_mar_tope		;6c4e   ; hasta 40
	jp pinta_energia		;6c50   ; pinta_energia: La barra de energia, en las dos paginas
coge_mar_tope:		; No pasa de 40
	ld a,028h		;6c53
	ld (0d8c2h),a		;6c55   ; 0xD8C2 energia
	ret			;6c58
toca_capsula:		; Coge la capsula de la sala
	ld ix,0d09dh		;6c59   ; 0xD09D las capsulas
	ld a,(ix+000h)		;6c5d   ; +0x00 estado: bit 7 existe, bit 6 se ve, 0-5 cuadros parado
	or a			;6c60
	ret p			;6c61
	ld iy,0c00ah		;6c62   ; 0xC00A de paso: una direccion o una X
	ld b,002h		;6c66
toca_capsula_c:		; A menos de cuatro casillas
	ld l,(ix+003h)		;6c68   ; +0x03 casilla del mapa (baja)
	ld h,(ix+004h)		;6c6b   ; +0x04 casilla del mapa (alta)
	ld e,(iy+000h)		;6c6e   ; +0x00 estado: bit 7 existe, bit 6 se ve, 0-5 cuadros parado
	ld d,(iy+001h)		;6c71   ; +0x01 X en la pantalla
	or a			;6c74
	sbc hl,de		;6c75
	ld a,h			;6c77
	or a			;6c78
	jr nz,toca_capsula_2		;6c79   ; toca_capsula_2: La otra casilla
	ld a,l			;6c7b
	cp 004h		;6c7c
	jr c,coge_capsula		;6c7e   ; coge_capsula: La coge
toca_capsula_2:		; La otra casilla
	inc iy		;6c80
	inc iy		;6c82
	djnz toca_capsula_c		;6c84   ; toca_capsula_c: A menos de cuatro casillas
	ret			;6c86
coge_capsula:		; La coge
	ld a,007h		;6c87   ; efecto 7: coge algo
	call 04a58h		;6c89   ; efecto: Calla el efecto que haya y pone el A
	ld hl,0d8cah		;6c8c   ; 0xD8CA salas cuya capsula ya se cogio (10)
	ld b,00ah		;6c8f   ; apunta la sala para que no vuelva a salir
coge_capsula_h:		; Busca un hueco
	ld a,(hl)			;6c91
	or a			;6c92
	jr z,coge_capsula_p		;6c93   ; coge_capsula_p: Lo apunta
	inc hl			;6c95
	djnz coge_capsula_h		;6c96   ; coge_capsula_h: Busca un hueco
coge_capsula_p:		; Lo apunta
	ld a,(0d8a8h)		;6c98   ; 0xD8A8 sala (0: la calle)
	ld (hl),a			;6c9b
	xor a			;6c9c
	ld (ix+000h),a		;6c9d   ; +0x00 estado: bit 7 existe, bit 6 se ve, 0-5 cuadros parado
	ld a,(ix+009h)		;6ca0   ; +0x09 que fotograma
	srl a		;6ca3   ; 0 patada, 1 salto, 2 golpe, 3 espada
	ld c,a			;6ca5
	cp 003h		;6ca6
	jr nz,coge_nivel		;6ca8   ; coge_nivel: Un nivel mas
	ld a,001h		;6caa
	ld (0d8c6h),a		;6cac   ; 0xD8C6 tiene la espada
	jr pinta_niveles		;6caf   ; pinta_niveles: Los niveles, en el marcador
coge_nivel:		; Un nivel mas
	ld hl,0d8c3h		;6cb1   ; 0xD8C3 nivel de patada
	ld e,c			;6cb4
	ld d,000h		;6cb5
	add hl,de			;6cb7
	inc (hl)			;6cb8
pinta_niveles:		; Los niveles, en el marcador
	push af			;6cb9
	push hl			;6cba
	ld a,(0d8c3h)		;6cbb   ; 0xD8C3 nivel de patada
	or a			;6cbe
	jr z,pinta_nivel_salto		;6cbf   ; pinta_nivel_salto: El de salto
	dec a			;6cc1
	ld hl,01a0bh		;6cc2   ; columna 0x1A, fila 0x0B
	call icono		;6cc5   ; icono: Pinta el icono A
pinta_nivel_salto:		; El de salto
	ld a,(0d8c4h)		;6cc8   ; 0xD8C4 nivel de salto
	or a			;6ccb
	jr z,pinta_nivel_golpe		;6ccc   ; pinta_nivel_golpe: El de golpe
	add a,004h		;6cce
	ld hl,01c0bh		;6cd0   ; columna 0x1C, fila 0x0B
	call icono		;6cd3   ; icono: Pinta el icono A
pinta_nivel_golpe:		; El de golpe
	ld a,(0d8c5h)		;6cd6   ; 0xD8C5 nivel de golpe
	or a			;6cd9
	jr z,pinta_espada		;6cda   ; pinta_espada: La espada
	add a,009h		;6cdc
	ld hl,0180bh		;6cde   ; columna 0x18, fila 0x0B
	call icono		;6ce1   ; icono: Pinta el icono A
pinta_espada:		; La espada
	ld a,(0d8c6h)		;6ce4   ; 0xD8C6 tiene la espada
	or a			;6ce7
	jr z,pinta_niveles_fin		;6ce8   ; pinta_niveles_fin: Listo
	ld a,00fh		;6cea
	ld hl,0180dh		;6cec   ; columna 0x18, fila 0x0D
	call icono		;6cef   ; icono: Pinta el icono A
pinta_niveles_fin:		; Listo
	pop hl			;6cf2
	pop af			;6cf3
	ret			;6cf4
usa_arma:		; Lo que hace el arma
	ld a,(0d063h)		;6cf5   ; 0xD063 arma que lleva (0 a 3)
	or a			;6cf8   ; es cero?
	ret z			;6cf9
	ld ix,0d08ah		;6cfa   ; 0xD08A el arma
	ld iy,0d0b0h		;6cfe   ; 0xD0B0 enemigos 0
	ld a,(ix+009h)		;6d02   ; solo si la acaba de usar
	and 002h		;6d05
	ret z			;6d07
	ld a,(0d063h)		;6d08   ; 0xD063 arma que lleva (0 a 3)
	cp 001h		;6d0b
	jp nz,barutan		;6d0d   ; barutan: Barutan
	ld b,024h		;6d10
matamoscas:		; Matamoscas: a los que tenga delante
	ld a,(iy+000h)		;6d12   ; +0x00 estado: bit 7 existe, bit 6 se ve, 0-5 cuadros parado
	and 0c0h		;6d15
	cp 0c0h		;6d17
	jr nz,matamoscas_otro		;6d19   ; matamoscas_otro: El siguiente
	ld a,(0d89fh)		;6d1b   ; de 16 puntos mas arriba a 24 mas abajo
	sub 010h		;6d1e
	ld c,a			;6d20
	ld a,(iy+002h)		;6d21   ; +0x02 Y en la pantalla
	sub c			;6d24
	jr c,matamoscas_otro		;6d25   ; matamoscas_otro: El siguiente
	cp 028h		;6d27
	jr nc,matamoscas_otro		;6d29   ; matamoscas_otro: El siguiente
	ld a,(0d89eh)		;6d2b   ; 0xD89E X de ella
	ld c,a			;6d2e
	ld a,(ix+009h)		;6d2f   ; +0x09 que fotograma
	ld d,0f0h		;6d32   ; a su lado
	and 001h		;6d34
	jr nz,matamoscas_x		;6d36   ; matamoscas_x: Y a menos de 16 puntos
	ld d,008h		;6d38
matamoscas_x:		; Y a menos de 16 puntos
	ld a,c			;6d3a
	add a,d			;6d3b
	ld c,a			;6d3c
	ld a,(iy+001h)		;6d3d   ; +0x01 X en la pantalla
	sub c			;6d40
	jr c,matamoscas_otro		;6d41   ; matamoscas_otro: El siguiente
	cp 010h		;6d43
	jr nc,matamoscas_otro		;6d45   ; matamoscas_otro: El siguiente
	xor a			;6d47
	ld (iy+000h),a		;6d48   ; +0x00 estado: bit 7 existe, bit 6 se ve, 0-5 cuadros parado
	ld a,015h		;6d4b   ; efecto 21: enemigo tocado
	call 04a58h		;6d4d   ; efecto: Calla el efecto que haya y pone el A
matamoscas_otro:		; El siguiente
	ld de,00013h		;6d50   ; una cosa: 0x13 bytes
	add iy,de		;6d53   ; la siguiente
	djnz matamoscas		;6d55   ; matamoscas: Matamoscas
	ret			;6d57
barutan:		; Barutan: a todos los que se vean, y se gasta
	cp 002h		;6d58
	jp nz,spray		;6d5a   ; spray: Spray
	ld b,024h		;6d5d
	ld de,00013h		;6d5f   ; una cosa: 0x13 bytes
barutan_uno:		; Uno
	ld a,(iy+000h)		;6d62   ; +0x00 estado: bit 7 existe, bit 6 se ve, 0-5 cuadros parado
	and 0c0h		;6d65
	cp 0c0h		;6d67
	jr nz,barutan_otro		;6d69   ; barutan_otro: El siguiente
	xor a			;6d6b
	ld (iy+000h),a		;6d6c   ; +0x00 estado: bit 7 existe, bit 6 se ve, 0-5 cuadros parado
	ld a,015h		;6d6f   ; efecto 21: enemigo tocado
	call 04a58h		;6d71   ; efecto: Calla el efecto que haya y pone el A
barutan_otro:		; El siguiente
	add iy,de		;6d74   ; la siguiente
	djnz barutan_uno		;6d76   ; barutan_uno: Uno
	xor a			;6d78
	ld (0d063h),a		;6d79   ; 0xD063 arma que lleva (0 a 3)
	ld a,01bh		;6d7c
	ld hl,01a0dh		;6d7e
	jp icono		;6d81   ; icono: Pinta el icono A
spray:		; Spray: deja quieto 63 vueltas al que tenga delante
	ld b,024h		;6d84
spray_uno:		; Uno
	ld a,(iy+000h)		;6d86   ; +0x00 estado: bit 7 existe, bit 6 se ve, 0-5 cuadros parado
	and 0c0h		;6d89
	cp 0c0h		;6d8b
	jr nz,spray_otro		;6d8d   ; spray_otro: El siguiente
	ld a,(0d89fh)		;6d8f   ; 0xD89F Y de ella
	sub 010h		;6d92
	ld c,a			;6d94
	ld a,(iy+002h)		;6d95   ; +0x02 Y en la pantalla
	sub c			;6d98
	jr c,spray_otro		;6d99   ; spray_otro: El siguiente
	cp 028h		;6d9b
	jr nc,spray_otro		;6d9d   ; spray_otro: El siguiente
	ld a,(0d89eh)		;6d9f   ; 0xD89E X de ella
	ld c,a			;6da2
	ld a,(ix+009h)		;6da3   ; +0x09 que fotograma
	ld d,0f0h		;6da6
	and 001h		;6da8
	jr nz,spray_x		;6daa   ; spray_x: A menos de 16 puntos
	ld d,008h		;6dac
spray_x:		; A menos de 16 puntos
	ld a,c			;6dae
	add a,d			;6daf
	ld c,a			;6db0
	ld a,(iy+001h)		;6db1   ; +0x01 X en la pantalla
	sub c			;6db4
	jr c,spray_otro		;6db5   ; spray_otro: El siguiente
	cp 010h		;6db7
	jr nc,spray_otro		;6db9   ; spray_otro: El siguiente
	ld a,(iy+000h)		;6dbb   ; +0x00 estado: bit 7 existe, bit 6 se ve, 0-5 cuadros parado
	and 0c0h		;6dbe
	or 03fh		;6dc0
	ld (iy+000h),a		;6dc2   ; +0x00 estado: bit 7 existe, bit 6 se ve, 0-5 cuadros parado
	ld a,015h		;6dc5   ; efecto 21: enemigo tocado
	call 04a58h		;6dc7   ; efecto: Calla el efecto que haya y pone el A
spray_otro:		; El siguiente
	ld de,00013h		;6dca   ; una cosa: 0x13 bytes
	add iy,de		;6dcd   ; la siguiente
	djnz spray_uno		;6dcf   ; spray_uno: Uno
	ret			;6dd1
ha_llegado:		; Ha llegado al final?
	ld a,(0d8a7h)		;6dd2   ; 0xD8A7 fase (0 a 5)
	or a			;6dd5
	jr nz,ha_llegado_2		;6dd6   ; la fase 0 se acaba sola
	ld a,002h		;6dd8
	ld (0d062h),a		;6dda   ; 0xD062 como acaba: 0 sigue, 1 muerta, 2 fase hecha
	ret			;6ddd
ha_llegado_2:		; Hacen falta los cinco corazones, menos en el mar
	cp 002h		;6dde
	jr z,ha_llegado_3		;6de0   ; ha_llegado_3: La columna del final de cada fase
	ld a,(0d8c1h)		;6de2   ; 0xD8C1 corazones de la fase
	cp 005h		;6de5
	ret nz			;6de7
ha_llegado_3:		; La columna del final de cada fase
	ld a,(0d8a7h)		;6de8   ; 0xD8A7 fase (0 a 5)
	ld l,a			;6deb
	ld h,000h		;6dec   ; el indice, en 16 bits
	add hl,hl			;6dee
	ld de,0b0b8h		;6def   ; tabla llegadas
	add hl,de			;6df2   ; la entrada que toca
	ld e,(hl)			;6df3   ; la palabra de la tabla
	inc hl			;6df4
	ld d,(hl)			;6df5
	call 05977h		;6df6   ; casilla_de_ella: HL = casilla del mapa donde tiene la cabeza
	ld a,l			;6df9
	and 0f0h		;6dfa
	ld l,a			;6dfc
	ld a,l			;6dfd
	cp e			;6dfe
	ret nz			;6dff
ha_llegado_4:		; Si: fase hecha
	ld a,h			;6e00
	cp d			;6e01
	ret nz			;6e02
	ld a,002h		;6e03
	ld (0d062h),a		;6e05   ; 0xD062 como acaba: 0 sigue, 1 muerta, 2 fase hecha
	ret			;6e08
pinta_energia:		; La barra de energia, en las dos paginas
	push af			;6e09   ; se guarda todo
	push bc			;6e0a
	push de			;6e0b
	push hl			;6e0c
	ld a,(00007h)		;6e0d   ; puerto del VDP para escribir
	ld c,a			;6e10   ; en C
	ld hl,00c62h		;6e11
	ld b,006h		;6e14
pinta_energia_1:		; Una linea
	push bc			;6e16
	call 04cb8h		;6e17   ; vram_escribe_ya: Deja solo la musica en la interrupcion y prepara la escritura en HL
	call energia_linea		;6e1a   ; energia_linea: 40 puntos
	pop bc			;6e1d
	ld de,00080h		;6e1e   ; una linea: 128 bytes
	add hl,de			;6e21
	djnz pinta_energia_1		;6e22   ; pinta_energia_1: Una linea
	ld hl,08c62h		;6e24
	ld b,006h		;6e27
pinta_energia_2:		; Una linea
	push bc			;6e29
	call 04cb8h		;6e2a   ; vram_escribe_ya: Deja solo la musica en la interrupcion y prepara la escritura en HL
	call energia_linea		;6e2d   ; energia_linea: 40 puntos
	pop bc			;6e30
	ld de,00080h		;6e31   ; una linea: 128 bytes
	add hl,de			;6e34
	djnz pinta_energia_2		;6e35   ; pinta_energia_2: Una linea
	call 04a3ah		;6e37   ; gancho_entero: Gancho de la interrupcion
	pop hl			;6e3a   ; se recupera todo
	pop de			;6e3b
	pop bc			;6e3c
	pop af			;6e3d
	ret			;6e3e
energia_linea:		; 40 puntos: uno por unidad
	ld b,014h		;6e3f
	ld a,(0d8c2h)		;6e41   ; 0xD8C2 energia
energia_par:		; Dos puntos: los dos llenos, medio o vacio
	or a			;6e44
	jr nz,energia_medio		;6e45   ; energia_medio: Medio
	ld d,066h		;6e47
	out (c),d		;6e49
	jr energia_otro		;6e4b   ; energia_otro: El siguiente
energia_medio:		; Medio
	cp 001h		;6e4d
	jr nz,energia_lleno		;6e4f   ; energia_lleno: Llenos
	ld d,056h		;6e51
	out (c),d		;6e53
	jr energia_resta		;6e55   ; energia_resta: Uno menos
energia_lleno:		; Llenos
	ld d,055h		;6e57
	out (c),d		;6e59
	dec a			;6e5b
energia_resta:		; Uno menos
	dec a			;6e5c
energia_otro:		; El siguiente
	djnz energia_par		;6e5d   ; energia_par: Dos puntos
	ret			;6e5f
transforma:		; La transformacion, antes de cada pelea. La ensenia sin ropa: no se saca imagen
	push ix		;6e60
	push iy		;6e62
	push af			;6e64   ; se guarda todo
	push bc			;6e65
	push de			;6e66
	push hl			;6e67
	call 05358h		;6e68   ; prepara_pantalla: Apaga, borra la VRAM y deja a cero la orden, las cosas y la paleta
	call 0414fh		;6e6b   ; enciende: Enciende la pantalla
	call transforma_datos		;6e6e   ; transforma_datos: Lo que no cambia de la copia
	call 05274h		;6e71   ; sube_ella: Pinta en la pagina 2 los ocho dibujos de ella andando, de 16 x 24, y s
	call transforma_casillas		;6e74   ; transforma_casillas: Sube sus nueve dibujos
	xor a			;6e77
	call 053f6h		;6e78   ; funde_a: Sube los colores desde el negro hasta la paleta A, en siete pasos
	call transforma_ini		;6e7b   ; transforma_ini: Los cinco primeros fotogramas, en la otra pagina
	ld a,001h		;6e7e
	call 04a4ch		;6e80   ; pon_musica: Calla y pone la musica A
	call transforma_anima		;6e83   ; transforma_anima: 55 pasos de cinco copias
	pop hl			;6e86   ; se recupera todo
	pop de			;6e87
	pop bc			;6e88
	pop af			;6e89
	pop iy		;6e8a
	pop ix		;6e8c
	ret			;6e8e
transforma_casillas:		; Sube sus nueve dibujos
	ld hl,0a99ah		;6e8f
	call transforma_que		;6e92   ; transforma_que: Que casilla toca
	ld ix,0b0c8h		;6e95   ; tabla columnas_de_dibujos
	ld b,009h		;6e99
transforma_dibujo:		; Un dibujo
	push bc			;6e9b
	ld b,006h		;6e9c
	call transforma_donde		;6e9e   ; transforma_donde: Columna y fila en que va
transforma_fila:		; Una fila
	push bc			;6ea1
	call transforma_cuatro		;6ea2   ; transforma_cuatro: Cuatro casillas
	call 04ccdh		;6ea5   ; banco_casa: Banco 3 en 0xA000, apuntado
	ld a,(ix+000h)		;6ea8
	ld (0dd31h),a		;6eab   ; 0xDD31 columna
	ld a,(0dd32h)		;6eae   ; 0xDD32 fila
	inc a			;6eb1
	ld (0dd32h),a		;6eb2   ; 0xDD32 fila
	pop bc			;6eb5
	djnz transforma_fila		;6eb6   ; transforma_fila: Una fila
	inc ix		;6eb8
	pop bc			;6eba
	djnz transforma_dibujo		;6ebb   ; transforma_dibujo: Un dibujo
	jp 04ccdh		;6ebd   ; banco_casa: Banco 3 en 0xA000, apuntado
transforma_donde:		; Columna y fila en que va
	push bc			;6ec0
	call 04ccdh		;6ec1   ; banco_casa: Banco 3 en 0xA000, apuntado
	ld a,(ix+000h)		;6ec4
	ld (0dd31h),a		;6ec7   ; 0xDD31 columna
	ld b,000h		;6eca
	ld a,(0dd33h)		;6ecc   ; 0xDD33 casilla
	cp 0cbh		;6ecf
	jp nz,transforma_fila_1		;6ed1   ; transforma_fila_1: La fila
	ld b,004h		;6ed4
transforma_fila_1:		; La fila
	ld a,04bh		;6ed6
	add a,b			;6ed8
	ld (0dd32h),a		;6ed9   ; 0xDD32 fila
	pop bc			;6edc
	ret			;6edd
transforma_cuatro:		; Cuatro casillas
	push bc			;6ede
	ld b,004h		;6edf
transforma_una:		; Una
	call transforma_casilla		;6ee1   ; transforma_casilla: Copia una casilla del banco 4
	inc hl			;6ee4
	call transforma_que		;6ee5   ; transforma_que: Que casilla toca
	ld a,(0dd31h)		;6ee8   ; 0xDD31 columna
	inc a			;6eeb
	ld (0dd31h),a		;6eec   ; 0xDD31 columna
	djnz transforma_una		;6eef   ; transforma_una: Una
	pop bc			;6ef1
	ret			;6ef2
transforma_casilla:		; Copia una casilla del banco 4
	push ix		;6ef3
	push iy		;6ef5
	push af			;6ef7   ; se guarda todo
	push bc			;6ef8
	push de			;6ef9
	push hl			;6efa
	ld a,004h		;6efb   ; banco 0x04
	call 04cc4h		;6efd   ; pon_banco: Banco A en 0xA000, apuntado
	call transforma_dir		;6f00   ; transforma_dir: Su direccion
	ld de,0dd11h		;6f03   ; 0xDD11 casilla de paso, o la clave
	ld bc,00020h		;6f06
	ldir		;6f09
	ld a,(0dd31h)		;6f0b   ; 0xDD31 columna
	ld d,a			;6f0e
	ld a,(0dd32h)		;6f0f   ; 0xDD32 fila
	ld e,a			;6f12
	ld hl,0dd11h		;6f13   ; 0xDD11 casilla de paso, o la clave
	call 04b63h		;6f16   ; pinta_casilla: Los 32 bytes de HL, en la columna D, fila E
	pop hl			;6f19   ; se recupera todo
	pop de			;6f1a
	pop bc			;6f1b
	pop af			;6f1c
	pop iy		;6f1d
	pop ix		;6f1f
	ret			;6f21
transforma_que:		; Que casilla toca (banco 0x0D)
	ld a,00dh		;6f22   ; banco 0x0D
	call 04cc4h		;6f24   ; pon_banco: Banco A en 0xA000, apuntado
	ld a,(hl)			;6f27
	ld (0dd33h),a		;6f28   ; 0xDD33 casilla
	ret			;6f2b
transforma_dir:		; Su direccion: 0xA000 + 32 x casilla
	push af			;6f2c
	push de			;6f2d
	ld a,(0dd33h)		;6f2e   ; 0xDD33 casilla
	ld h,000h		;6f31
	ld l,a			;6f33
	add hl,hl			;6f34   ; por 32
	add hl,hl			;6f35
	add hl,hl			;6f36
	add hl,hl			;6f37
	add hl,hl			;6f38
	ld de,0a000h		;6f39
	add hl,de			;6f3c
	pop de			;6f3d
	pop af			;6f3e
	ret			;6f3f
transforma_ini:		; Los cinco primeros fotogramas, en la otra pagina
	ld b,005h		;6f40
transforma_ini_1:		; Uno
	call transforma_orden		;6f42   ; transforma_orden: La copia de este fotograma
	ld iy,0dd00h		;6f45   ; 0xDD00 orden del VDP de la escena
	ld a,(iy+007h)		;6f49   ; +0x07 destino Y (R#39)
	dec a			;6f4c
	ld (iy+007h),a		;6f4d   ; +0x07 destino Y (R#39)
	ld hl,0dd00h		;6f50   ; 0xDD00 orden del VDP de la escena
	call 04d65h		;6f53   ; espera_vdp: Espera a que el VDP acabe la orden
	call 042ceh		;6f56   ; orden_vdp: Manda al VDP la orden de HL
	ld a,(0dd10h)		;6f59   ; 0xDD10 fotograma de la escena
	inc a			;6f5c
	ld (0dd10h),a		;6f5d   ; 0xDD10 fotograma de la escena
	djnz transforma_ini_1		;6f60   ; transforma_ini_1: Uno
	ret			;6f62
transforma_anima:		; 55 pasos de cinco copias
	ld b,037h		;6f63
transforma_paso:		; Un paso
	push bc			;6f65
	call transforma_borra		;6f66   ; transforma_borra: Borra lo pintado hace dos pasos
	ld a,(0dd10h)		;6f69   ; 0xDD10 fotograma de la escena
	sub 004h		;6f6c
	ld (0dd10h),a		;6f6e   ; 0xDD10 fotograma de la escena
	ld b,005h		;6f71
transforma_copia:		; Una copia
	call transforma_orden		;6f73   ; transforma_orden: La copia de este fotograma
	call 04169h		;6f76   ; apaga: Apaga la pantalla y las interrupciones de barrido
	ld hl,0dd00h		;6f79   ; 0xDD00 orden del VDP de la escena
	call 04d65h		;6f7c   ; espera_vdp: Espera a que el VDP acabe la orden
	call 042ceh		;6f7f   ; orden_vdp: Manda al VDP la orden de HL
	ld a,(0dd10h)		;6f82   ; 0xDD10 fotograma de la escena
	inc a			;6f85
	ld (0dd10h),a		;6f86   ; 0xDD10 fotograma de la escena
	cp 00fh		;6f89
	jp nz,transforma_c2		;6f8b   ; transforma_c2: A partir de aqui, 32 x 48
	ld ix,0dd00h		;6f8e   ; 0xDD00 orden del VDP de la escena
	ld (ix+008h),020h		;6f92
	ld (ix+00ah),020h		;6f96
transforma_c2:		; A partir de aqui, 32 x 48
	cp 02eh		;6f9a
	jp nz,transforma_c3		;6f9c   ; transforma_c3: Ensenia la pagina
	ld ix,0dd00h		;6f9f   ; 0xDD00 orden del VDP de la escena
	ld (ix+00ah),030h		;6fa3
transforma_c3:		; Ensenia la pagina
	call 0414fh		;6fa7   ; enciende: Enciende la pantalla
	djnz transforma_copia		;6faa   ; transforma_copia: Una copia
	ld a,001h		;6fac
	ld (0d473h),a		;6fae   ; 0xD473 pide cambiar de pagina
	halt			;6fb1   ; un cuadro
	pop bc			;6fb2
	djnz transforma_paso		;6fb3   ; transforma_paso: Un paso
	ret			;6fb5
transforma_borra:		; Borra lo pintado hace dos pasos
	push ix		;6fb6
	push af			;6fb8   ; se guarda todo
	push bc			;6fb9
	push de			;6fba
	push hl			;6fbb
	ld hl,00000h		;6fbc
	ld a,(0d479h)		;6fbf   ; 0xD479 pagina que se ve
	cp 001h		;6fc2
	jp z,transforma_borra_2		;6fc4   ; transforma_borra_2: La otra pagina
	ld hl,08000h		;6fc7
transforma_borra_2:		; La otra pagina
	ld a,(0dd37h)		;6fca   ; 0xDD37 X que se borra
	rrca			;6fcd
	and 07fh		;6fce
	ld b,000h		;6fd0
	ld c,a			;6fd2
	add hl,bc			;6fd3
	push hl			;6fd4
	ld h,000h		;6fd5
	ld a,(0dd38h)		;6fd7   ; 0xDD38 Y que se borra
	ld l,a			;6fda
	add hl,hl			;6fdb   ; por 32
	add hl,hl			;6fdc
	add hl,hl			;6fdd
	add hl,hl			;6fde
	add hl,hl			;6fdf
	add hl,hl			;6fe0   ; por 4
	add hl,hl			;6fe1
	pop bc			;6fe2
	add hl,bc			;6fe3
	call 04cb8h		;6fe4   ; vram_escribe_ya: Deja solo la musica en la interrupcion y prepara la escritura en HL
	ld a,(00007h)		;6fe7   ; puerto del VDP para escribir
	ld c,a			;6fea   ; en C
	xor a			;6feb
	ld de,00080h		;6fec   ; una linea: 128 bytes
	ld b,060h		;6fef
transforma_linea:		; Una linea
	push bc			;6ff1
	ld b,020h		;6ff2
transforma_punto:		; Dos puntos
	out (c),a		;6ff4
	djnz transforma_punto		;6ff6   ; transforma_punto: Dos puntos
	add hl,de			;6ff8
	call 04cb8h		;6ff9   ; vram_escribe_ya: Deja solo la musica en la interrupcion y prepara la escritura en HL
	pop bc			;6ffc
	djnz transforma_linea		;6ffd   ; transforma_linea: Una linea
	call 04a3ah		;6fff   ; gancho_entero: Gancho de la interrupcion
	ld a,(0dd35h)		;7002   ; 0xDD35 X menor pintada
	ld (0dd37h),a		;7005   ; 0xDD37 X que se borra
	ld a,(0dd36h)		;7008   ; 0xDD36 Y menor pintada
	ld (0dd38h),a		;700b   ; 0xDD38 Y que se borra
	ld a,0ffh		;700e
	ld (0dd35h),a		;7010   ; 0xDD35 X menor pintada
	ld (0dd36h),a		;7013   ; 0xDD36 Y menor pintada
	pop hl			;7016   ; se recupera todo
	pop de			;7017
	pop bc			;7018
	pop af			;7019
	pop ix		;701a
	ret			;701c
transforma_orden:		; La copia de este fotograma
	push ix		;701d
	push iy		;701f
	push af			;7021
	push bc			;7022
	push hl			;7023
	ld a,(0dd10h)		;7024   ; 0xDD10 fotograma de la escena
	ld ix,0b0d1h		;7027   ; tabla transformacion
	ld iy,0dd00h		;702b   ; 0xDD00 orden del VDP de la escena
	ld h,000h		;702f
	ld l,a			;7031
	add hl,hl			;7032   ; por 8
	add hl,hl			;7033
	add hl,hl			;7034
	push hl			;7035
	pop bc			;7036
	add ix,bc		;7037
	call transforma_menor		;7039   ; transforma_menor: Apunta el rincon que habra que borrar
	ld b,008h		;703c
transforma_o1:		; Ocho bytes de la tabla
	ld a,(ix+000h)		;703e   ; +0x00 casilla de la escena
	ld (iy+000h),a		;7041   ; +0x00 origen X (R#32)
	inc ix		;7044
	inc iy		;7046
	djnz transforma_o1		;7048   ; transforma_o1: Ocho bytes de la tabla
	ld a,(0d479h)		;704a   ; 0xD479 pagina que se ve
	cp 001h		;704d
	jp z,transforma_o2		;704f   ; transforma_o2: En la pagina de atras
	ld iy,0dd00h		;7052   ; 0xDD00 orden del VDP de la escena
	inc (iy+007h)		;7056   ; +0x07 destino Y (R#39)
transforma_o2:		; En la pagina de atras
	pop hl			;7059
	pop bc			;705a
	pop af			;705b
	pop iy		;705c
	pop ix		;705e
	ret			;7060
transforma_menor:		; Apunta el rincon que habra que borrar
	push af			;7061
	push hl			;7062
	ld a,(0dd35h)		;7063   ; 0xDD35 X menor pintada
	cp (ix+004h)		;7066   ; +0x04 destino X (R#36)
	jp c,transforma_menor_y		;7069   ; transforma_menor_y: Su Y
	ld a,(ix+004h)		;706c   ; +0x04 destino X (R#36)
	ld (0dd35h),a		;706f   ; 0xDD35 X menor pintada
transforma_menor_y:		; Su Y
	ld a,(0dd36h)		;7072   ; 0xDD36 Y menor pintada
	cp (ix+006h)		;7075   ; +0x06 destino Y (R#38)
	jp c,transforma_menor_f		;7078   ; transforma_menor_f: Listo
	ld a,(ix+006h)		;707b   ; +0x06 destino Y (R#38)
	ld (0dd36h),a		;707e   ; 0xDD36 Y menor pintada
transforma_menor_f:		; Listo
	pop hl			;7081
	pop af			;7082
	ret			;7083
transforma_datos:		; Lo que no cambia de la copia
	ld ix,0dd00h		;7084   ; 0xDD00 orden del VDP de la escena
	ld (ix+008h),010h		;7088   ; +0x08 ancho (R#40)
	ld (ix+009h),000h		;708c   ; +0x09 ancho (R#41)
	ld (ix+00ah),018h		;7090   ; +0x0A alto (R#42)
	ld (ix+00bh),000h		;7094   ; +0x0B alto (R#43)
	ld (ix+00ch),000h		;7098   ; +0x0C color (R#44)
	ld (ix+00dh),000h		;709c   ; +0x0D argumento (R#45)
	ld (ix+00eh),098h		;70a0   ; +0x0E orden (R#46)
	xor a			;70a4
	ld (0dd10h),a		;70a5   ; 0xDD10 fotograma de la escena
	ld a,0ffh		;70a8
	ld (0dd35h),a		;70aa   ; 0xDD35 X menor pintada
	ld (0dd36h),a		;70ad   ; 0xDD36 Y menor pintada
	ret			;70b0
pon_el_cuadro:		; Fase 0: su retrato en la escena
	push ix		;70b1
	push iy		;70b3
	push af			;70b5   ; se guarda todo
	push bc			;70b6
	push de			;70b7
	push hl			;70b8
	ld hl,0a99ah		;70b9
	ld a,000h		;70bc
	ld (0dd31h),a		;70be   ; 0xDD31 columna
	ld a,04bh		;70c1
	ld (0dd32h),a		;70c3   ; 0xDD32 fila
	call cuadro_que		;70c6   ; cuadro_que: Que casilla toca
	ld b,004h		;70c9
pon_el_cuadro_f:		; Una fila
	call cuadro_cuatro		;70cb   ; cuadro_cuatro: Cuatro casillas
	call 04ccdh		;70ce   ; banco_casa: Banco 3 en 0xA000, apuntado
	ld a,000h		;70d1
	ld (0dd31h),a		;70d3   ; 0xDD31 columna
	ld a,(0dd32h)		;70d6   ; 0xDD32 fila
	inc a			;70d9
	ld (0dd32h),a		;70da   ; 0xDD32 fila
	djnz pon_el_cuadro_f		;70dd   ; pon_el_cuadro_f: Una fila
	call 04ccdh		;70df   ; banco_casa: Banco 3 en 0xA000, apuntado
	call cuadro_orden		;70e2   ; cuadro_orden: La copia de 24 x 32
	ld hl,0dd00h		;70e5   ; orden en 0xDD00
	call 042ceh		;70e8   ; orden_vdp: Manda al VDP la orden de HL
	call 04d65h		;70eb   ; espera_vdp: Espera a que el VDP acabe la orden
	ld ix,0dd00h		;70ee   ; 0xDD00 orden del VDP de la escena
	ld (ix+007h),001h		;70f2   ; +0x07 destino Y (R#39)
	call 042ceh		;70f6   ; orden_vdp: Manda al VDP la orden de HL
	call 04d65h		;70f9   ; espera_vdp: Espera a que el VDP acabe la orden
	pop hl			;70fc   ; se recupera todo
	pop de			;70fd
	pop bc			;70fe
	pop af			;70ff
	pop iy		;7100
	pop ix		;7102
	ret			;7104
cuadro_cuatro:		; Cuatro casillas
	push bc			;7105
	ld b,004h		;7106
cuadro_una:		; Una
	call cuadro_casilla		;7108   ; cuadro_casilla: Copia una casilla del banco 4
	inc hl			;710b
	call cuadro_que		;710c   ; cuadro_que: Que casilla toca
	ld a,(0dd31h)		;710f   ; 0xDD31 columna
	inc a			;7112
	ld (0dd31h),a		;7113   ; 0xDD31 columna
	djnz cuadro_una		;7116   ; cuadro_una: Una
	pop bc			;7118
	ret			;7119
cuadro_casilla:		; Copia una casilla del banco 4
	push iy		;711a
	push af			;711c   ; se guarda todo
	push bc			;711d
	push de			;711e
	push hl			;711f
	ld a,004h		;7120   ; banco 0x04
	call 04cc4h		;7122   ; pon_banco: Banco A en 0xA000, apuntado
	call cuadro_dir		;7125   ; cuadro_dir: Su direccion
	ld de,0dd11h		;7128   ; 0xDD11 casilla de paso, o la clave
	ld bc,00020h		;712b
	ldir		;712e
	ld a,(0dd31h)		;7130   ; 0xDD31 columna
	ld d,a			;7133
	ld a,(0dd32h)		;7134   ; 0xDD32 fila
	ld e,a			;7137
	ld hl,0dd11h		;7138   ; 0xDD11 casilla de paso, o la clave
	call 04b63h		;713b   ; pinta_casilla: Los 32 bytes de HL, en la columna D, fila E
	pop hl			;713e   ; se recupera todo
	pop de			;713f
	pop bc			;7140
	pop af			;7141
	pop iy		;7142
	ret			;7144
cuadro_que:		; Que casilla toca
	ld a,00dh		;7145   ; banco 0x0D
	call 04cc4h		;7147   ; pon_banco: Banco A en 0xA000, apuntado
	ld a,(hl)			;714a
	ld (0dd33h),a		;714b   ; 0xDD33 casilla
	ret			;714e
cuadro_dir:		; Su direccion
	push af			;714f
	push de			;7150
	ld a,(0dd33h)		;7151   ; 0xDD33 casilla
	ld h,000h		;7154
	ld l,a			;7156
	add hl,hl			;7157   ; por 32
	add hl,hl			;7158
	add hl,hl			;7159
	add hl,hl			;715a
	add hl,hl			;715b
	ld de,0a000h		;715c
	add hl,de			;715f
	pop de			;7160
	pop af			;7161
	ret			;7162
cuadro_orden:		; La copia de 24 x 32
	ld ix,0dd00h		;7163   ; 0xDD00 orden del VDP de la escena
	ld (ix+000h),000h		;7167   ; +0x00 origen X (R#32)
	ld (ix+001h),000h		;716b   ; +0x01 origen X (R#33)
	ld (ix+002h),058h		;716f   ; +0x02 origen Y (R#34)
	ld (ix+003h),002h		;7173   ; +0x03 origen Y (R#35)
	ld (ix+004h),038h		;7177   ; +0x04 destino X (R#36)
	ld (ix+005h),000h		;717b   ; +0x05 destino X (R#37)
	ld (ix+006h),054h		;717f   ; +0x06 destino Y (R#38)
	ld (ix+007h),000h		;7183   ; +0x07 destino Y (R#39)
	ld (ix+008h),018h		;7187   ; +0x08 ancho (R#40)
	ld (ix+009h),000h		;718b   ; +0x09 ancho (R#41)
	ld (ix+00ah),020h		;718f   ; +0x0A alto (R#42)
	ld (ix+00bh),000h		;7193   ; +0x0B alto (R#43)
	ld (ix+00ch),000h		;7197   ; +0x0C color (R#44)
	ld (ix+00dh),000h		;719b   ; +0x0D argumento (R#45)
	ld (ix+00eh),098h		;719f   ; +0x0E orden (R#46)
	ret			;71a3
descomprime:		; Descomprime el dibujo A en HL: 64 x 64 puntos
	push hl			;71a4
	dec a			;71a5   ; cuatro dibujos en el banco 0x0F
	ld hl,0b2b9h		;71a6   ; tabla dibujos_de_fase
	ld d,000h		;71a9
	ld e,a			;71ab
	add hl,de			;71ac
	add hl,de			;71ad
	ld e,(hl)			;71ae   ; la palabra de la tabla
	inc hl			;71af
	ld d,(hl)			;71b0
	ex de,hl			;71b1
	ld (0d8d5h),hl		;71b2   ; 0xD8D5 puntero al dibujo comprimido
	pop hl			;71b5
	ld (0d8d7h),hl		;71b6   ; 0xD8D7 donde se pinta
	xor a			;71b9
	ld (0d8dah),a		;71ba   ; 0xD8DA bytes en la linea
	ld (0d8dbh),a		;71bd   ; 0xD8DB lineas
descomprime_b:		; Un byte de orden
	call descomprime_lee		;71c0   ; descomprime_lee: Lee un byte del banco 0x0F
	ld (0d8dch),a		;71c3   ; 0xD8DC byte que toca
	and 0f0h		;71c6
	jr nz,descomprime_par		;71c8   ; descomprime_par: n0
	ld a,(0d8dch)		;71ca   ; 0n b: el byte b, n+1 veces
	inc a			;71cd
	ld (0d8d9h),a		;71ce   ; 0xD8D9 racha
	call descomprime_lee		;71d1   ; descomprime_lee: Lee un byte del banco 0x0F
	ld (0d8dch),a		;71d4   ; 0xD8DC byte que toca
descomprime_tal:		; Una vez
	ld a,(0d8dch)		;71d7   ; 0xD8DC byte que toca
	call descomprime_pon		;71da   ; descomprime_pon: Lo escribe
	ld a,(0d8d9h)		;71dd   ; 0xD8D9 racha
	sub 001h		;71e0
	ld (0d8d9h),a		;71e2   ; 0xD8D9 racha
	jr nz,descomprime_tal		;71e5   ; descomprime_tal: Una vez
	jr descomprime_sigue		;71e7   ; descomprime_sigue: Al siguiente
descomprime_par:		; n0: la pareja que sigue, n+1 veces
	ld a,(0d8dch)		;71e9   ; 0xD8DC byte que toca
	and 00fh		;71ec
	jr nz,descomprime_uno		;71ee   ; descomprime_uno: Lo demas
	ld a,(0d8dch)		;71f0   ; 0xD8DC byte que toca
	srl a		;71f3   ; entre 8
	srl a		;71f5
	srl a		;71f7
	srl a		;71f9
	inc a			;71fb
	ld (0d8d9h),a		;71fc   ; 0xD8D9 racha
	call descomprime_lee		;71ff   ; descomprime_lee: Lee un byte del banco 0x0F
	ld (0d8dch),a		;7202   ; 0xD8DC byte que toca
	call descomprime_lee		;7205   ; descomprime_lee: Lee un byte del banco 0x0F
	ld (0d8ddh),a		;7208   ; 0xD8DD el segundo de la pareja
descomprime_par1:		; Una vez
	ld a,(0d8dch)		;720b   ; 0xD8DC byte que toca
	call descomprime_pon		;720e   ; descomprime_pon: Lo escribe
	ld a,(0d8ddh)		;7211   ; 0xD8DD el segundo de la pareja
	call descomprime_pon		;7214   ; descomprime_pon: Lo escribe
	ld a,(0d8d9h)		;7217   ; 0xD8D9 racha
	sub 001h		;721a
	ld (0d8d9h),a		;721c   ; 0xD8D9 racha
	jr nz,descomprime_par1		;721f   ; descomprime_par1: Una vez
	jr descomprime_sigue		;7221   ; descomprime_sigue: Al siguiente
descomprime_uno:		; Lo demas: el byte, tal cual
	ld a,(0d8dch)		;7223   ; 0xD8DC byte que toca
	call descomprime_pon		;7226   ; descomprime_pon: Lo escribe
descomprime_sigue:		; Al siguiente
	jr descomprime_b		;7229   ; descomprime_b: Un byte de orden
descomprime_lee:		; Lee un byte del banco 0x0F
	ld a,00fh		;722b   ; banco 0x0F
	call 04cc4h		;722d   ; pon_banco: Banco A en 0xA000, apuntado
	ld hl,(0d8d5h)		;7230   ; 0xD8D5 puntero al dibujo comprimido
	ld a,(hl)			;7233
	inc hl			;7234
	ld (0d8d5h),hl		;7235   ; 0xD8D5 puntero al dibujo comprimido
	call 04ccdh		;7238   ; banco_casa: Banco 3 en 0xA000, apuntado
	ret			;723b
descomprime_pon:		; Lo escribe; a los 32, la linea siguiente
	ld hl,(0d8d7h)		;723c   ; 0xD8D7 donde se pinta
	call 04cb8h		;723f   ; vram_escribe_ya: Deja solo la musica en la interrupcion y prepara la escritura en HL
	ld b,a			;7242
	ld a,(00007h)		;7243   ; puerto del VDP para escribir
	ld c,a			;7246   ; en C
	ld a,b			;7247
	out (c),a		;7248
	call 04a3ah		;724a   ; gancho_entero: Gancho de la interrupcion
	inc hl			;724d
	ld (0d8d7h),hl		;724e   ; 0xD8D7 donde se pinta
	ld a,(0d8dah)		;7251   ; 0xD8DA bytes en la linea
	inc a			;7254
	ld (0d8dah),a		;7255   ; 0xD8DA bytes en la linea
	cp 020h		;7258
	ret nz			;725a
	xor a			;725b
	ld (0d8dah),a		;725c   ; 0xD8DA bytes en la linea
	ld hl,(0d8d7h)		;725f   ; 0xD8D7 donde se pinta
	ld de,00060h		;7262
	add hl,de			;7265
	ld (0d8d7h),hl		;7266   ; 0xD8D7 donde se pinta
	ld a,(0d8dbh)		;7269   ; 0xD8DB lineas
	inc a			;726c
	ld (0d8dbh),a		;726d   ; 0xD8DB lineas
	cp 040h		;7270   ; 64 lineas: se acabo, y vuelve al que llamo a 71A4
	ret nz			;7272
	pop bc			;7273
	ret			;7274
pelea:		; La pelea con el robot de la fase
	call prepara_pelea		;7275   ; prepara la sala y el robot
	call 0a19bh		;7278   ; cuanto quita cada cosa
	ld a,00fh		;727b   ; banco 0x0F
	call 04cc4h		;727d   ; pon_banco: Banco A en 0xA000, apuntado
	call 0b305h		;7280   ; las nubes
	call 04ccdh		;7283   ; banco_casa: Banco 3 en 0xA000, apuntado
	call 0420fh		;7286   ; sprites_si: Enciende los sprites
	call 09a72h		;7289   ; el emblema
pelea_vuelta:		; Una vuelta
	xor a			;728c
	ld (0dc92h),a		;728d   ; 0xDC92 interrupciones desde la ultima vuelta
	call 08840h		;7290   ; manda la copia del robot
	call turno_de_ella		;7293   ; ella
	call turno_del_robot		;7296   ; el robot
	ld a,00fh		;7299   ; banco 0x0F
	call 04cc4h		;729b   ; pon_banco: Banco A en 0xA000, apuntado
	call 0b328h		;729e   ; las nubes
	call 04ccdh		;72a1   ; banco_casa: Banco 3 en 0xA000, apuntado
pelea_espera:		; Tres interrupciones por vuelta
	ld a,(0dc92h)		;72a4   ; 0xDC92 interrupciones desde la ultima vuelta
	cp 003h		;72a7
	jr c,pelea_espera		;72a9   ; pelea_espera: Tres interrupciones por vuelta
	ld a,001h		;72ab
	ld (0d473h),a		;72ad   ; 0xD473 pide cambiar de pagina
	halt			;72b0   ; un cuadro
	ld a,(0d062h)		;72b1   ; 0xD062 como acaba: 0 sigue, 1 muerta, 2 fase hecha
	or a			;72b4   ; 0: sigue
	jr z,pelea_vuelta		;72b5   ; pelea_vuelta: Una vuelta
	cp 002h		;72b7   ; 2: ha ganado
	jr nz,pelea_muerta		;72b9   ; pelea_muerta: Sin energia
	xor a			;72bb
	ld hl,0d07ch		;72bc   ; 0xD07C lo que lanza el robot
	ld b,009h		;72bf
	ld de,00018h		;72c1   ; un cuerpo: 0x18 bytes
pelea_gana:		; Quita lo que hubiera lanzado
	ld (hl),a			;72c4
	add hl,de			;72c5
	djnz pelea_gana		;72c6   ; pelea_gana: Quita lo que hubiera lanzado
	call turno_de_ella		;72c8   ; turno_de_ella: Lo que hace ella en una vuelta de la pelea
	ld a,001h		;72cb
	ld (0d473h),a		;72cd   ; 0xD473 pide cambiar de pagina
	halt			;72d0   ; un cuadro
	call 09f8bh		;72d1   ; la pantalla se deshace
	ret			;72d4
pelea_muerta:		; Sin energia: sigue hasta que caiga
	xor a			;72d5
	ld (0dc92h),a		;72d6   ; 0xDC92 interrupciones desde la ultima vuelta
	call 08840h		;72d9   ; b02 manda_robot: La manda si mide algo
	call turno_de_ella		;72dc   ; turno_de_ella: Lo que hace ella en una vuelta de la pelea
	call turno_del_robot		;72df   ; turno_del_robot: El robot
	call pelea_ritmo		;72e2   ; pelea_ritmo: Espera tres interrupciones
	ld a,(0dc72h)		;72e5   ; 0xDC72 le han dado (pelea: bit 0 cae, 1 vuela, 2 hacia que lado, 3 fuerte, 4 toca suelo)
	or a			;72e8
	jr nz,pelea_muerta		;72e9   ; pelea_muerta: Sin energia
	ld a,(0d075h)		;72eb   ; 0xD075 ella: fotograma
	and 003h		;72ee   ; tumbada
	xor 001h		;72f0
	or 040h		;72f2
	ld (0d075h),a		;72f4   ; 0xD075 ella: fotograma
	ld b,014h		;72f7
pelea_muerta_2:		; Veinte vueltas mas
	push bc			;72f9
	xor a			;72fa
	ld (0dc92h),a		;72fb   ; 0xDC92 interrupciones desde la ultima vuelta
	ld (0dc76h),a		;72fe   ; 0xDC76 vueltas sin que le den
	call pinta_pelea		;7301   ; pinta_pelea: Atributos, colores, dibujos y suelo
	call pelea_ritmo		;7304   ; pelea_ritmo: Espera tres interrupciones
	pop bc			;7307
	djnz pelea_muerta_2		;7308   ; pelea_muerta_2: Veinte vueltas mas
	ret			;730a
pelea_ritmo:		; Espera tres interrupciones
	ld a,(0dc92h)		;730b   ; 0xDC92 interrupciones desde la ultima vuelta
	cp 003h		;730e
	jr c,pelea_ritmo		;7310   ; pelea_ritmo: Espera tres interrupciones
	ld a,001h		;7312
	ld (0d473h),a		;7314   ; 0xD473 pide cambiar de pagina
	halt			;7317   ; un cuadro
	ret			;7318
prepara_pelea:		; Prepara la sala, a ella y al robot
	call 05358h		;7319   ; prepara_pantalla: Apaga, borra la VRAM y deja a cero la orden, las cosas y la paleta
	ld hl,0d064h		;731c   ; 0xD064 las cosas: tapa izquierda, o ella en la pelea
	ld de,0d065h		;731f   ; 0xD065 ella en la pelea: X
	xor a			;7322
	ld (hl),a			;7323
	ld bc,002ffh		;7324
	ldir		;7327
	ld hl,0dc8ah		;7329   ; 0xDC8A robot: cuenta 1
	ld de,0dc8bh		;732c   ; las cuentas del robot
	xor a			;732f
	ld (hl),a			;7330
	ld bc,00007h		;7331
	ldir		;7334
	ld hl,0d464h		;7336   ; 0xD464 la orden del VDP
	ld de,0d465h		;7339   ; 0xD465 la orden del VDP
	xor a			;733c
	ld (hl),a			;733d
	ld bc,0000fh		;733e
	ldir		;7341
	xor a			;7343
	ld (0dc7bh),a		;7344   ; 0xDC7B X de lo que se ve de la sala
	ld (0dc7ch),a		;7347   ; 0xDC7C X de lo que se ve (alta)
	ld (0dc72h),a		;734a   ; 0xDC72 le han dado (pelea: bit 0 cae, 1 vuela, 2 hacia que lado, 3 fuerte, 4 toca suelo)
	ld (0dc76h),a		;734d   ; 0xDC76 vueltas sin que le den
	ld (0dc81h),a		;7350   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	ld a,001h		;7353
	ld (0dc7ah),a		;7355   ; 0xDC7A vueltas de este fotograma
	ld hl,07bf6h		;7358   ; ella, quieta
	ld (0dc78h),hl		;735b   ; 0xDC78 por donde va la animacion
	ld ix,0d064h		;735e   ; 0xD064 las cosas: tapa izquierda, o ella en la pelea
	ld hl,0acc9h		;7362   ; sus fotogramas
	ld (ix+00fh),l		;7365   ; +0x0F lista de fotogramas (baja)
	ld (ix+010h),h		;7368   ; en el suelo
	ld (ix+004h),0b7h		;736b   ; +0x04 Y
	ld (ix+000h),080h		;736f   ; +0x00 estado: bit 7, existe
	ld a,040h		;7373   ; linea 64
	ld (0dc93h),a		;7375   ; 0xDC93 linea en que empieza la pantalla
	call 041bfh		;7378   ; pon_scroll: La pantalla empieza en la linea A
	ld a,(0d8a7h)		;737b   ; 0xD8A7 fase (0 a 5)
	ld l,a			;737e
	ld h,000h		;737f   ; el indice, en 16 bits
	ld de,0b2e3h		;7381   ; tabla musica_de_pelea
	add hl,de			;7384   ; la musica
	ld a,(hl)			;7385
	call 04a4ch		;7386   ; pon_musica: Calla y pone la musica A
	call 0414fh		;7389   ; el emblema
	call 09a64h		;738c   ; b02 emblema_pelea: El mismo, en la pelea
	ld a,(0d8a7h)		;738f   ; 0xD8A7 fase (0 a 5)
	add a,008h		;7392   ; paletas 8 a 13
	call 053f6h		;7394   ; funde_a: Sube los colores desde el negro hasta la paleta A, en siete pasos
	call 04ccdh		;7397   ; banco_casa: Banco 3 en 0xA000, apuntado
	ld a,(0d8a7h)		;739a   ; 0xD8A7 fase (0 a 5)
	ld l,a			;739d
	ld h,000h		;739e   ; el indice, en 16 bits
	ld de,0b2ddh		;73a0   ; tabla energia_de_robot_vieja
	add hl,de			;73a3   ; la entrada que toca
	ld a,(hl)			;73a4   ; lo que pone la tabla
	ld (0dc94h),a		;73a5   ; la energia del robot
	ld hl,0d8c9h		;73a8   ; 0xD8C9 lleva el melon
	ld c,01eh		;73ab   ; cada fruta que quede suma 30, 20 o 10
	ld b,003h		;73ad
pelea_fruta:		; Una
	ld a,(hl)			;73af
	or a			;73b0
	jr z,pelea_fruta_no		;73b1   ; pelea_fruta_no: La siguiente
	ld a,(0d8c2h)		;73b3   ; 0xD8C2 energia
	add a,c			;73b6
	ld (0d8c2h),a		;73b7   ; 0xD8C2 energia
pelea_fruta_no:		; La siguiente
	ld a,c			;73ba
	sub 00ah		;73bb
	ld c,a			;73bd
	dec hl			;73be
	djnz pelea_fruta		;73bf   ; pelea_fruta: Una
	call prepara_barras		;73c1   ; las barras
	ld a,(0d8a7h)		;73c4   ; 0xD8A7 fase (0 a 5)
	add a,a			;73c7   ; la lista de trozos del robot y del fondo
	ld l,a			;73c8
	ld h,000h		;73c9   ; el indice, en 16 bits
	ld de,0b2e9h		;73cb   ; tabla trozos_de_robot
	add hl,de			;73ce   ; la entrada que toca
	ld e,(hl)			;73cf   ; la palabra de la tabla
	inc hl			;73d0
	ld d,(hl)			;73d1
	push de			;73d2
	pop ix		;73d3
	ld b,(ix+000h)		;73d5
	inc ix		;73d8
pelea_trozo:		; Un trozo: donde esta, donde va y donde va su espejo
	push bc			;73da
	ld l,(ix+000h)		;73db
	ld h,(ix+001h)		;73de
	ld e,(ix+002h)		;73e1
	ld d,(ix+003h)		;73e4
	ld c,(ix+004h)		;73e7
	ld b,(ix+005h)		;73ea
	call pinta_trozo		;73ed   ; pinta_trozo: Pinta un trozo del robot en la VRAM, y su espejo
	ld bc,00006h		;73f0
	add ix,bc		;73f3   ; la siguiente
	pop bc			;73f5
	djnz pelea_trozo		;73f6   ; pelea_trozo: Un trozo
	ld a,(0d8a7h)		;73f8   ; 0xD8A7 fase (0 a 5)
	ld l,a			;73fb
	ld h,000h		;73fc   ; el indice, en 16 bits
	add hl,hl			;73fe
	ld de,0b2c1h		;73ff   ; tabla prepara_robot
	add hl,de			;7402   ; y lo propio de cada robot
	ld e,(hl)			;7403   ; la palabra de la tabla
	inc hl			;7404
	ld d,(hl)			;7405
	ex de,hl			;7406
	jp (hl)			;7407
robot_1:		; Robot 1: X 256, Y 184
	ld hl,00100h		;7408
	ld a,0b8h		;740b
	ld (0dc7eh),hl		;740d   ; 0xDC7E X del robot
	ld (0dc80h),a		;7410   ; 0xDC80 Y del robot
	ret			;7413
robot_2:		; Robot 2: X 256, Y 184
	ld hl,00100h		;7414
	ld a,0b8h		;7417
	ld (0dc7eh),hl		;7419   ; 0xDC7E X del robot
	ld (0dc80h),a		;741c   ; 0xDC80 Y del robot
	ret			;741f
robot_3:		; Robot 3: X 256, Y 144
	ld hl,00100h		;7420
	ld a,090h		;7423
	ld (0dc7eh),hl		;7425   ; 0xDC7E X del robot
	ld (0dc80h),a		;7428   ; 0xDC80 Y del robot
	ret			;742b
robot_4:		; Robot 4: X 256, Y 144
	ld hl,00100h		;742c
	ld a,090h		;742f
	ld (0dc7eh),hl		;7431   ; 0xDC7E X del robot
	ld (0dc80h),a		;7434   ; 0xDC80 Y del robot
	ret			;7437
robot_5:		; Robot 5: X 256, Y 0
	ld hl,00100h		;7438
	xor a			;743b
	ld (0dc7eh),hl		;743c   ; 0xDC7E X del robot
	ld (0dc80h),a		;743f   ; 0xDC80 Y del robot
	ret			;7442
pinta_trozo:		; Pinta un trozo del robot en la VRAM, y su espejo
	ld a,00dh		;7443   ; banco 0x0D
	call 04cc4h		;7445   ; pon_banco: Banco A en 0xA000, apuntado
	ld a,(hl)			;7448   ; ancho, alto y si lleva espejo
	ld (0c000h),a		;7449   ; 0xC000 de paso: la X del texto, un ancho o una cuenta
	inc hl			;744c
	ld a,(hl)			;744d
	ld (0c001h),a		;744e   ; 0xC001 de paso: la Y del texto o un alto
	inc hl			;7451
	ld a,(hl)			;7452
	ld (0c008h),a		;7453   ; 0xC008 de paso: hay espejo, Y o letras ya puestas
	inc hl			;7456
	ld (0c00ah),hl		;7457   ; 0xC00A de paso: una direccion o una X
	ld a,d			;745a
	ld (0c002h),a		;745b   ; 0xC002 de paso: lo que da, o una columna
	ld (0c006h),a		;745e   ; 0xC006 de paso: columna
	ld a,e			;7461
	ld (0c003h),a		;7462   ; 0xC003 de paso: lo que gasta, o una fila
	ld a,b			;7465
	ld (0c004h),a		;7466   ; 0xC004 de paso: renglones llenos, o una columna
	ld (0c007h),a		;7469   ; 0xC007 de paso: columna, turno del texto o tecla
	ld a,c			;746c
	ld (0c005h),a		;746d   ; 0xC005 de paso: fila
	ld a,(0c001h)		;7470   ; 0xC001 de paso: la Y del texto o un alto
	ld b,a			;7473
trozo_fila:		; Una fila
	push bc			;7474
	ld a,(0c006h)		;7475   ; 0xC006 de paso: columna
	ld (0c002h),a		;7478   ; 0xC002 de paso: lo que da, o una columna
	ld a,(0c007h)		;747b   ; 0xC007 de paso: columna, turno del texto o tecla
	ld (0c004h),a		;747e   ; 0xC004 de paso: renglones llenos, o una columna
	ld a,(0c000h)		;7481   ; 0xC000 de paso: la X del texto, un ancho o una cuenta
	ld b,a			;7484
trozo_casilla:		; Una casilla: numero de 16 bits
	ld a,00dh		;7485   ; banco 0x0D
	call 04cc4h		;7487   ; pon_banco: Banco A en 0xA000, apuntado
	ld hl,(0c00ah)		;748a   ; 0xC00A de paso: una direccion o una X
	ld e,(hl)			;748d   ; la palabra de la tabla
	inc hl			;748e
	ld d,(hl)			;748f
	inc hl			;7490
	ld (0c00ah),hl		;7491   ; 0xC00A de paso: una direccion o una X
	ex de,hl			;7494
	ld a,h			;7495
	or l			;7496
	jr z,trozo_otra		;7497   ; 0: hueco
	call 04afch		;7499   ; casilla_robot: Monta la casilla HL
	ld hl,0c01fh		;749c   ; 0xC01F la casilla montada (32 bytes)
	ld a,(0c002h)		;749f   ; 0xC002 de paso: lo que da, o una columna
	ld d,a			;74a2
	ld a,(0c003h)		;74a3   ; 0xC003 de paso: lo que gasta, o una fila
	ld e,a			;74a6
	call 04b63h		;74a7   ; pinta_casilla: Los 32 bytes de HL, en la columna D, fila E
	ld a,(0c008h)		;74aa   ; 0xC008 de paso: hay espejo, Y o letras ya puestas
	or a			;74ad
	jr z,trozo_otra		;74ae   ; trozo_otra: La siguiente
	ld hl,0c03fh		;74b0   ; 0xC03F sus cuatro colores, o el espejo
	ld a,(0c004h)		;74b3   ; 0xC004 de paso: renglones llenos, o una columna
	ld d,a			;74b6
	ld a,(0c005h)		;74b7   ; 0xC005 de paso: fila
	ld e,a			;74ba
	call 04b63h		;74bb   ; pinta_casilla: Los 32 bytes de HL, en la columna D, fila E
trozo_otra:		; La siguiente
	call 04ccdh		;74be   ; banco_casa: Banco 3 en 0xA000, apuntado
	ld a,(0c004h)		;74c1   ; 0xC004 de paso: renglones llenos, o una columna
	dec a			;74c4
	ld (0c004h),a		;74c5   ; 0xC004 de paso: renglones llenos, o una columna
	ld a,(0c002h)		;74c8   ; 0xC002 de paso: lo que da, o una columna
	inc a			;74cb
	ld (0c002h),a		;74cc   ; 0xC002 de paso: lo que da, o una columna
	djnz trozo_casilla		;74cf   ; trozo_casilla: Una casilla
	ld hl,0c003h		;74d1   ; 0xC003 de paso: lo que gasta, o una fila
	inc (hl)			;74d4
	ld hl,0c005h		;74d5   ; 0xC005 de paso: fila
	inc (hl)			;74d8
	pop bc			;74d9
	djnz trozo_fila		;74da   ; trozo_fila: Una fila
	ret			;74dc
prepara_barras:		; Los siete primeros sprites son las dos barras
	ld hl,0e600h		;74dd
	call 04cbeh		;74e0   ; vram_escribe_alta_ya: Lo mismo en los segundos 64 KB
	call barras_atributos		;74e3   ; barras_atributos: Siete sprites, uno al lado de otro
	ld hl,0f600h		;74e6
	call 04cbeh		;74e9   ; vram_escribe_alta_ya: Lo mismo en los segundos 64 KB
	call barras_atributos		;74ec   ; barras_atributos: Siete sprites, uno al lado de otro
	ld hl,0e400h		;74ef
	call 04cbeh		;74f2   ; vram_escribe_alta_ya: Lo mismo en los segundos 64 KB
	call barras_colores		;74f5   ; barras_colores: Sus colores
	ld hl,0f400h		;74f8
	call 04cbeh		;74fb   ; vram_escribe_alta_ya: Lo mismo en los segundos 64 KB
	call barras_colores		;74fe   ; barras_colores: Sus colores
	call 04a3ah		;7501   ; gancho_entero: Gancho de la interrupcion
	ret			;7504
barras_atributos:		; Siete sprites, uno al lado de otro
	xor a			;7505
	ld (0c000h),a		;7506   ; 0xC000 de paso: la X del texto, un ancho o una cuenta
	ld a,010h		;7509
	ld (0c001h),a		;750b   ; 0xC001 de paso: la Y del texto o un alto
	ld a,(00007h)		;750e   ; puerto del VDP para escribir
	ld c,a			;7511   ; en C
	ld b,007h		;7512
barras_uno:		; Uno
	ld a,040h		;7514
	out (c),a		;7516
	ld a,(0c001h)		;7518   ; 0xC001 de paso: la Y del texto o un alto
	out (c),a		;751b
	add a,010h		;751d
	ld (0c001h),a		;751f   ; 0xC001 de paso: la Y del texto o un alto
	ld a,(0c000h)		;7522   ; 0xC000 de paso: la X del texto, un ancho o una cuenta
	out (c),a		;7525
	add a,004h		;7527
	ld (0c000h),a		;7529   ; 0xC000 de paso: la X del texto, un ancho o una cuenta
	xor a			;752c
	out (c),a		;752d
	djnz barras_uno		;752f   ; barras_uno: Uno
	ret			;7531
barras_colores:		; Sus colores
	ld a,(00007h)		;7532   ; puerto del VDP para escribir
	ld c,a			;7535   ; en C
	ld b,007h		;7536
barras_color:		; Uno
	push bc			;7538
	ld hl,0b2cdh		;7539   ; tabla colores_de_barra
	ld b,010h		;753c
	otir		;753e   ; a la VRAM, B bytes
	pop bc			;7540
	djnz barras_color		;7541   ; barras_color: Uno
	ret			;7543
pinta_pelea:		; Atributos, colores, dibujos y suelo
	call atributos_pelea		;7544   ; atributos_pelea: Y, X y patron de todos los sprites de la pelea
	call lineas_pelea		;7547   ; lineas_pelea: Los colores por linea de los sprites de la pelea
	call dibujos_pelea		;754a   ; dibujos_pelea: Los dibujos
	call pinta_suelo		;754d   ; pinta_suelo: El suelo de la pelea, corrido segun la X de la sala
	ret			;7550
mueve_cuerpos:		; Mueve a ella y a lo que haya en el aire
	ld ix,0d064h		;7551   ; 0xD064 las cosas: tapa izquierda, o ella en la pelea
	call mueve_ella		;7555   ; mueve_ella: Suma sus velocidades
	ld ix,0d07ch		;7558   ; 0xD07C lo que lanza el robot
	ld b,01fh		;755c
mueve_cuerpo_1:		; Uno
	push bc			;755e
	ld a,(ix+000h)		;755f   ; +0x00 estado: bit 7, existe
	or a			;7562
	call m,mueve_cuerpo		;7563   ; mueve_cuerpo: Suma las velocidades de un cuerpo y lo quita si se sale
	pop bc			;7566
	ld de,00018h		;7567   ; un cuerpo: 0x18 bytes
	add ix,de		;756a   ; la siguiente
	djnz mueve_cuerpo_1		;756c   ; mueve_cuerpo_1: Uno
	ret			;756e
mueve_ella:		; Suma sus velocidades: 8 bits de fraccion
	ld l,(ix+005h)		;756f   ; +0x05 fraccion de X
	ld h,(ix+006h)		;7572   ; +0x06 X en la pantalla
	ld e,(ix+009h)		;7575   ; +0x09 velocidad en X (baja)
	ld d,(ix+00ah)		;7578   ; +0x0A velocidad en X (alta)
	add hl,de			;757b
	ld (ix+005h),l		;757c   ; +0x05 fraccion de X
	ld (ix+006h),h		;757f   ; +0x06 X en la pantalla
	ld d,000h		;7582
	ld e,h			;7584
	ld l,(ix+001h)		;7585   ; +0x01 X en la sala (baja)
	ld h,(ix+002h)		;7588   ; +0x02 X en la sala (alta)
	add hl,de			;758b
	ld (ix+001h),l		;758c   ; +0x01 X en la sala (baja)
	ld (ix+002h),h		;758f   ; +0x02 X en la sala (alta)
	ld l,(ix+003h)		;7592   ; +0x03 fraccion de Y
	ld h,(ix+004h)		;7595   ; +0x04 Y
	ld e,(ix+007h)		;7598   ; +0x07 velocidad en Y (baja)
	ld d,(ix+008h)		;759b   ; +0x08 velocidad en Y (alta)
	add hl,de			;759e
	ld (ix+003h),l		;759f   ; +0x03 fraccion de Y
	ld (ix+004h),h		;75a2   ; +0x04 Y
	ret			;75a5
mueve_cuerpo:		; Suma las velocidades de un cuerpo y lo quita si se sale
	ld l,(ix+005h)		;75a6   ; +0x05 fraccion de X
	ld h,(ix+001h)		;75a9   ; +0x01 X en la sala (baja)
	ld e,(ix+009h)		;75ac   ; +0x09 velocidad en X (baja)
	ld d,(ix+00ah)		;75af   ; +0x0A velocidad en X (alta)
	ld a,d			;75b2
	or a			;75b3
	ld a,(ix+002h)		;75b4   ; +0x02 X en la sala (alta)
	jp m,mueve_cuerpo_i		;75b7   ; mueve_cuerpo_i: Hacia la izquierda
	add hl,de			;75ba
	adc a,000h		;75bb
	jr mueve_cuerpo_2		;75bd   ; mueve_cuerpo_2: Donde queda en la pantalla
mueve_cuerpo_i:		; Hacia la izquierda
	add hl,de			;75bf
	ccf			;75c0
	sbc a,000h		;75c1
mueve_cuerpo_2:		; Donde queda en la pantalla
	ld (ix+005h),l		;75c3   ; +0x05 fraccion de X
	ld (ix+001h),h		;75c6   ; +0x01 X en la sala (baja)
	ld (ix+002h),a		;75c9   ; +0x02 X en la sala (alta)
	ld l,h			;75cc
	ld h,a			;75cd
	ld a,(0dc7bh)		;75ce   ; 0xDC7B X de lo que se ve de la sala
	ld e,a			;75d1
	ld d,000h		;75d2
	or a			;75d4
	sbc hl,de		;75d5
	ld a,h			;75d7
	or a			;75d8
	jr nz,quita_cuerpo		;75d9   ; quita_cuerpo: Se ha salido
	ld (ix+006h),l		;75db   ; +0x06 X en la pantalla
	ld l,(ix+003h)		;75de   ; +0x03 fraccion de Y
	ld h,(ix+004h)		;75e1   ; +0x04 Y
	ld e,(ix+007h)		;75e4   ; +0x07 velocidad en Y (baja)
	ld d,(ix+008h)		;75e7   ; +0x08 velocidad en Y (alta)
	ld a,d			;75ea
	or a			;75eb
	jp m,mueve_cuerpo_y		;75ec   ; mueve_cuerpo_y: Hacia arriba
	add hl,de			;75ef
	jr c,quita_cuerpo		;75f0   ; quita_cuerpo: Se ha salido
	ld (ix+003h),l		;75f2   ; +0x03 fraccion de Y
	ld (ix+004h),h		;75f5   ; +0x04 Y
	ret			;75f8
quita_cuerpo:		; Se ha salido: fuera
	xor a			;75f9
	ld (ix+000h),a		;75fa   ; +0x00 estado: bit 7, existe
	ret			;75fd
mueve_cuerpo_y:		; Hacia arriba
	add hl,de			;75fe
	jr nc,quita_cuerpo		;75ff   ; quita_cuerpo: Se ha salido
	ld (ix+003h),l		;7601   ; +0x03 fraccion de Y
	ld (ix+004h),h		;7604   ; +0x04 Y
	ret			;7607
atributos_pelea:		; Y, X y patron de todos los sprites de la pelea
	xor a			;7608
	ld (0dc77h),a		;7609   ; 0xDC77 patron de sprite
	ld hl,0f600h		;760c
	ld a,(0d479h)		;760f   ; 0xD479 pagina que se ve
	or a			;7612
	jr z,atributos_p2		;7613   ; atributos_p2: Prepara la escritura
	ld h,0e6h		;7615
atributos_p2:		; Prepara la escritura
	ld a,(00007h)		;7617   ; puerto del VDP para escribir
	ld c,a			;761a   ; en C
	call 04cbeh		;761b   ; vram_escribe_alta_ya: Lo mismo en los segundos 64 KB
	ld b,007h		;761e
atributos_p3:		; Las barras
	ld a,(0dc93h)		;7620   ; 0xDC93 linea en que empieza la pantalla
	out (c),a		;7623
	ld a,(0dc77h)		;7625   ; 0xDC77 patron de sprite
	add a,a			;7628
	add a,a			;7629
	add a,008h		;762a
	out (c),a		;762c
	ld a,(0dc77h)		;762e   ; 0xDC77 patron de sprite
	out (c),a		;7631
	xor a			;7633
	out (c),a		;7634
	ld a,(0dc77h)		;7636   ; 0xDC77 patron de sprite
	add a,004h		;7639
	ld (0dc77h),a		;763b   ; 0xDC77 patron de sprite
	djnz atributos_p3		;763e   ; atributos_p3: Las barras
	ld ix,0d064h		;7640   ; 0xD064 las cosas: tapa izquierda, o ella en la pelea
	ld b,020h		;7644
atributos_p4:		; Un cuerpo
	ld a,b			;7646
	ld (0c01ch),a		;7647   ; 0xC01C de paso: otra direccion
	push bc			;764a
	ld a,(ix+000h)		;764b   ; +0x00 estado: bit 7, existe
	or a			;764e
	call m,atributos_cuerpo		;764f   ; atributos_cuerpo: Los de un cuerpo
	call 04ccdh		;7652   ; banco_casa: Banco 3 en 0xA000, apuntado
	pop bc			;7655
	ld de,00018h		;7656   ; un cuerpo: 0x18 bytes
	add ix,de		;7659   ; la siguiente
	djnz atributos_p4		;765b   ; atributos_p4: Un cuerpo
	ld a,0d8h		;765d
	out (c),a		;765f
	call 04a3ah		;7661   ; gancho_entero: Gancho de la interrupcion
	ret			;7664
atributos_cuerpo:		; Los de un cuerpo
	ld a,00dh		;7665   ; banco 0x0D
	call 04cc4h		;7667   ; su fotograma: numero de piezas, caja y piezas
	ld l,(ix+011h)		;766a   ; +0x11 que fotograma
	ld h,000h		;766d   ; el indice, en 16 bits
	add hl,hl			;766f
	ld e,(ix+00fh)		;7670   ; +0x0F lista de fotogramas (baja)
	ld d,(ix+010h)		;7673   ; +0x10 lista de fotogramas (alta)
	add hl,de			;7676
	ld a,(hl)			;7677
	ld (ix+013h),a		;7678   ; +0x13 fotograma puesto (baja)
	inc hl			;767b
	ld a,(hl)			;767c
	ld (ix+014h),a		;767d   ; +0x14 fotograma puesto (alta)
	inc (ix+012h)		;7680   ; +0x12 cuenta
	ld l,(ix+013h)		;7683   ; +0x13 fotograma puesto (baja)
	ld h,(ix+014h)		;7686   ; +0x14 fotograma puesto (alta)
	ld b,(hl)			;7689
	inc hl			;768a
	ld a,(hl)			;768b
	ld (ix+00ch),a		;768c   ; +0x0C caja: izquierda
	inc hl			;768f
	ld a,(hl)			;7690
	ld (ix+00bh),a		;7691   ; +0x0B caja: arriba
	inc hl			;7694
	ld a,(hl)			;7695
	ld (ix+00eh),a		;7696   ; +0x0E caja: derecha
	inc hl			;7699
	ld a,(hl)			;769a
	ld (ix+00dh),a		;769b   ; +0x0D caja: abajo
	inc hl			;769e
	push hl			;769f
	pop iy		;76a0
atributos_c2:		; Una pieza
	ld a,(0c01ch)		;76a2   ; 0xC01C de paso: otra direccion
	cp 020h		;76a5
	jr nz,atributos_c3		;76a7   ; ella, recien golpeada, parpadea
	ld a,(0dc76h)		;76a9   ; 0xDC76 vueltas sin que le den
	and 001h		;76ac
	jr z,atributos_c3		;76ae   ; atributos_c3: Y
	ld a,(0dc93h)		;76b0   ; 64 lineas mas arriba: no se ve
	sub 040h		;76b3
	out (c),a		;76b5
	jr atributos_c4		;76b7   ; atributos_c4: X y patron
atributos_c3:		; Y
	ld a,(ix+004h)		;76b9   ; +0x04 Y
	add a,(iy+003h)		;76bc   ; +0x03 Y de la pieza
	out (c),a		;76bf
atributos_c4:		; X y patron
	ld a,(ix+006h)		;76c1   ; +0x06 X en la pantalla
	add a,(iy+002h)		;76c4   ; +0x02 X de la pieza
	out (c),a		;76c7
	ld a,(0dc77h)		;76c9   ; 0xDC77 patron de sprite
	out (c),a		;76cc
	add a,004h		;76ce
	ld (0dc77h),a		;76d0   ; 0xDC77 patron de sprite
	xor a			;76d3
	out (c),a		;76d4
	ld de,00004h		;76d6
	add iy,de		;76d9   ; la siguiente
	djnz atributos_c2		;76db   ; atributos_c2: Una pieza
	ret			;76dd
lineas_pelea:		; Los colores por linea de los sprites de la pelea
	ld hl,0f470h		;76de
	ld a,(0d479h)		;76e1   ; 0xD479 pagina que se ve
	or a			;76e4
	jr z,lineas_p2		;76e5   ; lineas_p2: Prepara la escritura
	ld h,0e4h		;76e7
lineas_p2:		; Prepara la escritura
	ld a,(00007h)		;76e9   ; puerto del VDP para escribir
	ld c,a			;76ec   ; en C
	call 04cbeh		;76ed   ; vram_escribe_alta_ya: Lo mismo en los segundos 64 KB
	ld ix,0d064h		;76f0   ; 0xD064 las cosas: tapa izquierda, o ella en la pelea
	ld b,020h		;76f4
lineas_p3:		; Un cuerpo
	push bc			;76f6
	ld a,(ix+000h)		;76f7   ; +0x00 estado: bit 7, existe
	or a			;76fa
	call m,lineas_cuerpo		;76fb   ; lineas_cuerpo: Los de un cuerpo
	pop bc			;76fe
	ld de,00018h		;76ff   ; un cuerpo: 0x18 bytes
	add ix,de		;7702   ; la siguiente
	djnz lineas_p3		;7704   ; lineas_p3: Un cuerpo
	call 04ccdh		;7706   ; banco_casa: Banco 3 en 0xA000, apuntado
	call 04a3ah		;7709   ; gancho_entero: Gancho de la interrupcion
	ret			;770c
lineas_cuerpo:		; Los de un cuerpo
	ld l,(ix+013h)		;770d   ; +0x13 fotograma puesto (baja)
	ld h,(ix+014h)		;7710   ; +0x14 fotograma puesto (alta)
	ld a,00dh		;7713   ; banco 0x0D
	call 04cc4h		;7715   ; pon_banco: Banco A en 0xA000, apuntado
	ld b,(hl)			;7718
	inc hl			;7719
	inc hl			;771a
	inc hl			;771b
	inc hl			;771c
	inc hl			;771d
	push hl			;771e
	pop iy		;771f
lineas_c2:		; Una pieza
	push bc			;7721
	ld a,00dh		;7722   ; banco 0x0D
	call 04cc4h		;7724   ; pon_banco: Banco A en 0xA000, apuntado
	ld l,(iy+000h)		;7727   ; +0x00 direccion del sprite (baja)
	ld h,(iy+001h)		;772a   ; +0x01 direccion del sprite (alta)
	ld de,00020h		;772d
	add hl,de			;7730
	ld a,h			;7731
	cp 0c0h		;7732   ; pasa de 0xC000? entonces es del banco 0x0B
	ld a,00ah		;7734   ; banco 0x0A
	jr c,lineas_c3		;7736   ; lineas_c3: Los manda
	ld a,h			;7738
	sub 020h		;7739   ; 8 KB menos
	ld h,a			;773b
	ld a,00bh		;773c   ; banco 0x0B
lineas_c3:		; Los manda
	call 04cc4h		;773e   ; pon_banco: Banco A en 0xA000, apuntado
	ld b,010h		;7741
	otir		;7743   ; a la VRAM, B bytes
	pop bc			;7745
	ld de,00004h		;7746
	add iy,de		;7749   ; la siguiente
	djnz lineas_c2		;774b   ; lineas_c2: Una pieza
	ret			;774d
dibujos_pelea:		; Los dibujos: las dos barras y los cuerpos
	ld hl,0f800h		;774e
	ld a,(0d479h)		;7751   ; 0xD479 pagina que se ve
	or a			;7754
	jr z,dibujos_p2		;7755   ; dibujos_p2: Prepara la escritura
	ld h,0e8h		;7757
dibujos_p2:		; Prepara la escritura
	ld a,(00007h)		;7759   ; puerto del VDP para escribir
	ld c,a			;775c   ; en C
	call 04cbeh		;775d   ; vram_escribe_alta_ya: Lo mismo en los segundos 64 KB
	ld b,00eh		;7760   ; catorce tramos de ocho
	ld d,008h		;7762
barra_tramo:		; Un tramo: ella arriba, el robot abajo
	push bc			;7764
	ld a,(0d8c2h)		;7765   ; 0xD8C2 energia
	cp d			;7768
	ld e,0ffh		;7769
	call c,barra_resto		;776b   ; barra_resto: El ultimo tramo, a medias
	ld b,007h		;776e
barra_a:		; Siete lineas
	out (c),e		;7770
	djnz barra_a		;7772   ; barra_a: Siete lineas
	xor a			;7774
	out (c),a		;7775
	ld a,(0dc94h)		;7777   ; 0xDC94 energia del robot
	cp d			;777a
	ld e,0ffh		;777b
	call c,barra_resto		;777d   ; barra_resto: El ultimo tramo, a medias
	ld b,007h		;7780
barra_b:		; Siete lineas
	out (c),e		;7782
	djnz barra_b		;7784   ; barra_b: Siete lineas
	xor a			;7786
	out (c),a		;7787
	pop bc			;7789
	ld a,d			;778a
	add a,008h		;778b
	ld d,a			;778d
	djnz barra_tramo		;778e   ; barra_tramo: Un tramo
	jr dibujos_p3		;7790   ; dibujos_p3: Los cuerpos
barra_resto:		; El ultimo tramo, a medias
	add a,008h		;7792
	sub d			;7794
	jr z,barra_vacia		;7795   ; barra_vacia: Vacio
	cp 008h		;7797
	jr nc,barra_vacia		;7799   ; barra_vacia: Vacio
	ld b,a			;779b
	xor a			;779c
barra_resto_1:		; Un punto menos
	scf			;779d
	rra			;779e
	djnz barra_resto_1		;779f   ; barra_resto_1: Un punto menos
	ld e,a			;77a1
	ret			;77a2
barra_vacia:		; Vacio
	xor a			;77a3
	ld e,a			;77a4
	ret			;77a5
dibujos_p3:		; Los cuerpos
	ld ix,0d064h		;77a6   ; 0xD064 las cosas: tapa izquierda, o ella en la pelea
	ld b,020h		;77aa
dibujos_p4:		; Un cuerpo
	push bc			;77ac
	ld a,(ix+000h)		;77ad   ; +0x00 estado: bit 7, existe
	or a			;77b0
	call m,dibujos_cuerpo		;77b1   ; dibujos_cuerpo: Los de un cuerpo
	call 04ccdh		;77b4   ; banco_casa: Banco 3 en 0xA000, apuntado
	pop bc			;77b7
	ld de,00018h		;77b8   ; un cuerpo: 0x18 bytes
	add ix,de		;77bb   ; la siguiente
	djnz dibujos_p4		;77bd   ; dibujos_p4: Un cuerpo
	call 04a3ah		;77bf   ; gancho_entero: Gancho de la interrupcion
	ret			;77c2
dibujos_cuerpo:		; Los de un cuerpo
	ld a,00dh		;77c3   ; banco 0x0D
	call 04cc4h		;77c5   ; pon_banco: Banco A en 0xA000, apuntado
	ld l,(ix+013h)		;77c8   ; +0x13 fotograma puesto (baja)
	ld h,(ix+014h)		;77cb   ; +0x14 fotograma puesto (alta)
	ld b,(hl)			;77ce
	inc hl			;77cf
	inc hl			;77d0
	inc hl			;77d1
	inc hl			;77d2
	inc hl			;77d3
	push hl			;77d4
	pop iy		;77d5
dibujos_c2:		; Una pieza
	push bc			;77d7
	ld a,00dh		;77d8   ; banco 0x0D
	call 04cc4h		;77da   ; pon_banco: Banco A en 0xA000, apuntado
	ld a,(ix+011h)		;77dd   ; +0x11 que fotograma
	and 001h		;77e0
	ld b,a			;77e2
	ld l,(iy+000h)		;77e3   ; +0x00 direccion del sprite (baja)
	ld h,(iy+001h)		;77e6   ; +0x01 direccion del sprite (alta)
	ld a,h			;77e9
	cp 0c0h		;77ea   ; pasa de 0xC000? entonces es del banco 0x0B
	ld a,00ah		;77ec   ; banco 0x0A
	jr c,dibujos_c3		;77ee   ; dibujos_c3: La copia y monta su espejo
	ld a,h			;77f0
	sub 020h		;77f1   ; 8 KB menos
	ld h,a			;77f3
	ld a,00bh		;77f4   ; banco 0x0B
dibujos_c3:		; La copia y monta su espejo
	call 04cc4h		;77f6   ; pon_banco: Banco A en 0xA000, apuntado
	push bc			;77f9
	ld de,0c01fh		;77fa   ; 0xC01F la casilla montada (32 bytes)
	ld bc,00020h		;77fd
	ldir		;7800
	call espejo_sprite_2		;7802   ; espejo_sprite_2: El espejo, como 63D7
	pop bc			;7805
	ld a,b			;7806
	ld b,020h		;7807
	or a			;7809
	ld hl,0c01fh		;780a   ; 0xC01F la casilla montada (32 bytes)
	jr z,dibujos_c4		;780d   ; dibujos_c4: La manda
	ld hl,0c03fh		;780f   ; 0xC03F sus cuatro colores, o el espejo
dibujos_c4:		; La manda
	otir		;7812   ; a la VRAM, B bytes
	pop bc			;7814
	ld de,00004h		;7815
	add iy,de		;7818   ; la siguiente
	djnz dibujos_c2		;781a   ; dibujos_c2: Una pieza
	ret			;781c
espejo_sprite_2:		; El espejo, como 63D7
	ld hl,0c01fh		;781d   ; 0xC01F la casilla montada (32 bytes)
	ld de,0c04fh		;7820   ; 0xC04F el sprite en espejo
	call gira_16_2		;7823   ; gira_16_2: Gira 16 bytes
	ld de,0c03fh		;7826   ; 0xC03F sus cuatro colores, o el espejo
	call gira_16_2		;7829   ; gira_16_2: Gira 16 bytes
	ret			;782c
gira_16_2:		; Gira 16 bytes
	ld b,010h		;782d
gira_byte_2:		; Uno
	ld c,(hl)			;782f
	srl c		;7830
	rla			;7832
	srl c		;7833
	rla			;7835
	srl c		;7836
	rla			;7838
	srl c		;7839
	rla			;783b
	srl c		;783c
	rla			;783e
	srl c		;783f
	rla			;7841
	srl c		;7842
	rla			;7844
	srl c		;7845
	rla			;7847
	ld (de),a			;7848
	inc hl			;7849
	inc de			;784a
	djnz gira_byte_2		;784b   ; gira_byte_2: Uno
	ret			;784d
pinta_suelo:		; El suelo de la pelea, corrido segun la X de la sala
	ld hl,0b43eh		;784e   ; tabla suelos
	ld a,(0d8a7h)		;7851   ; uno por robot
	add a,a			;7854
	ld e,a			;7855
	ld d,000h		;7856
	add hl,de			;7858
	ld e,(hl)			;7859   ; la palabra de la tabla
	inc hl			;785a
	ld d,(hl)			;785b
	ex de,hl			;785c
	ld a,(0dc7bh)		;785d   ; 0xDC7B X de lo que se ve de la sala
	and 00eh		;7860   ; de dos en dos puntos
	rrca			;7862
	ld e,a			;7863
	ld d,000h		;7864
	add hl,de			;7866
	push hl			;7867
	ld hl,07c00h		;7868
	ld a,(0d479h)		;786b   ; 0xD479 pagina que se ve
	or a			;786e
	jr nz,suelo_pon		;786f   ; suelo_pon: Ocho lineas
	ld hl,0fc00h		;7871
suelo_pon:		; Ocho lineas
	call 04cb8h		;7874   ; vram_escribe_ya: Deja solo la musica en la interrupcion y prepara la escritura en HL
	pop hl			;7877
	ld a,(00007h)		;7878   ; puerto del VDP para escribir
	ld c,a			;787b   ; en C
	ld b,008h		;787c
suelo_linea:		; Una
	push bc			;787e
	ld b,010h		;787f
suelo_trozo:		; 16 veces los mismos 16 puntos
	push bc			;7881
	push hl			;7882
	ld b,008h		;7883
	otir		;7885   ; a la VRAM, B bytes
	pop hl			;7887
	pop bc			;7888
	djnz suelo_trozo		;7889   ; suelo_trozo: 16 veces los mismos 16 puntos
	ld bc,0000fh		;788b
	add hl,bc			;788e   ; ocho puntos mas abajo
	pop bc			;788f
	djnz suelo_linea		;7890   ; suelo_linea: Una
	call 04a3ah		;7892   ; gancho_entero: Gancho de la interrupcion
	ret			;7895
ella_golpeada:		; Sale despedida
	ld ix,0d064h		;7896   ; 0xD064 las cosas: tapa izquierda, o ella en la pelea
	ld a,(0dc72h)		;789a   ; 0xDC72 le han dado (pelea: bit 0 cae, 1 vuela, 2 hacia que lado, 3 fuerte, 4 toca suelo)
	bit 1,a		;789d
	jr nz,golpeada_vuela		;789f   ; golpeada_vuela: Cae
	bit 2,a		;78a1
	ld hl,0fd12h		;78a3   ; a un lado
	jr z,golpeada_x		;78a6   ; golpeada_x: O al otro
	ld hl,002eeh		;78a8
golpeada_x:		; O al otro
	ld (ix+009h),l		;78ab   ; +0x09 velocidad en X (baja)
	ld (ix+00ah),h		;78ae   ; +0x0A velocidad en X (alta)
	bit 4,a		;78b1
	jr nz,golpeada_vuela		;78b3   ; golpeada_vuela: Cae
	ld a,(ix+004h)		;78b5   ; +0x04 Y
	or a			;78b8
	jp p,golpeada_ya		;78b9   ; golpeada_ya: Ya ha salido
	ld a,(0dc72h)		;78bc   ; 0xDC72 le han dado (pelea: bit 0 cae, 1 vuela, 2 hacia que lado, 3 fuerte, 4 toca suelo)
	bit 3,a		;78bf
	ld hl,0f830h		;78c1
	jr z,golpeada_y		;78c4   ; golpeada_y: Y hacia arriba
	ld hl,0f060h		;78c6
golpeada_y:		; Y hacia arriba
	ld (ix+007h),l		;78c9   ; +0x07 velocidad en Y (baja)
	ld (ix+008h),h		;78cc   ; +0x08 velocidad en Y (alta)
golpeada_ya:		; Ya ha salido
	ld a,(0dc72h)		;78cf   ; 0xDC72 le han dado (pelea: bit 0 cae, 1 vuela, 2 hacia que lado, 3 fuerte, 4 toca suelo)
	or 002h		;78d2
	ld (0dc72h),a		;78d4   ; 0xDC72 le han dado (pelea: bit 0 cae, 1 vuela, 2 hacia que lado, 3 fuerte, 4 toca suelo)
	ret			;78d7
golpeada_vuela:		; Cae
	ld l,(ix+007h)		;78d8   ; +0x07 velocidad en Y (baja)
	ld h,(ix+008h)		;78db   ; +0x08 velocidad en Y (alta)
	ld de,001e0h		;78de
	add hl,de			;78e1
	ld (ix+007h),l		;78e2   ; +0x07 velocidad en Y (baja)
	ld (ix+008h),h		;78e5   ; +0x08 velocidad en Y (alta)
	ld a,h			;78e8
	or a			;78e9
	jp m,golpeada_suelo		;78ea   ; golpeada_suelo: Toca el suelo?
	ld de,00bb8h		;78ed
	or a			;78f0
	sbc hl,de		;78f1
	jr c,golpeada_suelo		;78f3   ; golpeada_suelo: Toca el suelo?
	ld (ix+007h),e		;78f5   ; +0x07 velocidad en Y (baja)
	ld (ix+008h),d		;78f8   ; +0x08 velocidad en Y (alta)
golpeada_suelo:		; Toca el suelo?
	ld a,(ix+004h)		;78fb   ; +0x04 Y
	cp 0b7h		;78fe
	ret nz			;7900
	xor a			;7901
	ld (0dc72h),a		;7902   ; 0xDC72 le han dado (pelea: bit 0 cae, 1 vuela, 2 hacia que lado, 3 fuerte, 4 toca suelo)
	ld a,014h		;7905   ; y se levanta: 20 vueltas sin que le den
	ld (0dc76h),a		;7907   ; 0xDC76 vueltas sin que le den
	ret			;790a
turno_de_ella:		; Lo que hace ella en una vuelta de la pelea
	ld a,(0dc72h)		;790b   ; 0xDC72 le han dado (pelea: bit 0 cae, 1 vuela, 2 hacia que lado, 3 fuerte, 4 toca suelo)
	and 001h		;790e
	jr z,ella_libre		;7910   ; ella_libre: Si no la han golpeado
	call ella_golpeada		;7912   ; ella_golpeada: Sale despedida
	call golpes		;7915   ; golpes: Quien da a quien
	jr ella_mueve		;7918   ; ella_mueve: Se mueve y se pinta
ella_libre:		; Si no la han golpeado
	call golpes		;791a   ; golpes: Quien da a quien
	call 04cdah		;791d   ; lee_mando: Lee cursores, mando 1, espacio y GRAPH
	call ella_mando		;7920   ; ella_mando: Izquierda, derecha, salto y frenada
ella_mueve:		; Se mueve y se pinta
	call mueve_cuerpos		;7923   ; mueve_cuerpos: Mueve a ella y a lo que haya en el aire
	call topes		;7926   ; topes: El suelo, los bordes y el corrimiento de la sala
	call anima_ella		;7929   ; anima_ella: El fotograma de ella
	call pinta_pelea		;792c   ; pinta_pelea: Atributos, colores, dibujos y suelo
	ret			;792f
ella_mando:		; Izquierda, derecha, salto y frenada
	ld ix,0d064h		;7930   ; 0xD064 las cosas: tapa izquierda, o ella en la pelea
	ld a,(0d474h)		;7934   ; agachada no anda
	and 004h		;7937
	jr nz,ella_salta		;7939   ; ella_salta: Arriba
	ld a,(0d474h)		;793b   ; 0xD474 el mando: derecha, izquierda, abajo, arriba, B, A (bits 0 a 5)
	and 002h		;793e
	call nz,ella_izquierda		;7940   ; ella_izquierda: Acelera a la izquierda
	ld a,(0d474h)		;7943   ; 0xD474 el mando: derecha, izquierda, abajo, arriba, B, A (bits 0 a 5)
	and 001h		;7946
	call nz,ella_derecha		;7948   ; ella_derecha: Acelera a la derecha
ella_salta:		; Arriba: salta
	ld a,(0d474h)		;794b   ; 0xD474 el mando: derecha, izquierda, abajo, arriba, B, A (bits 0 a 5)
	and 008h		;794e
	jr z,ella_no_salta		;7950   ; ella_no_salta: Ya no
	call ella_arriba		;7952   ; ella_arriba: Salta
	jr ella_en_aire		;7955   ; ella_en_aire: Si tiene velocidad en Y esta en el aire
ella_no_salta:		; Ya no: el salto no sube mas
	ld a,014h		;7957
	ld (0dc74h),a		;7959   ; 0xDC74 cuadros de salto
	ld a,(0dc75h)		;795c   ; 0xDC75 esta en el aire
	or a			;795f
	jr nz,ella_en_aire		;7960   ; ella_en_aire: Si tiene velocidad en Y esta en el aire
	ld (0dc73h),a		;7962   ; 0xDC73 ya ha saltado
ella_en_aire:		; Si tiene velocidad en Y esta en el aire
	ld a,(ix+007h)		;7965   ; +0x07 velocidad en Y (baja)
	or (ix+008h)		;7968   ; +0x08 velocidad en Y (alta)
	jr z,ella_frena		;796b   ; ella_frena: Si no aprieta nada, frena
	ld a,001h		;796d
	ld (0dc75h),a		;796f   ; 0xDC75 esta en el aire
	ld (0dc73h),a		;7972   ; 0xDC73 ya ha saltado
ella_frena:		; Si no aprieta nada, frena
	ld a,(0d474h)		;7975   ; 0xD474 el mando: derecha, izquierda, abajo, arriba, B, A (bits 0 a 5)
	and 004h		;7978
	jr nz,ella_frena_2		;797a   ; ella_frena_2: Un poco menos cada vuelta
	ld a,(0dc75h)		;797c   ; 0xDC75 esta en el aire
	ld b,a			;797f
	ld a,(0d474h)		;7980   ; 0xD474 el mando: derecha, izquierda, abajo, arriba, B, A (bits 0 a 5)
	and 003h		;7983
	or b			;7985
	jr nz,ella_pesa		;7986   ; ella_pesa: La gravedad
ella_frena_2:		; Un poco menos cada vuelta
	ld l,(ix+009h)		;7988   ; +0x09 velocidad en X (baja)
	ld a,(ix+00ah)		;798b   ; +0x0A velocidad en X (alta)
	ld h,a			;798e
	ld de,0ff88h		;798f
	or a			;7992
	jp p,ella_frena_3		;7993   ; ella_frena_3: Resta
	ld de,00078h		;7996
ella_frena_3:		; Resta
	add hl,de			;7999
	ld (ix+009h),l		;799a   ; +0x09 velocidad en X (baja)
	ld (ix+00ah),h		;799d   ; +0x0A velocidad en X (alta)
	ld a,h			;79a0
	or a			;79a1
	jr z,ella_frena_4		;79a2   ; ella_frena_4: Casi parada?
	cp 0ffh		;79a4   ; FFh: no hay, o se acaba
	jr nz,ella_pesa		;79a6   ; ella_pesa: La gravedad
ella_frena_4:		; Casi parada?
	ld a,l			;79a8
	or a			;79a9
	jp p,ella_frena_5		;79aa   ; ella_frena_5: Parada
	neg		;79ad   ; cambia de signo
ella_frena_5:		; Parada
	cp 079h		;79af
	jr nc,ella_pesa		;79b1   ; ella_pesa: La gravedad
	ld hl,00000h		;79b3
	ld (ix+009h),l		;79b6   ; +0x09 velocidad en X (baja)
	ld (ix+00ah),h		;79b9   ; +0x0A velocidad en X (alta)
ella_pesa:		; La gravedad: 1,875 puntos mas por vuelta
	ld l,(ix+007h)		;79bc   ; +0x07 velocidad en Y (baja)
	ld h,(ix+008h)		;79bf   ; +0x08 velocidad en Y (alta)
	ld de,001e0h		;79c2
	add hl,de			;79c5
	ld (ix+007h),l		;79c6   ; +0x07 velocidad en Y (baja)
	ld (ix+008h),h		;79c9   ; +0x08 velocidad en Y (alta)
	ld a,h			;79cc
	or a			;79cd
	jp m,ella_pesa_f		;79ce   ; hasta 11,7
	ld de,00bb8h		;79d1
	or a			;79d4
	sbc hl,de		;79d5
	jr c,ella_pesa_f		;79d7   ; ella_pesa_f: Listo
	ld (ix+007h),e		;79d9   ; +0x07 velocidad en Y (baja)
	ld (ix+008h),d		;79dc   ; +0x08 velocidad en Y (alta)
ella_pesa_f:		; Listo
	ret			;79df
ella_derecha:		; Acelera a la derecha; en el aire, la mitad
	ld l,(ix+009h)		;79e0   ; +0x09 velocidad en X (baja)
	ld h,(ix+00ah)		;79e3   ; +0x0A velocidad en X (alta)
	ld de,00078h		;79e6
	ld a,(0dc75h)		;79e9   ; 0xDC75 esta en el aire
	or a			;79ec
	jr z,ella_derecha_2		;79ed   ; ella_derecha_2: Si iba al reves, el doble
	ld de,0003ch		;79ef
ella_derecha_2:		; Si iba al reves, el doble
	add hl,de			;79f2
	or a			;79f3
	jr nz,ella_derecha_3		;79f4   ; ella_derecha_3: Hasta 3,9 puntos por vuelta
	ld a,h			;79f6
	or a			;79f7
	jp p,ella_derecha_3		;79f8   ; ella_derecha_3: Hasta 3,9 puntos por vuelta
	ld de,00078h		;79fb
	add hl,de			;79fe
ella_derecha_3:		; Hasta 3,9 puntos por vuelta
	ld (ix+009h),l		;79ff   ; +0x09 velocidad en X (baja)
	ld (ix+00ah),h		;7a02   ; +0x0A velocidad en X (alta)
	ld a,h			;7a05
	or a			;7a06
	jp m,ella_derecha_f		;7a07   ; ella_derecha_f: Listo
	ld de,003e8h		;7a0a
	or a			;7a0d
	sbc hl,de		;7a0e
	jr c,ella_derecha_f		;7a10   ; ella_derecha_f: Listo
	ld (ix+009h),e		;7a12   ; +0x09 velocidad en X (baja)
	ld (ix+00ah),d		;7a15   ; +0x0A velocidad en X (alta)
ella_derecha_f:		; Listo
	ret			;7a18
ella_izquierda:		; Acelera a la izquierda
	ld l,(ix+009h)		;7a19   ; +0x09 velocidad en X (baja)
	ld h,(ix+00ah)		;7a1c   ; +0x0A velocidad en X (alta)
	ld de,0ff88h		;7a1f
	ld a,(0dc75h)		;7a22   ; 0xDC75 esta en el aire
	or a			;7a25
	jr z,ella_izquierda_2		;7a26   ; ella_izquierda_2: Si iba al reves, el doble
	ld de,0ffc4h		;7a28
ella_izquierda_2:		; Si iba al reves, el doble
	add hl,de			;7a2b
	or a			;7a2c
	jr nz,ella_izquierda_3		;7a2d   ; ella_izquierda_3: Hasta 3,9 puntos por vuelta
	ld a,h			;7a2f
	or a			;7a30
	jp m,ella_izquierda_3		;7a31   ; ella_izquierda_3: Hasta 3,9 puntos por vuelta
	ld de,0ff88h		;7a34
	add hl,de			;7a37
ella_izquierda_3:		; Hasta 3,9 puntos por vuelta
	ld (ix+009h),l		;7a38   ; +0x09 velocidad en X (baja)
	ld (ix+00ah),h		;7a3b   ; +0x0A velocidad en X (alta)
	ld a,h			;7a3e
	or a			;7a3f
	jp p,ella_izquierda_f		;7a40   ; ella_izquierda_f: Listo
	ld de,0fc18h		;7a43
	or a			;7a46
	sbc hl,de		;7a47
	jr nc,ella_izquierda_f		;7a49   ; ella_izquierda_f: Listo
	ld (ix+009h),e		;7a4b   ; +0x09 velocidad en X (baja)
	ld (ix+00ah),d		;7a4e   ; +0x0A velocidad en X (alta)
ella_izquierda_f:		; Listo
	ret			;7a51
ella_arriba:		; Salta: la velocidad depende del nivel de salto
	ld a,(0dc73h)		;7a52   ; 0xDC73 ya ha saltado
	or a			;7a55
	jr nz,ella_arriba_2		;7a56   ; ella_arriba_2: Mientras se aprieta sube mas, hasta 20 vueltas
	ld a,(0d8c4h)		;7a58   ; 0xD8C4 nivel de salto
	add a,a			;7a5b
	ld l,a			;7a5c
	ld h,000h		;7a5d   ; el indice, en 16 bits
	ld de,0b6a2h		;7a5f   ; tabla velocidad_de_salto
	add hl,de			;7a62   ; la entrada que toca
	ld a,(hl)			;7a63   ; lo que pone la tabla
	ld (ix+007h),a		;7a64   ; +0x07 velocidad en Y (baja)
	inc hl			;7a67
	ld a,(hl)			;7a68
	ld (ix+008h),a		;7a69   ; +0x08 velocidad en Y (alta)
	ld a,010h		;7a6c   ; efecto 16: salto en la pelea
	call 04a58h		;7a6e   ; efecto: Calla el efecto que haya y pone el A
	xor a			;7a71
	ld (0dc74h),a		;7a72   ; 0xDC74 cuadros de salto
	jp ella_arriba_f		;7a75   ; ella_arriba_f: Listo
ella_arriba_2:		; Mientras se aprieta sube mas, hasta 20 vueltas
	ld a,(ix+008h)		;7a78   ; +0x08 velocidad en Y (alta)
	or a			;7a7b
	jp p,ella_arriba_f		;7a7c   ; ella_arriba_f: Listo
	ld a,(0dc74h)		;7a7f   ; 0xDC74 cuadros de salto
	cp 014h		;7a82
	jr z,ella_arriba_f		;7a84   ; ella_arriba_f: Listo
	inc a			;7a86
	ld (0dc74h),a		;7a87   ; 0xDC74 cuadros de salto
	ld l,(ix+007h)		;7a8a   ; +0x07 velocidad en Y (baja)
	ld h,(ix+008h)		;7a8d   ; +0x08 velocidad en Y (alta)
	ld de,0fef2h		;7a90
	add hl,de			;7a93
	ld (ix+007h),l		;7a94   ; +0x07 velocidad en Y (baja)
	ld (ix+008h),h		;7a97   ; +0x08 velocidad en Y (alta)
ella_arriba_f:		; Listo
	ret			;7a9a
anima_ella:		; El fotograma de ella
	ld ix,0d064h		;7a9b   ; 0xD064 las cosas: tapa izquierda, o ella en la pelea
	ld a,(0dc72h)		;7a9f   ; 0xDC72 le han dado (pelea: bit 0 cae, 1 vuela, 2 hacia que lado, 3 fuerte, 4 toca suelo)
	or a			;7aa2
	jr z,anima_mira		;7aa3   ; anima_mira: Bit 1, con la espada
	ld a,(ix+00ah)		;7aa5   ; +0x0A velocidad en X (alta)
	or a			;7aa8   ; golpeada: 3Ch o 3Dh
	ld a,03ch		;7aa9
	jp m,anima_golpe		;7aab   ; anima_golpe: Lo pone
	ld a,03dh		;7aae
anima_golpe:		; Lo pone
	ld (ix+011h),a		;7ab0   ; +0x11 que fotograma
	ret			;7ab3
anima_mira:		; Bit 1, con la espada; bit 0, mira a la izquierda
	ld a,(ix+011h)		;7ab4   ; +0x11 que fotograma
	ld (0c009h),a		;7ab7   ; 0xC009 de paso: capa, columna o fotograma
	ld b,002h		;7aba
	ld a,(0d8c6h)		;7abc   ; 0xD8C6 tiene la espada
	or a			;7abf
	jr nz,anima_mira_2		;7ac0   ; anima_mira_2: Hacia donde va
	ld b,000h		;7ac2
anima_mira_2:		; Hacia donde va
	ld (ix+011h),b		;7ac4   ; +0x11 que fotograma
	ld a,(0c009h)		;7ac7   ; 0xC009 de paso: capa, columna o fotograma
	and 001h		;7aca
	ld b,a			;7acc
	ld a,(ix+009h)		;7acd   ; +0x09 velocidad en X (baja)
	or (ix+00ah)		;7ad0   ; +0x0A velocidad en X (alta)
	jr z,anima_mira_3		;7ad3   ; anima_mira_3: Lo junta
	ld b,000h		;7ad5
	ld a,(ix+00ah)		;7ad7   ; +0x0A velocidad en X (alta)
	or a			;7ada
	jp p,anima_mira_3		;7adb   ; anima_mira_3: Lo junta
	ld b,001h		;7ade
anima_mira_3:		; Lo junta
	ld a,(ix+011h)		;7ae0   ; +0x11 que fotograma
	or b			;7ae3
	ld (ix+011h),a		;7ae4   ; +0x11 que fotograma
	ld a,(0c009h)		;7ae7   ; 0xC009 de paso: capa, columna o fotograma
	and 0fch		;7aea
	or (ix+011h)		;7aec   ; +0x11 que fotograma
	ld (ix+011h),a		;7aef   ; +0x11 que fotograma
	ld a,(0d474h)		;7af2   ; agachada
	and 004h		;7af5
	ld (0dc7dh),a		;7af7   ; 0xDC7D agachada
	ld a,(0dc7ah)		;7afa   ; le quedan vueltas a este?
	dec a			;7afd
	ld (0dc7ah),a		;7afe   ; 0xDC7A vueltas de este fotograma
	ret nz			;7b01
anima_sigue:		; El siguiente de la lista
	ld iy,(0dc78h)		;7b02   ; 0xDC78 por donde va la animacion
	inc iy		;7b06
	inc iy		;7b08
	inc iy		;7b0a
anima_mira_4:		; Que dice la lista
	ld (0dc78h),iy		;7b0c   ; 0xDC78 por donde va la animacion
	ld a,(iy+000h)		;7b10   ; FFh: salta
	cp 0ffh		;7b13   ; FFh: no hay, o se acaba
	jr z,anima_salta		;7b15   ; FEh: si se acaba de apretar A
	cp 0feh		;7b17
	jr z,anima_golpea		;7b19   ; anima_golpea: Golpe, o tajo con la espada
	cp 0fdh		;7b1b   ; FDh: B
	jr z,anima_patada		;7b1d   ; anima_patada: Patada
	cp 0fch		;7b1f   ; FCh: en el aire
	jr z,anima_aire		;7b21   ; anima_aire: En el aire?
	cp 0fbh		;7b23   ; FBh: agachada
	jr z,anima_agachada		;7b25   ; anima_agachada: Agachada?
	cp 0fah		;7b27   ; FAh: quieta
	jr z,anima_quieta		;7b29   ; anima_quieta: Quieta?
	cp 0f9h		;7b2b   ; F9h: ha andado ocho puntos
	jr z,anima_anda		;7b2d   ; anima_anda: Ha andado?
	ld a,(ix+011h)		;7b2f   ; si no, un fotograma
	and 003h		;7b32
	or (iy+000h)		;7b34   ; +0x00 fotograma u orden
	ld (ix+011h),a		;7b37   ; +0x11 que fotograma
	ld a,(iy+001h)		;7b3a   ; +0x01 vueltas, o a donde salta
	ld (0dc7ah),a		;7b3d   ; 0xDC7A vueltas de este fotograma
	ret			;7b40
anima_salta:		; Va a donde dice
	ld l,(iy+001h)		;7b41   ; +0x01 vueltas, o a donde salta
	ld h,(iy+002h)		;7b44   ; +0x02 a donde salta (alta)
	push hl			;7b47
	pop iy		;7b48
	jr anima_mira_4		;7b4a   ; anima_mira_4: Que dice la lista
anima_golpea:		; Golpe, o tajo con la espada
	ld a,(0d475h)		;7b4c   ; 0xD475 recien apretado
	and 020h		;7b4f
	jr z,anima_sigue		;7b51   ; anima_sigue: El siguiente de la lista
	ld a,(ix+011h)		;7b53   ; +0x11 que fotograma
	and 002h		;7b56
	ld a,00fh		;7b58
	jr z,anima_golpea_2		;7b5a   ; anima_golpea_2: Cada uno, con su sonido
	ld a,003h		;7b5c   ; efecto 3: golpe con la espada
anima_golpea_2:		; Cada uno, con su sonido
	call 04a58h		;7b5e   ; efecto: Calla el efecto que haya y pone el A
	jr anima_salta		;7b61   ; anima_salta: Va a donde dice
anima_patada:		; Patada
	ld a,(0d475h)		;7b63   ; 0xD475 recien apretado
	and 010h		;7b66
	jr z,anima_sigue		;7b68   ; anima_sigue: El siguiente de la lista
	ld a,012h		;7b6a   ; efecto 18: patada
	call 04a58h		;7b6c   ; efecto: Calla el efecto que haya y pone el A
	jr anima_salta		;7b6f   ; anima_salta: Va a donde dice
anima_aire:		; En el aire?
	ld a,(0dc75h)		;7b71   ; 0xDC75 esta en el aire
	or a			;7b74
	jr z,anima_sigue		;7b75   ; anima_sigue: El siguiente de la lista
	jr anima_salta		;7b77   ; anima_salta: Va a donde dice
anima_agachada:		; Agachada?
	ld a,(0dc7dh)		;7b79   ; 0xDC7D agachada
	or a			;7b7c
	jr z,anima_sigue		;7b7d   ; anima_sigue: El siguiente de la lista
	jr anima_salta		;7b7f   ; anima_salta: Va a donde dice
anima_quieta:		; Quieta?
	ld a,(ix+009h)		;7b81   ; +0x09 velocidad en X (baja)
	or (ix+00ah)		;7b84   ; +0x0A velocidad en X (alta)
	jp nz,anima_sigue		;7b87   ; anima_sigue: El siguiente de la lista
	jr anima_salta		;7b8a   ; anima_salta: Va a donde dice
anima_anda:		; Ha andado?
	ld a,(0dc7bh)		;7b8c   ; 0xDC7B X de lo que se ve de la sala
	add a,(ix+006h)		;7b8f   ; +0x06 X en la pantalla
	and 0f8h		;7b92
	cp (ix+015h)		;7b94   ; +0x15 X del ultimo paso dado
	jr z,anima_salta		;7b97   ; anima_salta: Va a donde dice
	ld (ix+015h),a		;7b99   ; +0x15 X del ultimo paso dado
	jp anima_sigue		;7b9c   ; anima_sigue: El siguiente de la lista

; ----------------------------------------------------------------------
; DATOS pasos_de_ella: Como se encadenan sus fotogramas en la pelea:
;   [fotograma, vueltas, 0] y ordenes [FFh-F9h, a donde salta]: siempre,
;   golpe, patada, salto, agachada, quieta, ha andado 8 puntos
;   0x7b9f..0x7c71  (210 bytes)
DATA_pasos_de_ella:
	defb 000h,001h,000h	; 7b9f
	defb 0feh,029h,07ch	; 7ba2
	defb 0fdh,04dh,07ch	; 7ba5
	defb 0fch,01ah,07ch	; 7ba8
	defb 0fbh,00bh,07ch	; 7bab
	defb 0fah,0f6h,07bh	; 7bae
	defb 0f9h,09fh,07bh	; 7bb1
	defb 004h,001h,000h	; 7bb4
	defb 0feh,029h,07ch	; 7bb7
	defb 0fdh,04dh,07ch	; 7bba
	defb 0fch,01ah,07ch	; 7bbd
	defb 0fbh,00bh,07ch	; 7bc0
	defb 0fah,0f6h,07bh	; 7bc3
	defb 0f9h,0b4h,07bh	; 7bc6
	defb 000h,001h,000h	; 7bc9
	defb 0feh,029h,07ch	; 7bcc
	defb 0fdh,04dh,07ch	; 7bcf
	defb 0fch,01ah,07ch	; 7bd2
	defb 0fbh,00bh,07ch	; 7bd5
	defb 0fah,0f6h,07bh	; 7bd8
	defb 0f9h,0c9h,07bh	; 7bdb
	defb 008h,001h,000h	; 7bde
	defb 0feh,029h,07ch	; 7be1
	defb 0fdh,04dh,07ch	; 7be4
	defb 0fch,01ah,07ch	; 7be7
	defb 0fbh,00bh,07ch	; 7bea
	defb 0fah,0f6h,07bh	; 7bed
	defb 0f9h,0deh,07bh	; 7bf0
	defb 0ffh,09fh,07bh	; 7bf3
	defb 000h,001h,000h	; 7bf6
	defb 0feh,029h,07ch	; 7bf9
	defb 0fdh,04dh,07ch	; 7bfc
	defb 0fch,01ah,07ch	; 7bff
	defb 0fbh,00bh,07ch	; 7c02
	defb 0fah,0f6h,07bh	; 7c05
	defb 0ffh,09fh,07bh	; 7c08
	defb 00ch,001h,000h	; 7c0b
	defb 0feh,035h,07ch	; 7c0e
	defb 0fdh,059h,07ch	; 7c11
	defb 0fbh,00bh,07ch	; 7c14
	defb 0ffh,09fh,07bh	; 7c17
	defb 010h,001h,000h	; 7c1a
	defb 0feh,041h,07ch	; 7c1d
	defb 0fdh,062h,07ch	; 7c20
	defb 0fch,01ah,07ch	; 7c23
	defb 0ffh,09fh,07bh	; 7c26
	defb 000h,001h,000h	; 7c29
	defb 014h,001h,000h	; 7c2c
	defb 018h,001h,000h	; 7c2f
	defb 0ffh,0f6h,07bh	; 7c32
	defb 00ch,001h,000h	; 7c35
	defb 024h,001h,000h	; 7c38
	defb 028h,001h,000h	; 7c3b
	defb 0ffh,00bh,07ch	; 7c3e
	defb 010h,001h,000h	; 7c41
	defb 030h,001h,000h	; 7c44
	defb 034h,001h,000h	; 7c47
	defb 0ffh,01ah,07ch	; 7c4a
	defb 000h,001h,000h	; 7c4d
	defb 01ch,001h,000h	; 7c50
	defb 020h,001h,000h	; 7c53
	defb 0ffh,0f6h,07bh	; 7c56
	defb 00ch,001h,000h	; 7c59
	defb 02ch,002h,000h	; 7c5c
	defb 0ffh,00bh,07ch	; 7c5f
	defb 010h,001h,000h	; 7c62
	defb 038h,002h,000h	; 7c65
	defb 0ffh,01ah,07ch	; 7c68
	defb 03ch,001h,000h	; 7c6b
	defb 0ffh,06bh,07ch	; 7c6e

; ======================================================================
; CODIGO 0x7c71..0x8000  (911 bytes)
; ======================================================================


topes:		; El suelo, los bordes y el corrimiento de la sala
	ld ix,0d064h		;7c71   ; 0xD064 las cosas: tapa izquierda, o ella en la pelea
	ld a,(ix+004h)		;7c75   ; el suelo: linea 0xB7
	cp 0b6h		;7c78
	jr c,topes_i		;7c7a   ; topes_i: A menos de 8 del borde izquierdo
	ld a,0b7h		;7c7c
	ld (ix+004h),a		;7c7e   ; +0x04 Y
	xor a			;7c81
	ld (ix+003h),a		;7c82   ; +0x03 fraccion de Y
	ld (ix+008h),a		;7c85   ; +0x08 velocidad en Y (alta)
	ld (ix+007h),a		;7c88   ; +0x07 velocidad en Y (baja)
	ld (0dc75h),a		;7c8b   ; 0xDC75 esta en el aire
topes_i:		; A menos de 8 del borde izquierdo: corre la sala
	ld a,(ix+006h)		;7c8e   ; +0x06 X en la pantalla
	sub 008h		;7c91
	jr nc,topes_d		;7c93   ; topes_d: A mas de 176
	ld b,a			;7c95
	ld a,(0dc7bh)		;7c96   ; 0xDC7B X de lo que se ve de la sala
	add a,b			;7c99
	jr c,topes_i2		;7c9a   ; topes_i2: Hasta 0
	xor a			;7c9c
	ld (ix+009h),a		;7c9d   ; +0x09 velocidad en X (baja)
	ld (ix+00ah),a		;7ca0   ; +0x0A velocidad en X (alta)
topes_i2:		; Hasta 0
	ld (0dc7bh),a		;7ca3   ; 0xDC7B X de lo que se ve de la sala
	ld (ix+006h),008h		;7ca6   ; +0x06 X en la pantalla
	jr topes_y		;7caa   ; topes_y: Si salta por encima de la linea 64, sube la pantalla
topes_d:		; A mas de 176: corre la sala
	ld a,(ix+006h)		;7cac   ; +0x06 X en la pantalla
	sub 0b0h		;7caf
	jr c,topes_y		;7cb1   ; topes_y: Si salta por encima de la linea 64, sube la pantalla
	ld b,a			;7cb3
	ld a,(0dc7bh)		;7cb4   ; 0xDC7B X de lo que se ve de la sala
	add a,b			;7cb7
	jr nc,topes_d2		;7cb8   ; topes_d2: Hasta 255
	xor a			;7cba
	ld (ix+009h),a		;7cbb   ; +0x09 velocidad en X (baja)
	ld (ix+00ah),a		;7cbe   ; +0x0A velocidad en X (alta)
	cpl			;7cc1
topes_d2:		; Hasta 255
	ld (0dc7bh),a		;7cc2   ; 0xDC7B X de lo que se ve de la sala
	ld (ix+006h),0b0h		;7cc5   ; +0x06 X en la pantalla
topes_y:		; Si salta por encima de la linea 64, sube la pantalla
	ld a,(ix+004h)		;7cc9   ; +0x04 Y
	cp 040h		;7ccc
	jr c,topes_y2		;7cce   ; topes_y2: La linea en que empieza la pantalla
	ld a,040h		;7cd0
topes_y2:		; La linea en que empieza la pantalla
	ld (0dc93h),a		;7cd2   ; 0xDC93 linea en que empieza la pantalla
	ld a,(0dc7bh)		;7cd5   ; 0xDC7B X de lo que se ve de la sala
	ld l,a			;7cd8
	ld h,000h		;7cd9   ; su X en la sala
	ld e,(ix+006h)		;7cdb   ; +0x06 X en la pantalla
	ld d,000h		;7cde
	add hl,de			;7ce0
	ld (ix+001h),l		;7ce1   ; +0x01 X en la sala (baja)
	ld (ix+002h),h		;7ce4   ; +0x02 X en la sala (alta)
	ld de,00018h		;7ce7   ; un cuerpo: 0x18 bytes
	ld b,020h		;7cea
topes_216:		; Ninguna Y puede ser 216: apagaria los sprites que siguen
	ld a,(ix+004h)		;7cec   ; +0x04 Y
	cp 0d8h		;7cef
	jr nz,topes_216b		;7cf1   ; topes_216b: Ni 217
	ld (ix+004h),0d7h		;7cf3   ; +0x04 Y
topes_216b:		; Ni 217
	cp 0d9h		;7cf7
	jr nz,topes_otro		;7cf9   ; topes_otro: El siguiente
	ld (ix+004h),0dah		;7cfb   ; +0x04 Y
topes_otro:		; El siguiente
	add ix,de		;7cff   ; la siguiente
	djnz topes_216		;7d01   ; topes_216: Ninguna Y puede ser 216
	ret			;7d03
golpes:		; Quien da a quien
	call 04ccdh		;7d04   ; banco_casa: Banco 3 en 0xA000, apuntado
	call golpe_robot		;7d07   ; golpe_robot: El cuerpo del robot, contra ella
	call golpe_suyo		;7d0a   ; golpe_suyo: El golpe de ella, contra el robot
	jp golpes_cosas		;7d0d   ; golpes_cosas: Lo que lanza el robot, contra ella
golpes_cosas:		; Lo que lanza el robot, contra ella
	ld ix,0d064h		;7d10   ; 0xD064 las cosas: tapa izquierda, o ella en la pelea
	ld iy,0d07ch		;7d14   ; 0xD07C lo que lanza el robot
	ld b,008h		;7d18
golpes_cosa:		; Uno
	push bc			;7d1a
	ld a,(iy+000h)		;7d1b   ; +0x00 estado: bit 7, existe
	or a			;7d1e
	call nz,golpe_cosa		;7d1f   ; golpe_cosa: Se tocan las dos cajas?
	pop bc			;7d22
	ld de,00018h		;7d23   ; un cuerpo: 0x18 bytes
	add iy,de		;7d26   ; la siguiente
	djnz golpes_cosa		;7d28   ; golpes_cosa: Uno
	ret			;7d2a
golpe_cosa:		; Se tocan las dos cajas?
	ld a,(0dc76h)		;7d2b   ; 0xDC76 vueltas sin que le den
	or a			;7d2e   ; es cero?
	ret nz			;7d2f
	ld a,(0dc72h)		;7d30   ; 0xDC72 le han dado (pelea: bit 0 cae, 1 vuela, 2 hacia que lado, 3 fuerte, 4 toca suelo)
	or a			;7d33   ; es cero?
	ret nz			;7d34
	ld a,(ix+004h)		;7d35   ; +0x04 Y
	add a,(ix+00bh)		;7d38   ; +0x0B caja: arriba
	ld b,a			;7d3b
	ld a,(iy+004h)		;7d3c   ; +0x04 Y
	add a,(iy+00dh)		;7d3f   ; arriba y abajo
	cp b			;7d42
	ret c			;7d43
	ld a,(ix+004h)		;7d44   ; +0x04 Y
	add a,(ix+00dh)		;7d47   ; +0x0D caja: abajo
	ld b,a			;7d4a
	ld a,(iy+004h)		;7d4b   ; +0x04 Y
	add a,(iy+00bh)		;7d4e   ; +0x0B caja: arriba
	cp b			;7d51
	ret nc			;7d52
	ld a,(ix+006h)		;7d53   ; +0x06 X en la pantalla
	add a,(ix+00ch)		;7d56   ; +0x0C caja: izquierda
	ld b,a			;7d59
	ld a,(iy+006h)		;7d5a   ; +0x06 X en la pantalla
	add a,(iy+00eh)		;7d5d   ; +0x0E caja: derecha
	cp b			;7d60   ; izquierda y derecha
	ret c			;7d61
	ld a,(ix+006h)		;7d62   ; +0x06 X en la pantalla
	add a,(ix+00eh)		;7d65   ; +0x0E caja: derecha
	ld b,a			;7d68
	ld a,(iy+006h)		;7d69   ; +0x06 X en la pantalla
	add a,(iy+00ch)		;7d6c   ; +0x0C caja: izquierda
	cp b			;7d6f
	ret nc			;7d70
	ld a,(iy+00ah)		;7d71   ; +0x0A velocidad en X (alta)
	or a			;7d74
	ld a,00dh		;7d75   ; de que lado viene
	jp p,golpe_cosa_da		;7d77   ; golpe_cosa_da: Le da
	ld a,009h		;7d7a
golpe_cosa_da:		; Le da
	ld (0dc72h),a		;7d7c   ; 0xDC72 le han dado (pelea: bit 0 cae, 1 vuela, 2 hacia que lado, 3 fuerte, 4 toca suelo)
	jp le_dan_pelea		;7d7f   ; le_dan_pelea: Le quita la energia que quite este robot
golpe_suyo:		; El golpe de ella, contra el robot
	xor a			;7d82
	ld (0d8e9h),a		;7d83   ; 0xD8E9 el golpe ha dado al robot
	ld hl,0d151h		;7d86   ; 0xD151 cuadros de chispa
	ld a,(hl)			;7d89   ; la chispa dura dos vueltas
	or a			;7d8a
	jr z,golpe_chispa_f		;7d8b   ; golpe_chispa_f: Fuera la chispa
	dec a			;7d8d
	ld (hl),a			;7d8e
	jr golpe_suyo_2		;7d8f   ; golpe_suyo_2: La caja del robot, segun su pose
golpe_chispa_f:		; Fuera la chispa
	xor a			;7d91
	ld (0d13ch),a		;7d92   ; 0xD13C la chispa del golpe
golpe_suyo_2:		; La caja del robot, segun su pose
	ld a,(0d8a7h)		;7d95   ; 0xD8A7 fase (0 a 5)
	add a,a			;7d98
	ld l,a			;7d99
	ld h,000h		;7d9a   ; el indice, en 16 bits
	ld de,0b6aeh		;7d9c   ; tabla cajas_de_robot
	add hl,de			;7d9f   ; la entrada que toca
	ld e,(hl)			;7da0   ; la palabra de la tabla
	inc hl			;7da1
	ld d,(hl)			;7da2
	ld a,(0dc81h)		;7da3   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	add a,a			;7da6
	add a,a			;7da7
	ld l,a			;7da8
	ld h,000h		;7da9   ; el indice, en 16 bits
	add hl,de			;7dab
	ld a,(hl)			;7dac
	ld (0dc86h),a		;7dad   ; 0xDC86 robot, caja: izquierda
	inc hl			;7db0
	ld a,(hl)			;7db1
	ld (0dc87h),a		;7db2   ; 0xDC87 robot, caja: arriba
	inc hl			;7db5
	ld a,(hl)			;7db6
	ld (0dc88h),a		;7db7   ; 0xDC88 robot, caja: derecha
	inc hl			;7dba
	ld a,(hl)			;7dbb
	ld (0dc89h),a		;7dbc   ; 0xDC89 robot, caja: abajo
	ld a,(0dc88h)		;7dbf   ; 0: en esa pose no se le puede dar
	or a			;7dc2   ; es cero?
	ret z			;7dc3
	ld a,(0dc89h)		;7dc4   ; 0xDC89 robot, caja: abajo
	or a			;7dc7   ; es cero?
	ret z			;7dc8
	ld ix,0d064h		;7dc9   ; 0xD064 las cosas: tapa izquierda, o ella en la pelea
	ld a,(ix+011h)		;7dcd   ; la caja del golpe, segun el fotograma
	add a,a			;7dd0
	add a,a			;7dd1
	ld l,a			;7dd2
	ld h,000h		;7dd3   ; el indice, en 16 bits
	ld de,0b6bah		;7dd5   ; tabla cajas_de_golpe
	add hl,de			;7dd8   ; la entrada que toca
	ld a,(hl)			;7dd9   ; lo que pone la tabla
	ld (0dc95h),a		;7dda   ; 0xDC95 golpe: izquierda
	inc hl			;7ddd
	ld a,(hl)			;7dde
	ld (0dc96h),a		;7ddf   ; 0xDC96 golpe: arriba
	inc hl			;7de2
	ld a,(hl)			;7de3
	ld (0dc97h),a		;7de4   ; 0xDC97 golpe: derecha
	inc hl			;7de7
	ld a,(hl)			;7de8
	ld (0dc98h),a		;7de9   ; 0xDC98 golpe: abajo
	ld a,(0dc97h)		;7dec   ; 0xDC97 golpe: derecha
	or a			;7def   ; es cero?
	ret z			;7df0   ; 0: ese fotograma no pega
	ld a,(0dc98h)		;7df1   ; 0xDC98 golpe: abajo
	or a			;7df4   ; es cero?
	ret z			;7df5
	ld l,(ix+001h)		;7df6   ; +0x01 X en la sala (baja)
	ld h,(ix+002h)		;7df9   ; +0x02 X en la sala (alta)
	push hl			;7dfc
	ld d,000h		;7dfd
	ld a,(0dc95h)		;7dff   ; 0xDC95 golpe: izquierda
	ld e,a			;7e02
	add hl,de			;7e03
	ld (0c01ch),hl		;7e04   ; 0xC01C de paso: otra direccion
	pop hl			;7e07
	ld d,000h		;7e08
	ld a,(0dc97h)		;7e0a   ; 0xDC97 golpe: derecha
	ld e,a			;7e0d
	add hl,de			;7e0e
	push hl			;7e0f
	ld hl,(0dc7eh)		;7e10   ; 0xDC7E X del robot
	ld a,(0dc86h)		;7e13   ; 0xDC86 robot, caja: izquierda
	ld e,a			;7e16
	ld d,000h		;7e17
	add hl,de			;7e19
	ld (0c01ah),hl		;7e1a   ; 0xC01A de paso: una direccion
	ex de,hl			;7e1d
	pop hl			;7e1e
	or a			;7e1f
	sbc hl,de		;7e20   ; se tocan a lo ancho?
	ret c			;7e22
	ld hl,(0dc7eh)		;7e23   ; 0xDC7E X del robot
	ld a,(0dc88h)		;7e26   ; 0xDC88 robot, caja: derecha
	ld e,a			;7e29
	ld d,000h		;7e2a
	add hl,de			;7e2c
	ld de,(0c01ch)		;7e2d   ; 0xC01C de paso: otra direccion
	sbc hl,de		;7e31
	ret c			;7e33
	ld c,(ix+004h)		;7e34   ; +0x04 Y
	ld a,(0dc98h)		;7e37   ; 0xDC98 golpe: abajo
	add a,c			;7e3a
	ld c,a			;7e3b
	ld a,(0dc80h)		;7e3c   ; 0xDC80 Y del robot
	ld b,a			;7e3f
	ld a,(0dc87h)		;7e40   ; 0xDC87 robot, caja: arriba
	add a,b			;7e43
	ld (0c008h),a		;7e44   ; 0xC008 de paso: hay espejo, Y o letras ya puestas
	cp c			;7e47   ; y a lo alto?
	ret nc			;7e48
	ld c,(ix+004h)		;7e49   ; +0x04 Y
	ld a,(0dc96h)		;7e4c   ; 0xDC96 golpe: arriba
	add a,c			;7e4f
	ld (0c009h),a		;7e50   ; 0xC009 de paso: capa, columna o fotograma
	ld c,a			;7e53
	ld a,(0dc80h)		;7e54   ; 0xDC80 Y del robot
	ld b,a			;7e57
	ld a,(0dc89h)		;7e58   ; 0xDC89 robot, caja: abajo
	add a,b			;7e5b
	cp c			;7e5c
	ret c			;7e5d
	jp da_al_robot		;7e5e   ; da_al_robot: Le da
golpe_robot:		; El cuerpo del robot, contra ella
	ld a,(0dc76h)		;7e61   ; 0xDC76 vueltas sin que le den
	or a			;7e64
	jr z,golpe_robot_2		;7e65   ; golpe_robot_2: Si se le puede dar
	dec a			;7e67
	ld (0dc76h),a		;7e68   ; 0xDC76 vueltas sin que le den
	ret			;7e6b
golpe_robot_2:		; Si se le puede dar
	ld a,(0dc72h)		;7e6c   ; 0xDC72 le han dado (pelea: bit 0 cae, 1 vuela, 2 hacia que lado, 3 fuerte, 4 toca suelo)
	or a			;7e6f   ; es cero?
	ret nz			;7e70
	ld ix,0d064h		;7e71   ; 0xD064 las cosas: tapa izquierda, o ella en la pelea
	ld a,(0dc88h)		;7e75   ; 0xDC88 robot, caja: derecha
	or a			;7e78   ; es cero?
	ret z			;7e79
	ld a,(0dc89h)		;7e7a   ; la caja de ella
	or a			;7e7d   ; es cero?
	ret z			;7e7e
	ld l,(ix+001h)		;7e7f   ; +0x01 X en la sala (baja)
	ld h,(ix+002h)		;7e82   ; +0x02 X en la sala (alta)
	push hl			;7e85
	ld d,000h		;7e86
	ld e,(ix+00ch)		;7e88   ; +0x0C caja: izquierda
	add hl,de			;7e8b
	ld (0c01ch),hl		;7e8c   ; 0xC01C de paso: otra direccion
	pop hl			;7e8f
	ld d,000h		;7e90
	ld e,(ix+00eh)		;7e92   ; +0x0E caja: derecha
	add hl,de			;7e95
	push hl			;7e96
	ld hl,(0dc7eh)		;7e97   ; 0xDC7E X del robot
	ld a,(0dc86h)		;7e9a   ; 0xDC86 robot, caja: izquierda
	ld e,a			;7e9d
	ld d,000h		;7e9e
	add hl,de			;7ea0
	ex de,hl			;7ea1
	pop hl			;7ea2
	or a			;7ea3
	sbc hl,de		;7ea4   ; a lo ancho
	ret c			;7ea6
	ld hl,(0dc7eh)		;7ea7   ; 0xDC7E X del robot
	ld a,(0dc88h)		;7eaa   ; 0xDC88 robot, caja: derecha
	ld e,a			;7ead
	ld d,000h		;7eae
	add hl,de			;7eb0
	ld de,(0c01ch)		;7eb1   ; 0xC01C de paso: otra direccion
	sbc hl,de		;7eb5
	ret c			;7eb7
	ld a,(ix+004h)		;7eb8   ; +0x04 Y
	ld c,(ix+00dh)		;7ebb   ; +0x0D caja: abajo
	add a,c			;7ebe
	ld c,a			;7ebf
	ld a,(0dc80h)		;7ec0   ; 0xDC80 Y del robot
	ld b,a			;7ec3
	ld a,(0dc87h)		;7ec4   ; 0xDC87 robot, caja: arriba
	add a,b			;7ec7
	cp c			;7ec8
	ret nc			;7ec9   ; a lo alto
	ld a,(ix+004h)		;7eca   ; +0x04 Y
	ld c,(ix+00bh)		;7ecd   ; +0x0B caja: arriba
	add a,c			;7ed0
	ld c,a			;7ed1
	ld a,(0dc80h)		;7ed2   ; 0xDC80 Y del robot
	ld b,a			;7ed5
	ld a,(0dc89h)		;7ed6   ; 0xDC89 robot, caja: abajo
	add a,b			;7ed9
	cp c			;7eda
	ret c			;7edb
	ld hl,(0c01ch)		;7edc   ; de que lado queda
	ld de,00008h		;7edf
	add hl,de			;7ee2
	push hl			;7ee3
	ld a,(0dc86h)		;7ee4   ; 0xDC86 robot, caja: izquierda
	ld b,a			;7ee7
	ld a,(0dc88h)		;7ee8   ; 0xDC88 robot, caja: derecha
	sub b			;7eeb
	srl a		;7eec
	ld b,a			;7eee
	ld a,(0dc86h)		;7eef   ; 0xDC86 robot, caja: izquierda
	add a,b			;7ef2
	ld e,a			;7ef3
	ld d,000h		;7ef4
	ld hl,(0dc7eh)		;7ef6   ; 0xDC7E X del robot
	add hl,de			;7ef9
	ex de,hl			;7efa
	pop hl			;7efb
	or a			;7efc
	sbc hl,de		;7efd
	ld a,00dh		;7eff
	jr nc,golpe_robot_da		;7f01   ; golpe_robot_da: Le da
	ld a,009h		;7f03
golpe_robot_da:		; Le da
	ld (0dc72h),a		;7f05   ; 0xDC72 le han dado (pelea: bit 0 cae, 1 vuela, 2 hacia que lado, 3 fuerte, 4 toca suelo)
le_dan_pelea:		; Le quita la energia que quite este robot
	ld a,014h		;7f08   ; efecto 20: le da el robot
	call 04a58h		;7f0a   ; efecto: Calla el efecto que haya y pone el A
	ld a,(0dd69h)		;7f0d   ; 0xDD69 energia que quita el robot
	ld b,a			;7f10
	ld a,(0d8c2h)		;7f11   ; 0xD8C2 energia
	sub b			;7f14
	jr nc,le_dan_pelea_2		;7f15   ; le_dan_pelea_2: Se ha quedado sin nada?
	xor a			;7f17
le_dan_pelea_2:		; Se ha quedado sin nada?
	ld (0d8c2h),a		;7f18   ; 0xD8C2 energia
	or a			;7f1b
	ret nz			;7f1c
	ld a,001h		;7f1d
	ld (0d062h),a		;7f1f   ; 0xD062 como acaba: 0 sigue, 1 muerta, 2 fase hecha
	ret			;7f22
da_al_robot:		; Le da: chispa y energia
	ld a,016h		;7f23   ; efecto 22: golpe al robot
	call 04a58h		;7f25   ; efecto: Calla el efecto que haya y pone el A
	ld a,080h		;7f28
	ld (0d13ch),a		;7f2a   ; 0xD13C la chispa del golpe
	ld a,08dh		;7f2d
	ld (0d14bh),a		;7f2f   ; 0xD14B la chispa: fotogramas
	ld a,0adh		;7f32
	ld (0d14ch),a		;7f34   ; 0xD14C la chispa: fotogramas (alta)
	ld a,002h		;7f37
	ld (0d151h),a		;7f39   ; 0xD151 cuadros de chispa
	ld hl,(0c01ch)		;7f3c   ; 0xC01C de paso: otra direccion
	ld de,(0c01ah)		;7f3f   ; 0xC01A de paso: una direccion
	push hl			;7f43
	or a			;7f44
	sbc hl,de		;7f45   ; la chispa, entre los dos
	pop hl			;7f47
	jr nc,chispa_x		;7f48   ; chispa_x: Su X
	ex de,hl			;7f4a
chispa_x:		; Su X
	ld a,l			;7f4b
	ld (0d13dh),a		;7f4c   ; 0xD13D la chispa: X
	ld a,h			;7f4f
	ld (0d13eh),a		;7f50   ; 0xD13E la chispa: X (alta)
	ld a,(0c009h)		;7f53   ; 0xC009 de paso: capa, columna o fotograma
	ld c,a			;7f56
	ld a,(0c008h)		;7f57   ; 0xC008 de paso: hay espejo, Y o letras ya puestas
	cp c			;7f5a
	jr nc,chispa_y		;7f5b   ; chispa_y: Su Y
	ld a,c			;7f5d
chispa_y:		; Su Y
	ld (0d140h),a		;7f5e   ; 0xD140 la chispa: Y
	ld a,(0d075h)		;7f61   ; 0xD075 ella: fotograma
	and 0fch		;7f64
	rrca			;7f66
	rrca			;7f67   ; que fotograma pega
	cp 006h		;7f68   ; de pie, agachada o en el aire: con el punio o la espada
	jr z,pega_punio		;7f6a   ; pega_punio: Lo que quita el golpe
	cp 00ah		;7f6c
	jr z,pega_punio		;7f6e   ; pega_punio: Lo que quita el golpe
	cp 00dh		;7f70
	jr z,pega_punio		;7f72   ; pega_punio: Lo que quita el golpe
	cp 008h		;7f74
	jr z,pega_pie		;7f76   ; o con el pie
	cp 00bh		;7f78
	jr z,pega_pie		;7f7a   ; pega_pie: Lo que quita la patada
	cp 00eh		;7f7c
	jr z,pega_pie		;7f7e   ; pega_pie: Lo que quita la patada
pega_punio:		; Lo que quita el golpe
	ld a,(0dd6ah)		;7f80   ; 0xDD6A energia que quita el golpe
	jr pega		;7f83   ; pega: Se lo resta
pega_pie:		; Lo que quita la patada
	ld a,(0dd6bh)		;7f85   ; 0xDD6B energia que quita la patada
pega:		; Se lo resta
	ld b,a			;7f88
	ld a,(0dc94h)		;7f89   ; 0xDC94 energia del robot
	sub b			;7f8c
	jr z,robot_muere		;7f8d   ; robot_muere: Sin energia
	jr nc,robot_sigue		;7f8f   ; robot_sigue: La guarda
robot_muere:		; Sin energia: ha ganado
	ld a,002h		;7f91
	ld (0d062h),a		;7f93   ; 0xD062 como acaba: 0 sigue, 1 muerta, 2 fase hecha
	xor a			;7f96
robot_sigue:		; La guarda
	ld (0dc94h),a		;7f97   ; 0xDC94 energia del robot
	ld a,001h		;7f9a
	ld (0d8e9h),a		;7f9c   ; 0xD8E9 el golpe ha dado al robot
	ret			;7f9f
turno_del_robot:		; El robot: que hace, que dibujo y donde
	call robot_piensa		;7fa0   ; robot_piensa: La rutina del robot de esta fase
	call 086eah		;7fa3   ; b02 pose_robot: De la pose, que trozo de la VRAM es y su caja
	call 08758h		;7fa6   ; b02 recorta_robot: Que parte del robot se ve
	call 087ffh		;7fa9   ; b02 orden_robot: La copia del robot a la pagina de atras
	ret			;7fac
robot_piensa:		; La rutina del robot de esta fase
	ld a,(0d8a7h)		;7fad   ; 0xD8A7 fase (0 a 5)
	ld l,a			;7fb0
	ld h,000h		;7fb1   ; el indice, en 16 bits
	add hl,hl			;7fb3
	ld de,0b866h		;7fb4   ; tabla cabeza_de_robot
	add hl,de			;7fb7   ; la entrada que toca
	ld e,(hl)			;7fb8   ; la palabra de la tabla
	inc hl			;7fb9
	ld d,(hl)			;7fba
	ex de,hl			;7fbb
	jp (hl)			;7fbc
robot_1_piensa:		; El bicho de la fase 0: anda hacia ella y golpea
	ld a,(0dc8ah)		;7fbd   ; 0xDC8A robot: cuenta 1
	or a			;7fc0
	jr z,robot_1_golpe		;7fc1   ; aturdido: retrocede
	ld a,(0dc8ah)		;7fc3   ; 0xDC8A robot: cuenta 1
	dec a			;7fc6
	ld (0dc8ah),a		;7fc7   ; 0xDC8A robot: cuenta 1
	jr z,robot_1_golpe		;7fca   ; robot_1_golpe: Esta golpeando?
	ld a,(0dc81h)		;7fcc   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	and 001h		;7fcf
	jr z,robot_1_atras		;7fd1   ; robot_1_atras: Hacia el otro lado
	ld de,00001h		;7fd3
	call 0818fh		;7fd6   ; b02 robot_corre: Mueve al robot DE puntos, sin salirse
	jp 080c8h		;7fd9   ; b02 robot_1_pose: Que dibujo toca
robot_1_atras:		; Hacia el otro lado
	ld de,0ffffh		;7fdc
	call 0818fh		;7fdf   ; b02 robot_corre: Mueve al robot DE puntos, sin salirse
	jp 080c8h		;7fe2   ; b02 robot_1_pose: Que dibujo toca
robot_1_golpe:		; Esta golpeando?
	ld a,(0dc8bh)		;7fe5   ; 0xDC8B robot: cuenta 2
	or a			;7fe8
	jr z,$+48		;7fe9
	ld a,(0d8e9h)		;7feb   ; 0xD8E9 el golpe ha dado al robot
	or a			;7fee
	jr z,$+24		;7fef   ; le acaban de dar?
	ld a,042h		;7ff1
	ld (0dc8ah),a		;7ff3   ; si: 66 vueltas huyendo
	ld a,(0d075h)		;7ff6   ; 0xD075 ella: fotograma
	and 001h		;7ff9
	xor 001h		;7ffb
	ld (0dc81h),a		;7ffd   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
