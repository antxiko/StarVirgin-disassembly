; ==========================================================================
; Star Virgin - Pony Canyon - MSX2 - MegaROM de 128 KB (ASCII 8 KB) - banco 0D
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0a000


; ----------------------------------------------------------------------
; DATOS final_dibujo_0: Ancho, alto y casillas (banco 9) del dibujo de los
;   creditos
;   0xa000..0xa086  (134 bytes)

; ----------------------------------------------------------------------
; ===== BANCO 0x0D: dibujos por casillas, fotogramas, enemigos de cada sala y el reloj =====
; ----------------------------------------------------------------------
DATA_final_dibujo_0:
	defb 00ch,00bh	; a000
	defb 000h,000h,089h,08ah,08bh,08ch,08dh,08eh,08fh,000h,000h,000h	; a002  ............
	defb 000h,000h,090h,091h,092h,093h,094h,095h,096h,000h,000h,000h	; a00e  ............
	defb 000h,000h,097h,098h,099h,09ah,09bh,09ch,09dh,000h,000h,000h	; a01a  ............
	defb 000h,000h,09eh,09fh,0a0h,0a1h,0a2h,0a3h,0a4h,0a5h,000h,000h	; a026  ............
	defb 000h,000h,0a6h,0a7h,0a8h,0a9h,0aah,0abh,0ach,0adh,000h,000h	; a032  ............
	defb 000h,000h,0aeh,0afh,0b0h,0b1h,0b2h,0b3h,0b4h,0b5h,000h,000h	; a03e  ............
	defb 000h,0b6h,0b7h,0b8h,0b9h,0bah,0bbh,0bch,0bdh,0beh,0bfh,000h	; a04a  ............
	defb 000h,0c0h,0c1h,0c2h,0c3h,0c4h,0c5h,0c6h,0c7h,0c8h,0c9h,000h	; a056  ............
	defb 0cah,0cbh,0cch,0cdh,0ceh,0cfh,0d0h,0d1h,0d2h,0d3h,0d4h,0d5h	; a062  ............
	defb 000h,0d6h,0d7h,0d8h,0d9h,000h,000h,0dah,0dbh,000h,000h,000h	; a06e  ............
	defb 000h,000h,000h,0dch,0ddh,000h,000h,000h,000h,000h,000h,000h	; a07a  ............

