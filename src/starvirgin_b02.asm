; ==========================================================================
; Star Virgin - Pony Canyon - MSX2 - MegaROM de 128 KB (ASCII 8 KB) - banco 02
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ======================================================================
; CODIGO 0x8000..0x9d77  (7543 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== BANCO 2: siempre en 0x8000. Los cinco robots, la clave, los menus, la portada y el final =====
; ----------------------------------------------------------------------
robot_1_quieto:		; Sigue de b01:7FFD: deja de golpear
	xor a			;8000
	ld (0dc8bh),a		;8001   ; 0xDC8B robot: cuenta 2
	jp robot_1_pose		;8004   ; robot_1_pose: Que dibujo toca
robot_1_cuenta:		; Una vuelta menos de golpe
	ld a,(0dc8bh)		;8007   ; 0xDC8B robot: cuenta 2
	dec a			;800a
	ld (0dc8bh),a		;800b   ; 0xDC8B robot: cuenta 2
	jp nz,robot_1_pose		;800e   ; robot_1_pose: Que dibujo toca
	ld a,014h		;8011   ; y al acabar, 20 vueltas sin golpear
	ld (0dc8ch),a		;8013   ; 0xDC8C robot: cuenta 3
	jp robot_1_pose		;8016   ; robot_1_pose: Que dibujo toca
robot_1_anda:		; Donde esta ella?
	call lejos_izda		;8019   ; lejos_izda: Cuanto le saca por la izquierda
	jr c,robot_1_dcha		;801c   ; robot_1_dcha: Esta a la derecha
	call ancho_de_ella		;801e   ; ancho_de_ella: El ancho de su caja
	or a			;8021
	sbc hl,de		;8022
	jr c,robot_1_cerca		;8024   ; robot_1_cerca: Cerca
	ld a,(0dc81h)		;8026   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	and 002h		;8029
	ld (0dc81h),a		;802b   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	ld de,0fffeh		;802e
	call robot_corre		;8031   ; robot_corre: Mueve al robot DE puntos, sin salirse
	jp robot_1_puede		;8034   ; robot_1_puede: Puede volver a golpear?
robot_1_dcha:		; Esta a la derecha
	call lejos_dcha		;8037   ; lejos_dcha: Cuanto le saca ella por la derecha
	ld de,00060h		;803a   ; a 96 puntos o mas, se acerca
	or a			;803d
	sbc hl,de		;803e
	jr c,robot_1_cerca		;8040   ; robot_1_cerca: Cerca
	ld a,(0dc81h)		;8042   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	and 003h		;8045
	or 001h		;8047
	ld (0dc81h),a		;8049   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	ld de,00002h		;804c
	call robot_corre		;804f   ; robot_corre: Mueve al robot DE puntos, sin salirse
	jp robot_1_puede		;8052   ; robot_1_puede: Puede volver a golpear?
robot_1_cerca:		; Cerca: en guardia, y ajusta la distancia
	ld a,(0dc81h)		;8055   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	and 001h		;8058
	or 006h		;805a
	ld (0dc81h),a		;805c   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	and 001h		;805f
	jr z,robot_1_c3		;8061   ; robot_1_c3: Lo mismo, mirando al otro lado
	call lejos_dcha		;8063   ; lejos_dcha: Cuanto le saca ella por la derecha
	jr c,robot_1_c4		;8066   ; robot_1_c4: Retrocede
	ld de,00040h		;8068
	or a			;806b
	sbc hl,de		;806c
	jr c,robot_1_c1		;806e   ; robot_1_c1: Retrocede
	ld de,00008h		;8070
	or a			;8073
	sbc hl,de		;8074
	jr c,robot_1_puede		;8076   ; robot_1_puede: Puede volver a golpear?
	ld de,00001h		;8078
	jr robot_1_c2		;807b   ; robot_1_c2: Se mueve
robot_1_c1:		; Retrocede
	ld de,0ffffh		;807d
robot_1_c2:		; Se mueve
	call robot_corre		;8080   ; robot_corre: Mueve al robot DE puntos, sin salirse
	jp robot_1_puede		;8083   ; robot_1_puede: Puede volver a golpear?
robot_1_c3:		; Lo mismo, mirando al otro lado
	call lejos_dcha		;8086   ; lejos_dcha: Cuanto le saca ella por la derecha
	jr c,robot_1_c4		;8089   ; robot_1_c4: Retrocede
	ld de,00028h		;808b
	or a			;808e
	sbc hl,de		;808f
	jr c,robot_1_c4		;8091   ; robot_1_c4: Retrocede
	ld de,00008h		;8093
	or a			;8096
	sbc hl,de		;8097
	jr c,robot_1_puede		;8099   ; robot_1_puede: Puede volver a golpear?
	ld de,00001h		;809b
	jr robot_1_c5		;809e   ; robot_1_c5: Se mueve
robot_1_c4:		; Retrocede
	ld de,0ffffh		;80a0
robot_1_c5:		; Se mueve
	call robot_corre		;80a3   ; robot_corre: Mueve al robot DE puntos, sin salirse
	jp robot_1_puede		;80a6   ; robot_1_puede: Puede volver a golpear?
robot_1_puede:		; Puede volver a golpear?
	ld a,(0dc8ch)		;80a9   ; 0xDC8C robot: cuenta 3
	or a			;80ac
	jr z,robot_1_pega		;80ad   ; robot_1_pega: 30 de cada 101 vueltas, golpea durante 10
	dec a			;80af
	ld (0dc8ch),a		;80b0   ; 0xDC8C robot: cuenta 3
	jr robot_1_pose		;80b3   ; robot_1_pose: Que dibujo toca
robot_1_pega:		; 30 de cada 101 vueltas, golpea durante 10
	ld hl,00065h		;80b5   ; de 0 a 0x0065, sin llegar
	call 04102h		;80b8   ; azar: Un numero al azar en HL, de 0 a HL-1
	ld de,0001eh		;80bb
	or a			;80be
	sbc hl,de		;80bf
	jr nc,robot_1_pose		;80c1   ; robot_1_pose: Que dibujo toca
	ld a,00ah		;80c3
	ld (0dc8bh),a		;80c5   ; 0xDC8B robot: cuenta 2
robot_1_pose:		; Que dibujo toca
	ld a,(0dc8bh)		;80c8   ; 0xDC8B robot: cuenta 2
	or a			;80cb
	jr z,robot_1_p3		;80cc   ; robot_1_p3: Andando
	ld a,(0dc81h)		;80ce   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	cp 006h		;80d1
	jr nc,robot_1_p2		;80d3   ; robot_1_p2: Golpe desde la guardia
	ld a,(0dc81h)		;80d5   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	and 001h		;80d8
	or 004h		;80da   ; golpeando: 4 o 5
	ld (0dc81h),a		;80dc   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	jr robot_1_pasos		;80df   ; robot_1_pasos: Cambia de paso cada siete vueltas, si se ha movido
robot_1_p2:		; Golpe desde la guardia: 8 o 9
	ld a,(0dc81h)		;80e1   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	and 001h		;80e4
	or 008h		;80e6
	ld (0dc81h),a		;80e8   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	jr robot_1_pasos		;80eb   ; robot_1_pasos: Cambia de paso cada siete vueltas, si se ha movido
robot_1_p3:		; Andando: 0 a 3
	ld a,(0dc81h)		;80ed   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	cp 006h		;80f0
	jr nc,robot_1_p4		;80f2   ; robot_1_p4: En guardia
	ld a,(0dc81h)		;80f4   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	and 003h		;80f7
	ld (0dc81h),a		;80f9   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	jr robot_1_pasos		;80fc   ; robot_1_pasos: Cambia de paso cada siete vueltas, si se ha movido
robot_1_p4:		; En guardia: 6 o 7
	ld a,(0dc81h)		;80fe   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	and 001h		;8101
	or 006h		;8103
	ld (0dc81h),a		;8105   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
robot_1_pasos:		; Cambia de paso cada siete vueltas, si se ha movido
	ld a,(0dc81h)		;8108   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	cp 004h		;810b
	jr nc,robot_1_p6		;810d   ; robot_1_p6: Apunta donde estaba
	ld hl,(0dc7eh)		;810f   ; 0xDC7E X del robot
	ld de,(0dc8fh)		;8112   ; 0xDC8F robot: X de antes
	or a			;8116
	sbc hl,de		;8117
	jr z,robot_1_p6		;8119   ; robot_1_p6: Apunta donde estaba
	ld a,(0dc8eh)		;811b   ; 0xDC8E robot: cuenta 5 o arco del salto
	cp 006h		;811e
	jr nc,robot_1_p5		;8120   ; robot_1_p5: El otro paso
	inc a			;8122
	ld (0dc8eh),a		;8123   ; 0xDC8E robot: cuenta 5 o arco del salto
	jr robot_1_p6		;8126   ; robot_1_p6: Apunta donde estaba
robot_1_p5:		; El otro paso
	xor a			;8128
	ld (0dc8eh),a		;8129   ; 0xDC8E robot: cuenta 5 o arco del salto
	ld a,(0dc81h)		;812c   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	xor 002h		;812f
	ld (0dc81h),a		;8131   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
robot_1_p6:		; Apunta donde estaba
	ld hl,(0dc7eh)		;8134   ; 0xDC7E X del robot
	ld (0dc8fh),hl		;8137   ; 0xDC8F robot: X de antes
	ret			;813a
limita_1:		; HL entre 0 y 0x180
	ld a,h			;813b
	and 080h		;813c
	jr z,limita_1b		;813e   ; limita_1b: Se pasa?
	ld hl,00000h		;8140
	ret			;8143
limita_1b:		; Se pasa?
	push hl			;8144
	ld de,00180h		;8145
	or a			;8148
	sbc hl,de		;8149
	jr c,limita_1c		;814b   ; limita_1c: No
	pop hl			;814d
	ld hl,00180h		;814e
	ret			;8151
limita_1c:		; No
	pop hl			;8152
	ret			;8153
lejos_dcha:		; Cuanto le saca ella por la derecha
	ld hl,(0dc7eh)		;8154   ; 0xDC7E X del robot
	ld de,00008h		;8157
	add hl,de			;815a
	push hl			;815b
	ld hl,(0d065h)		;815c   ; 0xD065 ella en la pelea: X
	ld a,(0d070h)		;815f   ; 0xD070 ella: caja, izquierda
	ld d,000h		;8162
	ld e,a			;8164
	add hl,de			;8165
	pop de			;8166
	or a			;8167
	sbc hl,de		;8168
	ret			;816a
lejos_izda:		; Cuanto le saca por la izquierda
	ld hl,(0dc7eh)		;816b   ; 0xDC7E X del robot
	ld de,00008h		;816e
	add hl,de			;8171
	push hl			;8172
	ld hl,(0d065h)		;8173   ; 0xD065 ella en la pelea: X
	ld a,(0d070h)		;8176   ; 0xD070 ella: caja, izquierda
	ld d,000h		;8179
	ld e,a			;817b
	add hl,de			;817c
	pop de			;817d
	ex de,hl			;817e
	or a			;817f
	sbc hl,de		;8180
	ret			;8182
ancho_de_ella:		; El ancho de su caja
	ld a,(0d070h)		;8183   ; 0xD070 ella: caja, izquierda
	ld b,a			;8186
	ld a,(0d072h)		;8187   ; 0xD072 ella: caja, derecha
	sub b			;818a
	ld d,000h		;818b
	ld e,a			;818d
	ret			;818e
robot_corre:		; Mueve al robot DE puntos, sin salirse
	ld hl,(0dc7eh)		;818f   ; 0xDC7E X del robot
	add hl,de			;8192
	call limita_1		;8193   ; limita_1: HL entre 0 y 0x180
	ld (0dc7eh),hl		;8196   ; 0xDC7E X del robot
	ret			;8199
robot_2_piensa:		; El tanque de la fase 1: se mantiene a distancia, dispara y lanza la pinza
	ld hl,0dc8bh		;819a   ; 0xDC8B robot: cuenta 2
	inc (hl)			;819d
	ld ix,0d064h		;819e   ; 0xD064 las cosas: tapa izquierda, o ella en la pelea
	ld iy,0d07ch		;81a2   ; 0xD07C lo que lanza el robot
	ld (iy+00fh),071h		;81a6   ; los fotogramas del disparo
	ld (iy+010h),0adh		;81aa   ; +0x10 lista de fotogramas (alta)
	ld a,(0dc8ch)		;81ae   ; la pinza ya esta fuera
	or a			;81b1   ; es cero?
	jp nz,robot_2_vuela		;81b2   ; robot_2_vuela: El pinza va y vuelve
	ld a,(0d8e9h)		;81b5   ; le acaban de dar: contesta con la pinza
	or a			;81b8   ; es cero?
	jp nz,robot_2_pinza		;81b9   ; robot_2_pinza: Lanza la pinza
	ld a,(0dc81h)		;81bc   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	and 006h		;81bf   ; girandose?
	cp 006h		;81c1
	jr nz,robot_2_mira		;81c3   ; robot_2_mira: De que lado esta ella
	ld a,(0dc8ah)		;81c5   ; 0xDC8A robot: cuenta 1
	dec a			;81c8
	ld (0dc8ah),a		;81c9   ; 0xDC8A robot: cuenta 1
	ret nz			;81cc
	ld a,(0dc81h)		;81cd   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	and 001h		;81d0
	xor 001h		;81d2
	ld (0dc81h),a		;81d4   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	ret			;81d7
robot_2_mira:		; De que lado esta ella
	ld hl,(0dc7eh)		;81d8   ; 0xDC7E X del robot
	ld de,0005ah		;81db
	add hl,de			;81de
	ld e,(ix+001h)		;81df   ; +0x01 X en la sala (baja)
	ld d,(ix+002h)		;81e2   ; +0x02 X en la sala (alta)
	ld a,l			;81e5
	and 0feh		;81e6
	ld l,a			;81e8
	ld a,e			;81e9
	and 0feh		;81ea
	ld e,a			;81ec
	sbc hl,de		;81ed
	jr nc,robot_2_izda		;81ef   ; robot_2_izda: Esta a la izquierda?
	ld a,(0dc81h)		;81f1   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	and 001h		;81f4
	jr nz,robot_2_dcha		;81f6   ; robot_2_dcha: Dos puntos a la derecha
	ld a,(0dc81h)		;81f8   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	and 001h		;81fb
	or 006h		;81fd
	ld (0dc81h),a		;81ff   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	ld a,004h		;8202
	ld (0dc8ah),a		;8204   ; 0xDC8A robot: cuenta 1
	ret			;8207
robot_2_dcha:		; Dos puntos a la derecha
	ld de,00002h		;8208
	ld hl,(0dc7eh)		;820b   ; 0xDC7E X del robot
	add hl,de			;820e
	ld (0dc7eh),hl		;820f   ; 0xDC7E X del robot
	jr robot_2_apunta		;8212   ; robot_2_apunta: Tres alturas de tiro
robot_2_izda:		; Esta a la izquierda?
	ld hl,(0dc7eh)		;8214   ; 0xDC7E X del robot
	ld de,0ffd6h		;8217
	add hl,de			;821a
	ld e,(ix+001h)		;821b   ; +0x01 X en la sala (baja)
	ld d,(ix+002h)		;821e   ; +0x02 X en la sala (alta)
	ld a,l			;8221
	and 0feh		;8222
	ld l,a			;8224
	ld a,e			;8225
	and 0feh		;8226
	ld e,a			;8228
	sbc hl,de		;8229
	jp c,robot_2_azar		;822b   ; robot_2_azar: Ella esta detras
	ld a,(0dc81h)		;822e   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	and 001h		;8231
	jr z,robot_2_i2		;8233   ; robot_2_i2: Dos puntos a la izquierda
	ld a,(0dc81h)		;8235   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	and 001h		;8238
	or 006h		;823a
	ld (0dc81h),a		;823c   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	ld a,004h		;823f
	ld (0dc8ah),a		;8241   ; 0xDC8A robot: cuenta 1
	ret			;8244
robot_2_i2:		; Dos puntos a la izquierda
	ld de,0fffeh		;8245
	ld hl,(0dc7eh)		;8248   ; 0xDC7E X del robot
	add hl,de			;824b
	ld (0dc7eh),hl		;824c   ; 0xDC7E X del robot
robot_2_apunta:		; Tres alturas de tiro: en el suelo, al saltar y mas arriba
	ld a,(ix+004h)		;824f   ; +0x04 Y
	ld b,000h		;8252
	ld c,0c8h		;8254
	ld d,000h		;8256
	cp 0b7h		;8258   ; en el suelo: recto
	jr z,robot_2_dispara		;825a   ; robot_2_dispara: Si no hay otro disparo, dispara
	ld b,002h		;825c
	ld c,0c0h		;825e   ; a media altura
	ld d,0fch		;8260
	cp 080h		;8262
	jr nc,robot_2_dispara		;8264   ; robot_2_dispara: Si no hay otro disparo, dispara
	ld b,004h		;8266
	ld c,0b8h		;8268
	ld d,0f8h		;826a
robot_2_dispara:		; Si no hay otro disparo, dispara
	ld a,(0dc81h)		;826c   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	and 0f9h		;826f
	or b			;8271
	ld (0dc81h),a		;8272   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	ld a,(iy+000h)		;8275   ; +0x00 estado: bit 7, existe
	or a			;8278   ; uno cada vez
	ret m			;8279
	ld a,011h		;827a   ; efecto 17: el robot dispara
	call 04a58h		;827c   ; efecto: Calla el efecto que haya y pone el A
	ld (iy+000h),080h		;827f   ; 12 puntos por vuelta
	ld (iy+008h),d		;8283   ; +0x08 velocidad en Y (alta)
	ld (iy+004h),c		;8286   ; +0x04 Y
	ld hl,(0dc7eh)		;8289   ; 0xDC7E X del robot
	ld a,(0dc81h)		;828c   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	and 001h		;828f
	jr z,robot_2_d2		;8291   ; robot_2_d2: A la izquierda
	ld de,00070h		;8293
	add hl,de			;8296
	ld (iy+001h),l		;8297   ; +0x01 X en la sala (baja)
	ld (iy+002h),h		;829a   ; +0x02 X en la sala (alta)
	ld (iy+00ah),00ch		;829d   ; +0x0A velocidad en X (alta)
	ld (iy+011h),000h		;82a1   ; +0x11 que fotograma
	ret			;82a5
robot_2_d2:		; A la izquierda
	ld de,00008h		;82a6
	add hl,de			;82a9
	ld (iy+001h),l		;82aa   ; +0x01 X en la sala (baja)
	ld (iy+002h),h		;82ad   ; +0x02 X en la sala (alta)
	ld (iy+00ah),0f4h		;82b0   ; +0x0A velocidad en X (alta)
	ld (iy+011h),001h		;82b4   ; +0x11 que fotograma
	ret			;82b8
robot_2_azar:		; Ella esta detras: una de cada cien vueltas, la pinza
	ld hl,00064h		;82b9   ; de 0 a 0x0064, sin llegar
	call 04102h		;82bc   ; azar: Un numero al azar en HL, de 0 a HL-1
	ld a,l			;82bf
	or a			;82c0
	ret nz			;82c1
robot_2_pinza:		; Lanza la pinza
	ld a,(0dc81h)		;82c2   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	and 001h		;82c5
	ld b,a			;82c7
	or 008h		;82c8
	ld (0dc81h),a		;82ca   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	ld (iy+000h),080h		;82cd   ; +0x00 estado: bit 7, existe
	ld (iy+004h),0b0h		;82d1   ; +0x04 Y
	ld a,001h		;82d5
	ld (0dc8ch),a		;82d7   ; 0xDC8C robot: cuenta 3
	ld a,b			;82da
	or a			;82db
	ld de,00028h		;82dc
	jr nz,robot_2_b2		;82df   ; robot_2_b2: Desde donde sale
	ld de,00038h		;82e1
robot_2_b2:		; Desde donde sale
	ld hl,(0dc7eh)		;82e4   ; 0xDC7E X del robot
	add hl,de			;82e7
	ld (iy+001h),l		;82e8   ; +0x01 X en la sala (baja)
	ld (iy+002h),h		;82eb   ; +0x02 X en la sala (alta)
	ret			;82ee
robot_2_vuela:		; El pinza va y vuelve
	ld a,(0dc8bh)		;82ef   ; 0xDC8B robot: cuenta 2
	and 002h		;82f2
	ld a,002h		;82f4
	jr z,robot_2_v2		;82f6   ; robot_2_v2: El dibujo, alternado
	ld a,004h		;82f8
robot_2_v2:		; El dibujo, alternado
	ld (iy+011h),a		;82fa   ; +0x11 que fotograma
	ld hl,0dc8dh		;82fd   ; 0xDC8D robot: salta, o cuenta 4
	ld a,(hl)			;8300
	or a			;8301
	jr z,robot_2_v3		;8302   ; lo que le queda a este tramo
	dec (hl)			;8304
	jr robot_2_v5		;8305   ; robot_2_v5: Hacia donde mira la pinza
robot_2_v3:		; Otro tramo: sale, sube y vuelve
	ld ix,0b9abh		;8307   ; tabla viaje_de_la_pinza
	ld a,(0dc8ch)		;830b   ; 0xDC8C robot: cuenta 3
	ld e,a			;830e
	ld d,000h		;830f
	add ix,de		;8311
	ld a,(0dc8ch)		;8313   ; 0xDC8C robot: cuenta 3
	add a,003h		;8316
	ld (0dc8ch),a		;8318   ; 0xDC8C robot: cuenta 3
	ld a,(ix+000h)		;831b   ; +0x00 vueltas que dura
	or a			;831e
	jr z,robot_2_v7		;831f   ; robot_2_v7: Ha vuelto
	ld (0dc8dh),a		;8321   ; 0xDC8D robot: salta, o cuenta 4
	ld b,(ix+001h)		;8324   ; +0x01 velocidad en X
	ld a,(0dc81h)		;8327   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	and 001h		;832a
	ld a,b			;832c
	jr nz,robot_2_v4		;832d   ; robot_2_v4: Hacia su lado
	neg		;832f   ; cambia de signo
robot_2_v4:		; Hacia su lado
	ld (iy+00ah),a		;8331   ; +0x0A velocidad en X (alta)
	ld a,(ix+002h)		;8334   ; +0x02 velocidad en Y
	ld (iy+008h),a		;8337   ; +0x08 velocidad en Y (alta)
robot_2_v5:		; Hacia donde mira la pinza
	ld a,(iy+00ah)		;833a   ; +0x0A velocidad en X (alta)
	ld b,000h		;833d
	or a			;833f
	jp p,robot_2_v6		;8340   ; robot_2_v6: Lo pone
	ld b,001h		;8343   ; si no, el otro lado
robot_2_v6:		; Lo pone
	ld a,(iy+011h)		;8345   ; +0x11 que fotograma
	or b			;8348
	ld (iy+011h),a		;8349   ; +0x11 que fotograma
	ret			;834c
robot_2_v7:		; Ha vuelto: la recoge
	xor a			;834d
	ld (0dc8ch),a		;834e   ; 0xDC8C robot: cuenta 3
	ld (0dc8dh),a		;8351   ; 0xDC8D robot: salta, o cuenta 4
	ld (iy+000h),a		;8354   ; +0x00 estado: bit 7, existe
	ld a,(0dc81h)		;8357   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	and 001h		;835a
	ld (0dc81h),a		;835c   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	ret			;835f
robot_4_piensa:		; Fase 3, el samurai: anda, salta y golpea
	ld a,(0dc8ah)		;8360   ; 0xDC8A robot: cuenta 1
	or a			;8363   ; esta golpeando?
	jp nz,salton_cuenta		;8364   ; salton_cuenta: Una vuelta menos de golpe
salton:		; Lo que hace si no golpea
	ld a,(0dc8bh)		;8367   ; 0xDC8B robot: cuenta 2
	or a			;836a   ; sin golpear todavia
	jr z,L_8371		;836b
	dec a			;836d
	ld (0dc8bh),a		;836e   ; 0xDC8B robot: cuenta 2
L_8371:
	ld a,(0dc8dh)		;8371   ; 0xDC8D robot: salta, o cuenta 4
	or a			;8374   ; esta en el aire?
	jp nz,salton_vuela		;8375   ; salton_vuela: En el aire
	call distancia		;8378   ; distancia: HL = la distancia entre los dos
	ld de,00018h		;837b   ; un cuerpo: 0x18 bytes
	or a			;837e   ; a menos de 24 puntos: salta o golpea
	sbc hl,de		;837f
	jp c,salton_salta		;8381   ; salton_salta: 30 de cada 100 vueltas, salta hacia atras
	ld de,00018h		;8384   ; un cuerpo: 0x18 bytes
	or a			;8387
	sbc hl,de		;8388
	jp c,salton_s3		;838a   ; a menos de 48
salton_anda:		; Anda hacia ella, dos puntos
	call ella_o_robot		;838d   ; ella_o_robot: Acarreo si ella esta a su derecha
	jr c,salton_dcha		;8390   ; salton_dcha: A la derecha
	ld a,(0dc81h)		;8392   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	and 002h		;8395
	ld (0dc81h),a		;8397   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	ld de,0fffeh		;839a
	jr salton_corre		;839d   ; salton_corre: Se mueve
salton_dcha:		; A la derecha
	ld a,(0dc81h)		;839f   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	and 002h		;83a2
	or 001h		;83a4
	ld (0dc81h),a		;83a6   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	ld de,00002h		;83a9
salton_corre:		; Se mueve
	call salton_mueve		;83ac   ; salton_mueve: Suma DE a la X
salton_golpea:		; A la distancia justa, golpea
	call distancia		;83af   ; distancia: HL = la distancia entre los dos
	ld de,00008h		;83b2
	or a			;83b5
	sbc hl,de		;83b6
	jr c,salton_pose		;83b8   ; salton_pose: Que dibujo toca
	ld de,00020h		;83ba
	or a			;83bd
	sbc hl,de		;83be
	jp c,salton_g1		;83c0   ; salton_g1: Golpea siete vueltas, si puede
salton_pose:		; Que dibujo toca
	ld a,(0dc8ah)		;83c3   ; 0xDC8A robot: cuenta 1
	or a			;83c6
	jr nz,salton_p7		;83c7   ; salton_p7: Golpeando
	ld a,(0dc8dh)		;83c9   ; 0xDC8D robot: salta, o cuenta 4
	or a			;83cc
	ld a,(0dc81h)		;83cd   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	jr nz,salton_p2		;83d0   ; salton_p2: En el aire
	and 003h		;83d2
	jr salton_p3		;83d4   ; salton_p3: Mira hacia ella
salton_p2:		; En el aire: 6 o 7
	and 001h		;83d6
	or 006h		;83d8
salton_p3:		; Mira hacia ella
	ld (0dc81h),a		;83da   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	ld a,(0dc8dh)		;83dd   ; 0xDC8D robot: salta, o cuenta 4
	or a			;83e0
	jr nz,salton_p6		;83e1   ; salton_p6: Que no se salga
	call ella_o_robot		;83e3   ; ella_o_robot: Acarreo si ella esta a su derecha
	jr c,salton_p4		;83e6   ; salton_p4: A la derecha
	ld a,(0dc81h)		;83e8   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	and 0feh		;83eb
	jr salton_p5		;83ed   ; salton_p5: Los pasos
salton_p4:		; A la derecha
	ld a,(0dc81h)		;83ef   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	or 001h		;83f2
salton_p5:		; Los pasos
	ld (0dc81h),a		;83f4   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	cp 004h		;83f7
	jr nc,salton_p6		;83f9   ; salton_p6: Que no se salga
	ld a,(0dc8ch)		;83fb   ; 0xDC8C robot: cuenta 3
	inc a			;83fe
	ld (0dc8ch),a		;83ff   ; 0xDC8C robot: cuenta 3
	cp 002h		;8402
	jr c,salton_p6		;8404   ; salton_p6: Que no se salga
	xor a			;8406
	ld (0dc8ch),a		;8407   ; 0xDC8C robot: cuenta 3
	ld a,(0dc81h)		;840a   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	xor 002h		;840d
	ld (0dc81h),a		;840f   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
salton_p6:		; Que no se salga
	jp limita_2		;8412   ; limita_2: Que no se salga de la sala
salton_p7:		; Golpeando
	ld a,(0dc8dh)		;8415   ; 0xDC8D robot: salta, o cuenta 4
	or a			;8418
	ld a,(0dc81h)		;8419   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	jr nz,salton_p8		;841c   ; salton_p8: Golpe en el aire
	and 001h		;841e
	or 004h		;8420
	jr salton_p9		;8422   ; salton_p9: Lo pone
salton_p8:		; Golpe en el aire: 8 o 9
	and 001h		;8424
	or 008h		;8426
salton_p9:		; Lo pone
	ld (0dc81h),a		;8428   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	jr salton_p6		;842b   ; salton_p6: Que no se salga
salton_cuenta:		; Una vuelta menos de golpe; luego, 20 sin golpear
	dec a			;842d
	ld (0dc8ah),a		;842e   ; 0xDC8A robot: cuenta 1
	jr nz,salton_c2		;8431   ; salton_c2: Y lo demas
	ld a,014h		;8433
	ld (0dc8bh),a		;8435   ; 0xDC8B robot: cuenta 2
salton_c2:		; Y lo demas
	jp salton		;8438   ; salton: Lo que hace si no golpea
salton_vuela:		; En el aire: 21 vueltas
	ld a,(0dc8dh)		;843b   ; 0xDC8D robot: salta, o cuenta 4
	inc a			;843e
	ld (0dc8dh),a		;843f   ; 0xDC8D robot: salta, o cuenta 4
	cp 016h		;8442
	jr c,salton_v3		;8444   ; salton_v3: El arco del salto, de la tabla 0xB996
	xor a			;8446
	ld (0dc8dh),a		;8447   ; 0xDC8D robot: salta, o cuenta 4
salton_v2:		; Sigue
	jp salton_golpea		;844a   ; salton_golpea: A la distancia justa, golpea
salton_v3:		; El arco del salto, de la tabla 0xB996
	ld hl,(0dc8eh)		;844d   ; 0xDC8E robot: cuenta 5 o arco del salto
	ld b,(hl)			;8450
	inc hl			;8451
	ld (0dc8eh),hl		;8452   ; 0xDC8E robot: cuenta 5 o arco del salto
	ld de,(0dc90h)		;8455   ; 0xDC90 robot: paso del salto
	call salton_mueve		;8459   ; salton_mueve: Suma DE a la X
	ld a,(0dc80h)		;845c   ; 0xDC80 Y del robot
	add a,b			;845f
	ld (0dc80h),a		;8460   ; 0xDC80 Y del robot
	jr salton_v2		;8463   ; salton_v2: Sigue
salton_salta:		; 30 de cada 100 vueltas, salta hacia atras
	ld hl,00064h		;8465   ; de 0 a 0x0064, sin llegar
	call 04102h		;8468   ; azar: Un numero al azar en HL, de 0 a HL-1
	ld de,0001eh		;846b
	sbc hl,de		;846e
	jr nc,salton_s6		;8470   ; salton_s6: Salta un punto a su lado
	ld de,00001h		;8472
	ld a,001h		;8475
	ld (0dc8eh),a		;8477   ; 0xDC8E robot: cuenta 5 o arco del salto
	ld a,(0dc81h)		;847a   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	and 001h		;847d
	jr z,salton_s2		;847f   ; salton_s2: Empieza el salto
	ld de,0ffffh		;8481
salton_s2:		; Empieza el salto
	ld (0dc90h),de		;8484   ; 0xDC90 robot: paso del salto
	ld hl,0b996h		;8488   ; tabla arco_del_robot
	ld (0dc8eh),hl		;848b   ; 0xDC8E robot: cuenta 5 o arco del salto
	jp salton_vuela		;848e   ; salton_vuela: En el aire
salton_s3:		; Ella esta en el aire?
	ld a,(0dc75h)		;8491   ; 0xDC75 esta en el aire
	or a			;8494
	jr nz,salton_s5		;8495   ; salton_s5: Si
salton_s4:		; No: anda
	jp salton_anda		;8497   ; salton_anda: Anda hacia ella, dos puntos
salton_s5:		; Si: salta hacia ella. El azar aqui falla: pide A y no HL
	ld a,064h		;849a
	call 04102h		;849c   ; deberia ser `ld hl,0064h`: HL trae la distancia
	ld de,00050h		;849f
	sbc hl,de		;84a2
	jr c,salton_s4		;84a4   ; salton_s4: No
salton_s6:		; Salta un punto a su lado
	ld de,0ffffh		;84a6
	ld a,001h		;84a9
	ld (0dc8eh),a		;84ab   ; 0xDC8E robot: cuenta 5 o arco del salto
	ld a,(0dc81h)		;84ae   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	and 001h		;84b1
	jr z,salton_s7		;84b3   ; salton_s7: Empieza el salto
	ld de,00001h		;84b5
salton_s7:		; Empieza el salto
	jr salton_s2		;84b8   ; salton_s2: Empieza el salto
salton_g1:		; Golpea siete vueltas, si puede
	ld a,(0dc8ah)		;84ba   ; 0xDC8A robot: cuenta 1
	or a			;84bd
	jr nz,salton_g2		;84be   ; salton_g2: Sigue
	ld a,(0dc8bh)		;84c0   ; 0xDC8B robot: cuenta 2
	or a			;84c3
	jr nz,salton_g2		;84c4   ; salton_g2: Sigue
	ld a,007h		;84c6
	ld (0dc8ah),a		;84c8   ; 0xDC8A robot: cuenta 1
salton_g2:		; Sigue
	jp salton_pose		;84cb   ; salton_pose: Que dibujo toca
ella_o_robot:		; Acarreo si ella esta a su derecha; HL, cuanto
	ld hl,(0dc7eh)		;84ce   ; 0xDC7E X del robot
	ld de,00010h		;84d1
	add hl,de			;84d4
	push hl			;84d5
	ld hl,(0d065h)		;84d6   ; 0xD065 ella en la pelea: X
	ld a,(0d070h)		;84d9   ; 0xD070 ella: caja, izquierda
	ld d,000h		;84dc
	ld e,a			;84de
	add hl,de			;84df
	pop de			;84e0
	ex de,hl			;84e1
	or a			;84e2
	sbc hl,de		;84e3
	ret			;84e5
distancia:		; HL = la distancia entre los dos
	call ella_o_robot		;84e6   ; ella_o_robot: Acarreo si ella esta a su derecha
	ret nc			;84e9
	ld hl,(0dc7eh)		;84ea   ; 0xDC7E X del robot
	ld de,00010h		;84ed
	add hl,de			;84f0
	push hl			;84f1
	ld hl,(0d065h)		;84f2   ; 0xD065 ella en la pelea: X
	ld a,(0d070h)		;84f5   ; 0xD070 ella: caja, izquierda
	ld d,000h		;84f8
	ld e,a			;84fa
	add hl,de			;84fb
	pop de			;84fc
	or a			;84fd
	sbc hl,de		;84fe
	ret			;8500
limita_2:		; Que no se salga de la sala
	ld hl,(0dc7eh)		;8501   ; 0xDC7E X del robot
	call limita_2b		;8504   ; limita_2b: HL entre 0 y 0x1C0
	ld (0dc7eh),hl		;8507   ; 0xDC7E X del robot
	ret			;850a
limita_2b:		; HL entre 0 y 0x1C0
	ld a,h			;850b
	and 080h		;850c
	jr z,limita_2c		;850e   ; limita_2c: Se pasa?
	ld hl,00000h		;8510
	ret			;8513
limita_2c:		; Se pasa?
	push hl			;8514
	ld de,001c0h		;8515
	or a			;8518
	sbc hl,de		;8519
	jr c,limita_2d		;851b   ; limita_2d: No
	pop hl			;851d
	ld hl,001c0h		;851e
	ret			;8521
limita_2d:		; No
	pop hl			;8522
	ret			;8523
salton_mueve:		; Suma DE a la X
	ld hl,(0dc7eh)		;8524   ; 0xDC7E X del robot
	add hl,de			;8527
	ld (0dc7eh),hl		;8528   ; 0xDC7E X del robot
	call limita_2		;852b   ; limita_2: Que no se salga de la sala
	ret			;852e
robot_5_piensa:		; Fase 4, el samurai oscuro: como el anterior, y ademas dispara si ella salta
	call robot_4_piensa		;852f   ; robot_4_piensa: Fase 3, el samurai
	ld iy,0d07ch		;8532   ; 0xD07C lo que lanza el robot
	ld (iy+00fh),07dh		;8536   ; +0x0F lista de fotogramas (baja)
	ld (iy+010h),0adh		;853a   ; +0x10 lista de fotogramas (alta)
	ld a,(iy+011h)		;853e   ; +0x11 que fotograma
	or 002h		;8541
	ld (iy+011h),a		;8543   ; +0x11 que fotograma
	ld a,(iy+000h)		;8546   ; un disparo cada vez
	or a			;8549
	ret nz			;854a
	ld a,(0dc75h)		;854b   ; solo si ella esta en el aire
	or a			;854e   ; es cero?
	ret z			;854f
	ld (iy+000h),080h		;8550   ; +0x00 estado: bit 7, existe
	ld (iy+011h),000h		;8554   ; +0x11 que fotograma
	ld a,(0dc80h)		;8558   ; 0xDC80 Y del robot
	add a,018h		;855b
	ld (iy+004h),a		;855d   ; +0x04 Y
	ld (iy+008h),000h		;8560   ; +0x08 velocidad en Y (alta)
	ld c,001h		;8564   ; 16 puntos por vuelta
	ld b,0f0h		;8566
	ld de,00020h		;8568
	ld a,(0dc81h)		;856b   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	and 001h		;856e
	jr z,robot_5_d2		;8570   ; robot_5_d2: Hacia su lado
	ld c,000h		;8572
	ld b,010h		;8574
	ld de,00010h		;8576
robot_5_d2:		; Hacia su lado
	ld hl,(0dc7eh)		;8579   ; 0xDC7E X del robot
	add hl,de			;857c
	ld (iy+002h),h		;857d   ; +0x02 X en la sala (alta)
	ld (iy+001h),l		;8580   ; +0x01 X en la sala (baja)
	ld (iy+00ah),b		;8583   ; +0x0A velocidad en X (alta)
	ld (iy+011h),c		;8586   ; +0x11 que fotograma
	ret			;8589
robot_6_piensa:		; Fase 5: el gigante, que suelta bolas de fuego desde lo alto
	ld ix,0d064h		;858a   ; 0xD064 las cosas: tapa izquierda, o ella en la pelea
	ld iy,0d094h		;858e   ; 0xD094 el segundo rayo
	ld (iy+00fh),051h		;8592   ; +0x0F lista de fotogramas (baja)
	ld (iy+010h),0adh		;8596   ; +0x10 lista de fotogramas (alta)
	ld iy,0d07ch		;859a   ; 0xD07C lo que lanza el robot
	ld (iy+00fh),051h		;859e   ; las dos bolas usan los mismos fotogramas
	ld (iy+010h),0adh		;85a2   ; +0x10 lista de fotogramas (alta)
	ld hl,0dc8ah		;85a6   ; uno de cada cuatro turnos piensa
	inc (hl)			;85a9
	ld a,(hl)			;85aa
	and 003h		;85ab
	jp nz,robot_6_rayo		;85ad   ; robot_6_rayo: Suelta una bola de fuego si no hay ninguna
	ld a,(iy+011h)		;85b0   ; +0x11 que fotograma
	inc a			;85b3
	and 003h		;85b4
	ld (iy+011h),a		;85b6   ; donde esta ella
	ld l,(ix+001h)		;85b9   ; +0x01 X en la sala (baja)
	ld h,(ix+002h)		;85bc   ; +0x02 X en la sala (alta)
	ld de,00020h		;85bf
	add hl,de			;85c2
	ld (0c01ch),hl		;85c3   ; 0xC01C de paso: otra direccion
	ld de,00008h		;85c6
	add hl,de			;85c9
	ld (0c01ah),hl		;85ca   ; 0xC01A de paso: una direccion
	add hl,de			;85cd
	ld (0c018h),hl		;85ce   ; 0xC018 de paso: en que casilla va, o X de origen
	ld hl,(0dc7eh)		;85d1   ; 0xDC7E X del robot
	add hl,de			;85d4
	ld (0c016h),hl		;85d5   ; 0xC016 de paso: donde se pinta, o Y de origen
	ld de,00018h		;85d8   ; un cuerpo: 0x18 bytes
	add hl,de			;85db
	ld (0c014h),hl		;85dc   ; y donde esta el gigante
	add hl,de			;85df
	ld (0c012h),hl		;85e0   ; 0xC012 de paso: Y en la pantalla
	ld a,(0dc81h)		;85e3   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	or a			;85e6   ; se acaba de mover: descansa
	jr z,robot_6_busca		;85e7   ; robot_6_busca: 7 de cada 8 veces no se mueve
	xor a			;85e9
	ld (0dc81h),a		;85ea   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	jp robot_6_rayo		;85ed   ; robot_6_rayo: Suelta una bola de fuego si no hay ninguna
robot_6_busca:		; 7 de cada 8 veces no se mueve
	ld hl,00100h		;85f0   ; de 0 a 0x0100, sin llegar
	call 04102h		;85f3   ; azar: Un numero al azar en HL, de 0 a HL-1
	ld a,l			;85f6
	and 007h		;85f7
	jp nz,robot_6_rayo		;85f9   ; robot_6_rayo: Suelta una bola de fuego si no hay ninguna
	ld hl,(0c018h)		;85fc   ; 0xC018 de paso: en que casilla va, o X de origen
	ld de,(0c012h)		;85ff   ; 0xC012 de paso: Y en la pantalla
	or a			;8603
	sbc hl,de		;8604
	jp c,robot_6_izda		;8606   ; robot_6_izda: Dos puntos a la izquierda
	ld hl,(0dc7eh)		;8609   ; 0xDC7E X del robot
	ld de,00002h		;860c
	add hl,de			;860f
	ld (0dc7eh),hl		;8610   ; 0xDC7E X del robot
	ld a,002h		;8613
	ld (0dc81h),a		;8615   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	jp robot_6_rayo		;8618   ; robot_6_rayo: Suelta una bola de fuego si no hay ninguna
robot_6_izda:		; Dos puntos a la izquierda
	ld hl,(0c01ch)		;861b   ; 0xC01C de paso: otra direccion
	ld de,(0c016h)		;861e   ; 0xC016 de paso: donde se pinta, o Y de origen
	or a			;8622
	sbc hl,de		;8623
	jr nc,robot_6_rayo		;8625   ; robot_6_rayo: Suelta una bola de fuego si no hay ninguna
	ld hl,(0dc7eh)		;8627   ; 0xDC7E X del robot
	ld de,0fffeh		;862a
	add hl,de			;862d
	ld (0dc7eh),hl		;862e   ; 0xDC7E X del robot
	ld a,001h		;8631
	ld (0dc81h),a		;8633   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
robot_6_rayo:		; Suelta una bola de fuego si no hay ninguna
	ld a,(iy+000h)		;8636   ; +0x00 estado: bit 7, existe
	or (iy+018h)		;8639   ; +0x18 el segundo rayo: estado
	jr nz,robot_6_cae		;863c   ; robot_6_cae: La bola cae
	ld (iy+000h),080h		;863e   ; +0x00 estado: bit 7, existe
	ld (iy+008h),00ah		;8642   ; +0x08 velocidad en Y (alta)
	ld (iy+004h),000h		;8646   ; +0x04 Y
	ld hl,(0dc7eh)		;864a   ; 0xDC7E X del robot
	ld de,00008h		;864d
	add hl,de			;8650
	ld (iy+001h),l		;8651   ; +0x01 X en la sala (baja)
	ld (iy+002h),h		;8654   ; si se ve, suena
	ld de,(0dc7bh)		;8657   ; 0xDC7B X de lo que se ve de la sala
	or a			;865b
	sbc hl,de		;865c
	ld a,h			;865e
	or a			;865f
	ld a,013h		;8660   ; efecto 19: cae la bola de fuego
	call z,04a58h		;8662   ; efecto: Calla el efecto que haya y pone el A
	ld hl,00005h		;8665   ; de 0 a 0x0005, sin llegar
	call 04102h		;8668   ; azar: Un numero al azar en HL, de 0 a HL-1
	ld a,l			;866b
	sub 002h		;866c   ; de -2 a +2 a los lados
	ld (iy+00ah),a		;866e   ; +0x0A velocidad en X (alta)
	ld a,008h		;8671
	ld (0dc91h),a		;8673   ; 0xDC91 cuadros del rayo en el suelo
	ret			;8676
robot_6_cae:		; La bola cae
	ld a,(iy+004h)		;8677   ; +0x04 Y
	cp 0d2h		;867a
	jr nc,robot_6_suelo		;867c   ; robot_6_suelo: Toca el suelo
	ld ix,0d094h		;867e   ; 0xD094 el segundo rayo
	ld a,(iy+001h)		;8682   ; +0x01 X en la sala (baja)
	ld (ix+001h),a		;8685   ; +0x01 X en la sala (baja)
	ld a,(iy+002h)		;8688   ; +0x02 X en la sala (alta)
	ld (ix+002h),a		;868b   ; +0x02 X en la sala (alta)
	ld a,(iy+005h)		;868e   ; +0x05 fraccion de X
	ld (ix+005h),a		;8691   ; el segundo va con el
	ld a,(iy+006h)		;8694   ; +0x06 X en la pantalla
	ld (ix+006h),a		;8697   ; +0x06 X en la pantalla
	ret			;869a
robot_6_suelo:		; Toca el suelo: se parte en dos, a izquierda y derecha
	ld ix,0d094h		;869b   ; 0xD094 el segundo rayo
	ld (ix+000h),080h		;869f   ; +0x00 estado: bit 7, existe
	ld a,0e8h		;86a3
	ld (iy+004h),a		;86a5   ; +0x04 Y
	ld (ix+004h),a		;86a8   ; +0x04 Y
	xor a			;86ab   ; corren por el suelo
	ld (iy+008h),a		;86ac   ; +0x08 velocidad en Y (alta)
	ld (ix+008h),a		;86af   ; +0x08 velocidad en Y (alta)
	ld (iy+00ah),004h		;86b2   ; +0x0A velocidad en X (alta)
	ld (ix+00ah),0fch		;86b6   ; +0x0A velocidad en X (alta)
	ld a,(0dc8ah)		;86ba   ; 0xDC8A robot: cuenta 1
	and 002h		;86bd
	ld (ix+011h),a		;86bf   ; +0x11 que fotograma
	inc a			;86c2
	ld (iy+011h),a		;86c3   ; +0x11 que fotograma
	ld hl,0dc91h		;86c6   ; 24 vueltas
	inc (hl)			;86c9
	ld a,(hl)			;86ca
	cp 020h		;86cb
	jr nz,robot_6_s2		;86cd   ; robot_6_s2: Sus dibujos
	xor a			;86cf
	ld (ix+000h),a		;86d0   ; +0x00 estado: bit 7, existe
	ld (iy+000h),a		;86d3   ; +0x00 estado: bit 7, existe
	ret			;86d6
robot_6_s2:		; Sus dibujos
	and 018h		;86d7
	rrca			;86d9
	ld b,a			;86da
	ld a,(ix+011h)		;86db   ; +0x11 que fotograma
	or b			;86de
	ld (ix+011h),a		;86df   ; +0x11 que fotograma
	ld a,(iy+011h)		;86e2   ; +0x11 que fotograma
	or b			;86e5
	ld (iy+011h),a		;86e6   ; +0x11 que fotograma
	ret			;86e9
pose_robot:		; De la pose, que trozo de la VRAM es y su caja
	ld a,(0d8a7h)		;86ea   ; 0xD8A7 fase (0 a 5)
	ld l,a			;86ed
	ld h,000h		;86ee   ; el indice, en 16 bits
	add hl,hl			;86f0
	ld de,0b872h		;86f1   ; tabla poses_de_robot
	add hl,de			;86f4   ; la entrada que toca
	ld e,(hl)			;86f5   ; la palabra de la tabla
	inc hl			;86f6   ; cada robot, sus poses
	ld d,(hl)			;86f7
	push de			;86f8
	pop ix		;86f9
	ld l,(ix+000h)		;86fb   ; +0x00 origen X (bajo)
	ld h,(ix+001h)		;86fe   ; +0x01 origen X (alto)
	ld (0c010h),hl		;8701   ; 0xC010 de paso: la frase, o el ancho que se ve
	ld (0dc82h),hl		;8704   ; ancho
	ld l,(ix+002h)		;8707   ; +0x02 origen Y (bajo)
	ld h,(ix+003h)		;870a   ; +0x03 origen Y (alto)
	ld (0c00eh),hl		;870d   ; 0xC00E de paso: la marca que se pone, o el alto
	ld (0dc84h),hl		;8710   ; alto
	inc de			;8713
	inc de			;8714
	inc de			;8715
	inc de			;8716
	ld a,(0dc81h)		;8717   ; 0xDC81 pose del robot (bit 0: mira a la derecha)
	ld l,a			;871a
	ld h,000h		;871b   ; el indice, en 16 bits
	add hl,hl			;871d   ; ocho bytes por pose
	add hl,hl			;871e
	add hl,hl			;871f
	add hl,de			;8720
	push hl			;8721
	pop ix		;8722
	ld l,(ix+000h)		;8724   ; +0x00 origen X (bajo)
	ld h,(ix+001h)		;8727   ; +0x01 origen X (alto)
	ld (0c018h),hl		;872a   ; 0xC018 de paso: en que casilla va, o X de origen
	ld l,(ix+002h)		;872d   ; +0x02 origen Y (bajo)
	ld h,(ix+003h)		;8730   ; +0x03 origen Y (alto)
	ld (0c016h),hl		;8733   ; 0xC016 de paso: donde se pinta, o Y de origen
	ld a,(ix+004h)		;8736   ; +0x04 caja: izquierda
	ld (0dc86h),a		;8739   ; 0xDC86 robot, caja: izquierda
	ld a,(ix+005h)		;873c   ; +0x05 caja: arriba
	ld (0dc87h),a		;873f   ; 0xDC87 robot, caja: arriba
	ld a,(ix+006h)		;8742   ; +0x06 caja: derecha
	ld (0dc88h),a		;8745   ; 0xDC88 robot, caja: derecha
	ld a,(ix+007h)		;8748   ; +0x07 caja: abajo
	ld (0dc89h),a		;874b   ; 0xDC89 robot, caja: abajo
	ld a,(0dc80h)		;874e   ; 0xDC80 Y del robot
	ld l,a			;8751
	ld h,000h		;8752   ; el indice, en 16 bits
	ld (0c012h),hl		;8754   ; 0xC012 de paso: Y en la pantalla
	ret			;8757
recorta_robot:		; Que parte del robot se ve
	ld hl,(0dc7eh)		;8758   ; 0xDC7E X del robot
	ld a,l			;875b
	and 0feh		;875c
	ld l,a			;875e
	ld (0c00ah),hl		;875f   ; 0xC00A de paso: una direccion o una X
	ld a,(0dc7bh)		;8762   ; X de lo que se ve de la sala
	and 0feh		;8765
	ld l,a			;8767
	ld h,000h		;8768   ; el indice, en 16 bits
	ld (0c01ch),hl		;876a   ; 0xC01C de paso: otra direccion
	ld hl,(0c00ah)		;876d   ; 0xC00A de paso: una direccion o una X
	ld de,(0dc82h)		;8770   ; 0xDC82 ancho del robot
	add hl,de			;8774
	ld (0c01ah),hl		;8775   ; 0xC01A de paso: una direccion
	ld hl,(0c00ah)		;8778   ; 0xC00A de paso: una direccion o una X
	ld de,(0c01ch)		;877b   ; 0xC01C de paso: otra direccion
	or a			;877f
	sbc hl,de		;8780
	jr nc,recorta_dcha		;8782   ; recorta_dcha: Se sale por la derecha?
	ld hl,(0c01ah)		;8784   ; 0xC01A de paso: una direccion
	ld de,(0c01ch)		;8787   ; 0xC01C de paso: otra direccion
	or a			;878b
	sbc hl,de		;878c
	jr z,recorta_nada		;878e   ; recorta_nada: Nada
	jr nc,recorta_izda		;8790   ; recorta_izda: Se sale por la izquierda
recorta_nada:		; Nada: ancho 0
	ld hl,00000h		;8792
	ld (0c010h),hl		;8795   ; 0xC010 de paso: la frase, o el ancho que se ve
	ret			;8798
recorta_izda:		; Se sale por la izquierda
	ld hl,(0c01ch)		;8799   ; 0xC01C de paso: otra direccion
	ld de,(0c00ah)		;879c   ; 0xC00A de paso: una direccion o una X
	or a			;87a0
	sbc hl,de		;87a1
	ex de,hl			;87a3
	ld hl,(0c018h)		;87a4   ; 0xC018 de paso: en que casilla va, o X de origen
	add hl,de			;87a7
	ld (0c018h),hl		;87a8   ; 0xC018 de paso: en que casilla va, o X de origen
	ld hl,00000h		;87ab
	ld (0c014h),hl		;87ae   ; 0xC014 de paso: de que pagina, o X en la pantalla
	ld hl,(0c01ah)		;87b1   ; 0xC01A de paso: una direccion
	ld de,(0c01ch)		;87b4   ; 0xC01C de paso: otra direccion
	or a			;87b8
	sbc hl,de		;87b9
	ld (0c010h),hl		;87bb   ; 0xC010 de paso: la frase, o el ancho que se ve
	ret			;87be
recorta_dcha:		; Se sale por la derecha?
	ld hl,(0c00ah)		;87bf   ; 0xC00A de paso: una direccion o una X
	ld de,(0c01ch)		;87c2   ; 0xC01C de paso: otra direccion
	or a			;87c6
	sbc hl,de		;87c7
	ld (0c014h),hl		;87c9   ; 0xC014 de paso: de que pagina, o X en la pantalla
	ld hl,(0c01ch)		;87cc   ; 0xC01C de paso: otra direccion
	ld de,00100h		;87cf
	add hl,de			;87d2
	ld (0c00ch),hl		;87d3   ; 0xC00C de paso: otra direccion
	ld de,(0c01ah)		;87d6   ; 0xC01A de paso: una direccion
	or a			;87da
	sbc hl,de		;87db
	ret nc			;87dd
	ld hl,(0c00ah)		;87de   ; 0xC00A de paso: una direccion o una X
	ld de,(0c00ch)		;87e1   ; 0xC00C de paso: otra direccion
	or a			;87e5
	sbc hl,de		;87e6
	jr nc,recorta_nada_2		;87e8   ; recorta_nada_2: Nada
	ld hl,(0c00ch)		;87ea   ; 0xC00C de paso: otra direccion
	ld de,(0c00ah)		;87ed   ; 0xC00A de paso: una direccion o una X
	or a			;87f1
	sbc hl,de		;87f2
	ld (0c010h),hl		;87f4   ; 0xC010 de paso: la frase, o el ancho que se ve
	ret			;87f7
recorta_nada_2:		; Nada
	ld hl,00000h		;87f8
	ld (0c010h),hl		;87fb   ; 0xC010 de paso: la frase, o el ancho que se ve
	ret			;87fe
orden_robot:		; La copia del robot a la pagina de atras
	ld a,(0d479h)		;87ff   ; 0xD479 pagina que se ve
	or a			;8802
	ld de,00100h		;8803
	jr nz,orden_robot_2		;8806   ; orden_robot_2: La monta
	ld de,00000h		;8808
orden_robot_2:		; La monta
	ld hl,(0c012h)		;880b   ; 0xC012 de paso: Y en la pantalla
	add hl,de			;880e
	ld (0c012h),hl		;880f   ; 0xC012 de paso: Y en la pantalla
	ld hl,(0c018h)		;8812   ; 0xC018 de paso: en que casilla va, o X de origen
	ld (0d464h),hl		;8815   ; 0xD464 la orden del VDP
	ld hl,(0c016h)		;8818   ; 0xC016 de paso: donde se pinta, o Y de origen
	ld (0d466h),hl		;881b   ; 0xD466 la orden: origen Y
	ld hl,(0c014h)		;881e   ; 0xC014 de paso: de que pagina, o X en la pantalla
	ld (0d468h),hl		;8821   ; 0xD468 la orden: destino X
	ld hl,(0c012h)		;8824   ; 0xC012 de paso: Y en la pantalla
	ld (0d46ah),hl		;8827   ; 0xD46A la orden: destino Y
	ld hl,(0c010h)		;882a   ; 0xC010 de paso: la frase, o el ancho que se ve
	ld (0d46ch),hl		;882d   ; 0xD46C la orden: ancho
	ld hl,(0c00eh)		;8830   ; 0xC00E de paso: la marca que se pone, o el alto
	ld (0d46eh),hl		;8833   ; 0xD46E la orden: alto
	xor a			;8836
	ld (0d471h),a		;8837   ; D0h: copia rapida, por bytes
	ld a,0d0h		;883a
	ld (0d472h),a		;883c   ; 0xD472 la orden
	ret			;883f
manda_robot:		; La manda si mide algo
	ld ix,0d464h		;8840   ; 0xD464 la orden del VDP
	ld a,(ix+008h)		;8844   ; +0x08 ancho (R#40)
	or (ix+009h)		;8847   ; +0x09 ancho (R#41)
	ret z			;884a
	ld a,(ix+00ah)		;884b   ; +0x0A alto (R#42)
	or (ix+00bh)		;884e   ; +0x0B alto (R#43)
	ret z			;8851
	ld hl,0d464h		;8852   ; orden en 0xD464
	call 042ceh		;8855   ; orden_vdp: Manda al VDP la orden de HL
	ret			;8858
lee_clave:		; Deshace la clave de 16 letras y, si vale, pone nombre, fase y niveles
	push af			;8859   ; se guarda todo
	push bc			;885a
	push de			;885b
	push hl			;885c
	push ix		;885d
	push iy		;885f
	xor a			;8861
	ld (0dcefh),a		;8862   ; todavia no vale
	call clave_numeros		;8865   ; clave_numeros: De letras a numeros de 0 a 63
	ld ix,0dcdeh		;8868   ; 0xDCDE la clave, en trozos de 6 bits
	ld iy,0dcf0h		;886c   ; 0xDCF0 la clave, en bytes
	call clave_bytes		;8870   ; cuatro grupos de cuatro letras: cuatro de tres bytes
	call clave_bytes		;8873   ; clave_bytes: Tres letras y una con los bits que faltan
	call clave_bytes		;8876   ; clave_bytes: Tres letras y una con los bits que faltan
	call clave_bytes		;8879   ; clave_bytes: Tres letras y una con los bits que faltan
	call clave_tapa		;887c   ; clave_tapa: Y la mascara fija de doce bytes
	call clave_descifra		;887f   ; clave_descifra: Quita el cifrado con el byte 11
	call clave_vale		;8882   ; clave_vale: Vale si la suma de los nueve primeros es la de los bytes 9 y 10
	pop iy		;8885
	pop ix		;8887
	pop hl			;8889   ; se recupera todo
	pop de			;888a
	pop bc			;888b
	pop af			;888c
	ret			;888d
clave_numeros:		; De letras a numeros de 0 a 63
	ld ix,0dc99h		;888e   ; 0xDC99 la clave: 16 letras
	ld iy,0dcdeh		;8892   ; 0xDCDE la clave, en trozos de 6 bits
	ld b,010h		;8896
clave_numero:		; Uno
	ld a,(ix+000h)		;8898   ; +0x00 byte 0 de la clave
	call clave_numero_1		;889b   ; clave_numero_1: La tabla, desde la letra 3Ah
	ld (iy+000h),a		;889e   ; +0x00 el siguiente
	inc ix		;88a1
	inc iy		;88a3
	djnz clave_numero		;88a5   ; clave_numero: Uno
	ret			;88a7
clave_resto:		; `ld a,88h / ret`: nadie llega
	ld a,088h		;88a8
	ret			;88aa
clave_numero_1:		; La tabla, desde la letra 3Ah
	push ix		;88ab
	ld ix,0b9b9h		;88ad   ; tabla letra_a_numero
	sub 03ah		;88b1   ; desde 3Ah
	ld d,000h		;88b3
	ld e,a			;88b5
	add ix,de		;88b6
	ld a,(ix+000h)		;88b8   ; +0x00 byte 0 de la clave
	pop ix		;88bb
	ret			;88bd
clave_bytes:		; Tres letras y una con los bits que faltan: tres bytes
	ld a,(ix+000h)		;88be   ; +0x00 byte 0 de la clave
	rlca			;88c1   ; los seis altos
	rlca			;88c2
	and 0fch		;88c3
	ld (iy+000h),a		;88c5   ; +0x00 el siguiente
	ld a,(ix+001h)		;88c8   ; +0x01 byte 1 de la clave
	rlca			;88cb
	rlca			;88cc
	and 0fch		;88cd
	ld (iy+001h),a		;88cf
	ld a,(ix+002h)		;88d2   ; +0x02 byte 2 de la clave
	rlca			;88d5
	rlca			;88d6
	and 0fch		;88d7
	ld (iy+002h),a		;88d9
	call clave_dos_bits		;88dc   ; clave_dos_bits: Los dos bajos de cada uno, en la cuarta letra
	ld d,000h		;88df
	ld e,003h		;88e1
	add iy,de		;88e3
	inc e			;88e5
	add ix,de		;88e6
	ret			;88e8
clave_dos_bits:		; Los dos bajos de cada uno, en la cuarta letra
	ld a,(ix+003h)		;88e9   ; +0x03 byte 3 de la clave
	rrca			;88ec
	rrca			;88ed
	rrca			;88ee
	rrca			;88ef
	and 003h		;88f0
	or (iy+000h)		;88f2   ; +0x00 el siguiente
	ld (iy+000h),a		;88f5   ; +0x00 el siguiente
	ld a,(ix+003h)		;88f8   ; +0x03 byte 3 de la clave
	rrca			;88fb
	rrca			;88fc
	and 003h		;88fd
	or (iy+001h)		;88ff
	ld (iy+001h),a		;8902
	ld a,(ix+003h)		;8905   ; +0x03 byte 3 de la clave
	and 003h		;8908
	or (iy+002h)		;890a
	ld (iy+002h),a		;890d
	ret			;8910
clave_descifra:		; Quita el cifrado con el byte 11
	ld ix,0dcf0h		;8911   ; 0xDCF0 la clave, en bytes
	ld d,(ix+00bh)		;8915   ; +0x0B con que se cifra
	ld b,00bh		;8918
clave_descifra_1:		; Uno
	ld a,(ix+000h)		;891a   ; +0x00 byte 0 de la clave
	xor d			;891d
	ld (ix+000h),a		;891e   ; +0x00 byte 0 de la clave
	inc ix		;8921
	djnz clave_descifra_1		;8923   ; clave_descifra_1: Uno
	ret			;8925
clave_tapa:		; Y la mascara fija de doce bytes
	ld ix,0dcf0h		;8926   ; 0xDCF0 la clave, en bytes
	ld iy,0bc14h		;892a   ; tabla mascara_de_la_clave
	ld b,00ch		;892e
clave_tapa_1:		; Uno
	ld a,(ix+000h)		;8930   ; +0x00 byte 0 de la clave
	ld d,(iy+000h)		;8933   ; +0x00 el siguiente
	xor d			;8936
	ld (ix+000h),a		;8937   ; +0x00 byte 0 de la clave
	inc ix		;893a
	inc iy		;893c
	djnz clave_tapa_1		;893e   ; clave_tapa_1: Uno
	ret			;8940
clave_vale:		; Vale si la suma de los nueve primeros es la de los bytes 9 y 10
	call clave_suma		;8941   ; clave_suma: Suma nueve bytes, en DE
	ld ix,0dcf0h		;8944   ; 0xDCF0 la clave, en bytes
	ld a,(ix+009h)		;8948   ; +0x09 suma (alta)
	cp d			;894b
	jp nz,clave_no		;894c   ; clave_no: No vale
	ld a,(ix+00ah)		;894f   ; +0x0A suma (baja)
	cp e			;8952
	jp nz,clave_no		;8953   ; clave_no: No vale
	ld a,001h		;8956   ; vale
	ld (0dcefh),a		;8958   ; 0xDCEF la clave vale
	ld ix,0dcf0h		;895b   ; 0xDCF0 la clave, en bytes
	ld iy,0dca9h		;895f   ; las cuatro letras del nombre
	ld a,(ix+000h)		;8963   ; +0x00 byte 0 de la clave
	ld (iy+000h),a		;8966   ; +0x00 el siguiente
	inc iy		;8969
	ld a,(ix+001h)		;896b   ; +0x01 byte 1 de la clave
	ld (iy+000h),a		;896e   ; +0x00 el siguiente
	inc iy		;8971
	ld a,(ix+003h)		;8973   ; +0x03 byte 3 de la clave
	ld (iy+000h),a		;8976   ; +0x00 el siguiente
	inc iy		;8979
	ld a,(ix+004h)		;897b   ; +0x04 byte 4 de la clave
	ld (iy+000h),a		;897e   ; +0x00 el siguiente
	ld a,(ix+006h)		;8981   ; +0x06 byte 6 de la clave
	rrca			;8984
	rrca			;8985   ; byte 6: fase y salto
	rrca			;8986
	rrca			;8987
	and 00fh		;8988
	ld (0d8a7h),a		;898a   ; 0xD8A7 fase (0 a 5)
	ld a,(ix+006h)		;898d   ; +0x06 byte 6 de la clave
	and 00fh		;8990
	ld (0d8c4h),a		;8992   ; 0xD8C4 nivel de salto
	ld a,(ix+007h)		;8995   ; byte 7: patada y golpe
	rrca			;8998
	rrca			;8999
	rrca			;899a
	rrca			;899b
	and 00fh		;899c
	ld (0d8c3h),a		;899e   ; 0xD8C3 nivel de patada
	ld a,(ix+007h)		;89a1   ; +0x07 byte 7 de la clave
	and 00fh		;89a4
	ld (0d8c5h),a		;89a6   ; 0xD8C5 nivel de golpe
clave_no:		; No vale
	ret			;89a9
clave_suma:		; Suma nueve bytes, en DE
	ld ix,0dcf0h		;89aa   ; 0xDCF0 la clave, en bytes
	ld iy,00000h		;89ae
	ld b,009h		;89b2
clave_suma_1:		; Uno
	ld d,000h		;89b4
	ld e,(ix+000h)		;89b6   ; +0x00 byte 0 de la clave
	add iy,de		;89b9
	inc ix		;89bb
	djnz clave_suma_1		;89bd   ; clave_suma_1: Uno
	push iy		;89bf
	pop de			;89c1
	ret			;89c2
pide_nombre:		; Empieza de cero: pide un nombre de cuatro letras
	push ix		;89c3
	push iy		;89c5
	push af			;89c7   ; se guarda todo
	push bc			;89c8
	push de			;89c9
	push hl			;89ca
	call 05358h		;89cb   ; prepara_pantalla: Apaga, borra la VRAM y deja a cero la orden, las cosas y la paleta
	call 0414fh		;89ce   ; enciende: Enciende la pantalla
	ld a,069h		;89d1   ; cuatro rayas
	ld ix,0dca9h		;89d3   ; 0xDCA9 el nombre: 4 letras
	ld (ix+000h),a		;89d7
	ld (ix+001h),a		;89da
	ld (ix+002h),a		;89dd
	ld (ix+003h),a		;89e0
	xor a			;89e3
	ld (0dcbch),a		;89e4   ; 0xDCBC tecla que toca
	ld (0dcbdh),a		;89e7   ; 0xDCBD letra que se escribe
	ld (0dcbeh),a		;89ea   ; 0xDCBE que letra es
	ld a,003h		;89ed   ; el teclado, tres columnas a la derecha
	ld (0dcb9h),a		;89ef   ; 0xDCB9 columna del teclado
	call teclado		;89f2   ; teclado: Pinta el marco y las letras
	call hueco_nombre		;89f5   ; hueco_nombre: El recuadro donde sale el nombre
	xor a			;89f8
	call 053f6h		;89f9   ; funde_a: Sube los colores desde el negro hasta la paleta A, en siete pasos
	call cartel_nombre		;89fc   ; cartel_nombre: El letrero que pide el nombre
	ld hl,0bb86h		;89ff   ; tres copias para que aparezca de golpe
	call 042ceh		;8a02   ; orden_vdp: Manda al VDP la orden de HL
	call 04d65h		;8a05   ; espera_vdp: Espera a que el VDP acabe la orden
	ld hl,0bb95h		;8a08   ; orden en 0xBB95
	call 042ceh		;8a0b   ; orden_vdp: Manda al VDP la orden de HL
	call 04d65h		;8a0e   ; espera_vdp: Espera a que el VDP acabe la orden
	call espera_tecla		;8a11   ; espera_tecla: Espera a que se apriete algo, moviendo el azar
	ld hl,0bba4h		;8a14   ; orden en 0xBBA4
	call 042ceh		;8a17   ; orden_vdp: Manda al VDP la orden de HL
	call 04d65h		;8a1a   ; espera_vdp: Espera a que el VDP acabe la orden
	ld hl,00203h		;8a1d
	ld (0dcbah),hl		;8a20   ; 0xDCBA cursor
	ld a,(0dcb9h)		;8a23   ; 0xDCB9 columna del teclado
	add a,h			;8a26
	ld h,a			;8a27
	call cursor_pon		;8a28   ; cursor_pon: Pinta el cursor
	ld hl,01412h		;8a2b
	ld a,(0dcb9h)		;8a2e   ; 0xDCB9 columna del teclado
	add a,h			;8a31
	ld h,a			;8a32
	call marca_pon		;8a33   ; marca_pon: La marca debajo de la letra que toca
	call escribe		;8a36   ; escribe: Elegir letras
	xor a			;8a39
	ld (0d8a7h),a		;8a3a   ; 0xD8A7 fase (0 a 5)
	call 05456h		;8a3d   ; apaga_colores: Baja los colores a negro, en siete pasos
	pop hl			;8a40   ; se recupera todo
	pop de			;8a41
	pop bc			;8a42
	pop af			;8a43
	pop iy		;8a44
	pop ix		;8a46
	ret			;8a48
teclado:		; Pinta el marco y las letras
	ld h,001h		;8a49
	ld l,001h		;8a4b
	ld a,(0dcb9h)		;8a4d   ; 0xDCB9 columna del teclado
	add a,h			;8a50
	ld h,a			;8a51
	call teclado_cabeza		;8a52   ; teclado_cabeza: La cabecera, con su letrero
	ld ix,0ba34h		;8a55   ; tabla teclado_pintado
	ld a,(ix+000h)		;8a59
	ld b,009h		;8a5c
teclado_fila:		; Un renglon
	ld c,016h		;8a5e
	call renglon		;8a60   ; renglon: Un renglon del marco
	call teclado_letras		;8a63   ; teclado_letras: Un renglon de letras
	djnz teclado_fila		;8a66   ; teclado_fila: Un renglon
	ld c,016h		;8a68
	call renglon		;8a6a   ; renglon: Un renglon del marco
	jp teclado_pie		;8a6d   ; teclado_pie: El pie del marco
teclado_cabeza:		; La cabecera, con su letrero
	push hl			;8a70
	ld a,02ch		;8a71   ; letra 0x2C
	call 04b16h		;8a73   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	inc h			;8a76
	ld a,02ah		;8a77   ; letra 0x2A
	call 04b16h		;8a79   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	inc h			;8a7c
	call 04b16h		;8a7d   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	inc h			;8a80
	ld ix,0ba1dh		;8a81   ; texto en 0xBA1D
	ld a,(ix+000h)		;8a85
	call rotulo		;8a88   ; rotulo: Escribe el texto de IX hasta FFh
	ld b,010h		;8a8b
teclado_raya:		; Raya
	ld a,02ah		;8a8d   ; letra 0x2A
	call 04b16h		;8a8f   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	inc h			;8a92
	djnz teclado_raya		;8a93   ; teclado_raya: Raya
	ld a,02dh		;8a95   ; letra 0x2D
	call 04b16h		;8a97   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	pop hl			;8a9a
	inc l			;8a9b
	ret			;8a9c
teclado_letras:		; Un renglon de letras
	push bc			;8a9d
	push hl			;8a9e
	ld b,018h		;8a9f
teclado_letra:		; Una
	call 04b16h		;8aa1   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	inc ix		;8aa4
	ld a,(ix+000h)		;8aa6
	inc h			;8aa9
	djnz teclado_letra		;8aaa   ; teclado_letra: Una
	pop hl			;8aac
	pop bc			;8aad
	inc l			;8aae
	ret			;8aaf
teclado_pie:		; El pie del marco
	push hl			;8ab0
	ld a,02eh		;8ab1   ; letra 0x2E
	call 04b16h		;8ab3   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	inc h			;8ab6
	ld b,016h		;8ab7
teclado_pie_1:		; Raya
	ld a,02ah		;8ab9   ; letra 0x2A
	call 04b16h		;8abb   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	inc h			;8abe
	djnz teclado_pie_1		;8abf   ; teclado_pie_1: Raya
	ld a,02fh		;8ac1   ; letra 0x2F
	call 04b16h		;8ac3   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	pop hl			;8ac6
	ret			;8ac7
cartel_nombre:		; El letrero que pide el nombre
	ld hl,00020h		;8ac8   ; columna 0x00, fila 0x20
	ld a,02ch		;8acb   ; letra 0x2C
	call 04b16h		;8acd   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	ld a,02ah		;8ad0   ; letra 0x2A
	ld b,00eh		;8ad2
cartel_n1:		; Raya
	inc h			;8ad4
	call 04b16h		;8ad5   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	djnz cartel_n1		;8ad8   ; cartel_n1: Raya
	inc h			;8ada
	ld a,02dh		;8adb   ; letra 0x2D
	call 04b16h		;8add   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	ld h,000h		;8ae0
	inc l			;8ae2
	ld c,00eh		;8ae3
	call renglon		;8ae5   ; renglon: Un renglon del marco
	ld a,02bh		;8ae8   ; letra 0x2B
	call 04b16h		;8aea   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	inc h			;8aed
	inc h			;8aee
	ld ix,0ba27h		;8aef   ; texto en 0xBA27
	ld a,(ix+000h)		;8af3
	call rotulo		;8af6   ; rotulo: Escribe el texto de IX hasta FFh
	inc h			;8af9
	ld a,02bh		;8afa   ; letra 0x2B
	call 04b16h		;8afc   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	ld h,000h		;8aff
	inc l			;8b01
	ld c,00eh		;8b02
	call renglon		;8b04   ; renglon: Un renglon del marco
	ld a,02eh		;8b07   ; letra 0x2E
	call 04b16h		;8b09   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	ld a,02ah		;8b0c   ; letra 0x2A
	ld b,00eh		;8b0e
cartel_n2:		; Raya
	inc h			;8b10
	call 04b16h		;8b11   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	djnz cartel_n2		;8b14   ; cartel_n2: Raya
	inc h			;8b16
	ld a,02fh		;8b17
	jp 04b16h		;8b19   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
espera_tecla:		; Espera a que se apriete algo, moviendo el azar
	push af			;8b1c
	push hl			;8b1d
espera_tecla_1:		; Otra vez
	call 04102h		;8b1e   ; azar: Un numero al azar en HL, de 0 a HL-1
	call 04cdah		;8b21   ; lee_mando: Lee cursores, mando 1, espacio y GRAPH
	ld a,(0d475h)		;8b24   ; 0xD475 recien apretado
	cp 000h		;8b27
	jp z,espera_tecla_1		;8b29   ; espera_tecla_1: Otra vez
	pop hl			;8b2c
	pop af			;8b2d
	ret			;8b2e
hueco_nombre:		; El recuadro donde sale el nombre
	ld hl,0150fh		;8b2f
	call hueco_cabeza		;8b32   ; hueco_cabeza: Su cabecera
	ld c,006h		;8b35
	call renglon_vacio		;8b37   ; renglon_vacio: Un renglon del marco, borrado por dentro
	push hl			;8b3a
	ld a,02bh		;8b3b   ; letra 0x2B
	call 04b16h		;8b3d   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	inc h			;8b40
	ld a,069h		;8b41   ; letra 0x69
	ld b,004h		;8b43
hueco_nombre_1:		; Una raya por letra
	inc h			;8b45
	call 04b16h		;8b46   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	djnz hueco_nombre_1		;8b49   ; hueco_nombre_1: Una raya por letra
	inc h			;8b4b
	ld a,06ah		;8b4c   ; letra 0x6A
	call 04b16h		;8b4e   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	inc h			;8b51
	ld a,02bh		;8b52   ; letra 0x2B
	call 04b16h		;8b54   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	pop hl			;8b57
	inc l			;8b58
	ld c,006h		;8b59
	call renglon_vacio		;8b5b   ; renglon_vacio: Un renglon del marco, borrado por dentro
	jp hueco_pie		;8b5e   ; hueco_pie: Su pie
hueco_cabeza:		; Su cabecera
	push hl			;8b61
	ld a,02ch		;8b62   ; letra 0x2C
	call 04b16h		;8b64   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	inc h			;8b67
	ld a,02ah		;8b68   ; letra 0x2A
	call 04b16h		;8b6a   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	inc h			;8b6d
	ld ix,0ba22h		;8b6e   ; texto en 0xBA22
	ld a,(ix+000h)		;8b72
	call rotulo		;8b75   ; rotulo: Escribe el texto de IX hasta FFh
	ld a,02ah		;8b78   ; letra 0x2A
	call 04b16h		;8b7a   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	inc h			;8b7d
	ld a,02dh		;8b7e   ; letra 0x2D
	call 04b16h		;8b80   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	pop hl			;8b83
	inc l			;8b84
	ret			;8b85
hueco_pie:		; Su pie
	ld a,02eh		;8b86   ; letra 0x2E
	call 04b16h		;8b88   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	ld a,02ah		;8b8b   ; letra 0x2A
	ld b,006h		;8b8d
hueco_pie_1:		; Raya
	inc h			;8b8f
	call 04b16h		;8b90   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	djnz hueco_pie_1		;8b93   ; hueco_pie_1: Raya
	inc h			;8b95
	ld a,02fh		;8b96
	jp 04b16h		;8b98   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
escribe:		; Elegir letras: cursores, A escribe y B va a los lados
	halt			;8b9b   ; un cuadro
	halt			;8b9c   ; un cuadro
	call que_tecla		;8b9d   ; que_tecla: De la posicion del cursor, el numero de tecla
	call que_letra		;8ba0   ; que_letra: La letra de esa tecla
	call 04cdah		;8ba3   ; en que tecla esta
	ld a,(0d476h)		;8ba6   ; que letra es
	bit 5,a		;8ba9   ; boton A
	call nz,escribe_a		;8bab   ; boton A
	bit 4,a		;8bae
	call nz,escribe_b		;8bb0   ; boton B
	and 00fh		;8bb3   ; los cuatro lados
	cp 000h		;8bb5
	call nz,cursor		;8bb7   ; cursor: Mueve el cursor
	ld a,(0dcbeh)		;8bba   ; 0xDCBE que letra es
	cp 029h		;8bbd   ; 29h: la tecla de acabar
	jp nz,escribe		;8bbf   ; escribe: Elegir letras
	ret			;8bc2
escribe_a:		; Boton A: escribe la letra
	push af			;8bc3
	push bc			;8bc4
	push de			;8bc5
	push ix		;8bc6
	ld a,(0dcbeh)		;8bc8   ; 0xDCBE que letra es
	cp 015h		;8bcb   ; 15h: un sitio a la derecha
	call z,escribe_dcha		;8bcd   ; escribe_dcha: Un sitio a la derecha, si ya hay letra
	cp 011h		;8bd0   ; 11h: un sitio a la izquierda
	call z,escribe_izda		;8bd2   ; escribe_izda: Un sitio a la izquierda
	cp 014h		;8bd5   ; 14h: acabar
	call z,escribe_acaba		;8bd7   ; escribe_acaba: Lo que no se ha escrito, en blanco
	cp 000h		;8bda
	jp z,escribe_a_fin		;8bdc   ; escribe_a_fin: Listo
	ld a,(0dcbdh)		;8bdf   ; cuatro como mucho
	cp 004h		;8be2
	jp z,escribe_a_fin		;8be4   ; escribe_a_fin: Listo
	ld ix,0dca9h		;8be7   ; 0xDCA9 el nombre: 4 letras
	ld d,000h		;8beb
	ld e,a			;8bed
	add ix,de		;8bee
	ld a,(0dcbeh)		;8bf0   ; 0xDCBE que letra es
	ld (ix+000h),a		;8bf3
	ld a,(0dcbdh)		;8bf6   ; 0xDCBD letra que se escribe
	cp 003h		;8bf9
	call nz,escribe_sigue		;8bfb   ; escribe_sigue: Pasa al sitio siguiente
	call pinta_nombre		;8bfe   ; pinta_nombre: Escribe el nombre
escribe_a_fin:		; Listo
	pop ix		;8c01
	pop de			;8c03
	pop bc			;8c04
	pop af			;8c05
	xor a			;8c06
	ret			;8c07
escribe_sigue:		; Pasa al sitio siguiente
	call marca_quita		;8c08   ; marca_quita: La quita
	ld a,(0dcbdh)		;8c0b   ; 0xDCBD letra que se escribe
	inc a			;8c0e
	ld (0dcbdh),a		;8c0f   ; 0xDCBD letra que se escribe
	jp marca_pon		;8c12   ; marca_pon: La marca debajo de la letra que toca
escribe_dcha:		; Un sitio a la derecha, si ya hay letra
	ld a,(0dcbdh)		;8c15   ; 0xDCBD letra que se escribe
	cp 003h		;8c18
	jp z,escribe_dcha_f		;8c1a   ; escribe_dcha_f: Listo
	ld ix,0dca9h		;8c1d   ; 0xDCA9 el nombre: 4 letras
	ld d,000h		;8c21
	ld e,a			;8c23
	add ix,de		;8c24
	ld a,(ix+000h)		;8c26
	cp 069h		;8c29
	jp z,escribe_dcha_f		;8c2b   ; escribe_dcha_f: Listo
	call marca_quita		;8c2e   ; marca_quita: La quita
	ld a,(0dcbdh)		;8c31   ; 0xDCBD letra que se escribe
	inc a			;8c34
	ld (0dcbdh),a		;8c35   ; 0xDCBD letra que se escribe
	call marca_pon		;8c38   ; marca_pon: La marca debajo de la letra que toca
escribe_dcha_f:		; Listo
	xor a			;8c3b
	ret			;8c3c
escribe_izda:		; Un sitio a la izquierda
	ld a,(0dcbdh)		;8c3d   ; 0xDCBD letra que se escribe
	cp 000h		;8c40
	jp z,escribe_izda_f		;8c42   ; escribe_izda_f: Listo
	call marca_quita		;8c45   ; marca_quita: La quita
	ld a,(0dcbdh)		;8c48   ; 0xDCBD letra que se escribe
	dec a			;8c4b
	ld (0dcbdh),a		;8c4c   ; 0xDCBD letra que se escribe
	call marca_pon		;8c4f   ; marca_pon: La marca debajo de la letra que toca
escribe_izda_f:		; Listo
	xor a			;8c52
	ret			;8c53
escribe_acaba:		; Lo que no se ha escrito, en blanco
	ld ix,0dca9h		;8c54   ; 0xDCA9 el nombre: 4 letras
	ld b,004h		;8c58
escribe_acaba_1:		; Una letra
	ld a,(ix+000h)		;8c5a
	cp 069h		;8c5d
	call z,escribe_blanco		;8c5f   ; escribe_blanco: En blanco
	inc ix		;8c62
	djnz escribe_acaba_1		;8c64   ; escribe_acaba_1: Una letra
	ld a,029h		;8c66
	ld (0dcbeh),a		;8c68   ; 0xDCBE que letra es
	xor a			;8c6b
	ret			;8c6c
escribe_blanco:		; En blanco
	ld a,06ah		;8c6d
	ld (ix+000h),a		;8c6f
	ret			;8c72
escribe_b:		; Boton B con derecha o izquierda: mueve el sitio
	bit 0,a		;8c73
	jp nz,escribe_b_d		;8c75   ; escribe_b_d: A la derecha
	bit 1,a		;8c78
	jp nz,escribe_b_i		;8c7a   ; escribe_b_i: A la izquierda
	jp escribe_b_f		;8c7d   ; escribe_b_f: Listo
escribe_b_d:		; A la derecha
	ld a,(0dcbdh)		;8c80   ; 0xDCBD letra que se escribe
	cp 003h		;8c83
	jp z,escribe_b_f		;8c85   ; escribe_b_f: Listo
	ld ix,0dca9h		;8c88   ; 0xDCA9 el nombre: 4 letras
	ld d,000h		;8c8c
	ld e,a			;8c8e
	add ix,de		;8c8f
	ld a,(ix+000h)		;8c91
	cp 069h		;8c94
	jp z,escribe_b_f		;8c96   ; escribe_b_f: Listo
	call marca_quita		;8c99   ; marca_quita: La quita
	ld a,(0dcbdh)		;8c9c   ; 0xDCBD letra que se escribe
	inc a			;8c9f
	ld (0dcbdh),a		;8ca0   ; 0xDCBD letra que se escribe
	call marca_pon		;8ca3   ; marca_pon: La marca debajo de la letra que toca
	jp escribe_b_f		;8ca6   ; escribe_b_f: Listo
escribe_b_i:		; A la izquierda
	ld a,(0dcbdh)		;8ca9   ; 0xDCBD letra que se escribe
	cp 000h		;8cac
	jp z,escribe_b_f		;8cae   ; escribe_b_f: Listo
	call marca_quita		;8cb1   ; marca_quita: La quita
	dec a			;8cb4
	ld (0dcbdh),a		;8cb5   ; 0xDCBD letra que se escribe
	call marca_pon		;8cb8   ; marca_pon: La marca debajo de la letra que toca
escribe_b_f:		; Listo
	xor a			;8cbb
	ret			;8cbc
cursor:		; Mueve el cursor
	ld hl,(0dcbah)		;8cbd   ; 0xDCBA cursor
	bit 0,a		;8cc0
	call nz,cursor_dcha		;8cc2   ; cursor_dcha: Derecha
	bit 1,a		;8cc5
	call nz,cursor_izda		;8cc7   ; cursor_izda: Izquierda
	bit 2,a		;8cca
	call nz,cursor_abajo		;8ccc   ; cursor_abajo: Abajo
	bit 3,a		;8ccf
	call nz,cursor_arriba		;8cd1   ; cursor_arriba: Arriba
	ret			;8cd4
cursor_dcha:		; Derecha
	ld a,(0dcbeh)		;8cd5   ; 0xDCBE que letra es
	cp 014h		;8cd8
	jp z,cursor_d2		;8cda   ; cursor_d2: Del borde, a la primera columna
	cp 015h		;8cdd
	jp z,cursor_d2		;8cdf   ; cursor_d2: Del borde, a la primera columna
	cp 011h		;8ce2
	jp z,cursor_d2		;8ce4   ; cursor_d2: Del borde, a la primera columna
	ld a,h			;8ce7
	cp 015h		;8ce8
	jp z,cursor_d2		;8cea   ; cursor_d2: Del borde, a la primera columna
	cp 00ah		;8ced
	jp z,cursor_d3		;8cef   ; cursor_d3: Salta el hueco del centro
	call cursor_quita		;8cf2   ; cursor_quita: Lo borra
	inc h			;8cf5
	inc h			;8cf6
	ld (0dcbah),hl		;8cf7   ; 0xDCBA cursor
	call cursor_pon		;8cfa   ; cursor_pon: Pinta el cursor
	jp cursor_d4		;8cfd   ; cursor_d4: Listo
cursor_d2:		; Del borde, a la primera columna
	call cursor_quita		;8d00   ; cursor_quita: Lo borra
	ld h,002h		;8d03
	ld (0dcbah),hl		;8d05   ; 0xDCBA cursor
	call cursor_pon		;8d08   ; cursor_pon: Pinta el cursor
	jp cursor_d4		;8d0b   ; cursor_d4: Listo
cursor_d3:		; Salta el hueco del centro
	call cursor_quita		;8d0e   ; cursor_quita: Lo borra
	ld h,00dh		;8d11
	ld (0dcbah),hl		;8d13   ; 0xDCBA cursor
	call cursor_pon		;8d16   ; cursor_pon: Pinta el cursor
cursor_d4:		; Listo
	xor a			;8d19
	ret			;8d1a
cursor_izda:		; Izquierda
	ld a,(0dcbeh)		;8d1b   ; 0xDCBE que letra es
	cp 058h		;8d1e
	jp z,cursor_i4		;8d20   ; cursor_i4: A las teclas de ordenes
	cp 060h		;8d23
	jp z,cursor_i4		;8d25   ; cursor_i4: A las teclas de ordenes
	cp 05dh		;8d28
	jp z,cursor_i4		;8d2a   ; cursor_i4: A las teclas de ordenes
	ld a,h			;8d2d
	cp 002h		;8d2e
	jp z,cursor_i2		;8d30   ; cursor_i2: Del borde, a la ultima
	cp 00dh		;8d33
	jp z,cursor_i3		;8d35   ; cursor_i3: Salta el hueco del centro
	call cursor_quita		;8d38   ; cursor_quita: Lo borra
	dec h			;8d3b
	dec h			;8d3c
	ld (0dcbah),hl		;8d3d   ; 0xDCBA cursor
	call cursor_pon		;8d40   ; cursor_pon: Pinta el cursor
	jp cursor_i5		;8d43   ; cursor_i5: Listo
cursor_i2:		; Del borde, a la ultima
	call cursor_quita		;8d46   ; cursor_quita: Lo borra
	ld h,015h		;8d49
	ld (0dcbah),hl		;8d4b   ; 0xDCBA cursor
	call cursor_pon		;8d4e   ; cursor_pon: Pinta el cursor
	jp cursor_i5		;8d51   ; cursor_i5: Listo
cursor_i3:		; Salta el hueco del centro
	call cursor_quita		;8d54   ; cursor_quita: Lo borra
	ld h,00ah		;8d57
	ld (0dcbah),hl		;8d59   ; 0xDCBA cursor
	call cursor_pon		;8d5c   ; cursor_pon: Pinta el cursor
	jp cursor_i5		;8d5f   ; cursor_i5: Listo
cursor_i4:		; A las teclas de ordenes
	call cursor_quita		;8d62   ; cursor_quita: Lo borra
	ld h,00dh		;8d65
	ld (0dcbah),hl		;8d67   ; 0xDCBA cursor
	call cursor_pon		;8d6a   ; cursor_pon: Pinta el cursor
	jp cursor_i5		;8d6d   ; cursor_i5: Listo
cursor_i5:		; Listo
	xor a			;8d70
	ret			;8d71
cursor_abajo:		; Abajo
	ld a,(0dcbeh)		;8d72   ; 0xDCBE que letra es
	cp 037h		;8d75
	jp z,cursor_ab3		;8d77   ; cursor_ab3: A las teclas de ordenes
	cp 038h		;8d7a
	jp z,cursor_ab3		;8d7c   ; cursor_ab3: A las teclas de ordenes
	cp 039h		;8d7f
	jp z,cursor_ab3		;8d81   ; cursor_ab3: A las teclas de ordenes
	cp 06ah		;8d84
	jp z,cursor_ab3		;8d86   ; cursor_ab3: A las teclas de ordenes
	ld a,l			;8d89
	cp 013h		;8d8a
	jp z,cursor_ab2		;8d8c   ; cursor_ab2: Del borde, arriba
	call cursor_quita		;8d8f   ; cursor_quita: Lo borra
	inc l			;8d92
	inc l			;8d93
	ld (0dcbah),hl		;8d94   ; 0xDCBA cursor
	call cursor_pon		;8d97   ; cursor_pon: Pinta el cursor
	jp cursor_ab4		;8d9a   ; cursor_ab4: Listo
cursor_ab2:		; Del borde, arriba
	call cursor_quita		;8d9d   ; cursor_quita: Lo borra
	ld l,003h		;8da0
	ld (0dcbah),hl		;8da2   ; 0xDCBA cursor
	call cursor_pon		;8da5   ; cursor_pon: Pinta el cursor
	jp cursor_ab4		;8da8   ; cursor_ab4: Listo
cursor_ab3:		; A las teclas de ordenes
	call cursor_quita		;8dab   ; cursor_quita: Lo borra
	ld h,00dh		;8dae
	ld l,00fh		;8db0
	ld (0dcbah),hl		;8db2   ; 0xDCBA cursor
	call cursor_pon		;8db5   ; cursor_pon: Pinta el cursor
	jp cursor_ab4		;8db8   ; cursor_ab4: Listo
cursor_ab4:		; Listo
	xor a			;8dbb
	ret			;8dbc
cursor_arriba:		; Arriba
	ld a,(0dcbeh)		;8dbd   ; 0xDCBE que letra es
	cp 080h		;8dc0
	jp z,cursor_ar3		;8dc2   ; cursor_ar3: A las teclas de ordenes
	cp 081h		;8dc5
	jp z,cursor_ar3		;8dc7   ; cursor_ar3: A las teclas de ordenes
	cp 082h		;8dca
	jp z,cursor_ar3		;8dcc   ; cursor_ar3: A las teclas de ordenes
	cp 083h		;8dcf
	jp z,cursor_ar3		;8dd1   ; cursor_ar3: A las teclas de ordenes
	ld a,l			;8dd4
	cp 003h		;8dd5
	jp z,cursor_ar2		;8dd7   ; cursor_ar2: Del borde, abajo
	call cursor_quita		;8dda   ; cursor_quita: Lo borra
	dec l			;8ddd
	dec l			;8dde
	ld (0dcbah),hl		;8ddf   ; 0xDCBA cursor
	call cursor_pon		;8de2   ; cursor_pon: Pinta el cursor
	jp cursor_ar4		;8de5   ; cursor_ar4: Listo
cursor_ar2:		; Del borde, abajo
	call cursor_quita		;8de8   ; cursor_quita: Lo borra
	ld l,013h		;8deb
	ld (0dcbah),hl		;8ded   ; 0xDCBA cursor
	call cursor_pon		;8df0   ; cursor_pon: Pinta el cursor
	jp cursor_ar4		;8df3   ; cursor_ar4: Listo
cursor_ar3:		; A las teclas de ordenes
	call cursor_quita		;8df6   ; cursor_quita: Lo borra
	ld h,00dh		;8df9
	ld l,013h		;8dfb
	ld (0dcbah),hl		;8dfd   ; 0xDCBA cursor
	call cursor_pon		;8e00   ; cursor_pon: Pinta el cursor
	jp cursor_ar4		;8e03   ; cursor_ar4: Listo
cursor_ar4:		; Listo
	xor a			;8e06
	ret			;8e07
que_tecla:		; De la posicion del cursor, el numero de tecla
	push af			;8e08
	push bc			;8e09
	push de			;8e0a
	ld bc,(0dcbah)		;8e0b   ; 0xDCBA cursor
	ld a,b			;8e0f
	sub 002h		;8e10
	and 07eh		;8e12
	rrca			;8e14
	ld b,a			;8e15
	ld a,c			;8e16
	sub 003h		;8e17   ; diez teclas por fila
	ld c,a			;8e19
	rlca			;8e1a
	rlca			;8e1b
	add a,c			;8e1c
	add a,b			;8e1d   ; cinco por renglon
	ld (0dcbch),a		;8e1e   ; 0xDCBC tecla que toca
	pop de			;8e21
	pop bc			;8e22
	pop af			;8e23
	ret			;8e24
que_letra:		; La letra de esa tecla
	push ix		;8e25
	push af			;8e27
	push bc			;8e28
	ld ix,0bb2ch		;8e29   ; tabla teclado_letras
	ld a,(0dcbch)		;8e2d   ; 0xDCBC tecla que toca
	ld b,000h		;8e30
	ld c,a			;8e32
	add ix,bc		;8e33
	ld a,(ix+000h)		;8e35
	ld (0dcbeh),a		;8e38   ; 0xDCBE que letra es
	pop bc			;8e3b
	pop af			;8e3c
	pop ix		;8e3d
	ret			;8e3f
pinta_nombre:		; Escribe el nombre
	push ix		;8e40
	push af			;8e42
	push bc			;8e43
	push hl			;8e44
	ld hl,01711h		;8e45
	ld ix,0dca9h		;8e48   ; 0xDCA9 el nombre: 4 letras
	ld a,(ix+000h)		;8e4c
	ld b,004h		;8e4f
pinta_nombre_1:		; Una letra
	call borra_encima		;8e51   ; borra_encima: Borra el sitio de las comillas
	call 04b16h		;8e54   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	inc ix		;8e57
	ld a,(ix+000h)		;8e59
	inc h			;8e5c
	djnz pinta_nombre_1		;8e5d   ; pinta_nombre_1: Una letra
	ld a,009h		;8e5f   ; efecto 9: cursor
	call 04a58h		;8e61   ; efecto: Calla el efecto que haya y pone el A
	pop hl			;8e64
	pop bc			;8e65
	pop af			;8e66
	pop ix		;8e67
	ret			;8e69
borra_encima:		; Borra el sitio de las comillas
	push hl			;8e6a
	push af			;8e6b
	ld a,06ah		;8e6c   ; letra 0x6A
	dec l			;8e6e
	call 04b16h		;8e6f   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	pop af			;8e72
	pop hl			;8e73
	ret			;8e74
cursor_pon:		; Pinta el cursor
	push af			;8e75
	push hl			;8e76
	ld hl,(0dcbah)		;8e77   ; 0xDCBA cursor
	ld a,(0dcb9h)		;8e7a   ; 0xDCB9 columna del teclado
	add a,h			;8e7d
	ld h,a			;8e7e
	ld a,001h		;8e7f   ; letra 0x01
	call 04b16h		;8e81   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	pop hl			;8e84
	pop af			;8e85
	ret			;8e86
cursor_quita:		; Lo borra
	push af			;8e87
	push hl			;8e88
	ld hl,(0dcbah)		;8e89   ; 0xDCBA cursor
	ld a,(0dcb9h)		;8e8c   ; 0xDCB9 columna del teclado
	add a,h			;8e8f
	ld h,a			;8e90
	ld a,06ah		;8e91   ; letra 0x6A
	call 04b16h		;8e93   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	pop hl			;8e96
	pop af			;8e97
	ret			;8e98
marca_pon:		; La marca debajo de la letra que toca
	push af			;8e99
	push hl			;8e9a
	ld hl,01711h		;8e9b
	ld a,(0dcbdh)		;8e9e   ; 0xDCBD letra que se escribe
	add a,h			;8ea1
	ld h,a			;8ea2
	inc l			;8ea3
	ld a,000h		;8ea4   ; letra 0x00
	call 04b16h		;8ea6   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	pop hl			;8ea9
	pop af			;8eaa
	ret			;8eab
marca_quita:		; La quita
	push af			;8eac
	push hl			;8ead
	ld hl,01711h		;8eae
	ld a,(0dcbdh)		;8eb1   ; 0xDCBD letra que se escribe
	add a,h			;8eb4
	ld h,a			;8eb5
	inc l			;8eb6
	ld a,06ah		;8eb7   ; letra 0x6A
	call 04b16h		;8eb9   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	pop hl			;8ebc
	pop af			;8ebd
	ret			;8ebe
renglon_vacio:		; Un renglon del marco, borrado por dentro
	push af			;8ebf
	push bc			;8ec0
	push hl			;8ec1
	ld a,02bh		;8ec2   ; letra 0x2B
	call 04b16h		;8ec4   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	inc h			;8ec7
	ld b,c			;8ec8
renglon_vacio_1:		; Un hueco
	ld a,06ah		;8ec9   ; letra 0x6A
	call 04b16h		;8ecb   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	inc h			;8ece
	djnz renglon_vacio_1		;8ecf   ; renglon_vacio_1: Un hueco
	ld a,02bh		;8ed1   ; letra 0x2B
	call 04b16h		;8ed3   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	pop hl			;8ed6
	pop bc			;8ed7
	pop af			;8ed8
	inc l			;8ed9
	ret			;8eda
renglon:		; Un renglon del marco: los dos lados
	push af			;8edb
	push bc			;8edc
	push hl			;8edd
	ld a,02bh		;8ede   ; letra 0x2B
	call 04b16h		;8ee0   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	inc h			;8ee3
	ld b,c			;8ee4
renglon_1:		; Un hueco
	inc h			;8ee5
	djnz renglon_1		;8ee6   ; renglon_1: Un hueco
	ld a,02bh		;8ee8   ; letra 0x2B
	call 04b16h		;8eea   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	pop hl			;8eed
	pop bc			;8eee
	pop af			;8eef
	inc l			;8ef0
	ret			;8ef1
rotulo:		; Escribe el texto de IX hasta FFh; A trae la primera letra
	cp 0ffh		;8ef2   ; FFh: no hay, o se acaba
	ret z			;8ef4
	call 04b16h		;8ef5   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	inc ix		;8ef8
	ld a,(ix+000h)		;8efa
	inc h			;8efd
	jp rotulo		;8efe   ; rotulo: Escribe el texto de IX hasta FFh
pide_clave:		; PASSWORD: pide la clave de 16 letras
	push ix		;8f01
	push iy		;8f03
	push af			;8f05   ; se guarda todo
	push bc			;8f06
	push de			;8f07
	push hl			;8f08
	call 05358h		;8f09   ; prepara_pantalla: Apaga, borra la VRAM y deja a cero la orden, las cosas y la paleta
	call 0414fh		;8f0c   ; enciende: Enciende la pantalla
	ld a,069h		;8f0f   ; dieciseis rayas
	ld ix,0dc99h		;8f11   ; 0xDC99 la clave: 16 letras
	ld b,010h		;8f15
pide_clave_1:		; Una
	ld (ix+000h),a		;8f17
	inc ix		;8f1a
	djnz pide_clave_1		;8f1c   ; pide_clave_1: Una
	xor a			;8f1e
	ld (0dcbch),a		;8f1f   ; 0xDCBC tecla que toca
	ld (0dcbdh),a		;8f22   ; 0xDCBD letra que se escribe
	ld (0dcbeh),a		;8f25   ; 0xDCBE que letra es
	ld (0dcb9h),a		;8f28   ; 0xDCB9 columna del teclado
	call teclado		;8f2b   ; teclado: Pinta el marco y las letras
	call hueco_clave		;8f2e   ; hueco_clave: El recuadro de la clave
	call cartel_mal		;8f31   ; cartel_mal: El letrero de clave equivocada
	call cartel_clave		;8f34   ; cartel_clave: El letrero que pide la clave
	xor a			;8f37
	call 053f6h		;8f38   ; funde_a: Sube los colores desde el negro hasta la paleta A, en siete pasos
	ld hl,0bbd8h		;8f3b   ; la escena
	call 042ceh		;8f3e   ; orden_vdp: Manda al VDP la orden de HL
	call 04d65h		;8f41   ; espera_vdp: Espera a que el VDP acabe la orden
	ld hl,0bbe7h		;8f44   ; orden en 0xBBE7
	call 042ceh		;8f47   ; orden_vdp: Manda al VDP la orden de HL
	call 04d65h		;8f4a   ; espera_vdp: Espera a que el VDP acabe la orden
	call espera_tecla		;8f4d   ; espera_tecla: Espera a que se apriete algo, moviendo el azar
	call clave_escena		;8f50   ; clave_escena: Repone la escena
pide_clave_otra:		; Teclea la clave
	ld hl,00203h		;8f53   ; columna 0x02, fila 0x03
	ld (0dcbah),hl		;8f56   ; 0xDCBA cursor
	ld a,001h		;8f59   ; letra 0x01
	call 04b16h		;8f5b   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	ld hl,01412h		;8f5e   ; columna 0x14, fila 0x12
	ld a,000h		;8f61   ; letra 0x00
	call 04b16h		;8f63   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	call clave_marca		;8f66   ; clave_marca: La marca debajo
	call escribe_clave		;8f69   ; escribe_clave: Elegir las letras de la clave
	call lee_clave		;8f6c   ; la comprueba
	ld a,(0dcefh)		;8f6f   ; 0xDCEF la clave vale
	cp 001h		;8f72
	jp z,clave_buena		;8f74   ; no vale: el letrero, y otra vez
	ld hl,0bc05h		;8f77   ; orden en 0xBC05
	call 042ceh		;8f7a   ; orden_vdp: Manda al VDP la orden de HL
	call 04d65h		;8f7d   ; espera_vdp: Espera a que el VDP acabe la orden
	call espera_tecla		;8f80   ; espera_tecla: Espera a que se apriete algo, moviendo el azar
	call clave_escena		;8f83   ; clave_escena: Repone la escena
	call clave_de_nuevo		;8f86   ; clave_de_nuevo: Desde la primera letra
	jp pide_clave_otra		;8f89   ; pide_clave_otra: Teclea la clave
clave_buena:		; Vale
	xor a			;8f8c
	call 05456h		;8f8d   ; apaga_colores: Baja los colores a negro, en siete pasos
	pop hl			;8f90   ; se recupera todo
	pop de			;8f91
	pop bc			;8f92
	pop af			;8f93
	pop iy		;8f94
	pop ix		;8f96
	ret			;8f98
clave_de_nuevo:		; Desde la primera letra
	ld hl,00d0fh		;8f99   ; columna 0x0D, fila 0x0F
	ld a,06ah		;8f9c   ; letra 0x6A
	call 04b16h		;8f9e   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	call clave_marca_q		;8fa1   ; clave_marca_q: La quita
	xor a			;8fa4
	ld (0dcbch),a		;8fa5   ; 0xDCBC tecla que toca
	ld (0dcbdh),a		;8fa8   ; 0xDCBD letra que se escribe
	ld (0dcbeh),a		;8fab   ; 0xDCBE que letra es
	ret			;8fae
cartel_mal:		; El letrero de clave equivocada
	ld hl,00020h		;8faf   ; columna 0x00, fila 0x20
	ld a,02ch		;8fb2   ; letra 0x2C
	call 04b16h		;8fb4   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	ld a,02ah		;8fb7   ; letra 0x2A
	ld b,010h		;8fb9
cartel_mal_1:		; Raya
	inc h			;8fbb
	call 04b16h		;8fbc   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	djnz cartel_mal_1		;8fbf   ; cartel_mal_1: Raya
	inc h			;8fc1
	ld a,02dh		;8fc2   ; letra 0x2D
	call 04b16h		;8fc4   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	ld h,000h		;8fc7
	inc l			;8fc9
	ld c,010h		;8fca
	call renglon_vacio		;8fcc   ; renglon_vacio: Un renglon del marco, borrado por dentro
	ld a,02bh		;8fcf   ; letra 0x2B
	call 04b16h		;8fd1   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	inc h			;8fd4
	ld a,06ah		;8fd5   ; letra 0x6A
	call 04b16h		;8fd7   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	inc h			;8fda
	ld ix,0bbbch		;8fdb   ; texto en 0xBBBC
	ld a,(ix+000h)		;8fdf
	call rotulo		;8fe2   ; rotulo: Escribe el texto de IX hasta FFh
	ld a,06ah		;8fe5   ; letra 0x6A
	call 04b16h		;8fe7   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	inc h			;8fea
	ld a,02bh		;8feb   ; letra 0x2B
	call 04b16h		;8fed   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	ld h,000h		;8ff0
	inc l			;8ff2
	ld c,010h		;8ff3
	call renglon_vacio		;8ff5   ; renglon_vacio: Un renglon del marco, borrado por dentro
	ld a,02eh		;8ff8   ; letra 0x2E
	call 04b16h		;8ffa   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	ld a,02ah		;8ffd   ; letra 0x2A
	ld b,010h		;8fff
cartel_mal_2:		; Raya
	inc h			;9001
	call 04b16h		;9002   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	djnz cartel_mal_2		;9005   ; cartel_mal_2: Raya
	inc h			;9007
	ld a,02fh		;9008
	jp 04b16h		;900a   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
cartel_clave:		; El letrero que pide la clave
	ld hl,00030h		;900d   ; columna 0x00, fila 0x30
	ld a,02ch		;9010   ; letra 0x2C
	call 04b16h		;9012   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	ld a,02ah		;9015   ; letra 0x2A
	ld b,00eh		;9017
cartel_clave_1:		; Raya
	inc h			;9019
	call 04b16h		;901a   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	djnz cartel_clave_1		;901d   ; cartel_clave_1: Raya
	inc h			;901f
	ld a,02dh		;9020   ; letra 0x2D
	call 04b16h		;9022   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	ld h,000h		;9025
	inc l			;9027
	ld c,00eh		;9028
	call renglon_vacio		;902a   ; renglon_vacio: Un renglon del marco, borrado por dentro
	ld a,02bh		;902d   ; letra 0x2B
	call 04b16h		;902f   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	inc h			;9032
	inc h			;9033
	ld ix,0bbcbh		;9034   ; texto en 0xBBCB
	ld a,(ix+000h)		;9038
	call rotulo		;903b   ; rotulo: Escribe el texto de IX hasta FFh
	inc h			;903e
	ld a,02bh		;903f   ; letra 0x2B
	call 04b16h		;9041   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	ld h,000h		;9044
	inc l			;9046
	ld c,00eh		;9047
	call renglon_vacio		;9049   ; renglon_vacio: Un renglon del marco, borrado por dentro
	ld a,02eh		;904c   ; letra 0x2E
	call 04b16h		;904e   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	ld a,02ah		;9051   ; letra 0x2A
	ld b,00eh		;9053
cartel_clave_2:		; Raya
	inc h			;9055
	call 04b16h		;9056   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	djnz cartel_clave_2		;9059   ; cartel_clave_2: Raya
	inc h			;905b
	ld a,02fh		;905c
	jp 04b16h		;905e   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
hueco_clave:		; El recuadro de la clave: dos filas de dos grupos
	ld hl,0120fh		;9061
	call hueco_clave_c		;9064   ; hueco_clave_c: Su cabecera
	ld c,00bh		;9067
	call renglon_vacio		;9069   ; renglon_vacio: Un renglon del marco, borrado por dentro
	call hueco_clave_f		;906c   ; hueco_clave_f: Una fila
	ld c,00bh		;906f
	call renglon_vacio		;9071   ; renglon_vacio: Un renglon del marco, borrado por dentro
	ld c,00bh		;9074
	call renglon_vacio		;9076   ; renglon_vacio: Un renglon del marco, borrado por dentro
	call hueco_clave_f		;9079   ; hueco_clave_f: Una fila
	ld c,00bh		;907c
	call renglon_vacio		;907e   ; renglon_vacio: Un renglon del marco, borrado por dentro
	jp hueco_clave_p		;9081   ; hueco_clave_p: Su pie
hueco_clave_c:		; Su cabecera
	push hl			;9084
	ld a,02ch		;9085   ; letra 0x2C
	call 04b16h		;9087   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	inc h			;908a
	ld a,02ah		;908b   ; letra 0x2A
	call 04b16h		;908d   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	inc h			;9090
	ld ix,0bbb3h		;9091   ; texto en 0xBBB3
	ld a,(ix+000h)		;9095
	call rotulo		;9098   ; rotulo: Escribe el texto de IX hasta FFh
	ld a,02ah		;909b   ; letra 0x2A
	call 04b16h		;909d   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	inc h			;90a0
	call 04b16h		;90a1   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	inc h			;90a4
	ld a,02dh		;90a5   ; letra 0x2D
	call 04b16h		;90a7   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	pop hl			;90aa
	inc l			;90ab
	ret			;90ac
hueco_clave_f:		; Una fila: 4 y 4
	push hl			;90ad
	ld a,02bh		;90ae   ; letra 0x2B
	call 04b16h		;90b0   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	inc h			;90b3
	ld a,069h		;90b4   ; letra 0x69
	ld b,004h		;90b6
hueco_clave_4:		; Un grupo
	inc h			;90b8
	call 04b16h		;90b9   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	djnz hueco_clave_4		;90bc   ; hueco_clave_4: Un grupo
	inc h			;90be
	ld a,06ah		;90bf   ; letra 0x6A
	call 04b16h		;90c1   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	ld a,069h		;90c4   ; letra 0x69
	ld b,004h		;90c6
hueco_clave_5:		; El otro
	inc h			;90c8
	call 04b16h		;90c9   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	djnz hueco_clave_5		;90cc   ; hueco_clave_5: El otro
	inc h			;90ce
	ld a,06ah		;90cf   ; letra 0x6A
	call 04b16h		;90d1   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	inc h			;90d4
	ld a,02bh		;90d5   ; letra 0x2B
	call 04b16h		;90d7   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	pop hl			;90da
	inc l			;90db
	ret			;90dc
hueco_clave_p:		; Su pie
	ld a,02eh		;90dd   ; letra 0x2E
	call 04b16h		;90df   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	ld a,02ah		;90e2   ; letra 0x2A
	ld b,00bh		;90e4
hueco_clave_r:		; Raya
	inc h			;90e6
	call 04b16h		;90e7   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	djnz hueco_clave_r		;90ea   ; hueco_clave_r: Raya
	inc h			;90ec
	ld a,02fh		;90ed
	jp 04b16h		;90ef   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
escribe_clave:		; Elegir las letras de la clave
	halt			;90f2   ; un cuadro
	halt			;90f3   ; un cuadro
	call que_tecla		;90f4   ; que_tecla: De la posicion del cursor, el numero de tecla
	call que_letra		;90f7   ; que_letra: La letra de esa tecla
	call 04cdah		;90fa   ; lee_mando: Lee cursores, mando 1, espacio y GRAPH
	ld a,(0d476h)		;90fd   ; 0xD476 apretado, con repeticion
	bit 5,a		;9100   ; boton A
	call nz,clave_a		;9102   ; clave_a: Boton A
	bit 4,a		;9105
	call nz,clave_b		;9107   ; clave_b: Boton B con derecha o izquierda
	and 00fh		;910a
	cp 000h		;910c
	call nz,cursor		;910e   ; cursor: Mueve el cursor
	ld a,(0dcbeh)		;9111   ; 0xDCBE que letra es
	cp 029h		;9114
	jp nz,escribe_clave		;9116   ; escribe_clave: Elegir las letras de la clave
	ret			;9119
clave_a:		; Boton A: escribe la letra
	push af			;911a
	push bc			;911b
	push de			;911c
	push ix		;911d
	ld a,(0dcbeh)		;911f   ; 0xDCBE que letra es
	cp 015h		;9122
	call z,clave_dcha		;9124   ; clave_dcha: Un sitio a la derecha
	cp 011h		;9127
	call z,clave_izda		;9129   ; clave_izda: Un sitio a la izquierda
	cp 014h		;912c
	call z,escribe_acaba		;912e   ; escribe_acaba: Lo que no se ha escrito, en blanco
	cp 000h		;9131
	jp z,clave_a_fin		;9133   ; clave_a_fin: Listo
	ld a,(0dcbdh)		;9136   ; 0xDCBD letra que se escribe
	cp 010h		;9139   ; dieciseis como mucho
	jp z,clave_a_fin		;913b   ; clave_a_fin: Listo
	ld ix,0dc99h		;913e   ; 0xDC99 la clave: 16 letras
	ld d,000h		;9142
	ld e,a			;9144
	add ix,de		;9145
	ld a,(0dcbeh)		;9147   ; 0xDCBE que letra es
	ld (ix+000h),a		;914a
	call clave_pinta		;914d   ; clave_pinta: Pinta la letra que se acaba de poner
	ld a,(0dcbdh)		;9150   ; 0xDCBD letra que se escribe
	cp 00fh		;9153
	call nz,clave_sigue		;9155   ; clave_sigue: Pasa al sitio siguiente
clave_a_fin:		; Listo
	pop ix		;9158
	pop de			;915a
	pop bc			;915b
	pop af			;915c
	xor a			;915d
	ret			;915e
clave_sigue:		; Pasa al sitio siguiente
	call clave_marca_q		;915f   ; clave_marca_q: La quita
	ld a,(0dcbdh)		;9162   ; 0xDCBD letra que se escribe
	inc a			;9165
	ld (0dcbdh),a		;9166   ; 0xDCBD letra que se escribe
	jp clave_marca		;9169   ; clave_marca: La marca debajo
clave_dcha:		; Un sitio a la derecha
	ld a,(0dcbdh)		;916c   ; 0xDCBD letra que se escribe
	cp 00fh		;916f
	jp z,clave_dcha_f		;9171   ; clave_dcha_f: Listo
	ld ix,0dc99h		;9174   ; 0xDC99 la clave: 16 letras
	ld d,000h		;9178
	ld e,a			;917a
	add ix,de		;917b
	ld a,(ix+000h)		;917d
	cp 069h		;9180
	jp z,clave_dcha_f		;9182   ; clave_dcha_f: Listo
	call clave_marca_q		;9185   ; clave_marca_q: La quita
	ld a,(0dcbdh)		;9188   ; 0xDCBD letra que se escribe
	inc a			;918b
	ld (0dcbdh),a		;918c   ; 0xDCBD letra que se escribe
	call clave_marca		;918f   ; clave_marca: La marca debajo
clave_dcha_f:		; Listo
	xor a			;9192
	ret			;9193
clave_izda:		; Un sitio a la izquierda
	ld a,(0dcbdh)		;9194   ; 0xDCBD letra que se escribe
	cp 000h		;9197
	jp z,clave_izda_f		;9199   ; clave_izda_f: Listo
	call clave_marca_q		;919c   ; clave_marca_q: La quita
	ld a,(0dcbdh)		;919f   ; 0xDCBD letra que se escribe
	dec a			;91a2
	ld (0dcbdh),a		;91a3   ; 0xDCBD letra que se escribe
	call clave_marca		;91a6   ; clave_marca: La marca debajo
clave_izda_f:		; Listo
	xor a			;91a9
	ret			;91aa
clave_b:		; Boton B con derecha o izquierda
	bit 0,a		;91ab
	jp nz,clave_b_d		;91ad   ; clave_b_d: A la derecha
	bit 1,a		;91b0
	jp nz,clave_b_i		;91b2   ; clave_b_i: A la izquierda
	jp clave_b_f		;91b5   ; clave_b_f: Listo
clave_b_d:		; A la derecha
	ld a,(0dcbdh)		;91b8   ; 0xDCBD letra que se escribe
	cp 00fh		;91bb
	jp z,clave_b_f		;91bd   ; clave_b_f: Listo
	ld ix,0dc99h		;91c0   ; 0xDC99 la clave: 16 letras
	ld d,000h		;91c4
	ld e,a			;91c6
	add ix,de		;91c7
	ld a,(ix+000h)		;91c9
	cp 069h		;91cc
	jp z,clave_b_f		;91ce   ; clave_b_f: Listo
	call clave_marca_q		;91d1   ; clave_marca_q: La quita
	ld a,(0dcbdh)		;91d4   ; 0xDCBD letra que se escribe
	inc a			;91d7
	ld (0dcbdh),a		;91d8   ; 0xDCBD letra que se escribe
	call clave_marca		;91db   ; clave_marca: La marca debajo
	jp clave_b_f		;91de   ; clave_b_f: Listo
clave_b_i:		; A la izquierda
	ld a,(0dcbdh)		;91e1   ; 0xDCBD letra que se escribe
	cp 000h		;91e4
	jp z,clave_b_f		;91e6   ; clave_b_f: Listo
	call clave_marca_q		;91e9   ; clave_marca_q: La quita
	dec a			;91ec
	ld (0dcbdh),a		;91ed   ; 0xDCBD letra que se escribe
	call clave_marca		;91f0   ; clave_marca: La marca debajo
clave_b_f:		; Listo
	xor a			;91f3
	ret			;91f4
clave_pinta:		; Pinta la letra que se acaba de poner
	push ix		;91f5
	push af			;91f7
	push bc			;91f8
	push hl			;91f9
	ld ix,0dc99h		;91fa   ; 0xDC99 la clave: 16 letras
	ld a,(0dcbdh)		;91fe   ; 0xDCBD letra que se escribe
	ld b,000h		;9201
	ld c,a			;9203
	add ix,bc		;9204
	call clave_sitio		;9206   ; clave_sitio: Columna y fila de la letra de la clave
	dec l			;9209
	ld a,06ah		;920a   ; letra 0x6A
	call 04b16h		;920c   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	inc l			;920f
	ld a,(ix+000h)		;9210
	call 04b16h		;9213   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	ld a,009h		;9216   ; efecto 9: cursor
	call 04a58h		;9218   ; efecto: Calla el efecto que haya y pone el A
	pop hl			;921b
	pop bc			;921c
	pop af			;921d
	pop ix		;921e
	ret			;9220
clave_escena:		; Repone la escena
	ld hl,0bbf6h		;9221   ; orden en 0xBBF6
	call 042ceh		;9224   ; orden_vdp: Manda al VDP la orden de HL
	jp 04d65h		;9227   ; espera_vdp: Espera a que el VDP acabe la orden
clave_marca:		; La marca debajo
	push af			;922a
	push hl			;922b
	call clave_sitio		;922c   ; clave_sitio: Columna y fila de la letra de la clave
	inc l			;922f
	ld a,000h		;9230   ; letra 0x00
	call 04b16h		;9232   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	pop hl			;9235
	pop af			;9236
	ret			;9237
clave_marca_q:		; La quita
	push af			;9238
	push hl			;9239
	call clave_sitio		;923a   ; clave_sitio: Columna y fila de la letra de la clave
	inc l			;923d
	ld a,06ah		;923e   ; letra 0x6A
	call 04b16h		;9240   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	pop hl			;9243
	pop af			;9244
	ret			;9245
clave_sitio:		; Columna y fila de la letra de la clave
	ld hl,01411h		;9246
	ld a,(0dcbdh)		;9249   ; 0xDCBD letra que se escribe
	bit 3,a		;924c
	call nz,clave_sitio_f		;924e   ; clave_sitio_f: Tres filas mas abajo
	bit 2,a		;9251   ; las ocho ultimas, abajo
	call nz,clave_sitio_c		;9253   ; clave_sitio_c: El hueco
	add a,h			;9256   ; un hueco cada cuatro
	ld h,a			;9257
	ret			;9258
clave_sitio_f:		; Tres filas mas abajo
	inc l			;9259
	inc l			;925a
	inc l			;925b
	res 3,a		;925c
	ret			;925e
clave_sitio_c:		; El hueco
	inc a			;925f
	ret			;9260
hace_clave:		; Monta la clave de la partida
	push af			;9261   ; se guarda todo
	push bc			;9262
	push de			;9263
	push hl			;9264
	push ix		;9265
	push iy		;9267
	xor a			;9269
	ld (0dcceh),a		;926a   ; 0xDCCE bits que sobran
	call clave_datos		;926d   ; los datos y su suma
	call clave_firma		;9270   ; clave_firma: La suma de los nueve primeros, en los bytes 9 y 10
	ld ix,0dcdeh		;9273   ; 0xDCDE la clave, en trozos de 6 bits
	ld hl,00100h		;9277   ; con que se cifra: al azar
	call 04102h		;927a   ; azar: Un numero al azar en HL, de 0 a HL-1
	ld a,l			;927d
	ld (ix+00bh),a		;927e   ; +0x0B con que se cifra
	call clave_cifra		;9281   ; clave_cifra: Cifra los once primeros con el byte 11
	call clave_tapa_2		;9284   ; clave_tapa_2: Y los doce con la mascara fija
	ld ix,0dcdeh		;9287   ; 0xDCDE la clave, en trozos de 6 bits
	ld iy,0dc99h		;928b   ; 0xDC99 la clave: 16 letras
	call clave_letras		;928f   ; clave_letras: Tres bytes
	call clave_letras		;9292   ; clave_letras: Tres bytes
	call clave_letras		;9295   ; clave_letras: Tres bytes
	call clave_letras		;9298   ; clave_letras: Tres bytes
	ld ix,0dc99h		;929b   ; de numeros a letras
	ld b,010h		;929f
hace_clave_1:		; Una
	ld iy,0bc20h		;92a1   ; tabla numero_a_letra
	ld d,000h		;92a5
	ld e,(ix+000h)		;92a7   ; +0x00 byte 0 de la clave
	add iy,de		;92aa
	ld a,(iy+000h)		;92ac   ; +0x00 el siguiente
	ld (ix+000h),a		;92af   ; +0x00 byte 0 de la clave
	inc ix		;92b2
	djnz hace_clave_1		;92b4   ; hace_clave_1: Una
	pop iy		;92b6
	pop ix		;92b8
	pop hl			;92ba   ; se recupera todo
	pop de			;92bb
	pop bc			;92bc
	pop af			;92bd
	ret			;92be
clave_letras:		; Tres bytes: cuatro numeros de 6 bits
	push af			;92bf
	push bc			;92c0
	ld b,003h		;92c1
clave_letras_1:		; Los seis altos
	ld a,(ix+000h)		;92c3   ; +0x00 byte 0 de la clave
	call clave_sobra		;92c6   ; clave_sobra: Guarda los dos bajos
	rrca			;92c9
	rrca			;92ca
	and 03fh		;92cb
	ld (iy+000h),a		;92cd   ; +0x00 el siguiente
	inc ix		;92d0
	inc iy		;92d2
	djnz clave_letras_1		;92d4   ; clave_letras_1: Los seis altos
	ld a,(0dcceh)		;92d6   ; 0xDCCE bits que sobran
	and 03fh		;92d9
	ld (iy+000h),a		;92db   ; +0x00 el siguiente
	inc iy		;92de
	xor a			;92e0
	ld (0dcceh),a		;92e1   ; 0xDCCE bits que sobran
	pop bc			;92e4
	pop af			;92e5
	ret			;92e6
clave_sobra:		; Guarda los dos bajos
	push af			;92e7
	push bc			;92e8
	and 003h		;92e9
	ld b,a			;92eb
	ld a,(0dcceh)		;92ec   ; 0xDCCE bits que sobran
	rlca			;92ef
	rlca			;92f0
	and 0fch		;92f1
	or b			;92f3
	ld (0dcceh),a		;92f4   ; 0xDCCE bits que sobran
	pop bc			;92f7
	pop af			;92f8
	ret			;92f9
clave_firma:		; La suma de los nueve primeros, en los bytes 9 y 10
	push ix		;92fa
	push iy		;92fc
	push af			;92fe
	push bc			;92ff
	push de			;9300
	ld ix,0dcdeh		;9301   ; 0xDCDE la clave, en trozos de 6 bits
	ld iy,00000h		;9305
	ld b,009h		;9309
clave_firma_1:		; Uno
	ld d,000h		;930b
	ld e,(ix+000h)		;930d   ; +0x00 byte 0 de la clave
	add iy,de		;9310
	inc ix		;9312
	djnz clave_firma_1		;9314   ; clave_firma_1: Uno
	push iy		;9316
	pop de			;9318
	ld ix,0dcdeh		;9319   ; 0xDCDE la clave, en trozos de 6 bits
	ld (ix+009h),d		;931d   ; +0x09 suma (alta)
	ld (ix+00ah),e		;9320   ; +0x0A suma (baja)
	pop de			;9323
	pop bc			;9324
	pop af			;9325
	pop iy		;9326
	pop ix		;9328
	ret			;932a
clave_datos:		; Nueve bytes: nombre, azar, fase y niveles
	ld ix,0dcdeh		;932b   ; 0xDCDE la clave, en trozos de 6 bits
	ld iy,0dca9h		;932f   ; 0xDCA9 el nombre: 4 letras
	ld a,(iy+000h)		;9333   ; +0x00 el siguiente
	ld (ix+000h),a		;9336   ; +0x00 byte 0 de la clave
	inc ix		;9339
	inc iy		;933b
	ld a,(iy+000h)		;933d   ; +0x00 el siguiente
	ld (ix+000h),a		;9340   ; +0x00 byte 0 de la clave
	inc ix		;9343
	inc iy		;9345
	ld hl,00100h		;9347   ; de 0 a 0x0100, sin llegar
	call 04102h		;934a   ; byte 2: al azar
	ld a,l			;934d
	ld (ix+000h),a		;934e   ; +0x00 byte 0 de la clave
	inc ix		;9351
	ld a,(iy+000h)		;9353   ; +0x00 el siguiente
	ld (ix+000h),a		;9356   ; +0x00 byte 0 de la clave
	inc ix		;9359
	inc iy		;935b
	ld a,(iy+000h)		;935d   ; +0x00 el siguiente
	ld (ix+000h),a		;9360   ; +0x00 byte 0 de la clave
	inc ix		;9363
	ld hl,00100h		;9365   ; de 0 a 0x0100, sin llegar
	call 04102h		;9368   ; byte 5: al azar
	ld a,l			;936b
	ld (ix+000h),a		;936c   ; +0x00 byte 0 de la clave
	inc ix		;936f   ; byte 6: fase y nivel de salto
	ld a,(0d8a7h)		;9371   ; 0xD8A7 fase (0 a 5)
	rlca			;9374
	rlca			;9375
	rlca			;9376
	rlca			;9377
	and 0f0h		;9378
	ld b,a			;937a
	ld a,(0d8c4h)		;937b   ; 0xD8C4 nivel de salto
	and 00fh		;937e
	or b			;9380
	ld (ix+000h),a		;9381   ; +0x00 byte 0 de la clave
	inc ix		;9384
	ld a,(0d8c3h)		;9386   ; byte 7: niveles de patada y golpe
	rlca			;9389
	rlca			;938a
	rlca			;938b
	rlca			;938c
	and 0f0h		;938d
	ld b,a			;938f
	ld a,(0d8c5h)		;9390   ; 0xD8C5 nivel de golpe
	and 00fh		;9393
	or b			;9395
	ld (ix+000h),a		;9396   ; +0x00 byte 0 de la clave
	inc ix		;9399
	ld hl,00100h		;939b   ; de 0 a 0x0100, sin llegar
	call 04102h		;939e   ; byte 8: al azar
	ld a,l			;93a1
	ld (ix+000h),a		;93a2   ; +0x00 byte 0 de la clave
	ret			;93a5
clave_cifra:		; Cifra los once primeros con el byte 11
	ld ix,0dcdeh		;93a6   ; 0xDCDE la clave, en trozos de 6 bits
	ld d,(ix+00bh)		;93aa   ; +0x0B con que se cifra
	ld b,00bh		;93ad
clave_cifra_1:		; Uno
	ld a,(ix+000h)		;93af   ; +0x00 byte 0 de la clave
	xor d			;93b2
	ld (ix+000h),a		;93b3   ; +0x00 byte 0 de la clave
	inc ix		;93b6
	djnz clave_cifra_1		;93b8   ; clave_cifra_1: Uno
	ret			;93ba
clave_tapa_2:		; Y los doce con la mascara fija
	ld ix,0dcdeh		;93bb   ; 0xDCDE la clave, en trozos de 6 bits
	ld iy,0bc14h		;93bf   ; tabla mascara_de_la_clave
	ld b,00ch		;93c3
clave_tapa_2_1:		; Uno
	ld a,(ix+000h)		;93c5   ; +0x00 byte 0 de la clave
	ld d,(iy+000h)		;93c8   ; +0x00 el siguiente
	xor d			;93cb
	ld (ix+000h),a		;93cc   ; +0x00 byte 0 de la clave
	inc ix		;93cf
	inc iy		;93d1
	djnz clave_tapa_2_1		;93d3   ; clave_tapa_2_1: Uno
	ret			;93d5
portada:		; La portada: el mar, el nombre del juego y ella
	push ix		;93d6
	push iy		;93d8
	push af			;93da   ; se guarda todo
	push bc			;93db
	push de			;93dc
	push hl			;93dd
	call 05358h		;93de   ; prepara_pantalla: Apaga, borra la VRAM y deja a cero la orden, las cosas y la paleta
	call 0414fh		;93e1   ; el mar, dos paginas
	ld de,00000h		;93e4
	ld ix,0bc9ch		;93e7   ; tabla mar_de_la_portada
	call pinta_mar		;93eb   ; pinta_mar: El mar
	ld de,00020h		;93ee
	ld ix,0bcdch		;93f1
	call pinta_mar		;93f5   ; pinta_mar: El mar
	xor a			;93f8
	ld (0c007h),a		;93f9   ; 0xC007 de paso: columna, turno del texto o tecla
	call 041a3h		;93fc   ; ve_pagina: Ensenia la pagina A
	ld a,010h		;93ff   ; linea 16
	call 041bfh		;9401   ; pon_scroll: La pantalla empieza en la linea A
	ld a,010h		;9404   ; paleta 16
	call 053f6h		;9406   ; funde_a: Sube los colores desde el negro hasta la paleta A, en siete pasos
	ld de,00040h		;9409
	ld ix,0bc9ch		;940c   ; tabla mar_de_la_portada
	call pinta_mar		;9410   ; pinta_mar: El mar
	ld d,008h		;9413
	ld e,077h		;9415
	call pinta_nombre_juego		;9417   ; pinta_nombre_juego: El nombre del juego
	ld d,000h		;941a
	ld e,060h		;941c   ; ella
	call pinta_portada_ella		;941e   ; pinta_portada_ella: Ella
	ld hl,0bc60h		;9421   ; tabla copias_de_la_portada
	call 04d65h		;9424   ; espera_vdp: Espera a que el VDP acabe la orden
	call 042ceh		;9427   ; orden_vdp: Manda al VDP la orden de HL
	ld hl,0bc6fh		;942a
	call 04d65h		;942d   ; espera_vdp: Espera a que el VDP acabe la orden
	call 042ceh		;9430   ; sube el nombre
	call portada_sube		;9433   ; portada_sube: Alterna dos lineas de comienzo
	ld a,(0c007h)		;9436   ; 0xC007 de paso: columna, turno del texto o tecla
	or a			;9439   ; es cero?
	jp nz,portada_fin		;943a   ; apretado algo: fuera
	ld a,002h		;943d   ; pagina 2
	call 041a3h		;943f   ; ve_pagina: Ensenia la pagina A
	halt			;9442   ; un cuadro
	ld hl,0bc7eh		;9443   ; el mar, quieto detras
	call 042ceh		;9446   ; orden_vdp: Manda al VDP la orden de HL
	call 04d65h		;9449   ; espera_vdp: Espera a que el VDP acabe la orden
	ld hl,0bc8dh		;944c   ; orden en 0xBC8D
	call 042ceh		;944f   ; orden_vdp: Manda al VDP la orden de HL
	call 04d65h		;9452   ; espera_vdp: Espera a que el VDP acabe la orden
	call portada_orden		;9455   ; portada_orden: La copia de ella, 48 x 144
	ld hl,0dd00h		;9458   ; orden en 0xDD00
	call 042ceh		;945b   ; orden_vdp: Manda al VDP la orden de HL
	call 04d65h		;945e   ; espera_vdp: Espera a que el VDP acabe la orden
	xor a			;9461
	call 041a3h		;9462   ; ve_pagina: Ensenia la pagina A
	halt			;9465   ; el brillo de las letras
	call portada_brillo		;9466   ; portada_brillo: Descubre el nombre por lineas de puntos, de ocho en ocho
	ld a,(0c007h)		;9469   ; 0xC007 de paso: columna, turno del texto o tecla
	or a			;946c   ; es cero?
	jp nz,portada_fin		;946d   ; portada_fin: Apaga los colores
	call portada_chispa		;9470   ; la chispa de la espada
	call portada_espera		;9473   ; y espera
portada_fin:		; Apaga los colores
	xor a			;9476
	call 05456h		;9477   ; apaga_colores: Baja los colores a negro, en siete pasos
	pop hl			;947a   ; se recupera todo
	pop de			;947b
	pop bc			;947c
	pop af			;947d
	pop iy		;947e
	pop ix		;9480
	ret			;9482
portada_espera:		; 240 cuadros, o hasta que se apriete algo
	ld b,0f0h		;9483
portada_e1:		; Un cuadro
	halt			;9485   ; un cuadro
	call 04cdah		;9486   ; lee_mando: Lee cursores, mando 1, espacio y GRAPH
	ld a,(0d474h)		;9489   ; 0xD474 el mando: derecha, izquierda, abajo, arriba, B, A (bits 0 a 5)
	or a			;948c   ; es cero?
	jp nz,portada_e2		;948d   ; portada_e2: Listo
	djnz portada_e1		;9490   ; portada_e1: Un cuadro
portada_e2:		; Listo
	ret			;9492
pinta_mar:		; El mar: 32 filas de dos casillas alternas
	call mar_casillas		;9493   ; mar_casillas: Trae las dos casillas de la fila, del banco 9
	ld b,020h		;9496
pinta_mar_f:		; Una fila
	push bc			;9498
	ld b,010h		;9499
pinta_mar_c:		; Dos casillas
	ld hl,0dd11h		;949b   ; 0xDD11 casilla de paso, o la clave
	call 04b63h		;949e   ; pinta_casilla: Los 32 bytes de HL, en la columna D, fila E
	inc d			;94a1
	ld hl,0dd39h		;94a2   ; 0xDD39 la otra casilla, o la clave con blancos
	call 04b63h		;94a5   ; pinta_casilla: Los 32 bytes de HL, en la columna D, fila E
	inc d			;94a8
	djnz pinta_mar_c		;94a9   ; pinta_mar_c: Dos casillas
	inc ix		;94ab
	inc ix		;94ad
	call mar_casillas		;94af   ; mar_casillas: Trae las dos casillas de la fila, del banco 9
	ld d,000h		;94b2
	inc e			;94b4
	pop bc			;94b5
	djnz pinta_mar_f		;94b6   ; pinta_mar_f: Una fila
	ret			;94b8
mar_casillas:		; Trae las dos casillas de la fila, del banco 9
	push de			;94b9
	push bc			;94ba
	ld a,(ix+000h)		;94bb
	ld h,000h		;94be
	ld l,a			;94c0
	add hl,hl			;94c1   ; por 32
	add hl,hl			;94c2
	add hl,hl			;94c3
	add hl,hl			;94c4
	add hl,hl			;94c5
	ld de,0a000h		;94c6
	add hl,de			;94c9
	ld a,009h		;94ca   ; banco 0x09
	call 04cc4h		;94cc   ; pon_banco: Banco A en 0xA000, apuntado
	ld de,0dd11h		;94cf   ; 0xDD11 casilla de paso, o la clave
	ld bc,00020h		;94d2
	ldir		;94d5
	call 04ccdh		;94d7   ; banco_casa: Banco 3 en 0xA000, apuntado
	ld a,(ix+001h)		;94da
	ld h,000h		;94dd
	ld l,a			;94df
	add hl,hl			;94e0   ; por 32
	add hl,hl			;94e1
	add hl,hl			;94e2
	add hl,hl			;94e3
	add hl,hl			;94e4
	ld de,0a000h		;94e5
	add hl,de			;94e8
	ld a,009h		;94e9   ; banco 0x09
	call 04cc4h		;94eb   ; pon_banco: Banco A en 0xA000, apuntado
	ld de,0dd39h		;94ee   ; 0xDD39 la otra casilla, o la clave con blancos
	ld bc,00020h		;94f1
	ldir		;94f4
	call 04ccdh		;94f6   ; banco_casa: Banco 3 en 0xA000, apuntado
	pop bc			;94f9
	pop de			;94fa
	ret			;94fb
pinta_portada_ella:		; Ella: 6 x 18 casillas
	ld ix,0a1a5h		;94fc
	inc ix		;9500
	inc ix		;9502
	ld b,012h		;9504
portada_ella_f:		; Una fila
	push bc			;9506
	push de			;9507
	ld b,006h		;9508
portada_ella_c:		; Una casilla
	call portada_ella_1		;950a   ; portada_ella_1: La copia del banco 9
	inc ix		;950d
	inc d			;950f
	djnz portada_ella_c		;9510   ; portada_ella_c: Una casilla
	pop de			;9512
	pop bc			;9513
	inc e			;9514
	djnz portada_ella_f		;9515   ; portada_ella_f: Una fila
	jp 04ccdh		;9517   ; banco_casa: Banco 3 en 0xA000, apuntado
portada_ella_1:		; La copia del banco 9
	push af			;951a
	push bc			;951b
	push hl			;951c
	push de			;951d
	ld a,00dh		;951e   ; banco 0x0D
	call 04cc4h		;9520   ; pon_banco: Banco A en 0xA000, apuntado
	ld h,000h		;9523
	ld l,(ix+000h)		;9525
	add hl,hl			;9528   ; por 32
	add hl,hl			;9529
	add hl,hl			;952a
	add hl,hl			;952b
	add hl,hl			;952c
	ld bc,0a000h		;952d
	add hl,bc			;9530
	ld a,009h		;9531   ; banco 0x09
	call 04cc4h		;9533   ; pon_banco: Banco A en 0xA000, apuntado
	ld de,0c01fh		;9536   ; 0xC01F la casilla montada (32 bytes)
	ld bc,00020h		;9539
	ldir		;953c
	pop de			;953e
	ld hl,0c01fh		;953f   ; 0xC01F la casilla montada (32 bytes)
	call 04b63h		;9542   ; pinta_casilla: Los 32 bytes de HL, en la columna D, fila E
	pop hl			;9545
	pop bc			;9546
	pop af			;9547
	ret			;9548
portada_sube:		; Alterna dos lineas de comienzo: el nombre entra a la vez que el mar se queda
	ld d,000h		;9549
portada_sube_1:		; Un paso: 178 en total
	ld a,d			;954b
	ld (0dc93h),a		;954c   ; 0xDC93 linea en que empieza la pantalla
	ld a,001h		;954f
	ld (0d473h),a		;9551   ; en un cuadro, la que se mueve
	halt			;9554   ; un cuadro
	ld a,010h		;9555
	ld (0dc93h),a		;9557   ; 0xDC93 linea en que empieza la pantalla
	ld a,001h		;955a   ; en el otro, la quieta
	ld (0d473h),a		;955c   ; 0xD473 pide cambiar de pagina
	halt			;955f   ; un cuadro
	call 04cdah		;9560   ; lee_mando: Lee cursores, mando 1, espacio y GRAPH
	ld a,(0d474h)		;9563   ; 0xD474 el mando: derecha, izquierda, abajo, arriba, B, A (bits 0 a 5)
	or a			;9566   ; es cero?
	jp z,portada_sube_2		;9567   ; portada_sube_2: La siguiente
	ld (0c007h),a		;956a   ; 0xC007 de paso: columna, turno del texto o tecla
	ld d,0b1h		;956d
portada_sube_2:		; La siguiente
	inc d			;956f
	ld a,d			;9570
	cp 0b2h		;9571
	jp nz,portada_sube_1		;9573   ; portada_sube_1: Un paso
	ret			;9576
portada_orden:		; La copia de ella, 48 x 144
	ld ix,0dd00h		;9577   ; 0xDD00 orden del VDP de la escena
	ld (ix+000h),000h		;957b   ; +0x00 origen X (R#32)
	ld (ix+001h),000h		;957f   ; +0x01 origen X (R#33)
	ld (ix+002h),000h		;9583   ; +0x02 origen Y (R#34)
	ld (ix+003h),003h		;9587   ; +0x03 origen Y (R#35)
	ld (ix+004h),090h		;958b   ; +0x04 destino X (R#36)
	ld (ix+005h),000h		;958f   ; +0x05 destino X (R#37)
	ld (ix+006h),038h		;9593   ; +0x06 destino Y (R#38)
	ld (ix+007h),001h		;9597   ; +0x07 destino Y (R#39)
	ld (ix+008h),030h		;959b   ; +0x08 ancho (R#40)
	ld (ix+009h),000h		;959f   ; +0x09 ancho (R#41)
	ld (ix+00ah),090h		;95a3   ; +0x0A alto (R#42)
	ld (ix+00bh),000h		;95a7   ; +0x0B alto (R#43)
	ld (ix+00ch),000h		;95ab   ; +0x0C color (R#44)
	ld (ix+00dh),000h		;95af   ; +0x0D argumento (R#45)
	ld (ix+00eh),098h		;95b3   ; +0x0E orden (R#46)
	ret			;95b7
portada_chispa:		; La chispa que recorre la espada
	ld hl,0d064h		;95b8   ; 0xD064 las cosas: tapa izquierda, o ella en la pelea
	ld de,0d065h		;95bb   ; 0xD065 ella en la pelea: X
	ld bc,002ffh		;95be
	xor a			;95c1
	ld (hl),a			;95c2
	ldir		;95c3
	ld ix,0d064h		;95c5   ; 0xD064 las cosas: tapa izquierda, o ella en la pelea
	ld hl,0ad85h		;95c9
	ld (ix+000h),0c0h		;95cc   ; +0x00 estado: bit 7 existe, bit 6 se ve, 0-5 cuadros parado
	ld (ix+005h),l		;95d0   ; +0x05 lista de fotogramas (baja)
	ld (ix+006h),h		;95d3   ; +0x06 lista de fotogramas (alta)
	ld d,08dh		;95d6
	ld e,064h		;95d8
	ld a,010h		;95da
	ld (0dc93h),a		;95dc   ; en diez pasos
	ld b,00ah		;95df
portada_chispa_1:		; Un paso
	ld (ix+001h),d		;95e1   ; +0x01 X en la pantalla
	ld (ix+002h),e		;95e4   ; +0x02 Y en la pantalla
	ld a,b			;95e7
	and 003h		;95e8
	ld (ix+009h),a		;95ea   ; +0x09 que fotograma
	push ix		;95ed
	push iy		;95ef
	push af			;95f1   ; se guarda todo
	push bc			;95f2
	push de			;95f3
	push hl			;95f4
	ld a,00dh		;95f5   ; banco 0x0D
	call 04cc4h		;95f7   ; pon_banco: Banco A en 0xA000, apuntado
	call 062dah		;95fa   ; b01 situa_dibujo: El fotograma que le toca
	call 04ccdh		;95fd   ; banco_casa: Banco 3 en 0xA000, apuntado
	call 06351h		;9600   ; b01 colores_sprites: Los dibujos de todos los sprites que se ven, a la tabla de patrones de
	call 06408h		;9603   ; b01 atributos_sprites: Y, X y patron de cada sprite
	call 06485h		;9606   ; b01 lineas_sprites: Los colores por linea de cada sprite
	pop hl			;9609   ; se recupera todo
	pop de			;960a
	pop bc			;960b
	pop af			;960c
	pop iy		;960d
	pop ix		;960f
	ld a,001h		;9611
	ld (0d473h),a		;9613   ; 0xD473 pide cambiar de pagina
	halt			;9616   ; un cuadro
	call 0420fh		;9617   ; sprites_si: Enciende los sprites
	ld a,d			;961a   ; dos a la derecha y cinco arriba
	add a,002h		;961b
	ld d,a			;961d
	ld a,e			;961e
	sub 005h		;961f
	ld e,a			;9621
	djnz portada_chispa_1		;9622   ; portada_chispa_1: Un paso
	jp portada_chispa_f		;9624   ; portada_chispa_f: Fuera de la pantalla
portada_chispa_f:		; Fuera de la pantalla
	ld ix,0d064h		;9627   ; 0xD064 las cosas: tapa izquierda, o ella en la pelea
	ld hl,0ad85h		;962b
	ld (ix+000h),0c0h		;962e   ; +0x00 estado: bit 7 existe, bit 6 se ve, 0-5 cuadros parado
	ld (ix+005h),l		;9632   ; +0x05 lista de fotogramas (baja)
	ld (ix+006h),h		;9635   ; +0x06 lista de fotogramas (alta)
	ld a,010h		;9638
	ld (0dc93h),a		;963a   ; 0xDC93 linea en que empieza la pantalla
	ld (ix+001h),000h		;963d   ; +0x01 X en la pantalla
	ld (ix+002h),0d0h		;9641   ; +0x02 Y en la pantalla
	ld (ix+009h),000h		;9645   ; +0x09 que fotograma
	ld a,00dh		;9649   ; banco 0x0D
	call 04cc4h		;964b   ; pon_banco: Banco A en 0xA000, apuntado
	call 062dah		;964e   ; b01 situa_dibujo: El fotograma que le toca
	call 04ccdh		;9651   ; banco_casa: Banco 3 en 0xA000, apuntado
	call 06351h		;9654   ; b01 colores_sprites: Los dibujos de todos los sprites que se ven, a la tabla de patrones de
	call 06408h		;9657   ; b01 atributos_sprites: Y, X y patron de cada sprite
	call 06485h		;965a   ; b01 lineas_sprites: Los colores por linea de cada sprite
	ld a,001h		;965d
	ld (0d473h),a		;965f   ; 0xD473 pide cambiar de pagina
	halt			;9662   ; un cuadro
	ret			;9663
portada_brillo:		; Descubre el nombre por lineas de puntos, de ocho en ocho
	push ix		;9664
	push af			;9666   ; se guarda todo
	push bc			;9667
	push de			;9668
	push hl			;9669
	ld hl,0dd59h		;966a   ; 0xDD59 orden del VDP, o las estrellas
	ld ix,0dd59h		;966d   ; 0xDD59 orden del VDP, o las estrellas
	ld (ix+000h),000h		;9671   ; +0x00 origen X (R#32)
	ld (ix+001h),000h		;9675   ; +0x01 origen X (R#33)
	ld (ix+002h),000h		;9679   ; +0x02 origen Y (R#34)
	ld (ix+003h),001h		;967d   ; +0x03 origen Y (R#35)
	ld (ix+004h),000h		;9681   ; +0x04 destino X (R#36)
	ld (ix+005h),000h		;9685   ; +0x05 destino X (R#37)
	ld (ix+006h),000h		;9689   ; +0x06 destino Y (R#38)
	ld (ix+007h),000h		;968d   ; +0x07 destino Y (R#39)
	ld (ix+008h),008h		;9691   ; +0x08 ancho (R#40)
	ld (ix+009h),000h		;9695   ; +0x09 ancho (R#41)
	ld (ix+00ah),001h		;9699   ; +0x0A alto (R#42)
	ld (ix+00bh),000h		;969d   ; +0x0B alto (R#43)
	ld (ix+00ch),000h		;96a1   ; +0x0C color (R#44)
	ld (ix+00dh),000h		;96a5   ; +0x0D argumento (R#45)
	ld (ix+00eh),0d0h		;96a9   ; +0x0E orden (R#46)
	ld e,000h		;96ad
brillo_fila:		; 32 veces por linea
	ld d,020h		;96af
brillo_ocho:		; Ocho columnas, en desorden
	ld a,002h		;96b1
	call brillo_punto		;96b3   ; brillo_punto: Cuatro trozos de la pantalla a la vez
	ld a,006h		;96b6
brillo_seis:		; Las otras seis
	call brillo_punto		;96b8   ; brillo_punto: Cuatro trozos de la pantalla a la vez
	ld a,001h		;96bb
	call brillo_punto		;96bd   ; brillo_punto: Cuatro trozos de la pantalla a la vez
	ld a,005h		;96c0
	call brillo_punto		;96c2   ; brillo_punto: Cuatro trozos de la pantalla a la vez
	ld a,003h		;96c5
	call brillo_punto		;96c7   ; brillo_punto: Cuatro trozos de la pantalla a la vez
	ld a,004h		;96ca
	call brillo_punto		;96cc   ; brillo_punto: Cuatro trozos de la pantalla a la vez
	xor a			;96cf
	call brillo_punto		;96d0   ; brillo_punto: Cuatro trozos de la pantalla a la vez
	ld a,007h		;96d3
	call brillo_punto		;96d5   ; brillo_punto: Cuatro trozos de la pantalla a la vez
	dec d			;96d8
	jp nz,brillo_ocho		;96d9   ; brillo_ocho: Ocho columnas, en desorden
	inc e			;96dc
	ld a,e			;96dd
	cp 008h		;96de
	jp nz,brillo_fila		;96e0   ; brillo_fila: 32 veces por linea
	pop hl			;96e3   ; se recupera todo
	pop de			;96e4
	pop bc			;96e5
	pop af			;96e6
	pop ix		;96e7
	ret			;96e9
brillo_punto:		; Cuatro trozos de la pantalla a la vez
	xor e			;96ea
	add a,a			;96eb
	add a,a			;96ec
	add a,a			;96ed
	ld (ix+000h),a		;96ee   ; +0x00 origen X (R#32)
	ld (ix+004h),a		;96f1   ; +0x04 destino X (R#36)
	call 042ceh		;96f4   ; orden_vdp: Manda al VDP la orden de HL
	add a,080h		;96f7
	ld (ix+000h),a		;96f9   ; +0x00 origen X (R#32)
	ld (ix+004h),a		;96fc   ; +0x04 destino X (R#36)
	call 042ceh		;96ff   ; orden_vdp: Manda al VDP la orden de HL
	sub 040h		;9702
	ld (ix+000h),a		;9704   ; +0x00 origen X (R#32)
	ld (ix+004h),a		;9707   ; +0x04 destino X (R#36)
	call 042ceh		;970a   ; orden_vdp: Manda al VDP la orden de HL
	add a,080h		;970d
	ld (ix+000h),a		;970f   ; +0x00 origen X (R#32)
	ld (ix+004h),a		;9712   ; +0x04 destino X (R#36)
	call 042ceh		;9715   ; orden_vdp: Manda al VDP la orden de HL
	inc (ix+002h)		;9718   ; +0x02 origen Y (R#34)
	inc (ix+006h)		;971b   ; +0x06 destino Y (R#38)
	ret			;971e
ensenia_clave:		; Tras cada robot: la clave
	push ix		;971f
	push iy		;9721
	push af			;9723   ; se guarda todo
	push bc			;9724
	push de			;9725
	push hl			;9726
	call 05358h		;9727   ; prepara_pantalla: Apaga, borra la VRAM y deja a cero la orden, las cosas y la paleta
	call 0414fh		;972a   ; enciende: Enciende la pantalla
	xor a			;972d
	ld (0c008h),a		;972e   ; 0xC008 de paso: hay espejo, Y o letras ya puestas
	call clave_marco		;9731   ; clave_marco: El marco
	ld a,(0d8a7h)		;9734   ; el dibujo de la fase
	cp 003h		;9737
	jp c,ensenia_clave_2		;9739   ; ensenia_clave_2: Los dibujos son cuatro
	dec a			;973c
ensenia_clave_2:		; Los dibujos son cuatro: la fase 2 no tiene
	ld hl,00c30h		;973d   ; columna 0x0C, fila 0x30
	call 071a4h		;9740   ; b01 descomprime: Descomprime el dibujo A en HL
	call clave_orden		;9743   ; el marco
	call clave_cenefa		;9746   ; clave_cenefa: Las dos cenefas
	ld a,011h		;9749   ; paleta 17
	call 053f6h		;974b   ; funde_a: Sube los colores desde el negro hasta la paleta A, en siete pasos
	call clave_suelo		;974e   ; clave_suelo: Tres filas de adorno
	call hace_clave		;9751   ; hace_clave: Monta la clave de la partida
	call clave_huecos		;9754   ; clave_huecos: La clave, con dos blancos cada cuatro letras
	call clave_anda		;9757   ; monta la clave
	call espera_tecla		;975a   ; espera una tecla
	xor a			;975d
	call 05456h		;975e   ; apaga_colores: Baja los colores a negro, en siete pasos
	pop hl			;9761   ; se recupera todo
	pop de			;9762
	pop bc			;9763
	pop af			;9764
	pop iy		;9765
	pop ix		;9767
	ret			;9769
clave_suelo:		; Tres filas de adorno
	ld ix,0bd92h		;976a
	ld de,00140h		;976e
	call clave_marco_h		;9771   ; clave_marco_h: Once casillas a lo ancho
	ld de,00141h		;9774
	call clave_marco_h		;9777   ; clave_marco_h: Once casillas a lo ancho
	ld de,00142h		;977a
	jp clave_marco_h		;977d   ; clave_marco_h: Once casillas a lo ancho
clave_marco:		; El marco
	ld ix,0bd68h		;9780   ; tabla adornos_de_la_clave
	ld de,00b02h		;9784
	call clave_marco_h		;9787   ; clave_marco_h: Once casillas a lo ancho
	ld de,00b0bh		;978a
	call clave_marco_h		;978d   ; clave_marco_h: Once casillas a lo ancho
	ld de,00b03h		;9790
	call clave_marco_v		;9793   ; clave_marco_v: Ocho casillas a lo alto
	ld de,01403h		;9796
	jp clave_marco_v		;9799   ; clave_marco_v: Ocho casillas a lo alto
clave_marco_h:		; Once casillas a lo ancho
	ld b,00bh		;979c
clave_marco_h1:		; Una
	call adorno		;979e   ; adorno: Una casilla de adorno, del banco 0x0E
	inc ix		;97a1
	inc d			;97a3
	djnz clave_marco_h1		;97a4   ; clave_marco_h1: Una
	ret			;97a6
clave_marco_v:		; Ocho casillas a lo alto
	ld b,008h		;97a7
clave_marco_v1:		; Una
	call adorno		;97a9   ; adorno: Una casilla de adorno, del banco 0x0E
	inc ix		;97ac
	inc e			;97ae
	djnz clave_marco_v1		;97af   ; clave_marco_v1: Una
	ret			;97b1
clave_cenefa:		; Las dos cenefas
	call clave_cenefa_1		;97b2   ; clave_cenefa_1: Sus cuatro casillas
	ld hl,0dd59h		;97b5   ; 0xDD59 orden del VDP, o las estrellas
	ld ix,0dd59h		;97b8   ; 0xDD59 orden del VDP, o las estrellas
	call cenefa_orden		;97bc   ; cenefa_orden: La copia de 16 x 16
	call clave_cenefa_2		;97bf   ; clave_cenefa_2: Repetidas a lo ancho
	ld (ix+006h),0b0h		;97c2   ; +0x06 destino Y (R#38)
	jp clave_cenefa_2		;97c6   ; clave_cenefa_2: Repetidas a lo ancho
clave_cenefa_1:		; Sus cuatro casillas
	ld ix,0bd8eh		;97c9
	ld de,00014h		;97cd
	call adorno		;97d0   ; adorno: Una casilla de adorno, del banco 0x0E
	inc ix		;97d3
	inc d			;97d5
	call adorno		;97d6   ; adorno: Una casilla de adorno, del banco 0x0E
	inc ix		;97d9
	ld de,00015h		;97db
	call adorno		;97de   ; adorno: Una casilla de adorno, del banco 0x0E
	inc ix		;97e1
	inc d			;97e3
	jp adorno		;97e4   ; adorno: Una casilla de adorno, del banco 0x0E
clave_cenefa_2:		; Repetidas a lo ancho
	ld b,010h		;97e7
clave_cenefa_3:		; Una copia
	ld a,010h		;97e9
	sub b			;97eb
	add a,a			;97ec
	add a,a			;97ed
	add a,a			;97ee
	add a,a			;97ef
	ld (ix+004h),a		;97f0   ; +0x04 destino X (R#36)
	call 04d65h		;97f3   ; espera_vdp: Espera a que el VDP acabe la orden
	call 042ceh		;97f6   ; orden_vdp: Manda al VDP la orden de HL
	djnz clave_cenefa_3		;97f9   ; clave_cenefa_3: Una copia
	ret			;97fb
clave_anda:		; Ella cruza la pantalla y va dejando las letras
	ld ix,0dd59h		;97fc   ; 0xDD59 orden del VDP, o las estrellas
	ld hl,0dd59h		;9800   ; 0xDD59 orden del VDP, o las estrellas
	ld (ix+002h),000h		;9803   ; +0x02 origen Y (R#34)
	ld (ix+003h),002h		;9807   ; +0x03 origen Y (R#35)
	ld (ix+006h),088h		;980b   ; +0x06 destino Y (R#38)
	ld (ix+008h),018h		;980f   ; +0x08 ancho (R#40)
	ld (ix+00ah),018h		;9813   ; +0x0A alto (R#42)
	ld b,000h		;9817
clave_anda_1:		; Un paso de ocho puntos
	ld a,b			;9819
	add a,a			;981a
	add a,a			;981b
	add a,a			;981c
	ld (ix+004h),a		;981d   ; +0x04 destino X (R#36)
	push bc			;9820
	call clave_paso		;9821   ; clave_paso: El dibujo que toca y las letras
	cp 020h		;9824   ; en el paso 32... aparece el letrero
	call z,clave_letrero		;9826   ; clave_letrero: El letrero de la clave
	pop bc			;9829   ; 28 pasos
	inc b			;982a
	ld a,b			;982b
	cp 01ch		;982c
	jp nz,clave_anda_1		;982e   ; clave_anda_1: Un paso de ocho puntos
	jp clave_adios		;9831   ; clave_adios: Se para, y sale el bocadillo con el nombre
clave_letrero:		; El letrero de la clave
	push ix		;9834
	push hl			;9836
	ld ix,0dd59h		;9837   ; 0xDD59 orden del VDP, o las estrellas
	ld hl,0dd59h		;983b   ; 0xDD59 orden del VDP, o las estrellas
	ld (ix+000h),048h		;983e   ; +0x00 origen X (R#32)
	call 04d65h		;9842   ; espera_vdp: Espera a que el VDP acabe la orden
	call 042ceh		;9845   ; orden_vdp: Manda al VDP la orden de HL
	ld hl,0010bh		;9848   ; columna 0x01, fila 0x0B
	ld ix,0bd1ch		;984b   ; texto en 0xBD1C
	ld a,(ix+000h)		;984f
	call rotulo		;9852   ; rotulo: Escribe el texto de IX hasta FFh
	ld hl,0010ch		;9855   ; columna 0x01, fila 0x0C
	ld ix,0bd37h		;9858   ; texto en 0xBD37
	ld a,(ix+000h)		;985c
	call rotulo		;985f   ; rotulo: Escribe el texto de IX hasta FFh
	ld hl,0010dh		;9862   ; columna 0x01, fila 0x0D
	ld ix,0bd25h		;9865   ; texto en 0xBD25
	ld a,(ix+000h)		;9869
	call rotulo		;986c   ; rotulo: Escribe el texto de IX hasta FFh
	ld hl,0010eh		;986f   ; columna 0x01, fila 0x0E
	ld ix,0bd37h		;9872   ; texto en 0xBD37
	ld a,(ix+000h)		;9876
	call rotulo		;9879   ; rotulo: Escribe el texto de IX hasta FFh
	ld hl,0010fh		;987c   ; columna 0x01, fila 0x0F
	ld ix,0bd2eh		;987f   ; texto en 0xBD2E
	ld a,(ix+000h)		;9883
	call rotulo		;9886   ; rotulo: Escribe el texto de IX hasta FFh
	ld d,014h		;9889
clave_letrero_1:		; Veinte cuadros
	halt			;988b   ; un cuadro
	dec d			;988c
	jp nz,clave_letrero_1		;988d   ; clave_letrero_1: Veinte cuadros
	pop hl			;9890
	pop ix		;9891
	ret			;9893
clave_paso:		; El dibujo que toca y las letras
	push af			;9894
	ld a,b			;9895
	and 001h		;9896
	jp z,clave_paso_a		;9898   ; clave_paso_a: Primero
	ld a,b			;989b
	and 002h		;989c
	jp z,clave_paso_b		;989e   ; clave_paso_b: Tercero
	ld (ix+000h),018h		;98a1   ; +0x00 origen X (R#32)
	jp clave_paso_c		;98a5   ; clave_paso_c: Diez cuadros por paso
clave_paso_a:		; Primero
	ld (ix+000h),000h		;98a8   ; +0x00 origen X (R#32)
	jp clave_paso_c		;98ac   ; clave_paso_c: Diez cuadros por paso
clave_paso_b:		; Tercero
	ld (ix+000h),030h		;98af   ; +0x00 origen X (R#32)
clave_paso_c:		; Diez cuadros por paso
	ld d,00ah		;98b3
clave_paso_e:		; Uno
	halt			;98b5   ; un cuadro
	dec d			;98b6
	jp nz,clave_paso_e		;98b7   ; clave_paso_e: Uno
	call 04d65h		;98ba   ; espera_vdp: Espera a que el VDP acabe la orden
	call 042ceh		;98bd   ; orden_vdp: Manda al VDP la orden de HL
	pop af			;98c0
	cp 028h		;98c1
	call nc,clave_suelta		;98c3   ; clave_suelta: Deja una letra
	ret			;98c6
clave_suelta:		; Deja una letra
	push af			;98c7
	push bc			;98c8
	push ix		;98c9
	push hl			;98cb
	ld ix,0dd39h		;98cc   ; 0xDD39 la otra casilla, o la clave con blancos
	ld hl,00511h		;98d0
	ld a,(0c008h)		;98d3   ; 0xC008 de paso: hay espejo, Y o letras ya puestas
	and a			;98d6
	jp z,clave_suelta_3		;98d7   ; clave_suelta_3: La pinta
	ld b,a			;98da
clave_suelta_1:		; Donde va
	inc h			;98db
clave_suelta_2:		; Cual es
	inc ix		;98dc
	djnz clave_suelta_1		;98de   ; clave_suelta_1: Donde va
clave_suelta_3:		; La pinta
	inc a			;98e0
	ld (0c008h),a		;98e1   ; 0xC008 de paso: hay espejo, Y o letras ya puestas
	ld a,(ix+000h)		;98e4
	call 04b16h		;98e7   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	pop hl			;98ea
	pop ix		;98eb
	pop bc			;98ed
	pop af			;98ee
	ret			;98ef
clave_adios:		; Se para, y sale el bocadillo con el nombre
	ld (ix+000h),048h		;98f0   ; +0x00 origen X (R#32)
	call 04d65h		;98f4   ; espera_vdp: Espera a que el VDP acabe la orden
	call 042ceh		;98f7   ; orden_vdp: Manda al VDP la orden de HL
	ld hl,01609h		;98fa   ; columna 0x16, fila 0x09
	ld ix,0bd40h		;98fd   ; texto en 0xBD40
	ld a,(ix+000h)		;9901
	call rotulo		;9904   ; rotulo: Escribe el texto de IX hasta FFh
	ld hl,0160ah		;9907   ; columna 0x16, fila 0x0A
	ld ix,0bd5eh		;990a   ; texto en 0xBD5E
	ld a,(ix+000h)		;990e
	call rotulo		;9911   ; rotulo: Escribe el texto de IX hasta FFh
	ld hl,0160bh		;9914   ; columna 0x16, fila 0x0B
	ld a,02bh		;9917   ; letra 0x2B
	call 04b16h		;9919   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	inc h			;991c
	ld ix,0dca9h		;991d   ; 0xDCA9 el nombre: 4 letras
	ld b,004h		;9921
clave_adios_1:		; Una letra del nombre
	ld a,(ix+000h)		;9923
	call 04b16h		;9926   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	inc ix		;9929
	inc h			;992b
	djnz clave_adios_1		;992c   ; clave_adios_1: Una letra del nombre
	inc h			;992e
	ld a,044h		;992f   ; letra 0x44
	call 04b16h		;9931   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	inc h			;9934
	ld a,066h		;9935   ; letra 0x66
	call 04b16h		;9937   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	inc h			;993a
	ld a,02bh		;993b   ; letra 0x2B
	call 04b16h		;993d   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	ld hl,0160ch		;9940   ; columna 0x16, fila 0x0C
	ld ix,0bd5eh		;9943   ; texto en 0xBD5E
	ld a,(ix+000h)		;9947
	call rotulo		;994a   ; rotulo: Escribe el texto de IX hasta FFh
	ld hl,0160dh		;994d   ; columna 0x16, fila 0x0D
	ld ix,0bd4ah		;9950   ; texto en 0xBD4A
	ld a,(ix+000h)		;9954
	call rotulo		;9957   ; rotulo: Escribe el texto de IX hasta FFh
	ld hl,0160eh		;995a   ; columna 0x16, fila 0x0E
	ld ix,0bd5eh		;995d   ; texto en 0xBD5E
	ld a,(ix+000h)		;9961
	call rotulo		;9964   ; rotulo: Escribe el texto de IX hasta FFh
	ld hl,0160fh		;9967   ; columna 0x16, fila 0x0F
	ld ix,0bd54h		;996a   ; texto en 0xBD54
	ld a,(ix+000h)		;996e
	call rotulo		;9971   ; rotulo: Escribe el texto de IX hasta FFh
	ret			;9974
pinta_clave:		; La clave: dos filas de dos grupos
	push hl			;9975
	ld ix,0dc99h		;9976   ; 0xDC99 la clave: 16 letras
	call pinta_clave_4		;997a   ; pinta_clave_4: Cuatro letras
	call pinta_clave_4		;997d   ; pinta_clave_4: Cuatro letras
	pop hl			;9980
	inc l			;9981
	inc l			;9982
	call pinta_clave_4		;9983   ; pinta_clave_4: Cuatro letras
	jp pinta_clave_4		;9986   ; pinta_clave_4: Cuatro letras
pinta_clave_4:		; Cuatro letras
	ld b,004h		;9989
pinta_clave_1:		; Una
	ld a,(ix+000h)		;998b
	call 04b16h		;998e   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	inc ix		;9991
	inc h			;9993
	djnz pinta_clave_1		;9994   ; pinta_clave_1: Una
	inc h			;9996
	ret			;9997
adorno:		; Una casilla de adorno, del banco 0x0E (0xB800)
	push af			;9998
	push bc			;9999
	push hl			;999a
	push de			;999b
	ld a,(ix+000h)		;999c
	ld h,000h		;999f
	ld l,a			;99a1
	add hl,hl			;99a2   ; por 32
	add hl,hl			;99a3
	add hl,hl			;99a4
	add hl,hl			;99a5
	add hl,hl			;99a6
	ld de,0b800h		;99a7
	add hl,de			;99aa
	ld a,00eh		;99ab   ; banco 0x0E
	call 04cc4h		;99ad   ; pon_banco: Banco A en 0xA000, apuntado
	ld de,0dd11h		;99b0   ; 0xDD11 casilla de paso, o la clave
	ld bc,00020h		;99b3
	ldir		;99b6
	call 04ccdh		;99b8   ; banco_casa: Banco 3 en 0xA000, apuntado
	pop de			;99bb
	ld hl,0dd11h		;99bc   ; 0xDD11 casilla de paso, o la clave
	call 04b63h		;99bf   ; pinta_casilla: Los 32 bytes de HL, en la columna D, fila E
	pop hl			;99c2
	pop bc			;99c3
	pop af			;99c4
	ret			;99c5
clave_huecos:		; La clave, con dos blancos cada cuatro letras
	ld ix,0dd39h		;99c6   ; 0xDD39 la otra casilla, o la clave con blancos
	ld iy,0dc99h		;99ca   ; 0xDC99 la clave: 16 letras
	call clave_grupo		;99ce   ; clave_grupo: Un grupo de cuatro
	call clave_grupo		;99d1   ; clave_grupo: Un grupo de cuatro
	call clave_grupo		;99d4   ; clave_grupo: Un grupo de cuatro
	call clave_grupo		;99d7   ; clave_grupo: Un grupo de cuatro
	ld b,005h		;99da
clave_huecos_1:		; Cinco blancos al final
	ld (ix+000h),06ah		;99dc
	inc ix		;99e0
	djnz clave_huecos_1		;99e2   ; clave_huecos_1: Cinco blancos al final
	ret			;99e4
clave_grupo:		; Un grupo de cuatro
	ld b,004h		;99e5
clave_grupo_1:		; Una letra
	ld a,(iy+000h)		;99e7
	ld (ix+000h),a		;99ea
	inc ix		;99ed
	inc iy		;99ef
	djnz clave_grupo_1		;99f1   ; clave_grupo_1: Una letra
	ld a,06ah		;99f3
	ld (ix+000h),a		;99f5
	inc ix		;99f8
	ld (ix+000h),a		;99fa
	inc ix		;99fd
	ret			;99ff
clave_orden:		; La copia de 80 x 80
	ld ix,0dd59h		;9a00   ; 0xDD59 orden del VDP, o las estrellas
	ld (ix+000h),058h		;9a04   ; +0x00 origen X (R#32)
	ld (ix+001h),000h		;9a08   ; +0x01 origen X (R#33)
	ld (ix+002h),010h		;9a0c   ; +0x02 origen Y (R#34)
	ld (ix+003h),000h		;9a10   ; +0x03 origen Y (R#35)
	ld (ix+004h),058h		;9a14   ; +0x04 destino X (R#36)
	ld (ix+005h),000h		;9a18   ; +0x05 destino X (R#37)
	ld (ix+006h),0b0h		;9a1c   ; +0x06 destino Y (R#38)
	ld (ix+007h),001h		;9a20   ; +0x07 destino Y (R#39)
	ld (ix+008h),050h		;9a24   ; +0x08 ancho (R#40)
	ld (ix+009h),000h		;9a28   ; +0x09 ancho (R#41)
	ld (ix+00ah),050h		;9a2c   ; +0x0A alto (R#42)
	ld (ix+00bh),000h		;9a30   ; +0x0B alto (R#43)
	ld (ix+00ch),000h		;9a34   ; +0x0C color (R#44)
	ld (ix+00dh),000h		;9a38   ; +0x0D argumento (R#45)
	ld (ix+00eh),090h		;9a3c   ; +0x0E orden (R#46)
	ret			;9a40
cenefa_orden:		; La copia de 16 x 16
	ld (ix+000h),000h		;9a41   ; +0x00 origen X (R#32)
	ld (ix+002h),0a0h		;9a45   ; +0x02 origen Y (R#34)
	ld (ix+004h),000h		;9a49   ; +0x04 destino X (R#36)
	ld (ix+006h),0a0h		;9a4d   ; +0x06 destino Y (R#38)
	ld (ix+007h),000h		;9a51   ; +0x07 destino Y (R#39)
	ld (ix+008h),010h		;9a55   ; +0x08 ancho (R#40)
	ld (ix+00ah),010h		;9a59   ; +0x0A alto (R#42)
	ret			;9a5d
emblema_marcador:		; El nombre del juego, de 6 x 4 casillas, al empezar el recorrido
	ld d,009h		;9a5e
	ld e,007h		;9a60
	jr emblema		;9a62   ; emblema: El dibujo 0xBDB3
emblema_pelea:		; El mismo, en la pelea
	ld d,015h		;9a64
	ld e,018h		;9a66
emblema:		; El dibujo 0xBDB3
	ld ix,0bdb3h		;9a68   ; tabla emblema
	ld iy,0bdb8h		;9a6c
	jr dibujo_suelto		;9a70   ; dibujo_suelto: Pinta un dibujo suelto
emblema_borra:		; Lo borra
	ld d,015h		;9a72
	ld e,018h		;9a74
	ld ix,0bdd0h		;9a76   ; tabla emblema_vacio
	ld iy,0bdd5h		;9a7a
dibujo_suelto:		; Pinta un dibujo suelto: [banco, direccion, ancho, alto] y sus casillas
	ld l,(ix+001h)		;9a7e
	ld h,(ix+002h)		;9a81
	ld c,(ix+004h)		;9a84
dibujo_fila:		; Una fila
	push de			;9a87
	ld b,(ix+003h)		;9a88
dibujo_casilla:		; Una casilla
	push hl			;9a8b
	push bc			;9a8c
	push de			;9a8d
	ld e,(iy+000h)		;9a8e
	ld d,000h		;9a91
	ld b,005h		;9a93
dibujo_por32:		; Por 32
	sla e		;9a95
	rl d		;9a97
	djnz dibujo_por32		;9a99   ; dibujo_por32: Por 32
	add hl,de			;9a9b
	inc iy		;9a9c
	pop de			;9a9e
	ld a,(ix+000h)		;9a9f
	call 04cc4h		;9aa2   ; pon_banco: Banco A en 0xA000, apuntado
	call 04b63h		;9aa5   ; pinta_casilla: Los 32 bytes de HL, en la columna D, fila E
	call 04ccdh		;9aa8   ; banco_casa: Banco 3 en 0xA000, apuntado
	pop bc			;9aab
	pop hl			;9aac
	inc d			;9aad
	dec b			;9aae
	jr nz,dibujo_casilla		;9aaf   ; dibujo_casilla: Una casilla
	pop de			;9ab1
	inc e			;9ab2
	dec c			;9ab3
	jr nz,dibujo_fila		;9ab4   ; dibujo_fila: Una fila
	ret			;9ab6
menu:		; START o PASSWORD
	push ix		;9ab7
	push iy		;9ab9
	push af			;9abb   ; se guarda todo
	push bc			;9abc
	push de			;9abd
	push hl			;9abe
	call 05358h		;9abf   ; prepara_pantalla: Apaga, borra la VRAM y deja a cero la orden, las cosas y la paleta
	call 0414fh		;9ac2   ; enciende: Enciende la pantalla
	ld d,009h		;9ac5
	ld e,003h		;9ac7
	call pinta_nombre_juego		;9ac9   ; el nombre del juego
	call menu_letras		;9acc   ; menu_letras: START y PASSWORD, letra a letra
	ld a,010h		;9acf   ; paleta 16
	call 053f6h		;9ad1   ; funde_a: Sube los colores desde el negro hasta la paleta A, en siete pasos
	call menu_elige		;9ad4   ; menu_elige: Arriba y abajo
	xor a			;9ad7
	ld (0dd59h),a		;9ad8   ; 0xDD59 orden del VDP, o las estrellas
	ld (0dd5ah),a		;9adb   ; 0xDD5A la orden del VDP
	call 05456h		;9ade   ; que renglon ha elegido
	ld a,l			;9ae1
	cp 011h		;9ae2   ; 11h: START, pide el nombre
	call z,pide_nombre		;9ae4   ; pide_nombre: Empieza de cero
	cp 014h		;9ae7   ; 14h: PASSWORD, pide la clave
	call z,pide_clave		;9ae9   ; pide_clave: PASSWORD
	pop hl			;9aec   ; se recupera todo
	pop de			;9aed
	pop bc			;9aee
	pop af			;9aef
	pop iy		;9af0
	pop ix		;9af2
	ret			;9af4
pinta_nombre_juego:		; El nombre del juego: 15 x 9 casillas
	ld ix,0a11ch		;9af5
	inc ix		;9af9
	inc ix		;9afb
	ld b,009h		;9afd
nombre_juego_f:		; Una fila
	push bc			;9aff
	push de			;9b00
	ld b,00fh		;9b01
nombre_juego_c:		; Una casilla
	call nombre_juego_1		;9b03   ; nombre_juego_1: La trae del banco 6
	inc ix		;9b06
	inc d			;9b08
	djnz nombre_juego_c		;9b09   ; nombre_juego_c: Una casilla
	pop de			;9b0b
	pop bc			;9b0c
	inc e			;9b0d
	djnz nombre_juego_f		;9b0e   ; nombre_juego_f: Una fila
	call 04ccdh		;9b10   ; banco_casa: Banco 3 en 0xA000, apuntado
	ret			;9b13
nombre_juego_1:		; La trae del banco 6; 0, hueco
	push af			;9b14
	push bc			;9b15
	push hl			;9b16
	ld a,00dh		;9b17   ; banco 0x0D
	call 04cc4h		;9b19   ; pon_banco: Banco A en 0xA000, apuntado
	ld a,(ix+000h)		;9b1c
	and a			;9b1f
	jp z,nombre_juego_2		;9b20   ; nombre_juego_2: La siguiente
	ld h,000h		;9b23
	ld l,a			;9b25
	ld bc,00150h		;9b26
	add hl,bc			;9b29
	ld a,006h		;9b2a   ; banco 0x06
	call 04cc4h		;9b2c   ; pon_banco: Banco A en 0xA000, apuntado
	call 04c10h		;9b2f   ; monta_casilla: Monta en 0xC01F la casilla HL del banco puesto
	ld hl,0c01fh		;9b32   ; 0xC01F la casilla montada (32 bytes)
	call 04b63h		;9b35   ; pinta_casilla: Los 32 bytes de HL, en la columna D, fila E
nombre_juego_2:		; La siguiente
	pop hl			;9b38
	pop bc			;9b39
	pop af			;9b3a
	ret			;9b3b
menu_letras:		; START y PASSWORD, letra a letra
	ld hl,00d11h		;9b3c   ; columna 0x0D, fila 0x11
	ld a,022h		;9b3f   ; letra 0x22
	call 04b16h		;9b41   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	inc h			;9b44
	ld a,023h		;9b45   ; letra 0x23
	call 04b16h		;9b47   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	inc h			;9b4a
	ld a,010h		;9b4b   ; letra 0x10
	call 04b16h		;9b4d   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	inc h			;9b50
	ld a,021h		;9b51   ; letra 0x21
	call 04b16h		;9b53   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	inc h			;9b56
	ld a,023h		;9b57   ; letra 0x23
	call 04b16h		;9b59   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	ld hl,00d14h		;9b5c   ; columna 0x0D, fila 0x14
	ld a,01fh		;9b5f   ; letra 0x1F
	call 04b16h		;9b61   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	inc h			;9b64
	ld a,010h		;9b65   ; letra 0x10
	call 04b16h		;9b67   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	inc h			;9b6a
	ld a,022h		;9b6b   ; letra 0x22
	call 04b16h		;9b6d   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	inc h			;9b70
	ld a,022h		;9b71   ; letra 0x22
	call 04b16h		;9b73   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	inc h			;9b76
	ld a,026h		;9b77   ; letra 0x26
	call 04b16h		;9b79   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	inc h			;9b7c
	ld a,01eh		;9b7d   ; letra 0x1E
	call 04b16h		;9b7f   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	inc h			;9b82
	ld a,021h		;9b83   ; letra 0x21
	call 04b16h		;9b85   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	inc h			;9b88
	ld a,013h		;9b89   ; letra 0x13
	call 04b16h		;9b8b   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	ld hl,00c11h		;9b8e   ; columna 0x0C, fila 0x11
	ld a,001h		;9b91   ; letra 0x01
	call 04b16h		;9b93   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	ret			;9b96
menu_elige:		; Arriba y abajo; el boton A elige
	ld hl,00c11h		;9b97
menu_elige_1:		; Otra vez
	call 04cdah		;9b9a   ; lee_mando: Lee cursores, mando 1, espacio y GRAPH
	ld a,(0d475h)		;9b9d   ; 0xD475 recien apretado
	bit 2,a		;9ba0   ; abajo
	call nz,menu_abajo		;9ba2   ; menu_abajo: Abajo
	bit 3,a		;9ba5
	call nz,menu_arriba		;9ba7   ; menu_arriba: Arriba
	bit 5,a		;9baa
	call nz,menu_ya		;9bac   ; menu_ya: Elegido
	cp 0ffh		;9baf   ; FFh: no hay, o se acaba
	jp nz,menu_elige_1		;9bb1   ; menu_elige_1: Otra vez
	ret			;9bb4
menu_ya:		; Elegido
	ld a,009h		;9bb5   ; efecto 9: cursor
	call 04a58h		;9bb7   ; efecto: Calla el efecto que haya y pone el A
	ld a,0ffh		;9bba
	ret			;9bbc
menu_abajo:		; Abajo: PASSWORD
	ld a,009h		;9bbd   ; efecto 9: cursor
	call 04a58h		;9bbf   ; efecto: Calla el efecto que haya y pone el A
	ld l,011h		;9bc2
	ld a,06ah		;9bc4   ; letra 0x6A
	call 04b16h		;9bc6   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	ld l,014h		;9bc9
	ld a,001h		;9bcb   ; letra 0x01
	call 04b16h		;9bcd   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	ret			;9bd0
menu_arriba:		; Arriba
	ld a,009h		;9bd1   ; efecto 9: cursor
	call 04a58h		;9bd3   ; efecto: Calla el efecto que haya y pone el A
	ld l,014h		;9bd6
	ld a,06ah		;9bd8   ; letra 0x6A
	call 04b16h		;9bda   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	ld l,011h		;9bdd
	ld a,001h		;9bdf   ; letra 0x01
	call 04b16h		;9be1   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	ret			;9be4
final:		; El final
	call final_prepara		;9be5   ; final_prepara: El mar, los tres dibujos y la paleta
	call tiembla_mas		;9be8   ; tiembla_mas: La pantalla tiembla cada vez mas
	ld a,001h		;9beb
	call escena_copia		;9bed   ; escena_copia: Una de las tres copias de 0x9D77
	call tiembla		;9bf0   ; tiembla: Tiembla ocho lineas, 30 cuadros
	ld a,002h		;9bf3
	call escena_copia		;9bf5   ; escena_copia: Una de las tres copias de 0x9D77
	call tiembla		;9bf8   ; tiembla: Tiembla ocho lineas, 30 cuadros
	call estallido		;9bfb   ; estallido: Cien vueltas con las piezas saltando en todas direcciones
	call sube_escena		;9bfe   ; sube_escena: La pantalla sube y va entrando un dibujo por abajo
	call final_escena		;9c01   ; final_escena: Borra todo y pinta el dibujo de los nombres, 12 x 11 casillas
	call entran_nombres		;9c04   ; entran_nombres: La pantalla baja y entra el cielo de los creditos
	call creditos		;9c07   ; creditos: Los nombres, uno tras otro
final_quieto:		; Aqui se queda para siempre
	jp final_quieto		;9c0a   ; final_quieto: Aqui se queda para siempre
final_prepara:		; El mar, los tres dibujos y la paleta
	call 05358h		;9c0d   ; prepara_pantalla: Apaga, borra la VRAM y deja a cero la orden, las cosas y la paleta
	ld de,00000h		;9c10
	ld ix,0bc9ch		;9c13   ; tabla mar_de_la_portada
	call pinta_mar		;9c17   ; pinta_mar: El mar
	call final_tres		;9c1a   ; final_tres: Los tres dibujos de ella y las seis copias que los reparten
	xor a			;9c1d
	call escena_copia		;9c1e   ; escena_copia: Una de las tres copias de 0x9D77
	ld a,013h		;9c21   ; paleta 19
	call 053f6h		;9c23   ; funde_a: Sube los colores desde el negro hasta la paleta A, en siete pasos
	ld b,078h		;9c26
	jp espera_b		;9c28   ; dos segundos
final_escena:		; Borra todo y pinta el dibujo de los nombres, 12 x 11 casillas
	call 053a1h		;9c2b   ; borra_vram: Los 128 KB de VRAM a cero
	ld a,012h		;9c2e   ; paleta 18
	call 053f6h		;9c30   ; funde_a: Sube los colores desde el negro hasta la paleta A, en siete pasos
	ld a,00dh		;9c33   ; banco 0x0D
	call 04cc4h		;9c35   ; pon_banco: Banco A en 0xA000, apuntado
	ld de,0a000h		;9c38
	ld a,(de)			;9c3b
	ld (0d8e1h),a		;9c3c   ; 0xD8E1 ancho del dibujo
	inc de			;9c3f
	ld a,(de)			;9c40
	ld (0d8e0h),a		;9c41   ; 0xD8E0 alto del dibujo
	inc de			;9c44
	ld hl,00000h		;9c45
	ld (0d8e4h),hl		;9c48   ; 0xD8E4 cuenta del final
final_casilla:		; Una casilla
	ld a,00dh		;9c4b   ; banco 0x0D
	call 04cc4h		;9c4d   ; pon_banco: Banco A en 0xA000, apuntado
	ld a,(de)			;9c50
	inc de			;9c51
	ld h,000h		;9c52
	ld b,005h		;9c54
final_por32:		; Por 32
	sla a		;9c56
	rl h		;9c58
	djnz final_por32		;9c5a   ; final_por32: Por 32
	ld l,a			;9c5c
	ld bc,0a000h		;9c5d
	add hl,bc			;9c60
	ld a,009h		;9c61   ; banco 0x09
	call 04cc4h		;9c63   ; pon_banco: Banco A en 0xA000, apuntado
	push de			;9c66
	ld de,(0d8e4h)		;9c67   ; 0xD8E4 cuenta del final
	ld a,024h		;9c6b
	add a,e			;9c6d
	ld e,a			;9c6e
	ld a,00ah		;9c6f
	add a,d			;9c71
	ld d,a			;9c72
	call 04b63h		;9c73   ; pinta_casilla: Los 32 bytes de HL, en la columna D, fila E
	pop de			;9c76
	ld hl,0d8e5h		;9c77   ; 0xD8E5 columna que toca
	inc (hl)			;9c7a
	ld a,(hl)			;9c7b
	ld hl,0d8e1h		;9c7c   ; 0xD8E1 ancho del dibujo
	ld b,(hl)			;9c7f
	cp b			;9c80
	jr c,final_casilla		;9c81   ; final_casilla: Una casilla
	xor a			;9c83
	ld (0d8e5h),a		;9c84   ; 0xD8E5 columna que toca
	ld hl,0d8e4h		;9c87   ; 0xD8E4 cuenta del final
	inc (hl)			;9c8a
	ld a,(hl)			;9c8b
	ld hl,0d8e0h		;9c8c   ; 0xD8E0 alto del dibujo
	ld b,(hl)			;9c8f
	cp b			;9c90
	jr c,final_casilla		;9c91   ; final_casilla: Una casilla
	jp 04ccdh		;9c93   ; banco_casa: Banco 3 en 0xA000, apuntado
final_tres:		; Los tres dibujos de ella y las seis copias que los reparten
	xor a			;9c96
	ld (0d8e3h),a		;9c97   ; 0xD8E3 columna del siguiente
	ld de,0a086h		;9c9a
	call final_dibujo		;9c9d   ; final_dibujo: Un dibujo del banco 0x0D
	ld a,(0d8e2h)		;9ca0   ; 0xD8E2 columna del dibujo
	ld (0d8e6h),a		;9ca3   ; 0xD8E6 sin lector
	ld de,0a0b8h		;9ca6
	call final_dibujo		;9ca9   ; final_dibujo: Un dibujo del banco 0x0D
	ld a,(0d8e2h)		;9cac   ; 0xD8E2 columna del dibujo
	ld (0d8e7h),a		;9caf   ; 0xD8E7 sin lector
	ld de,0a0eah		;9cb2
	call final_dibujo		;9cb5   ; final_dibujo: Un dibujo del banco 0x0D
	ld a,(0d8e2h)		;9cb8   ; 0xD8E2 columna del dibujo
	ld (0d8e8h),a		;9cbb   ; 0xD8E8 sin lector
	ld hl,0bdedh		;9cbe   ; orden en 0xBDED
	call 042ceh		;9cc1   ; orden_vdp: Manda al VDP la orden de HL
	call 04d65h		;9cc4   ; espera_vdp: Espera a que el VDP acabe la orden
	ld hl,0bdfch		;9cc7   ; orden en 0xBDFC
	call 042ceh		;9cca   ; orden_vdp: Manda al VDP la orden de HL
	call 04d65h		;9ccd   ; espera_vdp: Espera a que el VDP acabe la orden
	ld hl,0be0bh		;9cd0   ; orden en 0xBE0B
	call 042ceh		;9cd3   ; orden_vdp: Manda al VDP la orden de HL
	call 04d65h		;9cd6   ; espera_vdp: Espera a que el VDP acabe la orden
	ld hl,0be1ah		;9cd9   ; orden en 0xBE1A
	call 042ceh		;9cdc   ; orden_vdp: Manda al VDP la orden de HL
	call 04d65h		;9cdf   ; espera_vdp: Espera a que el VDP acabe la orden
	ld hl,0be29h		;9ce2   ; orden en 0xBE29
	call 042ceh		;9ce5   ; orden_vdp: Manda al VDP la orden de HL
	call 04d65h		;9ce8   ; espera_vdp: Espera a que el VDP acabe la orden
	ld hl,0be38h		;9ceb   ; orden en 0xBE38
	call 042ceh		;9cee   ; orden_vdp: Manda al VDP la orden de HL
	jp 04d65h		;9cf1   ; espera_vdp: Espera a que el VDP acabe la orden
final_dibujo:		; Un dibujo del banco 0x0D: [ancho, alto] y casillas del banco 9
	ld a,00dh		;9cf4   ; banco 0x0D
	call 04cc4h		;9cf6   ; pon_banco: Banco A en 0xA000, apuntado
	ld a,(0d8e3h)		;9cf9   ; 0xD8E3 columna del siguiente
	ld (0d8e2h),a		;9cfc   ; 0xD8E2 columna del dibujo
	ld a,(de)			;9cff
	ld (0d8e1h),a		;9d00   ; 0xD8E1 ancho del dibujo
	inc de			;9d03
	ld a,(de)			;9d04
	ld (0d8e0h),a		;9d05   ; 0xD8E0 alto del dibujo
	inc de			;9d08
	ld a,(0d8e2h)		;9d09   ; 0xD8E2 columna del dibujo
	ld hl,0d8e1h		;9d0c   ; 0xD8E1 ancho del dibujo
	add a,(hl)			;9d0f
	ld (0d8e3h),a		;9d10   ; 0xD8E3 columna del siguiente
	ld hl,00000h		;9d13
	ld (0d8e4h),hl		;9d16   ; 0xD8E4 cuenta del final
final_dibujo_1:		; Una casilla
	ld a,00dh		;9d19   ; banco 0x0D
	call 04cc4h		;9d1b   ; pon_banco: Banco A en 0xA000, apuntado
	ld a,(de)			;9d1e
	inc de			;9d1f
	ld h,000h		;9d20
	ld b,005h		;9d22
final_dibujo_3:		; Por 32
	sla a		;9d24
	rl h		;9d26
	djnz final_dibujo_3		;9d28   ; final_dibujo_3: Por 32
	ld l,a			;9d2a
	ld bc,0a000h		;9d2b
	add hl,bc			;9d2e
	ld a,009h		;9d2f   ; banco 0x09
	call 04cc4h		;9d31   ; pon_banco: Banco A en 0xA000, apuntado
	push de			;9d34
	ld de,(0d8e4h)		;9d35   ; 0xD8E4 cuenta del final
	ld a,020h		;9d39
	add a,e			;9d3b
	ld e,a			;9d3c
	ld a,(0d8e2h)		;9d3d   ; 0xD8E2 columna del dibujo
	add a,d			;9d40
	ld d,a			;9d41
	call 04b63h		;9d42   ; pinta_casilla: Los 32 bytes de HL, en la columna D, fila E
	pop de			;9d45
	ld hl,0d8e5h		;9d46   ; 0xD8E5 columna que toca
	inc (hl)			;9d49
	ld a,(hl)			;9d4a
	ld hl,0d8e1h		;9d4b   ; 0xD8E1 ancho del dibujo
	ld b,(hl)			;9d4e
	cp b			;9d4f
	jr c,final_dibujo_1		;9d50   ; final_dibujo_1: Una casilla
	xor a			;9d52
	ld (0d8e5h),a		;9d53   ; 0xD8E5 columna que toca
	ld hl,0d8e4h		;9d56   ; 0xD8E4 cuenta del final
	inc (hl)			;9d59
	ld a,(hl)			;9d5a
	ld hl,0d8e0h		;9d5b   ; 0xD8E0 alto del dibujo
	ld b,(hl)			;9d5e
	cp b			;9d5f
	jr c,final_dibujo_1		;9d60   ; final_dibujo_1: Una casilla
	jp 04ccdh		;9d62   ; banco_casa: Banco 3 en 0xA000, apuntado
escena_copia:		; Una de las tres copias de 0x9D77
	rlca			;9d65
	ld l,a			;9d66
	ld h,000h		;9d67   ; el indice, en 16 bits
	ld de,09d77h		;9d69   ; tabla copias_de_escena
	add hl,de			;9d6c   ; la entrada que toca
	ld e,(hl)			;9d6d   ; la palabra de la tabla
	inc hl			;9d6e
	ld d,(hl)			;9d6f
	ex de,hl			;9d70
	call 042ceh		;9d71   ; orden_vdp: Manda al VDP la orden de HL
	jp 04d65h		;9d74   ; espera_vdp: Espera a que el VDP acabe la orden

; ----------------------------------------------------------------------
; DATOS copias_de_escena: Las tres copias (0xBE47, 0xBE56 y 0xBE65) entre las
;   que elige b02:9D65
;   0x9d77..0x9d7d  (6 bytes)
DATA_copias_de_escena:
	defw 0be47h,0be56h,0be65h	; 9d77

; ======================================================================
; CODIGO 0x9d7d..0xa000  (643 bytes)
; ======================================================================


tiembla_mas:		; La pantalla tiembla cada vez mas: 128 cuadros
	ld hl,0d8e4h		;9d7d   ; 0xD8E4 cuenta del final
	ld (hl),000h		;9d80
tiembla_mas_1:		; Un cuadro
	ld a,(hl)			;9d82
	sra a		;9d83
	sra a		;9d85
	sra a		;9d87
	sra a		;9d89
	ld b,a			;9d8b
	ld a,(hl)			;9d8c
	and 002h		;9d8d
	jr nz,tiembla_mas_2		;9d8f   ; tiembla_mas_2: Mueve la pantalla
	ld b,000h		;9d91
tiembla_mas_2:		; Mueve la pantalla
	ld a,b			;9d93
	call 041bfh		;9d94   ; pon_scroll: La pantalla empieza en la linea A
	halt			;9d97   ; un cuadro
	inc (hl)			;9d98
	ld a,(hl)			;9d99
	cp 080h		;9d9a
	jr c,tiembla_mas_1		;9d9c   ; tiembla_mas_1: Un cuadro
	ret			;9d9e
tiembla:		; Tiembla ocho lineas, 30 cuadros
	ld hl,0d8e4h		;9d9f   ; 0xD8E4 cuenta del final
	ld (hl),01eh		;9da2
tiembla_1:		; Un cuadro
	ld b,000h		;9da4
	ld a,(hl)			;9da6
	and 002h		;9da7
	jr nz,tiembla_2		;9da9   ; tiembla_2: Mueve la pantalla
	ld b,008h		;9dab
tiembla_2:		; Mueve la pantalla
	ld a,b			;9dad
	call 041bfh		;9dae   ; pon_scroll: La pantalla empieza en la linea A
	halt			;9db1   ; un cuadro
	dec (hl)			;9db2
	ld a,(hl)			;9db3
	or a			;9db4
	jr nz,tiembla_1		;9db5   ; tiembla_1: Un cuadro
	ret			;9db7
estallido:		; Cien vueltas con las piezas saltando en todas direcciones
	call 0420fh		;9db8   ; sprites_si: Enciende los sprites
	ld a,001h		;9dbb
	ld (0d479h),a		;9dbd   ; 0xD479 pagina que se ve
	ld a,064h		;9dc0
	ld (0d8e4h),a		;9dc2   ; cien
estallido_1:		; Una vuelta
	ld a,(0d8e4h)		;9dc5   ; 0xD8E4 cuenta del final
	and 007h		;9dc8   ; ocho piezas por turno
	ld l,a			;9dca
	ld h,000h		;9dcb   ; el indice, en 16 bits
	push hl			;9dcd
	pop bc			;9dce
	add hl,hl			;9dcf
	push hl			;9dd0
	pop de			;9dd1
	add hl,hl			;9dd2   ; por 8
	add hl,hl			;9dd3
	add hl,hl			;9dd4
	add hl,bc			;9dd5
	add hl,de			;9dd6
	ld de,0d0c3h		;9dd7   ; 0xD0C3 enemigos
	add hl,de			;9dda
	push hl			;9ddb
	pop ix		;9ddc
	ld (ix+000h),0c0h		;9dde   ; sale del centro
	ld (ix+001h),078h		;9de2   ; +0x01 X en la pantalla
	ld (ix+002h),078h		;9de6   ; cada una, un dibujo
	ld a,(0d8e4h)		;9dea   ; 0xD8E4 cuenta del final
	and 007h		;9ded
	rlca			;9def
	ld l,a			;9df0
	ld h,000h		;9df1   ; el indice, en 16 bits
	ld de,0be83h		;9df3   ; tabla piezas_del_estallido
	add hl,de			;9df6   ; la entrada que toca
	ld a,(hl)			;9df7   ; lo que pone la tabla
	ld (ix+005h),a		;9df8   ; +0x05 lista de fotogramas (baja)
	inc hl			;9dfb
	ld a,(hl)			;9dfc
	ld (ix+006h),a		;9dfd   ; +0x06 lista de fotogramas (alta)
	ld a,(0d8e4h)		;9e00   ; 0xD8E4 cuenta del final
	sra a		;9e03
	sra a		;9e05
	sra a		;9e07
	and 003h		;9e09
	ld (ix+009h),a		;9e0b   ; +0x09 que fotograma
	ld hl,00011h		;9e0e   ; de 0 a 0x0011, sin llegar
	call 04102h		;9e11   ; de -16 a +16
	ld a,l			;9e14
	sub 008h		;9e15
	sla a		;9e17
	ld (ix+00ah),a		;9e19   ; +0x0A paso en X
	ld hl,00011h		;9e1c   ; de 0 a 0x0011, sin llegar
	call 04102h		;9e1f   ; azar: Un numero al azar en HL, de 0 a HL-1
	ld a,l			;9e22
	sub 008h		;9e23
	sla a		;9e25
	ld (ix+00bh),a		;9e27   ; +0x0B paso en Y
	ld a,00dh		;9e2a   ; banco 0x0D
	call 04cc4h		;9e2c   ; pon_banco: Banco A en 0xA000, apuntado
	ld ix,0d064h		;9e2f   ; 0xD064 las cosas: tapa izquierda, o ella en la pelea
	ld b,028h		;9e33   ; 40 fichas
estallido_2:		; Una pieza
	push bc			;9e35
	call 062f1h		;9e36   ; b01 mueve_estrella: Suma el paso a la posicion de la pantalla
	ld bc,00013h		;9e39
	add ix,bc		;9e3c   ; la siguiente
	pop bc			;9e3e
	djnz estallido_2		;9e3f   ; estallido_2: Una pieza
	call 04ccdh		;9e41   ; banco_casa: Banco 3 en 0xA000, apuntado
	call 06351h		;9e44   ; b01 colores_sprites: Los dibujos de todos los sprites que se ven, a la tabla de patrones de
	call 06408h		;9e47   ; b01 atributos_sprites: Y, X y patron de cada sprite
	call 06485h		;9e4a   ; b01 lineas_sprites: Los colores por linea de cada sprite
	ld a,(0d8e4h)		;9e4d   ; 0xD8E4 cuenta del final
	sra a		;9e50
	and 001h		;9e52
	inc a			;9e54
	call escena_copia		;9e55   ; escena_copia: Una de las tres copias de 0x9D77
	ld hl,0d8e4h		;9e58   ; 0xD8E4 cuenta del final
	dec (hl)			;9e5b
	ld a,(hl)			;9e5c
	or a			;9e5d
	jp nz,estallido_1		;9e5e   ; estallido_1: Una vuelta
	ld a,001h		;9e61
	call escena_copia		;9e63   ; escena_copia: Una de las tres copias de 0x9D77
	ld b,006h		;9e66   ; 6 cuadros
	call espera_b		;9e68   ; espera_b: Espera B cuadros
	xor a			;9e6b
	call escena_copia		;9e6c   ; escena_copia: Una de las tres copias de 0x9D77
	ld b,006h		;9e6f   ; 6 cuadros
	call espera_b		;9e71   ; espera_b: Espera B cuadros
	call 04229h		;9e74   ; sprites_no: Apaga los sprites
	ld b,006h		;9e77
	jp espera_b		;9e79   ; espera_b: Espera B cuadros
sube_escena:		; La pantalla sube y va entrando un dibujo por abajo
	xor a			;9e7c
	ld (0d8e4h),a		;9e7d   ; 0xD8E4 cuenta del final
sube_escena_1:		; Una linea
	ld a,(0d8e4h)		;9e80   ; 0xD8E4 cuenta del final
	and 007h		;9e83   ; cada ocho
	jr nz,sube_escena_2		;9e85   ; sube_escena_2: Mueve la pantalla
	call orden_a_cero		;9e87   ; orden_a_cero: Los 15 bytes de la orden, a cero
	ld ix,0d464h		;9e8a   ; 0xD464 la orden del VDP
	ld (ix+002h),060h		;9e8e   ; +0x02 origen Y (R#34)
	ld (ix+003h),001h		;9e92   ; +0x03 origen Y (R#35)
	ld a,(0d8e4h)		;9e96   ; 0xD8E4 cuenta del final
	sub 008h		;9e99
	ld (ix+006h),a		;9e9b   ; +0x06 destino Y (R#38)
	ld (ix+009h),001h		;9e9e   ; +0x09 ancho (R#41)
	ld (ix+00ah),008h		;9ea2   ; +0x0A alto (R#42)
	ld (ix+00eh),0d0h		;9ea6   ; +0x0E orden (R#46)
	ld hl,0d464h		;9eaa   ; orden en 0xD464
	call 042ceh		;9ead   ; orden_vdp: Manda al VDP la orden de HL
	call 04d65h		;9eb0   ; espera_vdp: Espera a que el VDP acabe la orden
sube_escena_2:		; Mueve la pantalla
	ld hl,0d8e4h		;9eb3   ; 0xD8E4 cuenta del final
	ld a,(hl)			;9eb6
	call 041bfh		;9eb7   ; pon_scroll: La pantalla empieza en la linea A
	halt			;9eba   ; un cuadro
	dec (hl)			;9ebb
	ld a,(hl)			;9ebc
	or a			;9ebd
	jr nz,sube_escena_1		;9ebe   ; sube_escena_1: Una linea
	ret			;9ec0
entran_nombres:		; La pantalla baja y entra el cielo de los creditos
	xor a			;9ec1
	ld (0d8e4h),a		;9ec2   ; 0xD8E4 cuenta del final
entran_nombres_1:		; Una linea
	ld a,(0d8e4h)		;9ec5   ; 0xD8E4 cuenta del final
	and 007h		;9ec8
	jr nz,entran_nombres_2		;9eca   ; entran_nombres_2: Mueve la pantalla
	call orden_a_cero		;9ecc   ; orden_a_cero: Los 15 bytes de la orden, a cero
	ld ix,0d464h		;9ecf   ; 0xD464 la orden del VDP
	ld a,(0d8e4h)		;9ed3   ; 0xD8E4 cuenta del final
	sub 008h		;9ed6
	ld (ix+002h),a		;9ed8   ; +0x02 origen Y (R#34)
	ld (ix+003h),001h		;9edb   ; +0x03 origen Y (R#35)
	ld a,(0d8e4h)		;9edf   ; 0xD8E4 cuenta del final
	sub 008h		;9ee2
	ld (ix+006h),a		;9ee4   ; +0x06 destino Y (R#38)
	ld (ix+009h),001h		;9ee7   ; +0x09 ancho (R#41)
	ld (ix+00ah),008h		;9eeb   ; +0x0A alto (R#42)
	ld (ix+00eh),0d0h		;9eef   ; +0x0E orden (R#46)
	ld hl,0d464h		;9ef3   ; orden en 0xD464
	call 042ceh		;9ef6   ; orden_vdp: Manda al VDP la orden de HL
	call 04d65h		;9ef9   ; espera_vdp: Espera a que el VDP acabe la orden
entran_nombres_2:		; Mueve la pantalla
	ld hl,0d8e4h		;9efc   ; 0xD8E4 cuenta del final
	ld a,(hl)			;9eff
	call 041bfh		;9f00   ; pon_scroll: La pantalla empieza en la linea A
	halt			;9f03   ; un cuadro
	dec (hl)			;9f04
	ld a,(hl)			;9f05
	or a			;9f06
	jr nz,entran_nombres_1		;9f07   ; entran_nombres_1: Una linea
	ret			;9f09
orden_a_cero:		; Los 15 bytes de la orden, a cero
	push af			;9f0a
	push bc			;9f0b
	push hl			;9f0c
	xor a			;9f0d
	ld b,00fh		;9f0e
	ld hl,0d464h		;9f10   ; 0xD464 la orden del VDP
orden_a_cero_1:		; Uno
	ld (hl),a			;9f13
	inc hl			;9f14
	djnz orden_a_cero_1		;9f15   ; orden_a_cero_1: Uno
	pop hl			;9f17
	pop bc			;9f18
	pop af			;9f19
	ret			;9f1a
creditos:		; Los nombres, uno tras otro
	ld a,003h		;9f1b   ; color 3
	ld hl,00000h		;9f1d   ; el color 3, a negro
	call 0427fh		;9f20   ; pon_color: Color A de la paleta = HL
	ld hl,0be93h		;9f23   ; tabla creditos_texto
creditos_linea:		; Columna y fila
	ld d,(hl)			;9f26
	inc hl			;9f27
	ld e,(hl)			;9f28
	inc hl			;9f29
	ex de,hl			;9f2a
creditos_letra:		; Una letra
	ld a,(de)			;9f2b
	inc de			;9f2c
	cp 0ffh		;9f2d   ; FFh: no hay, o se acaba
	jr z,creditos_fin		;9f2f   ; creditos_fin: 80h
	call 04b16h		;9f31   ; letra: Pinta la letra A en la columna H, fila L. Los signos de las sonoras va
	inc h			;9f34
	jr creditos_letra		;9f35   ; creditos_letra: Una letra
creditos_fin:		; 80h: pagina; FFh: se acabo
	ex de,hl			;9f37
	ld a,(hl)			;9f38
	or a			;9f39
	jp p,creditos_linea		;9f3a   ; creditos_linea: Columna y fila
	inc hl			;9f3d
	cp 0ffh		;9f3e   ; FFh: no hay, o se acaba
	jr z,aclara		;9f40   ; aclara: Sube el color 3 de negro a blanco
	push hl			;9f42
	call aclara		;9f43   ; aclara: Sube el color 3 de negro a blanco
	ld b,0d2h		;9f46   ; 210 cuadros a la vista
	call espera_b		;9f48   ; espera_b: Espera B cuadros
	call oscurece		;9f4b   ; oscurece: Lo baja
	ld b,01eh		;9f4e   ; 30 a oscuras
	call espera_b		;9f50   ; espera_b: Espera B cuadros
	ld hl,0be74h		;9f53   ; borra
	call 042ceh		;9f56   ; orden_vdp: Manda al VDP la orden de HL
	call 04d65h		;9f59   ; espera_vdp: Espera a que el VDP acabe la orden
	pop hl			;9f5c
	jr creditos_linea		;9f5d   ; creditos_linea: Columna y fila
aclara:		; Sube el color 3 de negro a blanco
	ld hl,00000h		;9f5f
	ld de,01111h		;9f62
aclara_1:		; Un paso
	halt			;9f65   ; un cuadro
	ld a,003h		;9f66   ; color 3
	call 0427fh		;9f68   ; pon_color: Color A de la paleta = HL
	add hl,de			;9f6b
	ld a,l			;9f6c
	and 088h		;9f6d
	jr z,aclara_1		;9f6f   ; aclara_1: Un paso
	ret			;9f71
oscurece:		; Lo baja
	ld hl,07777h		;9f72
	ld de,01111h		;9f75
oscurece_1:		; Un paso
	halt			;9f78   ; un cuadro
	ld a,003h		;9f79   ; color 3
	call 0427fh		;9f7b   ; pon_color: Color A de la paleta = HL
	or a			;9f7e
	sbc hl,de		;9f7f
	ld a,h			;9f81
	or a			;9f82
	jp p,oscurece_1		;9f83   ; oscurece_1: Un paso
	ret			;9f86
espera_b:		; Espera B cuadros
	halt			;9f87   ; un cuadro
	djnz espera_b		;9f88   ; espera_b: Espera B cuadros
	ret			;9f8a
deshace:		; Deshace la pantalla: cada fila de ocho, en cuatro turnos
	call 0a069h		;9f8b   ; b03 cuadrito_orden: La orden
	xor a			;9f8e
	call deshace_a		;9f8f   ; deshace_a: Puntos de la primera columna
	xor a			;9f92
	call deshace_b		;9f93   ; deshace_b: Puntos de la segunda. Sigue en el banco 3
	call deshace_a		;9f96   ; deshace_a: Puntos de la primera columna
	xor a			;9f99
	call 0a016h		;9f9a   ; b03 deshace_c: Puntos de la tercera columna
	call deshace_b		;9f9d   ; deshace_b: Puntos de la segunda. Sigue en el banco 3
	call deshace_a		;9fa0   ; 28 turnos
	ld c,01ch		;9fa3
	xor a			;9fa5
deshace_1:		; Un turno
	push af			;9fa6
	call 0a039h		;9fa7   ; b03 deshace_d: Puntos de la cuarta
	call 0a016h		;9faa   ; b03 deshace_c: Puntos de la tercera columna
	call deshace_b		;9fad   ; deshace_b: Puntos de la segunda. Sigue en el banco 3
	call deshace_a		;9fb0   ; deshace_a: Puntos de la primera columna
	pop af			;9fb3
	add a,008h		;9fb4
	dec c			;9fb6
	jp nz,deshace_1		;9fb7   ; deshace_1: Un turno
	ld a,0e0h		;9fba
	call 0a039h		;9fbc   ; b03 deshace_d: Puntos de la cuarta
	call 0a016h		;9fbf   ; b03 deshace_c: Puntos de la tercera columna
	call deshace_b		;9fc2   ; deshace_b: Puntos de la segunda. Sigue en el banco 3
	ld a,0e8h		;9fc5
	call 0a039h		;9fc7   ; b03 deshace_d: Puntos de la cuarta
	call 0a016h		;9fca   ; b03 deshace_c: Puntos de la tercera columna
	ld a,0f0h		;9fcd
	call 0a039h		;9fcf   ; b03 deshace_d: Puntos de la cuarta
	ret			;9fd2
deshace_a:		; Puntos de la primera columna
	ld d,020h		;9fd3
	ld e,004h		;9fd5
deshace_a1:		; Cuatro lineas
	ld b,d			;9fd7
	ld (0d46ah),a		;9fd8   ; 0xD46A la orden: destino Y
	ld h,000h		;9fdb
	ld l,e			;9fdd
	res 2,l		;9fde
	sla l		;9fe0
deshace_a2:		; 32 cuadritos de 2 x 2
	call 0a05dh		;9fe2   ; b03 cuadrito: Pone negro un cuadrito de 2 x 2 en X = HL
	push de			;9fe5
	ld de,00008h		;9fe6
	add hl,de			;9fe9
	pop de			;9fea
	djnz deshace_a2		;9feb   ; deshace_a2: 32 cuadritos de 2 x 2
	add a,002h		;9fed
	dec e			;9fef
	jp nz,deshace_a1		;9ff0   ; deshace_a1: Cuatro lineas
	ret			;9ff3
deshace_b:		; Puntos de la segunda. Sigue en el banco 3
	ld d,020h		;9ff4
	ld e,004h		;9ff6
L_9FF8:
	ld b,d			;9ff8
	ld (0d46ah),a		;9ff9   ; 0xD46A la orden: destino Y
	ld h,000h		;9ffc
	ld l,e			;9ffe
	inc l			;9fff