; ----------------------------------------------------------------------
; DATOS final_dibujo_1: Dibujo 1 del final: ancho, alto y casillas
;   0xa086..0xa0b8  (50 bytes)
DATA_final_dibujo_1:
	defb 008h,006h	; a086
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a088  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a090  ........
	defb 000h,000h,000h,063h,064h,000h,000h,000h	; a098  ...cd...
	defb 065h,066h,067h,068h,069h,06ah,06bh,06ch	; a0a0  efghijkl
	defb 06eh,073h,06fh,070h,071h,072h,073h,074h	; a0a8  nsopqrst
	defb 075h,076h,077h,078h,079h,07ah,07bh,07ch	; a0b0  uvwxyz{|

; ----------------------------------------------------------------------
; DATOS final_dibujo_2: Dibujo 2 del final: ancho, alto y casillas
;   0xa0b8..0xa0ea  (50 bytes)
DATA_final_dibujo_2:
	defb 008h,006h	; a0b8
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a0ba  ........
	defb 000h,000h,000h,07dh,07eh,000h,000h,000h	; a0c2  ...}~...
	defb 000h,000h,000h,07fh,080h,000h,000h,000h	; a0ca  ........
	defb 065h,066h,067h,068h,069h,06ah,06bh,06ch	; a0d2  efghijkl
	defb 06eh,073h,06fh,070h,071h,072h,073h,074h	; a0da  nsopqrst
	defb 075h,076h,077h,078h,079h,07ah,07bh,07ch	; a0e2  uvwxyz{|

; ----------------------------------------------------------------------
; DATOS final_dibujo_3: Dibujo 3 del final: ancho, alto y casillas
;   0xa0ea..0xa11c  (50 bytes)
DATA_final_dibujo_3:
	defb 008h,006h	; a0ea
	defb 000h,000h,000h,081h,082h,000h,000h,000h	; a0ec  ........
	defb 000h,000h,000h,083h,084h,000h,000h,000h	; a0f4  ........
	defb 000h,000h,000h,085h,086h,000h,000h,000h	; a0fc  ........
	defb 065h,066h,067h,068h,069h,06ah,06bh,06ch	; a104  efghijkl
	defb 06eh,073h,06fh,070h,071h,072h,073h,074h	; a10c  nsopqrst
	defb 075h,076h,077h,078h,079h,07ah,07bh,07ch	; a114  uvwxyz{|

; ----------------------------------------------------------------------
; DATOS nombre_del_juego: Ancho, alto y casillas (banco 6, desde la 0x150) del
;   nombre del juego
;   0xa11c..0xa1a5  (137 bytes)
DATA_nombre_del_juego:
	defb 00fh,009h	; a11c
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,002h,003h,004h,000h,000h	; a11e  ...............
	defb 000h,000h,000h,000h,000h,000h,001h,005h,006h,007h,008h,000h,000h,000h,000h	; a12d  ...............
	defb 000h,000h,000h,000h,009h,00ah,00bh,00ch,00dh,000h,000h,000h,000h,000h,000h	; a13c  ...............
	defb 000h,000h,000h,000h,00eh,00fh,010h,011h,012h,013h,014h,015h,000h,000h,000h	; a14b  ...............
	defb 000h,000h,000h,016h,017h,018h,019h,01ah,01bh,01ch,01dh,01eh,000h,000h,000h	; a15a  ...............
	defb 000h,01fh,020h,021h,022h,023h,024h,025h,026h,027h,028h,029h,02ah,02bh,02ch	; a169  .. !"#$%&'()*+,
	defb 02dh,02eh,02fh,030h,031h,032h,033h,034h,035h,036h,037h,038h,039h,03ah,03bh	; a178  -./0123456789:.
	defb 000h,000h,000h,03ch,03dh,03eh,03fh,040h,041h,042h,043h,044h,045h,046h,000h	; a187  ...<=>?@ABCDEF.
	defb 000h,000h,000h,000h,000h,047h,048h,049h,000h,000h,000h,000h,000h,000h,000h	; a196  .....GHI.......

; ----------------------------------------------------------------------
; DATOS portada_ella: Ancho, alto y casillas (banco 9) de ella en la portada
;   0xa1a5..0xa213  (110 bytes)
DATA_portada_ella:
	defb 006h,012h	; a1a5
	defb 000h,000h,020h,000h,000h,000h	; a1a7
	defb 000h,000h,021h,000h,000h,000h	; a1ad
	defb 000h,022h,023h,000h,000h,000h	; a1b3
	defb 000h,024h,025h,000h,000h,000h	; a1b9
	defb 000h,026h,027h,028h,029h,02ah	; a1bf
	defb 000h,02bh,02ch,02dh,02eh,02fh	; a1c5
	defb 030h,031h,032h,033h,034h,035h	; a1cb
	defb 036h,037h,038h,039h,03ah,000h	; a1d1
	defb 03bh,03ch,03dh,03eh,03fh,000h	; a1d7
	defb 040h,041h,042h,043h,044h,000h	; a1dd
	defb 000h,000h,045h,046h,047h,000h	; a1e3
	defb 000h,000h,048h,049h,04ah,000h	; a1e9
	defb 000h,000h,04bh,04ch,04dh,000h	; a1ef
	defb 000h,000h,04eh,04fh,050h,051h	; a1f5
	defb 000h,000h,052h,053h,054h,055h	; a1fb
	defb 000h,000h,056h,057h,058h,059h	; a201
	defb 000h,05ah,05bh,05ch,05dh,05eh	; a207
	defb 000h,05fh,060h,000h,061h,062h	; a20d

; ----------------------------------------------------------------------
; DATOS trozo_0: Trozo de robot o de fondo: ancho, alto, si lleva espejo, y
;   casillas de 16 bits
;   0xa213..0xa2b6  (163 bytes)
DATA_trozo_0:
	defb 00ah,008h,001h	; a213
	defw 00030h,00031h,00032h,00033h,00000h,00000h,00000h,00000h,00000h,00000h	; a216
	defw 00034h,00035h,00036h,00037h,00038h,00039h,00000h,00000h,00000h,00000h	; a22a
	defw 00000h,00000h,00000h,00000h,00000h,00000h,00040h,00000h,00000h,00000h	; a23e
	defw 00000h,00000h,00000h,00000h,00000h,00000h,00047h,00000h,00000h,00000h	; a252
	defw 00000h,00000h,00000h,00000h,00000h,00000h,0004eh,0004fh,00000h,00000h	; a266
	defw 00000h,00000h,00000h,00000h,00000h,00000h,00056h,00057h,00058h,00059h	; a27a
	defw 00000h,00000h,00000h,00000h,00000h,00000h,0005fh,00060h,00061h,00062h	; a28e
	defw 00000h,00000h,00000h,00000h,00000h,00000h,00000h,00000h,00000h,0006ch	; a2a2

; ----------------------------------------------------------------------
; DATOS trozo_1: Trozo de robot o de fondo: ancho, alto, si lleva espejo, y
;   casillas de 16 bits
;   0xa2b6..0xa301  (75 bytes)
DATA_trozo_1:
	defb 006h,006h,001h	; a2b6
	defw 0003ah,0003bh,0003ch,0003dh,0003eh,0003fh	; a2b9
	defw 00041h,00042h,00043h,00044h,00045h,00046h	; a2c5
	defw 00048h,00049h,0004ah,0004bh,0004ch,0004dh	; a2d1
	defw 00050h,00051h,00052h,00053h,00054h,00055h	; a2dd
	defw 00000h,0005ah,0005bh,0005ch,0005dh,0005eh	; a2e9
	defw 00063h,00064h,00065h,00066h,00067h,00068h	; a2f5

; ----------------------------------------------------------------------
; DATOS trozo_2: Trozo de robot o de fondo: ancho, alto, si lleva espejo, y
;   casillas de 16 bits
;   0xa301..0xa34c  (75 bytes)
DATA_trozo_2:
	defb 006h,006h,001h	; a301
	defw 0003ah,0003bh,0003ch,0003dh,0003eh,0003fh	; a304
	defw 00041h,00042h,00043h,00044h,00045h,00046h	; a310
	defw 0006dh,0006eh,0006fh,00070h,0004ch,0004dh	; a31c
	defw 00071h,00072h,00073h,00074h,00075h,00076h	; a328
	defw 00000h,0005ah,0005bh,0005ch,00077h,00078h	; a334
	defw 00079h,0007ah,0007bh,0007ch,0007dh,0007eh	; a340

; ----------------------------------------------------------------------
; DATOS trozo_3: Trozo de robot o de fondo: ancho, alto, si lleva espejo, y
;   casillas de 16 bits
;   0xa34c..0xa3af  (99 bytes)
DATA_trozo_3:
	defb 008h,006h,001h	; a34c
	defw 00000h,00000h,00082h,00083h,00084h,0003dh,0003eh,0003fh	; a34f
	defw 00000h,00085h,00086h,00087h,00088h,00044h,00045h,00046h	; a35f
	defw 00089h,0008ah,0008bh,0008ch,0008dh,0004bh,0004ch,0004dh	; a36f
	defw 00000h,00000h,00050h,00051h,00052h,00053h,00054h,00055h	; a37f
	defw 00000h,00000h,00000h,0005ah,0005bh,0005ch,0005dh,0005eh	; a38f
	defw 00000h,00000h,00063h,00064h,00065h,00066h,00067h,00068h	; a39f

; ----------------------------------------------------------------------
; DATOS trozo_4: Trozo de robot o de fondo: ancho, alto, si lleva espejo, y
;   casillas de 16 bits
;   0xa3af..0xa3ca  (27 bytes)
DATA_trozo_4:
	defb 003h,004h,001h	; a3af
	defw 000c0h,000c1h,000c2h	; a3b2
	defw 0009dh,000c3h,0009fh	; a3b8
	defw 000a3h,000c4h,000a5h	; a3be
	defw 000aah,000c5h,000ach	; a3c4

; ----------------------------------------------------------------------
; DATOS trozo_5: Trozo de robot o de fondo: ancho, alto, si lleva espejo, y
;   casillas de 16 bits
;   0xa3ca..0xa3d3  (9 bytes)
DATA_trozo_5:
	defb 003h,001h,001h	; a3ca
	defw 00069h,0006ah,0006bh	; a3cd

; ----------------------------------------------------------------------
; DATOS trozo_6: Trozo de robot o de fondo: ancho, alto, si lleva espejo, y
;   casillas de 16 bits
;   0xa3d3..0xa3dc  (9 bytes)
DATA_trozo_6:
	defb 003h,001h,001h	; a3d3
	defw 0007fh,00080h,00081h	; a3d6

; ----------------------------------------------------------------------
; DATOS trozo_7: Trozo de robot o de fondo: ancho, alto, si lleva espejo, y
;   casillas de 16 bits
;   0xa3dc..0xa45f  (131 bytes)
DATA_trozo_7:
	defb 008h,008h,001h	; a3dc
	defw 00000h,0008eh,0008fh,00000h,00090h,00091h,00000h,00000h	; a3df
	defw 00000h,00092h,00093h,00094h,00095h,00096h,00000h,00000h	; a3ef
	defw 00000h,00097h,00098h,00099h,0009ah,0009bh,00000h,00000h	; a3ff
	defw 00000h,0009ch,0009dh,0009eh,0009fh,000a0h,00000h,00000h	; a40f
	defw 000a1h,000a2h,000a3h,000a4h,000a5h,000a6h,000a7h,00000h	; a41f
	defw 000a8h,000a9h,000aah,000abh,000ach,000adh,000aeh,000afh	; a42f
	defw 000b0h,000b1h,000b2h,000b3h,000b4h,000b5h,000b6h,000b7h	; a43f
	defw 000b8h,000b9h,000bah,000bbh,000bch,000bdh,000beh,000bfh	; a44f

; ----------------------------------------------------------------------
; DATOS trozo_8: Trozo de robot o de fondo: ancho, alto, si lleva espejo, y
;   casillas de 16 bits
;   0xa45f..0xa4d2  (115 bytes)
DATA_trozo_8:
	defb 00eh,004h,001h	; a45f
	defw 00000h,00000h,00000h,00000h,00000h,00000h,00000h,000e0h,000e1h,000e2h,00000h,00000h,00000h,00000h	; a462
	defw 00000h,00000h,00000h,00000h,00000h,00000h,00000h,000e3h,000e4h,000e5h,000e6h,000e7h,000e7h,000e8h	; a47e
	defw 00000h,00000h,00000h,00000h,00000h,000e9h,000eah,000ebh,000ebh,000ebh,000ech,000edh,000eeh,000efh	; a49a
	defw 000f0h,000f0h,000f1h,000f0h,000f0h,000f2h,000f3h,000f4h,000f4h,000f4h,000f5h,000f6h,00000h,00000h	; a4b6

; ----------------------------------------------------------------------
; DATOS trozo_9: Trozo de robot o de fondo: ancho, alto, si lleva espejo, y
;   casillas de 16 bits
;   0xa4d2..0xa545  (115 bytes)
DATA_trozo_9:
	defb 00eh,004h,001h	; a4d2
	defw 00000h,00000h,000f7h,000f8h,000f8h,000f8h,000f8h,000f8h,000f8h,000f8h,000f8h,000f9h,00000h,00000h	; a4d5
	defw 000f7h,000fah,000fah,000fah,000fah,000fah,000fah,000fah,000fah,000fah,000fah,000fah,000fah,000f9h	; a4f1
	defw 000fbh,000fbh,000fbh,000fbh,000fbh,000fbh,000fbh,000fbh,000fbh,000fbh,000fbh,000fbh,000fbh,000fbh	; a50d
	defw 00000h,000fch,000fdh,000feh,000fdh,000feh,000fdh,000feh,000fdh,000feh,000fdh,000feh,000ffh,00000h	; a529

; ----------------------------------------------------------------------
; DATOS trozo_10: Trozo de robot o de fondo: ancho, alto, si lleva espejo, y
;   casillas de 16 bits
;   0xa545..0xa578  (51 bytes)
DATA_trozo_10:
	defb 006h,004h,001h	; a545
	defw 00000h,00000h,00100h,00101h,00000h,00000h	; a548
	defw 00000h,00000h,00102h,00103h,00000h,00000h	; a554
	defw 00104h,00105h,00106h,00107h,00108h,00000h	; a560
	defw 00109h,0010ah,0010bh,0010ch,0010dh,0010eh	; a56c

; ----------------------------------------------------------------------
; DATOS trozo_11: Trozo de robot o de fondo: ancho, alto, si lleva espejo, y
;   casillas de 16 bits
;   0xa578..0xa5ab  (51 bytes)
DATA_trozo_11:
	defb 006h,004h,001h	; a578
	defw 0010fh,00000h,00000h,00000h,00000h,00000h	; a57b
	defw 00110h,00111h,00112h,00000h,00000h,00000h	; a587
	defw 00000h,00000h,00113h,00114h,00112h,00115h	; a593
	defw 000dfh,000dfh,000dfh,000dfh,00116h,00117h	; a59f

; ----------------------------------------------------------------------
; DATOS trozo_12: Trozo de robot o de fondo: ancho, alto, si lleva espejo, y
;   casillas de 16 bits
;   0xa5ab..0xa5de  (51 bytes)
DATA_trozo_12:
	defb 006h,004h,001h	; a5ab
	defw 00000h,00000h,00000h,00000h,00000h,00000h	; a5ae
	defw 00000h,00000h,00000h,00000h,00000h,00000h	; a5ba
	defw 00118h,00119h,0011ah,0011bh,0011ch,0011dh	; a5c6
	defw 000dfh,000dfh,000dfh,000dfh,0011eh,0011fh	; a5d2

; ----------------------------------------------------------------------
; DATOS trozo_13: Trozo de robot o de fondo: ancho, alto, si lleva espejo, y
;   casillas de 16 bits
;   0xa5de..0xa5ed  (15 bytes)
DATA_trozo_13:
	defb 003h,002h,001h	; a5de
	defw 000dfh,000dfh,000dfh	; a5e1
	defw 000dfh,000dfh,000dfh	; a5e7

; ----------------------------------------------------------------------
; DATOS trozo_14: Trozo de robot o de fondo: ancho, alto, si lleva espejo, y
;   casillas de 16 bits
;   0xa5ed..0xa640  (83 bytes)
DATA_trozo_14:
	defb 005h,008h,001h	; a5ed
	defw 0012dh,00000h,00000h,00000h,00000h	; a5f0
	defw 0012eh,00000h,00000h,00000h,00000h	; a5fa
	defw 0012eh,00000h,00120h,00121h,00000h	; a604
	defw 0012fh,00000h,00122h,00123h,00000h	; a60e
	defw 00130h,00000h,00124h,00125h,00126h	; a618
	defw 00131h,00132h,00127h,00128h,00129h	; a622
	defw 00000h,00000h,0012ah,0012bh,0012ch	; a62c
	defw 00000h,00138h,00139h,0013ah,0013bh	; a636

; ----------------------------------------------------------------------
; DATOS trozo_15: Trozo de robot o de fondo: ancho, alto, si lleva espejo, y
;   casillas de 16 bits
;   0xa640..0xa66d  (45 bytes)
DATA_trozo_15:
	defb 003h,007h,001h	; a640
	defw 00000h,000dfh,00000h	; a643
	defw 00000h,000dfh,00000h	; a649
	defw 00000h,000dfh,00000h	; a64f
	defw 00000h,000dfh,00000h	; a655
	defw 00000h,000dfh,00000h	; a65b
	defw 00133h,00133h,00134h	; a661
	defw 00135h,00136h,00137h	; a667

; ----------------------------------------------------------------------
; DATOS trozo_16: Trozo de robot o de fondo: ancho, alto, si lleva espejo, y
;   casillas de 16 bits
;   0xa66d..0xa690  (35 bytes)
DATA_trozo_16:
	defb 004h,004h,001h	; a66d
	defw 0013ch,0013dh,0013eh,00000h	; a670
	defw 0013fh,00140h,0013fh,00140h	; a678
	defw 00141h,00142h,00141h,00142h	; a680
	defw 00143h,00144h,00134h,00144h	; a688

; ----------------------------------------------------------------------
; DATOS trozo_17: Trozo de robot o de fondo: ancho, alto, si lleva espejo, y
;   casillas de 16 bits
;   0xa690..0xa6b3  (35 bytes)
DATA_trozo_17:
	defb 004h,004h,001h	; a690
	defw 00000h,00145h,00146h,00000h	; a693
	defw 00000h,00147h,00148h,00000h	; a69b
	defw 00000h,00149h,0014ah,00000h	; a6a3
	defw 00000h,0014bh,0014ch,0014dh	; a6ab

; ----------------------------------------------------------------------
; DATOS trozo_18: Trozo de robot o de fondo: ancho, alto, si lleva espejo, y
;   casillas de 16 bits
;   0xa6b3..0xa6d6  (35 bytes)
DATA_trozo_18:
	defb 004h,004h,001h	; a6b3
	defw 0014eh,0014fh,00150h,00000h	; a6b6
	defw 00151h,00152h,00153h,00154h	; a6be
	defw 00155h,00156h,00157h,00158h	; a6c6
	defw 00000h,00000h,00159h,0015ah	; a6ce

; ----------------------------------------------------------------------
; DATOS trozo_19: Trozo de robot o de fondo: ancho, alto, si lleva espejo, y
;   casillas de 16 bits
;   0xa6d6..0xa729  (83 bytes)
DATA_trozo_19:
	defb 005h,008h,001h	; a6d6
	defw 0012dh,00000h,00000h,00000h,00000h	; a6d9
	defw 0012eh,00000h,00000h,00000h,00000h	; a6e3
	defw 0012eh,00000h,00120h,00121h,00000h	; a6ed
	defw 0012fh,00000h,00122h,00123h,00000h	; a6f7
	defw 00130h,00000h,00124h,00125h,00126h	; a701
	defw 00131h,00132h,00127h,00128h,00129h	; a70b
	defw 00000h,00000h,0012ah,0012bh,0015bh	; a715
	defw 00000h,00138h,00139h,0013ah,00000h	; a71f

; ----------------------------------------------------------------------
; DATOS trozo_20: Trozo de robot o de fondo: ancho, alto, si lleva espejo, y
;   casillas de 16 bits
;   0xa729..0xa8de  (437 bytes)
DATA_trozo_20:
	defb 007h,01fh,000h	; a729
	defw 00200h,00201h,00000h,00000h,00000h,00000h,00000h	; a72c
	defw 00202h,00203h,00000h,00000h,00000h,00000h,00000h	; a73a
	defw 00204h,00205h,00000h,00000h,00000h,00000h,00000h	; a748
	defw 00206h,00207h,00000h,00000h,00000h,00000h,00000h	; a756
	defw 00208h,00209h,00000h,00000h,00000h,00000h,00000h	; a764
	defw 0020ah,0020bh,00000h,00000h,00000h,00000h,00000h	; a772
	defw 0020ch,0020dh,00000h,00000h,00000h,00000h,00000h	; a780
	defw 0020eh,0020fh,00210h,00211h,00212h,00000h,00000h	; a78e
	defw 00213h,00214h,00215h,00216h,00217h,00000h,00000h	; a79c
	defw 00218h,00219h,0021ah,0021bh,0021ch,00000h,00000h	; a7aa
	defw 0021dh,0021eh,0021fh,00220h,00221h,00222h,00000h	; a7b8
	defw 00223h,00224h,00225h,00226h,00227h,00228h,00229h	; a7c6
	defw 0022ah,0022bh,0022ch,0022dh,0022eh,0022fh,00230h	; a7d4
	defw 00231h,00232h,00233h,00234h,00235h,00236h,00237h	; a7e2
	defw 00000h,00239h,0023ah,0023bh,0023ch,0023dh,0023eh	; a7f0
	defw 00000h,00240h,00241h,00242h,00243h,00000h,00000h	; a7fe
	defw 00000h,00244h,00245h,00246h,00247h,00000h,00000h	; a80c
	defw 00248h,00249h,0024ah,0024bh,0024ch,0024dh,00000h	; a81a
	defw 0024eh,0024fh,00250h,00251h,00252h,00253h,00000h	; a828
	defw 00254h,00255h,00256h,00257h,00258h,00259h,00000h	; a836
	defw 0025ah,0025bh,0025ch,0025dh,0025eh,0025fh,00000h	; a844
	defw 00260h,00261h,00262h,00263h,00264h,00265h,00000h	; a852
	defw 00266h,00267h,00268h,00269h,0026ah,0026bh,00000h	; a860
	defw 0026ch,0026dh,0026eh,0026fh,00270h,00271h,00000h	; a86e
	defw 00272h,00273h,00274h,00275h,00276h,00277h,00000h	; a87c
	defw 00278h,00279h,0027ah,0027bh,0027ch,0027dh,00000h	; a88a
	defw 0027eh,0027fh,00280h,00281h,00282h,00283h,00000h	; a898
	defw 00000h,00284h,00285h,00000h,00286h,00287h,00000h	; a8a6
	defw 00000h,00288h,00000h,00000h,00289h,00000h,00000h	; a8b4
	defw 0028ah,0028bh,0028ch,0028dh,0028eh,0028fh,00000h	; a8c2
	defw 00290h,00291h,00292h,00293h,00294h,00295h,00000h	; a8d0

; ----------------------------------------------------------------------
; DATOS trozo_21: Trozo de robot o de fondo: ancho, alto, si lleva espejo, y
;   casillas de 16 bits
;   0xa8de..0xa931  (83 bytes)
DATA_trozo_21:
	defb 004h,00ah,000h	; a8de
	defw 000dfh,00296h,00297h,00298h	; a8e1
	defw 000dfh,00299h,0029ah,0029bh	; a8e9
	defw 000dfh,0029ch,0029dh,0029eh	; a8f1
	defw 000dfh,0029fh,002a0h,002a1h	; a8f9
	defw 000dfh,002a2h,002a3h,000dfh	; a901
	defw 000dfh,002a4h,002a5h,000dfh	; a909
	defw 000dfh,002a6h,002a7h,000dfh	; a911
	defw 002a8h,002a9h,002aah,000dfh	; a919
	defw 002abh,002ach,002adh,000dfh	; a921
	defw 000dfh,000dfh,000dfh,000dfh	; a929

; ----------------------------------------------------------------------
; DATOS trozo_22: Trozo de robot o de fondo: ancho, alto, si lleva espejo, y
;   casillas de 16 bits
;   0xa931..0xa96a  (57 bytes)
DATA_trozo_22:
	defb 003h,009h,000h	; a931
	defw 002aeh,002afh,002b0h	; a934
	defw 002b1h,002b2h,002b3h	; a93a
	defw 002b4h,002b5h,002b6h	; a940
	defw 002b7h,002b8h,002b9h	; a946
	defw 002bah,002bbh,002bch	; a94c
	defw 002bdh,002beh,002bfh	; a952
	defw 000dfh,002c0h,000dfh	; a958
	defw 002c1h,002c2h,002c3h	; a95e
	defw 000dfh,002c4h,002c5h	; a964

; ----------------------------------------------------------------------
; DATOS dibujos_de_ella: Ella en el recorrido: ocho dibujos de 2 x 3 casillas
;   del banco 4
;   0xa96a..0xa99a  (48 bytes)
DATA_dibujos_de_ella:
	defb 000h,001h,002h,003h,004h,005h	; a96a
	defb 000h,001h,002h,003h,006h,007h	; a970
	defb 000h,001h,002h,003h,008h,009h	; a976
	defb 000h,001h,002h,003h,00ah,00bh	; a97c
	defb 00ch,00dh,00eh,00fh,010h,011h	; a982
	defb 012h,013h,014h,015h,016h,017h	; a988
	defb 018h,019h,01ah,01bh,01ch,01dh	; a98e
	defb 04fh,050h,051h,052h,053h,054h	; a994

; ----------------------------------------------------------------------
; DATOS dibujos_de_transformacion: Nueve dibujos de 4 x 6 casillas del banco 4
;   (FFh: hueco); en varios esta sin ropa: no se saca imagen
;   0xa99a..0xaa72  (216 bytes)
DATA_dibujos_de_transformacion:
	defb 01eh,01fh,020h,0ffh	; a99a
	defb 021h,022h,023h,0ffh	; a99e
	defb 024h,025h,026h,0ffh	; a9a2
	defb 0ffh,027h,0ffh,0ffh	; a9a6
	defb 0ffh,0ffh,0ffh,0ffh	; a9aa
	defb 0ffh,0ffh,0ffh,0ffh	; a9ae
	defb 028h,029h,0ffh,0ffh	; a9b2
	defb 02ah,02bh,0ffh,0ffh	; a9b6
	defb 02ch,02dh,0ffh,0ffh	; a9ba
	defb 0ffh,0ffh,0ffh,0ffh	; a9be
	defb 0ffh,0ffh,0ffh,0ffh	; a9c2
	defb 0ffh,0ffh,0ffh,0ffh	; a9c6
	defb 028h,029h,0ffh,0ffh	; a9ca
	defb 02eh,02fh,0ffh,0ffh	; a9ce
	defb 030h,031h,0ffh,0ffh	; a9d2
	defb 0ffh,0ffh,0ffh,0ffh	; a9d6
	defb 0ffh,0ffh,0ffh,0ffh	; a9da
	defb 0ffh,0ffh,0ffh,0ffh	; a9de
	defb 032h,033h,034h,0ffh	; a9e2
	defb 035h,036h,037h,0ffh	; a9e6
	defb 0ffh,0ffh,0ffh,0ffh	; a9ea
	defb 0ffh,0ffh,0ffh,0ffh	; a9ee
	defb 0ffh,0ffh,0ffh,0ffh	; a9f2
	defb 0ffh,0ffh,0ffh,0ffh	; a9f6
	defb 038h,039h,03ah,0ffh	; a9fa
	defb 03bh,03ch,03dh,0ffh	; a9fe
	defb 03eh,03fh,0ffh,0ffh	; aa02
	defb 041h,042h,0ffh,0ffh	; aa06
	defb 0ffh,0ffh,0ffh,0ffh	; aa0a
	defb 0ffh,0ffh,0ffh,0ffh	; aa0e
	defb 043h,044h,0ffh,0ffh	; aa12
	defb 0ffh,045h,046h,0ffh	; aa16
	defb 047h,048h,049h,04ah	; aa1a
	defb 04bh,04ch,04dh,04eh	; aa1e
	defb 0ffh,0ffh,0ffh,0ffh	; aa22
	defb 0ffh,0ffh,0ffh,0ffh	; aa26
	defb 0e3h,0e4h,0ffh,0e5h	; aa2a
	defb 0e6h,0e7h,0e8h,0e9h	; aa2e
	defb 0eah,0ebh,0ech,0ffh	; aa32
	defb 0edh,0eeh,0ffh,0ffh	; aa36
	defb 0ffh,0ffh,0ffh,0ffh	; aa3a
	defb 0ffh,0ffh,0ffh,0ffh	; aa3e
	defb 0c0h,0c1h,0ffh,0ffh	; aa42
	defb 0c2h,0c3h,0ffh,0ffh	; aa46
	defb 0ffh,0c4h,0c5h,0ffh	; aa4a
	defb 0ffh,0c6h,0c7h,0ffh	; aa4e
	defb 0ffh,0c8h,0c9h,0ffh	; aa52
	defb 0ffh,0ffh,0cah,0ffh	; aa56
	defb 0cbh,0cch,0ffh,0ffh	; aa5a
	defb 0cdh,0ceh,0ffh,0ffh	; aa5e
	defb 0cfh,0d0h,0ffh,0ffh	; aa62
	defb 0d1h,0d2h,0ffh,0ffh	; aa66
	defb 0d3h,0d4h,0ffh,0ffh	; aa6a
	defb 0d5h,0d6h,0ffh,0ffh	; aa6e

; ----------------------------------------------------------------------
; DATOS retratos: Los 54 retratos: 2 x 3 casillas del banco 8, desde la 0xE0
;   0xaa72..0xabb6  (324 bytes)
DATA_retratos:
	defb 000h,001h,002h,003h,004h,005h	; aa72
	defb 006h,007h,008h,009h,00ah,00bh	; aa78
	defb 00ch,00dh,00eh,00fh,00ah,00bh	; aa7e
	defb 010h,011h,012h,013h,014h,015h	; aa84
	defb 010h,011h,016h,017h,004h,005h	; aa8a
	defb 018h,019h,01ah,01bh,01ch,01dh	; aa90
	defb 010h,011h,01eh,01fh,020h,021h	; aa96
	defb 000h,001h,002h,003h,022h,023h	; aa9c
	defb 024h,025h,026h,027h,028h,029h	; aaa2
	defb 02ah,02bh,02ch,02dh,02eh,02fh	; aaa8
	defb 030h,031h,032h,033h,034h,035h	; aaae
	defb 036h,037h,038h,039h,004h,005h	; aab4
	defb 03ah,03bh,03ch,03dh,03eh,03fh	; aaba
	defb 058h,059h,042h,043h,044h,045h	; aac0
	defb 03ah,03bh,046h,047h,03eh,03fh	; aac6
	defb 000h,001h,016h,017h,004h,005h	; aacc
	defb 048h,049h,012h,013h,04ah,04bh	; aad2
	defb 04ch,04dh,04eh,04fh,050h,051h	; aad8
	defb 010h,011h,002h,003h,052h,053h	; aade
	defb 054h,055h,016h,017h,056h,057h	; aae4
	defb 058h,059h,05ah,05bh,05ch,05dh	; aaea
	defb 010h,011h,016h,017h,05eh,05fh	; aaf0
	defb 018h,019h,05ah,05bh,060h,061h	; aaf6
	defb 062h,063h,064h,065h,066h,067h	; aafc
	defb 068h,069h,06ah,06bh,06ch,06dh	; ab02
	defb 058h,059h,042h,043h,05ch,05dh	; ab08
	defb 000h,001h,046h,047h,06eh,06fh	; ab0e
	defb 054h,055h,070h,071h,004h,005h	; ab14
	defb 058h,059h,01eh,01fh,072h,073h	; ab1a
	defb 074h,075h,076h,077h,078h,079h	; ab20
	defb 07ah,07bh,016h,017h,07ch,07dh	; ab26
	defb 07ah,07bh,012h,013h,07ch,07dh	; ab2c
	defb 07eh,07fh,080h,081h,082h,083h	; ab32
	defb 084h,085h,086h,087h,088h,089h	; ab38
	defb 062h,063h,08ah,08bh,08ch,08dh	; ab3e
	defb 08eh,08fh,090h,091h,092h,093h	; ab44
	defb 094h,095h,096h,097h,08ch,08dh	; ab4a
	defb 098h,099h,09ah,09bh,09ch,09dh	; ab50
	defb 054h,055h,070h,071h,014h,015h	; ab56
	defb 000h,001h,046h,047h,060h,061h	; ab5c
	defb 000h,001h,002h,003h,044h,045h	; ab62
	defb 09eh,09fh,0a0h,0a1h,0a2h,0a3h	; ab68
	defb 040h,041h,01ah,01bh,014h,015h	; ab6e
	defb 040h,041h,070h,071h,014h,015h	; ab74
	defb 054h,055h,016h,017h,014h,015h	; ab7a
	defb 02ah,02bh,016h,017h,056h,057h	; ab80
	defb 07eh,07fh,080h,081h,082h,083h	; ab86
	defb 000h,001h,016h,017h,0a4h,0a5h	; ab8c
	defb 0a6h,0a7h,0a8h,0a9h,004h,005h	; ab92
	defb 02ah,02bh,016h,017h,0a4h,0a5h	; ab98
	defb 04ch,04dh,04eh,04fh,0aah,0abh	; ab9e
	defb 07ah,07bh,012h,013h,07ch,07dh	; aba4
	defb 0ach,0adh,0aeh,0afh,0b0h,0b1h	; abaa
	defb 0b2h,0b3h,0b4h,0b5h,0b6h,0b7h	; abb0

; ----------------------------------------------------------------------
; DATOS iconos: Los 28 iconos del marcador: 2 x 2 casillas del banco 4
;   0xabb6..0xac26  (112 bytes)
DATA_iconos:
	defb 07ch,081h,082h,083h	; abb6
	defb 07dh,081h,082h,083h	; abba
	defb 07eh,081h,082h,083h	; abbe
	defb 07fh,081h,082h,083h	; abc2
	defb 080h,081h,082h,083h	; abc6
	defb 084h,089h,08ah,08bh	; abca
	defb 085h,089h,08ah,08bh	; abce
	defb 086h,089h,08ah,08bh	; abd2
	defb 087h,089h,08ah,08bh	; abd6
	defb 088h,089h,08ah,08bh	; abda
	defb 08ch,091h,092h,093h	; abde
	defb 08dh,091h,092h,093h	; abe2
	defb 08eh,091h,092h,093h	; abe6
	defb 08fh,091h,092h,093h	; abea
	defb 090h,091h,092h,093h	; abee
	defb 094h,095h,096h,097h	; abf2
	defb 098h,099h,09ah,09bh	; abf6
	defb 09ch,09dh,09eh,09fh	; abfa
	defb 0a0h,0a1h,0a2h,0a3h	; abfe
	defb 0a4h,0a5h,0a6h,0a7h	; ac02
	defb 0a8h,0a9h,0aah,0abh	; ac06
	defb 0ach,0adh,0aeh,0afh	; ac0a
	defb 0b0h,0b1h,0b2h,0b3h	; ac0e
	defb 0b4h,0b5h,0b6h,0b7h	; ac12
	defb 0f0h,0f1h,0f2h,0f3h	; ac16
	defb 0dbh,0dch,0ddh,0deh	; ac1a
	defb 0dfh,0e0h,0e1h,0e2h	; ac1e
	defb 0ffh,0ffh,0ffh,0ffh	; ac22

; ----------------------------------------------------------------------
; DATOS robot_lejos_1: El robot que espera al fondo: ancho, alto y casillas
;   0xac26..0xac37  (17 bytes)
DATA_robot_lejos_1:
	defb 005h,003h	; ac26
	defb 001h,002h,003h,004h,000h	; ac28
	defb 005h,006h,007h,008h,009h	; ac2d
	defb 00ah,00bh,00ch,00dh,00eh	; ac32

; ----------------------------------------------------------------------
; DATOS robot_lejos_3: El robot que espera al fondo: ancho, alto y casillas
;   0xac37..0xac59  (34 bytes)
DATA_robot_lejos_3:
	defb 008h,004h	; ac37
	defb 000h,000h,000h,000h,012h,013h,014h,000h	; ac39  ........
	defb 015h,016h,017h,018h,019h,01ah,000h,000h	; ac41  ........
	defb 01bh,01ch,01ch,01ch,01ch,01ch,01dh,01eh	; ac49  ........
	defb 01fh,020h,020h,020h,020h,020h,020h,021h	; ac51  .      !

; ----------------------------------------------------------------------
; DATOS robot_lejos_4: El robot que espera al fondo: ancho, alto y casillas
;   0xac59..0xac67  (14 bytes)
DATA_robot_lejos_4:
	defb 002h,006h	; ac59
	defb 022h,023h	; ac5b
	defb 024h,025h	; ac5d
	defb 026h,027h	; ac5f
	defb 028h,029h	; ac61
	defb 000h,02ah	; ac63
	defb 02bh,02ch	; ac65

; ----------------------------------------------------------------------
; DATOS robot_lejos_5: El robot que espera al fondo: ancho, alto y casillas
;   0xac67..0xacc9  (98 bytes)
DATA_robot_lejos_5:
	defb 006h,010h	; ac67
	defb 000h,040h,041h,042h,043h,000h	; ac69
	defb 000h,044h,045h,046h,047h,000h	; ac6f
	defb 048h,049h,04ah,04bh,04ch,04dh	; ac75
	defb 04eh,04fh,050h,051h,052h,053h	; ac7b
	defb 054h,055h,056h,057h,058h,059h	; ac81
	defb 05ah,05bh,05ch,05dh,05eh,05fh	; ac87
	defb 060h,061h,062h,063h,064h,065h	; ac8d
	defb 066h,067h,068h,069h,06ah,06bh	; ac93
	defb 06ch,06dh,06eh,06fh,070h,071h	; ac99
	defb 072h,073h,074h,075h,076h,077h	; ac9f
	defb 078h,079h,07ah,07bh,07ch,07dh	; aca5
	defb 07eh,07fh,080h,081h,082h,083h	; acab
	defb 000h,084h,085h,000h,086h,087h	; acb1
	defb 000h,088h,000h,000h,089h,000h	; acb7
	defb 08ah,08bh,08ch,08dh,08eh,08fh	; acbd
	defb 090h,091h,092h,093h,094h,095h	; acc3

; ----------------------------------------------------------------------
; DATOS fotogramas_de_ella: Ella en la pelea: 64 fotogramas (bit 0, mira a la
;   izquierda; bit 1, con la espada)
;   0xacc9..0xad49  (128 bytes)
DATA_fotogramas_de_ella:
	defw 0ae19h,0ae36h,0ae53h,0ae70h,0ae8dh,0aeb2h,0aed7h,0aefch	; acc9
	defw 0af21h,0af46h,0af6bh,0af98h,0afc5h,0afe2h,0afffh,0b01ch	; acd9
	defw 0b039h,0b05eh,0b083h,0b0a8h,0ae8dh,0aeb2h,0aed7h,0aefch	; ace9
	defw 0b0cdh,0b0fah,0b127h,0b15ch,0b191h,0b1aeh,0b1cbh,0b1e8h	; acf9
	defw 0b205h,0b232h,0b25fh,0b28ch,0b2b9h,0b2d6h,0b2f3h,0b318h	; ad09
	defw 0b33dh,0b362h,0b387h,0b3b4h,0b3e1h,0b406h,0b42bh,0b450h	; ad19
	defw 0b039h,0b05eh,0b083h,0b0a8h,0b475h,0b4a2h,0b4cfh,0b504h	; ad29
	defw 0b539h,0b566h,0b593h,0b5c0h,0b5edh,0b60ah,0b5edh,0b60ah	; ad39

; ----------------------------------------------------------------------
; DATOS fotogramas_sin_uso: Los 64 a 67, iguales dos a dos: ninguna animacion
;   llega
;   0xad49..0xad51  (8 bytes)
DATA_fotogramas_sin_uso:
	defw 0b627h,0b644h,0b627h,0b644h	; ad49

; ----------------------------------------------------------------------
; DATOS fotogramas_del_fuego: La bola de fuego del gigante: cayendo y por el
;   suelo
;   0xad51..0xad71  (32 bytes)
DATA_fotogramas_del_fuego:
	defw 0b750h,0b75dh,0b76ah,0b777h,0b784h,0b791h,0b79eh,0b7abh	; ad51
	defw 0b7b8h,0b7c5h,0b7d2h,0b7dfh,0b7ech,0b7f9h,0b806h,0b813h	; ad61

; ----------------------------------------------------------------------
; DATOS fotogramas_del_disparo: El disparo del segundo robot y su pinza
;   0xad71..0xad7d  (12 bytes)
DATA_fotogramas_del_disparo:
	defw 0b66eh,0b67bh,0b688h,0b6adh,0b6d2h,0b6f7h	; ad71

; ----------------------------------------------------------------------
; DATOS fotogramas_de_la_bola: El disparo del cuarto robot
;   0xad7d..0xad85  (8 bytes)
DATA_fotogramas_de_la_bola:
	defw 0b71ch,0b729h,0b736h,0b743h	; ad7d

; ----------------------------------------------------------------------
; DATOS fotogramas_del_destello: El destello de la portada
;   0xad85..0xad8d  (8 bytes)
DATA_fotogramas_del_destello:
	defw 0b820h,0b829h,0b832h,0b83bh	; ad85  -> DATA_piezas_de_cosas 0xb829 0xb832 0xb83b

; ----------------------------------------------------------------------
; DATOS fotogramas_de_la_chispa: La chispa del golpe; el segundo, de diez
;   piezas, no lo pide nadie
;   0xad8d..0xad91  (4 bytes)
DATA_fotogramas_de_la_chispa:
	defw 0b661h,0b844h	; ad8d

; ----------------------------------------------------------------------
; DATOS fotogramas_de_las_tapas: Las tapas de los dos bordes
;   0xad91..0xad95  (4 bytes)
DATA_fotogramas_de_las_tapas:
	defw 0b86dh,0b876h	; ad91

; ----------------------------------------------------------------------
; DATOS fotogramas_de_capsulas: Las capsulas (patada, salto, golpe y espada) y
;   lo que se mueve en el mar
;   0xad95..0xadb9  (36 bytes)
DATA_fotogramas_de_capsulas:
	defw 0b87fh,0b888h	; ad95
	defw 0b891h,0b89ah	; ad99
	defw 0b8a3h,0b8ach	; ad9d
	defw 0b8b5h,0b8beh	; ada1
	defw 0b8c7h,0b8d0h	; ada5
	defw 0b8d9h,0b8e2h	; ada9
	defw 0b8ebh,0b8f4h	; adad
	defw 0b8fdh,0b906h	; adb1
	defw 0b90fh,0b918h	; adb5

; ----------------------------------------------------------------------
; DATOS fotogramas_de_enemigos: Cuatro de cada uno de los nueve enemigos
;   0xadb9..0xae01  (72 bytes)
DATA_fotogramas_de_enemigos:
	defw 0b921h,0b92ah,0b933h,0b93ch	; adb9
	defw 0b945h,0b94eh,0b957h,0b960h	; adc1
	defw 0b969h,0b972h,0b97bh,0b984h	; adc9
	defw 0b98dh,0b996h,0b99fh,0b9a8h	; add1
	defw 0b9b1h,0b9bah,0b9c3h,0b9cch	; add9
	defw 0b9d5h,0b9deh,0b9e7h,0b9f0h	; ade1
	defw 0b9f9h,0ba02h,0ba0bh,0ba14h	; ade9
	defw 0ba1dh,0ba26h,0ba2fh,0ba38h	; adf1
	defw 0ba41h,0ba4ah,0ba53h,0ba5ch	; adf9

; ----------------------------------------------------------------------
; DATOS fotogramas_de_armas: Cuatro de cada arma
;   0xae01..0xae19  (24 bytes)
DATA_fotogramas_de_armas:
	defw 0ba65h,0ba6eh,0ba77h,0ba80h	; ae01
	defw 0ba89h,0ba92h,0ba9bh,0baa4h	; ae09
	defw 0baadh,0bab6h,0babfh,0bac8h	; ae11

; ----------------------------------------------------------------------
; DATOS piezas_de_cuerpos: De cada fotograma: cuantas piezas, su caja
;   (izquierda, arriba, derecha, abajo) y, de cada pieza, sprite (2 bytes), X
;   e Y
;   0xae19..0xb820  (2567 bytes)
DATA_piezas_de_cuerpos:
	defb 006h,023h,012h,02dh,040h,000h,0a0h,020h,010h,030h,0a0h,020h,010h,060h,0a0h,020h	; ae19  .#.-@.. .0. .`.
	defb 020h,090h,0a0h,020h,020h,080h,0a1h,020h,030h,0b0h,0a1h,020h,030h,006h,024h,012h	; ae29   ..  .. 0.. 0.$.
	defb 02eh,040h,000h,0a0h,020h,010h,030h,0a0h,020h,010h,060h,0a0h,020h,020h,090h,0a0h	; ae39  .@.. .0. .`.  ..
	defb 020h,020h,080h,0a1h,020h,030h,0b0h,0a1h,020h,030h,006h,023h,012h,02dh,040h,0c0h	; ae49    .. 0.. 0.#.-@.
	defb 0a0h,020h,010h,0f0h,0a0h,020h,010h,020h,0a1h,020h,020h,050h,0a1h,020h,020h,080h	; ae59  . ... . .  P.  .
	defb 0a1h,020h,030h,0b0h,0a1h,020h,030h,006h,024h,012h,02eh,040h,0c0h,0a0h,020h,010h	; ae69  . 0.. 0.$..@.. .
	defb 0f0h,0a0h,020h,010h,020h,0a1h,020h,020h,050h,0a1h,020h,020h,080h,0a1h,020h,030h	; ae79  .. . .  P.  .. 0
	defb 0b0h,0a1h,020h,030h,008h,023h,010h,02dh,040h,0e0h,0a1h,020h,010h,010h,0a2h,020h	; ae89  .. 0.#.-@.. ...
	defb 010h,040h,0a2h,020h,020h,070h,0a2h,020h,020h,060h,0a3h,010h,030h,090h,0a3h,010h	; ae99  .@.  p.  `..0...
	defb 030h,0c0h,0a3h,020h,030h,0f0h,0a3h,020h,030h,008h,024h,010h,02eh,040h,0e0h,0a1h	; aea9  0.. 0.. 0.$..@..
	defb 020h,010h,010h,0a2h,020h,010h,040h,0a2h,020h,020h,070h,0a2h,020h,020h,060h,0a3h	; aeb9   ... .@.  p.  `.
	defb 030h,030h,090h,0a3h,030h,030h,0c0h,0a3h,020h,030h,0f0h,0a3h,020h,030h,008h,023h	; aec9  00..00.. 0.. 0.#
	defb 010h,02dh,040h,0a0h,0a2h,020h,010h,0d0h,0a2h,020h,010h,000h,0a3h,020h,020h,030h	; aed9  .-@.. ... ...  0
	defb 0a3h,020h,020h,060h,0a3h,010h,030h,090h,0a3h,010h,030h,0c0h,0a3h,020h,030h,0f0h	; aee9  .  `..0...0.. 0.
	defb 0a3h,020h,030h,008h,024h,010h,02eh,040h,0a0h,0a2h,020h,010h,0d0h,0a2h,020h,010h	; aef9  . 0.$..@.. ... .
	defb 000h,0a3h,020h,020h,030h,0a3h,020h,020h,060h,0a3h,030h,030h,090h,0a3h,030h,030h	; af09  ..  0.  `.00..00
	defb 0c0h,0a3h,020h,030h,0f0h,0a3h,020h,030h,008h,023h,010h,02dh,040h,020h,0a4h,020h	; af19  .. 0.. 0.#.-@ .
	defb 010h,050h,0a4h,020h,010h,080h,0a4h,020h,020h,0b0h,0a4h,020h,020h,060h,0a3h,010h	; af29  .P. ...  ..  `..
	defb 030h,090h,0a3h,010h,030h,0c0h,0a3h,020h,030h,0f0h,0a3h,020h,030h,008h,024h,010h	; af39  0...0.. 0.. 0.$.
	defb 02eh,040h,020h,0a4h,020h,010h,050h,0a4h,020h,010h,080h,0a4h,020h,020h,0b0h,0a4h	; af49  .@ . .P. ...  ..
	defb 020h,020h,060h,0a3h,030h,030h,090h,0a3h,030h,030h,0c0h,0a3h,020h,030h,0f0h,0a3h	; af59    `.00..00.. 0..
	defb 020h,030h,00ah,023h,010h,02dh,040h,0e0h,0a4h,020h,010h,010h,0a5h,020h,010h,040h	; af69   0.#.-@.. ... .@
	defb 0a5h,020h,020h,070h,0a5h,020h,020h,0a0h,0a5h,020h,030h,0d0h,0a5h,020h,030h,060h	; af79  .  p.  .. 0.. 0`
	defb 0a3h,010h,030h,090h,0a3h,010h,030h,0c0h,0a3h,020h,030h,0f0h,0a3h,020h,030h,00ah	; af89  ..0...0.. 0.. 0.
	defb 024h,010h,02eh,040h,0e0h,0a4h,020h,010h,010h,0a5h,020h,010h,040h,0a5h,020h,020h	; af99  $..@.. ... .@.
	defb 070h,0a5h,020h,020h,0a0h,0a5h,020h,030h,0d0h,0a5h,020h,030h,060h,0a3h,030h,030h	; afa9  p.  .. 0.. 0`.00
	defb 090h,0a3h,030h,030h,0c0h,0a3h,020h,030h,0f0h,0a3h,020h,030h,006h,023h,01bh,02dh	; afb9  ..00.. 0.. 0.#.-
	defb 040h,000h,0a6h,020h,010h,030h,0a6h,020h,010h,060h,0a6h,020h,020h,090h,0a6h,020h	; afc9  @.. .0. .`.  ..
	defb 020h,080h,0a7h,020h,030h,0b0h,0a7h,020h,030h,006h,024h,01bh,02eh,040h,000h,0a6h	; afd9   .. 0.. 0.$..@..
	defb 020h,010h,030h,0a6h,020h,010h,060h,0a6h,020h,020h,090h,0a6h,020h,020h,080h,0a7h	; afe9   .0. .`.  ..  ..
	defb 020h,030h,0b0h,0a7h,020h,030h,006h,023h,01bh,02dh,040h,0c0h,0a6h,020h,010h,0f0h	; aff9   0.. 0.#.-@.. ..
	defb 0a6h,020h,010h,020h,0a7h,020h,020h,050h,0a7h,020h,020h,080h,0a7h,020h,030h,0b0h	; b009  . . .  P.  .. 0.
	defb 0a7h,020h,030h,006h,024h,01bh,02eh,040h,0c0h,0a6h,020h,010h,0f0h,0a6h,020h,010h	; b019  . 0.$..@.. ... .
	defb 020h,0a7h,020h,020h,050h,0a7h,020h,020h,080h,0a7h,020h,030h,0b0h,0a7h,020h,030h	; b029   .  P.  .. 0.. 0
	defb 008h,023h,010h,02dh,040h,0e0h,0a7h,020h,010h,010h,0a8h,020h,010h,040h,0a8h,020h	; b039  .#.-@.. ... .@.
	defb 020h,070h,0a8h,020h,020h,060h,0a9h,010h,030h,090h,0a9h,010h,030h,0c0h,0a9h,020h	; b049   p.  `..0...0..
	defb 030h,0f0h,0a9h,020h,030h,008h,024h,010h,02eh,040h,0e0h,0a7h,020h,010h,010h,0a8h	; b059  0.. 0.$..@.. ...
	defb 020h,010h,040h,0a8h,020h,020h,070h,0a8h,020h,020h,060h,0a9h,030h,030h,090h,0a9h	; b069   .@.  p.  `.00..
	defb 030h,030h,0c0h,0a9h,020h,030h,0f0h,0a9h,020h,030h,008h,023h,010h,02dh,040h,0a0h	; b079  00.. 0.. 0.#.-@.
	defb 0a8h,020h,010h,0d0h,0a8h,020h,010h,000h,0a9h,020h,020h,030h,0a9h,020h,020h,060h	; b089  . ... ...  0.  `
	defb 0a9h,010h,030h,090h,0a9h,010h,030h,0c0h,0a9h,020h,030h,0f0h,0a9h,020h,030h,008h	; b099  ..0...0.. 0.. 0.
	defb 024h,010h,02eh,040h,0a0h,0a8h,020h,010h,0d0h,0a8h,020h,010h,000h,0a9h,020h,020h	; b0a9  $..@.. ... ...
	defb 030h,0a9h,020h,020h,060h,0a9h,030h,030h,090h,0a9h,030h,030h,0c0h,0a9h,020h,030h	; b0b9  0.  `.00..00.. 0
	defb 0f0h,0a9h,020h,030h,00ah,023h,010h,02dh,040h,020h,0aah,020h,010h,050h,0aah,020h	; b0c9  .. 0.#.-@ . .P.
	defb 010h,080h,0aah,030h,010h,0b0h,0aah,030h,010h,0e0h,0aah,020h,020h,010h,0abh,020h	; b0d9  ...0...0...  ..
	defb 020h,060h,0a3h,010h,030h,090h,0a3h,010h,030h,0c0h,0a3h,020h,030h,0f0h,0a3h,020h	; b0e9   `..0...0.. 0..
	defb 030h,00ah,024h,010h,02eh,040h,020h,0aah,020h,010h,050h,0aah,020h,010h,080h,0aah	; b0f9  0.$..@ . .P. ...
	defb 010h,010h,0b0h,0aah,010h,010h,0e0h,0aah,020h,020h,010h,0abh,020h,020h,060h,0a3h	; b109  ........  ..  `.
	defb 030h,030h,090h,0a3h,030h,030h,0c0h,0a3h,020h,030h,0f0h,0a3h,020h,030h,00ch,023h	; b119  00..00.. 0.. 0.#
	defb 010h,02dh,040h,020h,0aah,020h,010h,050h,0aah,020h,010h,040h,0abh,030h,010h,070h	; b129  .-@ . .P. .@.0.p
	defb 0abh,030h,010h,0a0h,0abh,040h,010h,0d0h,0abh,040h,010h,0e0h,0aah,020h,020h,010h	; b139  .0...@...@...  .
	defb 0abh,020h,020h,060h,0a3h,010h,030h,090h,0a3h,010h,030h,0c0h,0a3h,020h,030h,0f0h	; b149  .  `..0...0.. 0.
	defb 0a3h,020h,030h,008h,024h,010h,02eh,040h,020h,0aah,020h,010h,050h,0aah,020h,010h	; b159  . 0.$..@ . .P. .
	defb 040h,0abh,010h,010h,070h,0abh,010h,010h,0a0h,0abh,000h,010h,0d0h,0abh,000h,010h	; b169  @...p...........
	defb 0e0h,0aah,020h,020h,010h,0abh,020h,020h,060h,0a3h,030h,030h,090h,0a3h,030h,030h	; b179  ..  ..  `.00..00
	defb 0c0h,0a3h,020h,030h,0f0h,0a3h,020h,030h,006h,023h,010h,02dh,040h,000h,0ach,020h	; b189  .. 0.. 0.#.-@..
	defb 010h,030h,0ach,020h,010h,060h,0ach,020h,020h,090h,0ach,020h,020h,080h,0adh,020h	; b199  .0. .`.  ..  ..
	defb 030h,0b0h,0adh,020h,030h,006h,024h,010h,02eh,040h,000h,0ach,020h,010h,030h,0ach	; b1a9  0.. 0.$..@.. .0.
	defb 020h,010h,060h,0ach,020h,020h,090h,0ach,020h,020h,080h,0adh,020h,030h,0b0h,0adh	; b1b9   .`.  ..  .. 0..
	defb 020h,030h,006h,023h,010h,02dh,040h,0c0h,0ach,020h,010h,0f0h,0ach,020h,010h,020h	; b1c9   0.#.-@.. ... .
	defb 0adh,020h,020h,050h,0adh,020h,020h,080h,0adh,020h,030h,0b0h,0adh,020h,030h,006h	; b1d9  .  P.  .. 0.. 0.
	defb 024h,010h,02eh,040h,0c0h,0ach,020h,010h,0f0h,0ach,020h,010h,020h,0adh,020h,020h	; b1e9  $..@.. ... . .
	defb 050h,0adh,020h,020h,080h,0adh,020h,030h,0b0h,0adh,020h,030h,00ah,023h,010h,02dh	; b1f9  P.  .. 0.. 0.#.-
	defb 040h,000h,0ach,020h,010h,030h,0ach,020h,010h,0e0h,0adh,020h,020h,010h,0aeh,020h	; b209  @.. .0. ...  ..
	defb 020h,040h,0aeh,030h,020h,070h,0aeh,030h,020h,0a0h,0aeh,020h,030h,0d0h,0aeh,020h	; b219   @.0 p.0 .. 0..
	defb 030h,000h,0afh,030h,030h,030h,0afh,030h,030h,00ah,024h,010h,02eh,040h,000h,0ach	; b229  0..000.00.$..@..
	defb 020h,010h,030h,0ach,020h,010h,0e0h,0adh,020h,020h,010h,0aeh,020h,020h,040h,0aeh	; b239   .0. ...  ..  @.
	defb 010h,020h,070h,0aeh,010h,020h,0a0h,0aeh,020h,030h,0d0h,0aeh,020h,030h,000h,0afh	; b249  . p.. .. 0.. 0..
	defb 010h,030h,030h,0afh,010h,030h,00ah,023h,010h,02dh,040h,0c0h,0ach,020h,010h,0f0h	; b259  .00..0.#.-@.. ..
	defb 0ach,020h,010h,060h,0afh,020h,020h,090h,0afh,020h,020h,040h,0aeh,030h,020h,070h	; b269  . .`.  ..  @.0 p
	defb 0aeh,030h,020h,0a0h,0aeh,020h,030h,0d0h,0aeh,020h,030h,000h,0afh,030h,030h,030h	; b279  .0 .. 0.. 0..000
	defb 0afh,030h,030h,00ah,024h,010h,02eh,040h,0c0h,0ach,020h,010h,0f0h,0ach,020h,010h	; b289  .00.$..@.. ... .
	defb 060h,0afh,020h,020h,090h,0afh,020h,020h,040h,0aeh,010h,020h,070h,0aeh,010h,020h	; b299  `.  ..  @.. p..
	defb 0a0h,0aeh,020h,030h,0d0h,0aeh,020h,030h,000h,0afh,010h,030h,030h,0afh,010h,030h	; b2a9  .. 0.. 0...00..0
	defb 006h,023h,018h,02dh,040h,000h,0b2h,020h,010h,030h,0b2h,020h,010h,0c0h,0afh,020h	; b2b9  .#.-@.. .0. ...
	defb 020h,0f0h,0afh,020h,020h,080h,0a7h,020h,030h,0b0h,0a7h,020h,030h,006h,024h,018h	; b2c9   ..  .. 0.. 0.$.
	defb 02eh,040h,000h,0b2h,020h,010h,030h,0b2h,020h,010h,0c0h,0afh,020h,020h,0f0h,0afh	; b2d9  .@.. .0. ...  ..
	defb 020h,020h,080h,0a7h,020h,030h,0b0h,0a7h,020h,030h,008h,023h,018h,02dh,040h,000h	; b2e9    .. 0.. 0.#.-@.
	defb 0b2h,020h,010h,030h,0b2h,020h,010h,0c0h,0afh,020h,020h,0f0h,0afh,020h,020h,020h	; b2f9  . .0. ...  ..
	defb 0b0h,030h,020h,050h,0b0h,030h,020h,080h,0a7h,020h,030h,0b0h,0a7h,020h,030h,008h	; b309  .0 P.0 .. 0.. 0.
	defb 024h,018h,02eh,040h,000h,0b2h,020h,010h,030h,0b2h,020h,010h,0c0h,0afh,020h,020h	; b319  $..@.. .0. ...
	defb 0f0h,0afh,020h,020h,020h,0b0h,010h,020h,050h,0b0h,010h,020h,080h,0a7h,020h,030h	; b329  ..   .. P.. .. 0
	defb 0b0h,0a7h,020h,030h,008h,023h,018h,02dh,040h,000h,0b2h,020h,010h,030h,0b2h,020h	; b339  .. 0.#.-@.. .0.
	defb 010h,080h,0b0h,020h,020h,0b0h,0b0h,020h,020h,040h,0b7h,030h,020h,070h,0b7h,030h	; b349  ...  ..  @.0 p.0
	defb 020h,0a0h,0b1h,020h,030h,0d0h,0b1h,020h,030h,008h,024h,018h,02eh,040h,000h,0b2h	; b359   .. 0.. 0.$..@..
	defb 020h,010h,030h,0b2h,020h,010h,080h,0b0h,020h,020h,0b0h,0b0h,020h,020h,040h,0b7h	; b369   .0. ...  ..  @.
	defb 010h,020h,070h,0b7h,010h,020h,0a0h,0b1h,020h,030h,0d0h,0b1h,020h,030h,00ah,023h	; b379  . p.. .. 0.. 0.#
	defb 018h,02bh,040h,000h,0b2h,020h,010h,030h,0b2h,020h,010h,080h,0b0h,020h,020h,0b0h	; b389  .+@.. .0. ...  .
	defb 0b0h,020h,020h,0e0h,0b0h,030h,020h,010h,0b1h,030h,020h,040h,0b1h,040h,020h,070h	; b399  .  ..0 ..0 @.@ p
	defb 0b1h,040h,020h,0a0h,0b1h,020h,030h,0d0h,0b1h,020h,030h,00ah,024h,018h,02eh,040h	; b3a9  .@ .. 0.. 0.$..@
	defb 000h,0b2h,020h,010h,030h,0b2h,020h,010h,080h,0b0h,020h,020h,0b0h,0b0h,020h,020h	; b3b9  .. .0. ...  ..
	defb 0e0h,0b0h,010h,020h,010h,0b1h,010h,020h,040h,0b1h,000h,020h,070h,0b1h,000h,020h	; b3c9  ... ... @.. p..
	defb 0a0h,0b1h,020h,030h,0d0h,0b1h,020h,030h,008h,023h,018h,02dh,040h,000h,0b2h,020h	; b3d9  .. 0.. 0.#.-@..
	defb 010h,030h,0b2h,020h,010h,060h,0b2h,020h,020h,090h,0b2h,020h,020h,080h,0b3h,020h	; b3e9  .0. .`.  ..  ..
	defb 030h,0b0h,0b3h,020h,030h,0e0h,0b3h,030h,030h,010h,0b4h,030h,030h,008h,024h,018h	; b3f9  0.. 0..00..00.$.
	defb 02eh,040h,000h,0b2h,020h,010h,030h,0b2h,020h,010h,060h,0b2h,020h,020h,090h,0b2h	; b409  .@.. .0. .`.  ..
	defb 020h,020h,080h,0b3h,020h,030h,0b0h,0b3h,020h,030h,0e0h,0b3h,010h,030h,010h,0b4h	; b419    .. 0.. 0...0..
	defb 010h,030h,008h,023h,018h,024h,040h,0c0h,0b2h,020h,010h,0f0h,0b2h,020h,010h,020h	; b429  .0.#.$@.. ... .
	defb 0b3h,020h,020h,050h,0b3h,020h,020h,080h,0b3h,020h,030h,0b0h,0b3h,020h,030h,0e0h	; b439  .  P.  .. 0.. 0.
	defb 0b3h,030h,030h,010h,0b4h,030h,030h,008h,024h,018h,02eh,040h,0c0h,0b2h,020h,010h	; b449  .00..00.$..@.. .
	defb 0f0h,0b2h,020h,010h,020h,0b3h,020h,020h,050h,0b3h,020h,020h,080h,0b3h,020h,030h	; b459  .. . .  P.  .. 0
	defb 0b0h,0b3h,020h,030h,0e0h,0b3h,010h,030h,010h,0b4h,010h,030h,00ah,023h,010h,02dh	; b469  .. 0...0...0.#.-
	defb 034h,020h,0aah,020h,010h,050h,0aah,020h,010h,080h,0aah,030h,010h,0b0h,0aah,030h	; b479  4 . .P. ...0...0
	defb 010h,0e0h,0aah,020h,020h,010h,0abh,020h,020h,060h,0a9h,010h,030h,090h,0a9h,010h	; b489  ...  ..  `..0...
	defb 030h,0c0h,0a9h,020h,030h,0f0h,0a9h,020h,030h,00ah,024h,010h,02eh,034h,020h,0aah	; b499  0.. 0.. 0.$..4 .
	defb 020h,010h,050h,0aah,020h,010h,080h,0aah,010h,010h,0b0h,0aah,010h,010h,0e0h,0aah	; b4a9   .P. ...........
	defb 020h,020h,010h,0abh,020h,020h,060h,0a9h,030h,030h,090h,0a9h,030h,030h,0c0h,0a9h	; b4b9    ..  `.00..00..
	defb 020h,030h,0f0h,0a9h,020h,030h,00ch,023h,010h,02dh,034h,020h,0aah,020h,010h,050h	; b4c9   0.. 0.#.-4 . .P
	defb 0aah,020h,010h,040h,0abh,030h,010h,070h,0abh,030h,010h,0a0h,0abh,040h,010h,0d0h	; b4d9  . .@.0.p.0...@..
	defb 0abh,040h,010h,0e0h,0aah,020h,020h,010h,0abh,020h,020h,060h,0a9h,010h,030h,090h	; b4e9  .@...  ..  `..0.
	defb 0a9h,010h,030h,0c0h,0a9h,020h,030h,0f0h,0a9h,020h,030h,00ch,024h,010h,02eh,034h	; b4f9  ..0.. 0.. 0.$..4
	defb 020h,0aah,020h,010h,050h,0aah,020h,010h,040h,0abh,010h,010h,070h,0abh,010h,010h	; b509   . .P. .@...p...
	defb 0a0h,0abh,000h,010h,0d0h,0abh,000h,010h,0e0h,0aah,020h,020h,010h,0abh,020h,020h	; b519  ..........  ..
	defb 060h,0a9h,030h,030h,090h,0a9h,030h,030h,0c0h,0a9h,020h,030h,0f0h,0a9h,020h,030h	; b529  `.00..00.. 0.. 0
	defb 00ah,023h,010h,02dh,040h,0e0h,0a1h,020h,010h,010h,0a2h,020h,010h,040h,0b4h,020h	; b539  .#.-@.. ... .@.
	defb 020h,070h,0b4h,020h,020h,0a0h,0b4h,010h,030h,0d0h,0b4h,010h,030h,000h,0b5h,020h	; b549   p.  ...0...0..
	defb 030h,030h,0b5h,020h,030h,060h,0b5h,030h,020h,090h,0b5h,030h,020h,00ah,024h,010h	; b559  00. 0`.0 ..0 .$.
	defb 02eh,040h,0e0h,0a1h,020h,010h,010h,0a2h,020h,010h,040h,0b4h,020h,020h,070h,0b4h	; b569  .@.. ... .@.  p.
	defb 020h,020h,0a0h,0b4h,030h,030h,0d0h,0b4h,030h,030h,000h,0b5h,020h,030h,030h,0b5h	; b579    ..00..00.. 00.
	defb 020h,030h,060h,0b5h,010h,020h,090h,0b5h,010h,020h,00ah,023h,010h,02dh,040h,0a0h	; b589   0`.. ... .#.-@.
	defb 0a2h,020h,010h,0d0h,0a2h,020h,010h,0c0h,0b5h,020h,020h,0f0h,0b5h,020h,020h,0a0h	; b599  . ... ...  ..  .
	defb 0b4h,010h,030h,0d0h,0b4h,010h,030h,000h,0b5h,020h,030h,030h,0b5h,020h,030h,060h	; b5a9  ..0...0.. 00. 0`
	defb 0b5h,030h,020h,090h,0b5h,030h,020h,00ah,024h,010h,02eh,040h,0a0h,0a2h,020h,010h	; b5b9  .0 ..0 .$..@.. .
	defb 0d0h,0a2h,020h,010h,0c0h,0b5h,020h,020h,0f0h,0b5h,020h,020h,0a0h,0b4h,030h,030h	; b5c9  .. ...  ..  ..00
	defb 0d0h,0b4h,030h,030h,000h,0b5h,020h,030h,030h,0b5h,020h,030h,060h,0b5h,010h,020h	; b5d9  ..00.. 00. 0`..
	defb 090h,0b5h,010h,020h,006h,000h,000h,000h,000h,020h,0b6h,020h,020h,050h,0b6h,020h	; b5e9  ... ..... .  P.
	defb 020h,080h,0b6h,020h,030h,0b0h,0b6h,020h,030h,0e0h,0b6h,030h,030h,010h,0b7h,030h	; b5f9   .. 0.. 0..00..0
	defb 030h,006h,000h,000h,000h,000h,020h,0b6h,020h,020h,050h,0b6h,020h,020h,080h,0b6h	; b609  0..... .  P.  ..
	defb 020h,030h,0b0h,0b6h,020h,030h,0e0h,0b6h,010h,030h,010h,0b7h,010h,030h,006h,000h	; b619   0.. 0...0...0..
	defb 000h,000h,000h,0c0h,0cdh,008h,030h,0f0h,0cdh,008h,030h,020h,0ceh,018h,030h,050h	; b629  ......0...0 ..0P
	defb 0ceh,018h,030h,080h,0ceh,028h,030h,0b0h,0ceh,028h,030h,006h,000h,000h,000h,000h	; b639  ..0..(0..(0.....
	defb 0c0h,0cdh,028h,030h,0f0h,0cdh,028h,030h,020h,0ceh,018h,030h,050h,0ceh,018h,030h	; b649  ..(0..(0 ..0P..0
	defb 080h,0ceh,008h,030h,0b0h,0ceh,008h,030h,002h,000h,000h,000h,000h,020h,0c5h,000h	; b659  ...0...0..... ..
	defb 000h,050h,0c5h,000h,000h,002h,001h,001h,004h,004h,080h,0c5h,000h,000h,0b0h,0c5h	; b669  .P..............
	defb 000h,000h,002h,001h,001h,004h,004h,080h,0c5h,000h,000h,0b0h,0c5h,000h,000h,008h	; b679  ................
	defb 000h,000h,01fh,01fh,060h,0c7h,000h,000h,090h,0c7h,000h,000h,0c0h,0c7h,010h,000h	; b689  ....`...........
	defb 0f0h,0c7h,010h,000h,020h,0c8h,000h,010h,050h,0c8h,000h,010h,080h,0c8h,010h,010h	; b699  .... ...P.......
	defb 0b0h,0c8h,010h,010h,008h,000h,000h,01fh,01fh,060h,0c7h,010h,000h,090h,0c7h,010h	; b6a9  .........`......
	defb 000h,0c0h,0c7h,000h,000h,0f0h,0c7h,000h,000h,020h,0c8h,010h,010h,050h,0c8h,010h	; b6b9  ......... ...P..
	defb 010h,080h,0c8h,000h,010h,0b0h,0c8h,000h,010h,008h,000h,000h,01fh,01fh,0e0h,0c8h	; b6c9  ................
	defb 000h,000h,010h,0c9h,000h,000h,0c0h,0c7h,010h,000h,0f0h,0c7h,010h,000h,040h,0c9h	; b6d9  ..............@.
	defb 000h,010h,070h,0c9h,000h,010h,080h,0c8h,010h,010h,0b0h,0c8h,010h,010h,008h,000h	; b6e9  ..p.............
	defb 000h,01fh,01fh,0e0h,0c8h,010h,000h,010h,0c9h,010h,000h,0c0h,0c7h,000h,000h,0f0h	; b6f9  ................
	defb 0c7h,000h,000h,040h,0c9h,010h,010h,070h,0c9h,010h,010h,080h,0c8h,000h,010h,0b0h	; b709  ...@...p........
	defb 0c8h,000h,010h,002h,000h,00ah,00fh,00bh,000h,0cah,000h,000h,030h,0cah,000h,000h	; b719  ............0...
	defb 002h,000h,00ah,00fh,00bh,000h,0cah,000h,000h,030h,0cah,000h,000h,002h,000h,00ah	; b729  .........0......
	defb 00fh,00bh,060h,0cah,000h,000h,090h,0cah,000h,000h,002h,000h,00ah,00fh,00bh,060h	; b739  ..`............`
	defb 0cah,000h,000h,090h,0cah,000h,000h,002h,002h,002h,00dh,00dh,0c0h,0cah,000h,000h	; b749  ................
	defb 0f0h,0cah,000h,000h,002h,002h,002h,00dh,00dh,0c0h,0cah,000h,000h,0f0h,0cah,000h	; b759  ................
	defb 000h,002h,002h,002h,00dh,00dh,020h,0cbh,000h,000h,050h,0cbh,000h,000h,002h,002h	; b769  ...... ...P.....
	defb 002h,00dh,00dh,020h,0cbh,000h,000h,050h,0cbh,000h,000h,002h,002h,002h,00dh,00dh	; b779  ... ...P........
	defb 080h,0cbh,000h,000h,0b0h,0cbh,000h,000h,002h,002h,002h,00dh,00fh,080h,0cbh,000h	; b789  ................
	defb 000h,0b0h,0cbh,000h,000h,002h,002h,002h,00dh,00fh,0e0h,0cbh,000h,000h,010h,0cch	; b799  ................
	defb 000h,000h,002h,002h,002h,00dh,00fh,0e0h,0cbh,000h,000h,010h,0cch,000h,000h,002h	; b7a9  ................
	defb 002h,002h,00dh,00fh,040h,0cch,000h,000h,070h,0cch,000h,000h,002h,002h,002h,00dh	; b7b9  ....@...p.......
	defb 00fh,040h,0cch,000h,000h,070h,0cch,000h,000h,002h,002h,002h,00dh,00fh,0a0h,0cch	; b7c9  .@...p..........
	defb 000h,000h,0d0h,0cch,000h,000h,002h,002h,002h,00dh,00fh,0a0h,0cch,000h,000h,0d0h	; b7d9  ................
	defb 0cch,000h,000h,002h,002h,002h,00dh,00fh,000h,0cdh,000h,000h,030h,0cdh,000h,000h	; b7e9  ............0...
	defb 002h,002h,002h,00dh,00fh,000h,0cdh,000h,000h,030h,0cdh,000h,000h,002h,002h,002h	; b7f9  .........0......
	defb 00dh,00fh,060h,0cdh,000h,000h,090h,0cdh,000h,000h,002h,002h,002h,00dh,00fh,060h	; b809  ..`............`
	defb 0cdh,000h,000h,090h,0cdh,000h,000h	; b819

; ----------------------------------------------------------------------
; DATOS piezas_de_cosas: De cada fotograma: cuantas piezas y, de cada una,
;   sprite (2 bytes), X e Y
;   0xb820..0xbad1  (689 bytes)
DATA_piezas_de_cosas:
	defb 002h,0e0h,0c5h,000h,000h,010h,0c6h,000h,000h	; b820  .........
	defb 002h,0e0h,0c5h,000h,000h,010h,0c6h,000h,000h	; b829  .........
	defb 002h,040h,0c6h,000h,000h,070h,0c6h,000h,000h	; b832  .@...p...
	defb 002h,040h,0c6h,000h,000h,070h,0c6h,000h,000h	; b83b  .@...p...
	defb 00ah,0a0h,0c6h,010h,000h,0d0h,0c6h,010h,000h	; b844  .........
	defb 000h,0c7h,020h,000h,030h,0c7h,020h,000h,060h	; b84d  .. .0. .`
	defb 0c7h,000h,010h,090h,0c7h,000h,010h,0c0h,0c7h	; b856  .........
	defb 010h,010h,0f0h,0c7h,010h,010h,020h,0c8h,020h	; b85f  ...... .
	defb 010h,050h,0c8h,020h,010h,002h,060h,0c4h,000h	; b868  .P. ..`..
	defb 000h,090h,0c4h,000h,000h,002h,0c0h,0c4h,000h	; b871  .........
	defb 000h,0f0h,0c4h,000h,000h,002h,0c0h,0beh,000h	; b87a  .........
	defb 000h,0f0h,0beh,000h,000h,002h,0c0h,0beh,000h	; b883  .........
	defb 000h,0f0h,0beh,000h,000h,002h,020h,0bfh,000h	; b88c  ...... ..
	defb 000h,050h,0bfh,000h,000h,002h,020h,0bfh,000h	; b895  .P.... ..
	defb 000h,050h,0bfh,000h,000h,002h,080h,0bfh,000h	; b89e  .P.......
	defb 000h,0b0h,0bfh,000h,000h,002h,080h,0bfh,000h	; b8a7  .........
	defb 000h,0b0h,0bfh,000h,000h,002h,0e0h,0bfh,000h	; b8b0  .........
	defb 000h,010h,0c0h,000h,000h,002h,0e0h,0bfh,000h	; b8b9  .........
	defb 000h,010h,0c0h,000h,000h,002h,080h,0c2h,000h	; b8c2  .........
	defb 000h,0b0h,0c2h,000h,000h,002h,080h,0c2h,000h	; b8cb  .........
	defb 000h,0b0h,0c2h,000h,000h,002h,0e0h,0c2h,000h	; b8d4  .........
	defb 000h,010h,0c3h,000h,000h,002h,0e0h,0c2h,000h	; b8dd  .........
	defb 000h,010h,0c3h,000h,000h,002h,040h,0c3h,000h	; b8e6  ......@..
	defb 000h,070h,0c3h,000h,000h,002h,040h,0c3h,000h	; b8ef  .p....@..
	defb 000h,070h,0c3h,000h,000h,002h,0a0h,0c3h,000h	; b8f8  .p.......
	defb 000h,0d0h,0c3h,000h,000h,002h,0a0h,0c3h,000h	; b901  .........
	defb 000h,0d0h,0c3h,000h,000h,002h,000h,0c4h,000h	; b90a  .........
	defb 000h,030h,0c4h,000h,000h,002h,000h,0c4h,000h	; b913  .0.......
	defb 000h,030h,0c4h,000h,000h,002h,000h,0b8h,000h	; b91c  .0.......
	defb 000h,030h,0b8h,000h,000h,002h,000h,0b8h,000h	; b925  .0.......
	defb 000h,030h,0b8h,000h,000h,002h,060h,0b8h,000h	; b92e  .0....`..
	defb 000h,090h,0b8h,000h,000h,002h,060h,0b8h,000h	; b937  ......`..
	defb 000h,090h,0b8h,000h,000h,002h,0c0h,0b8h,000h	; b940  .........
	defb 000h,0f0h,0b8h,000h,000h,002h,0c0h,0b8h,000h	; b949  .........
	defb 000h,0f0h,0b8h,000h,000h,002h,020h,0b9h,000h	; b952  ...... ..
	defb 000h,050h,0b9h,000h,000h,002h,020h,0b9h,000h	; b95b  .P.... ..
	defb 000h,050h,0b9h,000h,000h,002h,080h,0b9h,000h	; b964  .P.......
	defb 000h,0b0h,0b9h,000h,000h,002h,080h,0b9h,000h	; b96d  .........
	defb 000h,0b0h,0b9h,000h,000h,002h,0e0h,0b9h,000h	; b976  .........
	defb 000h,010h,0bah,000h,000h,002h,0e0h,0b9h,000h	; b97f  .........
	defb 000h,010h,0bah,000h,000h,002h,040h,0bah,000h	; b988  ......@..
	defb 000h,070h,0bah,000h,000h,002h,040h,0bah,000h	; b991  .p....@..
	defb 000h,070h,0bah,000h,000h,002h,0a0h,0bah,000h	; b99a  .p.......
	defb 000h,0d0h,0bah,000h,000h,002h,0a0h,0bah,000h	; b9a3  .........
	defb 000h,0d0h,0bah,000h,000h,002h,000h,0bbh,000h	; b9ac  .........
	defb 000h,030h,0bbh,000h,000h,002h,000h,0bbh,000h	; b9b5  .0.......
	defb 000h,030h,0bbh,000h,000h,002h,060h,0bbh,000h	; b9be  .0....`..
	defb 000h,090h,0bbh,000h,000h,002h,060h,0bbh,000h	; b9c7  ......`..
	defb 000h,090h,0bbh,000h,000h,002h,0c0h,0bbh,000h	; b9d0  .........
	defb 000h,0f0h,0bbh,000h,000h,002h,0c0h,0bbh,000h	; b9d9  .........
	defb 000h,0f0h,0bbh,000h,000h,002h,020h,0bch,000h	; b9e2  ...... ..
	defb 000h,050h,0bch,000h,000h,002h,020h,0bch,000h	; b9eb  .P.... ..
	defb 000h,050h,0bch,000h,000h,002h,080h,0bch,000h	; b9f4  .P.......
	defb 000h,0b0h,0bch,000h,000h,002h,080h,0bch,000h	; b9fd  .........
	defb 000h,0b0h,0bch,000h,000h,002h,0e0h,0bch,000h	; ba06  .........
	defb 000h,010h,0bdh,000h,000h,002h,0e0h,0bch,000h	; ba0f  .........
	defb 000h,010h,0bdh,000h,000h,002h,040h,0bdh,000h	; ba18  ......@..
	defb 000h,070h,0bdh,000h,000h,002h,040h,0bdh,000h	; ba21  .p....@..
	defb 000h,070h,0bdh,000h,000h,002h,0a0h,0bdh,000h	; ba2a  .p.......
	defb 000h,0d0h,0bdh,000h,000h,002h,0a0h,0bdh,000h	; ba33  .........
	defb 000h,0d0h,0bdh,000h,000h,002h,000h,0beh,000h	; ba3c  .........
	defb 000h,030h,0beh,000h,000h,002h,000h,0beh,000h	; ba45  .0.......
	defb 000h,030h,0beh,000h,000h,002h,060h,0beh,000h	; ba4e  .0....`..
	defb 000h,090h,0beh,000h,000h,002h,060h,0beh,000h	; ba57  ......`..
	defb 000h,090h,0beh,000h,000h,002h,040h,0c0h,000h	; ba60  ......@..
	defb 0f8h,070h,0c0h,000h,0f8h,002h,040h,0c0h,000h	; ba69  .p....@..
	defb 0f8h,070h,0c0h,000h,0f8h,002h,0a0h,0c0h,008h	; ba72  .p.......
	defb 008h,0d0h,0c0h,008h,008h,002h,0a0h,0c0h,0f8h	; ba7b  .........
	defb 008h,0d0h,0c0h,0f8h,008h,002h,000h,0c1h,008h	; ba84  .........
	defb 008h,030h,0c1h,008h,008h,002h,000h,0c1h,0f8h	; ba8d  .0.......
	defb 008h,030h,0c1h,0f8h,008h,002h,060h,0c1h,008h	; ba96  .0....`..
	defb 008h,090h,0c1h,008h,008h,002h,060h,0c1h,0f8h	; ba9f  ......`..
	defb 008h,090h,0c1h,0f8h,008h,002h,0c0h,0c1h,008h	; baa8  .........
	defb 008h,0f0h,0c1h,008h,008h,002h,0c0h,0c1h,0f8h	; bab1  .........
	defb 008h,0f0h,0c1h,0f8h,008h,002h,020h,0c2h,008h	; baba  ...... ..
	defb 008h,050h,0c2h,008h,008h,002h,020h,0c2h,0f8h	; bac3  .P.... ..
	defb 008h,050h,0c2h,0f8h,008h	; bacc

; ----------------------------------------------------------------------
; DATOS cosas_de_la_calle: Lista de enemigos y capsulas de la calle de cada
;   fase
;   0xbad1..0xbadd  (12 bytes)
DATA_cosas_de_la_calle:
	defw 0bb93h,0bb94h,0bbcdh,0bc4eh,0bc7fh,0bcb0h	; bad1

; ----------------------------------------------------------------------
; DATOS cosas_de_las_salas: Lista de cada una de las 91 salas
;   0xbadd..0xbb93  (182 bytes)
DATA_cosas_de_las_salas:
	defw 0bce9h,0bceah,0bcf7h,0bcfch,0bcfdh,0bcfeh,0bcffh,0bd00h	; badd
	defw 0bd09h,0bd0ah,0bd0bh,0bd0ch,0bd19h,0bd1eh,0bd1fh,0bd20h	; baed
	defw 0bd21h,0bd2eh,0bd2fh,0bd30h,0bd31h,0bd32h,0bd37h,0bd38h	; bafd
	defw 0bd39h,0bd3eh,0bd3fh,0bd40h,0bd4dh,0bd52h,0bd53h,0bd54h	; bb0d
	defw 0bd55h,0bd56h,0bd57h,0bd64h,0bd65h,0bd66h,0bd67h,0bd68h	; bb1d
	defw 0bd69h,0bd6ah,0bd6bh,0bd78h,0bd79h,0bd86h,0bd93h,0bd94h	; bb2d
	defw 0bd95h,0bd96h,0bd9fh,0bdach,0bdadh,0bdaeh,0bdafh,0bdb4h	; bb3d
	defw 0bdbdh,0bdcah,0bdd7h,0bde4h,0bde9h,0bdeah,0bdebh,0bdech	; bb4d
	defw 0bdedh,0bdfah,0bdffh,0be00h,0be01h,0be02h,0be07h,0be08h	; bb5d
	defw 0be09h,0be12h,0be1bh,0be28h,0be2dh,0be36h,0be3bh,0be3ch	; bb6d
	defw 0be41h,0be52h,0be53h,0be54h,0be55h,0be56h,0be5bh,0be5ch	; bb7d
	defw 0be65h,0be66h,0be6bh	; bb8d

; ----------------------------------------------------------------------
; DATOS cosas: Las listas: que es (0 a 8 enemigo, 9 a 12 capsula; en el mar,
;   el dibujo), X (2 bytes) e Y; FFh, el final
;   0xbb93..0xbe6c  (729 bytes)
DATA_cosas:
	defb 0ffh,006h,070h,000h,060h,004h,0b0h,000h,050h,005h,030h,001h,000h,006h,0b0h,001h	; bb93  ..p.`...P.0.....
	defb 050h,004h,070h,002h,030h,005h,0e0h,002h,020h,001h,050h,003h,030h,004h,0d0h,003h	; bba3  P.p.0... .P.0...
	defb 050h,005h,040h,004h,030h,004h,0e0h,004h,030h,006h,060h,005h,060h,005h,0d0h,005h	; bbb3  P.@.0...0.`.`...
	defb 030h,002h,060h,006h,040h,005h,0f0h,006h,020h,0ffh,00ah,0a0h,000h,050h,00ah,0b0h	; bbc3  0.`.@... ....P..
	defb 000h,040h,00ah,0c0h,000h,050h,00ah,000h,001h,048h,00ah,010h,001h,030h,00ah,020h	; bbd3  .@...P...H...0.
	defb 001h,048h,00ch,090h,001h,040h,00ch,0b0h,001h,030h,00ch,0d0h,001h,040h,00ch,000h	; bbe3  .H...@...0...@..
	defb 002h,050h,00ch,020h,002h,040h,00ch,040h,002h,03ch,00eh,090h,002h,040h,00eh,0b0h	; bbf3  .P. .@.@.<...@..
	defb 002h,040h,00eh,0d0h,002h,040h,00eh,0f0h,002h,040h,010h,0c0h,003h,050h,010h,0d8h	; bc03  .@...@...@...P..
	defb 003h,048h,010h,0f0h,003h,040h,010h,008h,004h,038h,010h,020h,004h,030h,00ah,070h	; bc13  .H...@...8. .0.p
	defb 004h,050h,00ah,090h,004h,038h,00ah,0b0h,004h,030h,00ah,0d0h,004h,038h,00ah,0f0h	; bc23  .P...8...0...8..
	defb 004h,050h,008h,050h,005h,058h,008h,070h,005h,050h,008h,090h,005h,058h,008h,0b0h	; bc33  .P.P.X.p.P...X..
	defb 005h,050h,008h,0d0h,005h,058h,008h,0f0h,005h,050h,0ffh,000h,080h,000h,054h,004h	; bc43  .P...X...P....T.
	defb 040h,001h,040h,001h,0e0h,001h,020h,006h,070h,002h,040h,001h,0e0h,002h,020h,002h	; bc53  @.@... .p.@... .
	defb 030h,003h,040h,001h,0e0h,004h,020h,008h,070h,005h,040h,004h,0d0h,005h,020h,001h	; bc63  0.@... .p.@... .
	defb 070h,006h,020h,000h,000h,007h,05ch,008h,070h,007h,060h,0ffh,004h,076h,000h,040h	; bc73  p. ...\.p.`..v.@
	defb 004h,0f0h,000h,020h,000h,040h,001h,05ch,004h,0e0h,001h,030h,003h,050h,002h,030h	; bc83  ... .@.\...0.P.0
	defb 007h,0d0h,002h,028h,004h,070h,003h,020h,004h,0f0h,003h,020h,004h,030h,004h,020h	; bc93  ...(.p. ... .0.
	defb 005h,0e0h,004h,030h,005h,0f0h,006h,020h,004h,040h,007h,020h,0ffh,008h,070h,000h	; bca3  ...0... .@. ..p.
	defb 060h,004h,0e0h,000h,020h,001h,050h,001h,020h,002h,0d0h,001h,060h,003h,030h,002h	; bcb3  `... .P. ...`.0.
	defb 030h,008h,0c0h,002h,060h,003h,030h,003h,030h,006h,040h,004h,060h,001h,0d0h,004h	; bcc3  0...`.0.0.@.`...
	defb 030h,004h,050h,005h,040h,008h,0b0h,005h,060h,002h,060h,006h,060h,002h,0c0h,006h	; bcd3  0.P.@...`.`.`...
	defb 060h,006h,060h,007h,060h,0ffh,0ffh,006h,030h,000h,060h,004h,060h,000h,040h,00ah	; bce3  `.`.`...0.`.`.@.
	defb 060h,000h,060h,0ffh,005h,070h,000h,050h,0ffh,0ffh,0ffh,0ffh,0ffh,008h,050h,000h	; bcf3  `.`..p.P......P.
	defb 060h,00bh,060h,000h,060h,0ffh,0ffh,0ffh,0ffh,002h,040h,000h,060h,001h,060h,000h	; bd03  `.`.`.....@.`.`.
	defb 030h,009h,060h,000h,060h,0ffh,004h,060h,000h,050h,0ffh,0ffh,0ffh,0ffh,008h,030h	; bd13  0.`.`..`.P.....0
	defb 000h,060h,001h,060h,000h,038h,00ch,060h,000h,060h,0ffh,0ffh,0ffh,0ffh,0ffh,007h	; bd23  .`.`.8.`.`......
	defb 000h,000h,048h,0ffh,0ffh,0ffh,003h,050h,000h,030h,0ffh,0ffh,0ffh,002h,030h,000h	; bd33  ..H....P.0....0.
	defb 060h,001h,070h,000h,020h,009h,060h,000h,060h,0ffh,004h,060h,000h,040h,0ffh,0ffh	; bd43  `.p. .`.`..`.@..
	defb 0ffh,0ffh,0ffh,0ffh,006h,050h,000h,060h,005h,060h,000h,040h,00ah,060h,000h,060h	; bd53  .....P.`.`.@.`.`
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,006h,038h,000h,060h,004h,060h,000h,040h	; bd63  .........8.`.`.@
	defb 00bh,060h,000h,060h,0ffh,0ffh,008h,038h,000h,060h,008h,050h,000h,060h,00ch,060h	; bd73  .`.`...8.`.P.`.`
	defb 000h,060h,0ffh,005h,060h,000h,050h,001h,070h,000h,020h,00ah,060h,000h,060h,0ffh	; bd83  .`..`.P.p. .`.`.
	defb 0ffh,0ffh,0ffh,002h,030h,000h,060h,009h,060h,000h,060h,0ffh,007h,000h,000h,048h	; bd93  ....0.`.`.`....H
	defb 006h,050h,000h,060h,00bh,060h,000h,060h,0ffh,0ffh,0ffh,0ffh,003h,050h,000h,040h	; bda3  .P.`.`.`.....P.@
	defb 0ffh,005h,068h,000h,010h,008h,040h,000h,060h,0ffh,000h,038h,000h,060h,000h,050h	; bdb3  ..h...@.`..8.`.P
	defb 000h,060h,00ch,060h,000h,060h,0ffh,006h,040h,000h,060h,004h,068h,000h,050h,00ah	; bdc3  .`.`.`..@.`.h.P.
	defb 060h,000h,060h,0ffh,000h,050h,000h,05eh,000h,040h,000h,05eh,00bh,060h,000h,060h	; bdd3  `.`..P.^.@.^.`.`
	defb 0ffh,006h,040h,000h,060h,0ffh,0ffh,0ffh,0ffh,0ffh,006h,050h,000h,060h,004h,068h	; bde3  ..@.`......P.`.h
	defb 000h,050h,009h,060h,000h,060h,0ffh,003h,050h,000h,010h,0ffh,0ffh,0ffh,0ffh,006h	; bdf3  .P.`.`..P.......
	defb 040h,000h,060h,0ffh,0ffh,0ffh,003h,050h,000h,010h,001h,068h,000h,030h,0ffh,001h	; be03  @.`....P...h.0..
	defb 068h,000h,030h,000h,040h,000h,05eh,0ffh,003h,050h,000h,010h,002h,040h,000h,060h	; be13  h.0.@.^..P...@.`
	defb 00ah,060h,000h,060h,0ffh,007h,000h,000h,040h,0ffh,008h,040h,000h,060h,004h,068h	; be23  .`.`....@..@.`.h
	defb 000h,040h,0ffh,006h,050h,000h,060h,0ffh,0ffh,00bh,060h,000h,060h,0ffh,007h,000h	; be33  .@..P.`...`.`...
	defb 000h,048h,007h,050h,000h,048h,007h,060h,000h,038h,009h,060h,000h,060h,0ffh,0ffh	; be43  .H.P.H.`.8.`.`..
	defb 0ffh,0ffh,0ffh,000h,040h,000h,060h,0ffh,0ffh,004h,068h,000h,050h,00ch,060h,000h	; be53  ....@.`...h.P.`.
	defb 060h,0ffh,0ffh,000h,030h,000h,05eh,0ffh,0ffh	; be63  `...0.^..

; ======================================================================
; CODIGO 0xbe6c..0xbea6  (58 bytes)
; ======================================================================


pon_reloj:		; Pone el reloj de la fase y monta las cifras
	xor a			;be6c
	ld (0dc92h),a		;be6d   ; 0xDC92 interrupciones desde la ultima vuelta
	ld h,a			;be70
	ld a,(0d8a7h)		;be71   ; 0xD8A7 fase (0 a 5)
	ld l,a			;be74
	add hl,hl			;be75   ; minutos y segundos de cada fase
	ld de,0bea6h		;be76
	add hl,de			;be79
	ld a,(hl)			;be7a
	ld (0dacah),a		;be7b   ; 0xDACA minutos que quedan
	inc hl			;be7e
	ld a,(hl)			;be7f
	ld (0dacbh),a		;be80   ; 0xDACB segundos que quedan (BCD)
	ld de,0d96ah		;be83   ; 0xD96A las cifras grandes
	ld hl,0bf5eh		;be86   ; once cifras de 8 x 8 bytes
	ld b,058h		;be89
pon_reloj_1:		; Cuatro casillas de cifra
	push bc			;be8b
	push hl			;be8c
	ld l,(hl)			;be8d
	ld h,000h		;be8e   ; el indice, en 16 bits
	add hl,hl			;be90   ; por 4
	add hl,hl			;be91
	ld bc,0bfb6h		;be92
	add hl,bc			;be95
	ld b,004h		;be96   ; cuatro bytes iguales a los de la tabla
pon_reloj_2:		; Uno
	ld a,(hl)			;be98
	ld (de),a			;be99
	inc hl			;be9a
	inc de			;be9b
	djnz pon_reloj_2		;be9c   ; pon_reloj_2: Uno
	pop hl			;be9e
	pop bc			;be9f
	inc hl			;bea0
	djnz pon_reloj_1		;bea1   ; pon_reloj_1: Cuatro casillas de cifra
	jp pinta_reloj		;bea3   ; pinta_reloj: M

; ----------------------------------------------------------------------
; DATOS relojes: Minutos y segundos de cada fase: 0:00, 4:00, 0:00, 4:00, 4:00
;   y 5:00
;   0xbea6..0xbeb2  (12 bytes)
DATA_relojes:
	defb 000h,000h	; bea6
	defb 004h,000h	; bea8
	defb 000h,000h	; beaa
	defb 004h,000h	; beac
	defb 004h,000h	; beae
	defb 005h,000h	; beb0

; ======================================================================
; CODIGO 0xbeb2..0xbf5e  (172 bytes)
; ======================================================================


cuenta_reloj:		; Un segundo menos cada 60 interrupciones
	ld a,(0d8a7h)		;beb2   ; 0xD8A7 fase (0 a 5)
	or a			;beb5   ; es cero?
	ret z			;beb6   ; la fase 0 y el mar no tienen reloj
	cp 002h		;beb7
	ret z			;beb9
	ld a,(0d062h)		;beba   ; 0xD062 como acaba: 0 sigue, 1 muerta, 2 fase hecha
	or a			;bebd   ; es cero?
	ret nz			;bebe
	ld hl,0dacah		;bebf   ; 0xDACA minutos que quedan
	ld a,(hl)			;bec2
	inc hl			;bec3
	or (hl)			;bec4   ; a cero: muerta
	jr nz,cuenta_reloj_2		;bec5   ; cuenta_reloj_2: Ha pasado un segundo?
	ld a,001h		;bec7
	ld (0d062h),a		;bec9   ; 0xD062 como acaba: 0 sigue, 1 muerta, 2 fase hecha
	ld a,002h		;becc   ; GAME OVER
	jp 04a4ch		;bece   ; pon_musica: Calla y pone la musica A
cuenta_reloj_2:		; Ha pasado un segundo?
	ld hl,0dc92h		;bed1   ; 0xDC92 interrupciones desde la ultima vuelta
	ld a,(hl)			;bed4
	cp 03ch		;bed5
	ret c			;bed7
	xor a			;bed8
	ld (hl),a			;bed9
	ld hl,0dacbh		;beda   ; 0xDACB segundos que quedan (BCD)
	ld a,(hl)			;bedd   ; un segundo menos
	dec a			;bede
	daa			;bedf   ; en decimal
	ld (hl),a			;bee0
	cp 099h		;bee1   ; de 00 a 59
	jr nz,pinta_reloj		;bee3   ; pinta_reloj: M
	ld a,059h		;bee5
	ld (hl),a			;bee7
	dec hl			;bee8   ; y un minuto menos
	dec (hl)			;bee9
	ld a,(hl)			;beea
	or a			;beeb
pinta_reloj:		; M:SS
	ld de,0d8eah		;beec   ; 0xD8EA las cifras del reloj, montadas
	ld a,(0dacah)		;beef   ; 0xDACA minutos que quedan
	call cifra		;bef2   ; cifra: Monta la cifra A en DE
	ld de,0d8eeh		;bef5   ; 0xD8EE los dos puntos
	ld a,00ah		;bef8   ; los dos puntos
	call cifra		;befa   ; cifra: Monta la cifra A en DE
	ld de,0d8f2h		;befd   ; 0xD8F2 decenas
	ld a,(0dacbh)		;bf00   ; 0xDACB segundos que quedan (BCD)
	srl a		;bf03   ; entre 8
	srl a		;bf05
	srl a		;bf07
	srl a		;bf09
	call cifra		;bf0b   ; cifra: Monta la cifra A en DE
	ld de,0d8f6h		;bf0e   ; 0xD8F6 unidades
	ld a,(0dacbh)		;bf11   ; 0xDACB segundos que quedan (BCD)
	and 00fh		;bf14
	call cifra		;bf16   ; cifra: Monta la cifra A en DE
	ld hl,04464h		;bf19
	call pinta_reloj_1		;bf1c   ; en las dos paginas
	ld hl,0c464h		;bf1f
pinta_reloj_1:		; Ocho lineas
	ld a,(00007h)		;bf22   ; puerto del VDP para escribir
	ld c,a			;bf25   ; en C
	ld de,0d8eah		;bf26   ; 0xD8EA las cifras del reloj, montadas
	ld b,008h		;bf29
pinta_reloj_2:		; Una linea
	push bc			;bf2b
	call 04cb8h		;bf2c   ; vram_escribe_ya: Deja solo la musica en la interrupcion y prepara la escritura en HL
	ex de,hl			;bf2f
	ld b,010h		;bf30
	otir		;bf32   ; a la VRAM, B bytes
	ex de,hl			;bf34
	ld bc,00080h		;bf35   ; una linea: 128 bytes
	add hl,bc			;bf38   ; ocho puntos mas abajo
	pop bc			;bf39
	djnz pinta_reloj_2		;bf3a   ; pinta_reloj_2: Una linea
	ret			;bf3c
cifra:		; Monta la cifra A en DE
	ld l,a			;bf3d
	ld h,000h		;bf3e   ; el indice, en 16 bits
	add hl,hl			;bf40   ; por 32
	add hl,hl			;bf41
	add hl,hl			;bf42
	add hl,hl			;bf43
	add hl,hl			;bf44
	ld bc,0d96ah		;bf45   ; 0xD96A las cifras grandes
	add hl,bc			;bf48
	ld b,008h		;bf49
cifra_1:		; Una linea
	push bc			;bf4b
	ld b,004h		;bf4c
cifra_2:		; Un byte
	ld a,(hl)			;bf4e
	ld (de),a			;bf4f
	inc de			;bf50
	inc hl			;bf51
	djnz cifra_2		;bf52   ; cifra_2: Un byte
	ex de,hl			;bf54
	ld bc,0000ch		;bf55
	add hl,bc			;bf58
	ex de,hl			;bf59
	pop bc			;bf5a
	djnz cifra_1		;bf5b   ; cifra_1: Una linea
	ret			;bf5d

; ----------------------------------------------------------------------
; DATOS cifras: Las once cifras del reloj (0 a 9 y los dos puntos): ocho
;   trozos de cuatro puntos por cifra
;   0xbf5e..0xbfb6  (88 bytes)
DATA_cifras:
	defb 001h,002h,002h,002h,002h,002h,002h,001h	; bf5e  ........
	defb 003h,007h,003h,003h,003h,003h,003h,008h	; bf66  ........
	defb 001h,002h,002h,00ah,001h,009h,009h,004h	; bf6e  ........
	defb 001h,002h,002h,00bh,00ah,002h,002h,001h	; bf76  ........
	defb 00bh,00ch,00dh,00eh,00eh,004h,00fh,00fh	; bf7e  ........
	defb 004h,009h,009h,005h,00ah,002h,002h,001h	; bf86  ........
	defb 001h,002h,009h,005h,002h,002h,002h,001h	; bf8e  ........
	defb 004h,00ah,00ah,00fh,003h,003h,003h,003h	; bf96  ........
	defb 001h,002h,002h,001h,002h,002h,002h,001h	; bf9e  ........
	defb 001h,002h,002h,002h,006h,00ah,00ah,001h	; bfa6  ........
	defb 000h,003h,003h,000h,000h,003h,003h,000h	; bfae  ........

; ----------------------------------------------------------------------
; DATOS trozos_de_cifra: Los dieciseis trozos de 4 bytes con que se montan
;   0xbfb6..0xbff6  (64 bytes)
DATA_trozos_de_cifra:
	defb 000h,000h,000h,000h	; bfb6
	defb 003h,033h,033h,000h	; bfba
	defb 033h,000h,003h,030h	; bfbe
	defb 000h,003h,030h,000h	; bfc2
	defb 033h,033h,033h,030h	; bfc6
	defb 033h,033h,033h,000h	; bfca
	defb 003h,033h,033h,030h	; bfce
	defb 000h,033h,030h,000h	; bfd2
	defb 000h,033h,033h,000h	; bfd6
	defb 033h,000h,000h,000h	; bfda
	defb 000h,000h,003h,030h	; bfde
	defb 000h,003h,033h,000h	; bfe2
	defb 000h,030h,033h,000h	; bfe6
	defb 003h,000h,033h,000h	; bfea
	defb 033h,000h,033h,000h	; bfee
	defb 000h,000h,033h,000h	; bff2

; ----------------------------------------------------------------------
; DATOS relleno_D: Bytes FFh hasta el final del banco
;   0xbff6..0xc000  (10 bytes)
DATA_relleno_D:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bff6  ..........
