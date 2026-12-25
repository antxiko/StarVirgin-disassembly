; ==========================================================================
; Star Virgin - Pony Canyon - MSX2 - MegaROM de 128 KB (ASCII 8 KB) - banco 0E
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0a000


; ----------------------------------------------------------------------
; DATOS marco_del_recorrido: El marco: cuantas y que casilla del banco 4,
;   hasta 768
;   0xa000..0xa178  (376 bytes)

; ----------------------------------------------------------------------
; ===== BANCO 0x0E: el marco, los textos y los adornos =====
; ----------------------------------------------------------------------
DATA_marco_del_recorrido:
	defb 018h,057h,018h,057h,001h,0d7h,010h,07ah,001h,0d7h,001h,058h,004h,05bh,001h,05dh	; a000  .W.W...z...X.[.]
	defb 001h,0d8h,010h,07bh,001h,0d8h,001h,059h,004h,079h,001h,05eh,001h,057h,010h,079h	; a010  ...{...Y.y.^.W.y
	defb 001h,057h,001h,059h,004h,079h,001h,05eh,001h,057h,010h,079h,001h,057h,001h,059h	; a020  .W.Y.y.^.W.y.W.Y
	defb 004h,079h,001h,05eh,001h,057h,010h,079h,001h,057h,001h,059h,004h,079h,001h,05eh	; a030  .y.^.W.y.W.Y.y.^
	defb 001h,057h,010h,079h,001h,057h,001h,059h,004h,079h,001h,05eh,001h,057h,010h,079h	; a040  .W.y.W.Y.y.^.W.y
	defb 001h,057h,001h,059h,004h,079h,001h,05eh,001h,057h,010h,079h,001h,057h,001h,059h	; a050  .W.Y.y.^.W.y.W.Y
	defb 004h,079h,001h,05eh,001h,057h,010h,079h,001h,057h,001h,059h,004h,079h,001h,05eh	; a060  .y.^.W.y.W.Y.y.^
	defb 001h,057h,010h,079h,001h,057h,001h,059h,004h,079h,001h,05eh,001h,057h,010h,079h	; a070  .W.y.W.Y.y.^.W.y
	defb 001h,057h,001h,059h,004h,079h,001h,05eh,001h,057h,010h,079h,001h,057h,001h,059h	; a080  .W.Y.y.^.W.y.W.Y
	defb 004h,079h,001h,05eh,001h,057h,010h,079h,001h,057h,001h,059h,004h,079h,001h,05eh	; a090  .y.^.W.y.W.Y.y.^
	defb 001h,057h,010h,079h,001h,057h,001h,059h,004h,079h,001h,05eh,001h,057h,010h,079h	; a0a0  .W.y.W.Y.y.^.W.y
	defb 001h,057h,001h,059h,004h,079h,001h,05eh,001h,057h,010h,079h,001h,057h,001h,059h	; a0b0  .W.Y.y.^.W.y.W.Y
	defb 004h,079h,001h,05eh,001h,057h,010h,079h,001h,057h,001h,059h,004h,079h,001h,05eh	; a0c0  .y.^.W.y.W.Y.y.^
	defb 001h,057h,010h,079h,001h,057h,001h,059h,004h,079h,001h,05eh,001h,0d9h,010h,060h	; a0d0  .W.y.W.Y.y.^...`
	defb 001h,0d9h,001h,059h,004h,079h,001h,05eh,001h,0dah,010h,061h,001h,0dah,001h,05ah	; a0e0  ...Y.y.^...a...Z
	defb 004h,05ch,001h,05fh,018h,057h,001h,058h,011h,05bh,001h,05dh,001h,057h,001h,062h	; a0f0  .\._.W.X.[.].W.b
	defb 001h,067h,001h,06eh,001h,057h,001h,059h,011h,079h,001h,05eh,001h,057h,001h,063h	; a100  .g.n.W.Y.y.^.W.c
	defb 001h,068h,001h,06fh,001h,057h,001h,059h,011h,079h,001h,05eh,001h,057h,001h,064h	; a110  .h.o.W.Y.y.^.W.d
	defb 001h,069h,001h,070h,001h,075h,001h,059h,011h,079h,001h,05eh,001h,057h,001h,064h	; a120  .i.p.u.Y.y.^.W.d
	defb 001h,06ah,001h,071h,001h,076h,001h,059h,011h,079h,001h,05eh,001h,057h,001h,064h	; a130  .j.q.v.Y.y.^.W.d
	defb 001h,06ah,001h,071h,001h,077h,001h,059h,011h,079h,001h,05eh,001h,057h,001h,064h	; a140  .j.q.w.Y.y.^.W.d
	defb 001h,06bh,001h,072h,001h,078h,001h,059h,011h,079h,001h,05eh,001h,057h,001h,065h	; a150  .k.r.x.Y.y.^.W.e
	defb 001h,06ch,001h,073h,001h,057h,001h,05ah,011h,05ch,001h,05fh,001h,057h,001h,066h	; a160  .l.s.W.Z.\._.W.f
	defb 001h,06dh,001h,074h,001h,057h,018h,057h	; a170  .m.t.W.W

; ----------------------------------------------------------------------
; DATOS conversaciones: Las 71 conversaciones
;   0xa178..0xa206  (142 bytes)
DATA_conversaciones:
	defw 0a206h,0a218h,0a21eh,0a22ah,0a236h,0a242h,0a25ah,0a260h	; a178
	defw 0a272h,0a278h,0a284h,0a290h,0a29ch,0a2a2h,0a2b4h,0a2bah	; a188
	defw 0a2cch,0a2cch,0a2cch,0a2cch,0a2d2h,0a2d8h,0a2eah,0a2f6h	; a198
	defw 0a2fch,0a30eh,0a31ah,0a326h,0a32ch,0a332h,0a338h,0a34ah	; a1a8
	defw 0a350h,0a368h,0a37ah,0a386h,0a398h,0a3a4h,0a3b6h,0a3c8h	; a1b8
	defw 0a3d4h,0a3ech,0a404h,0a410h,0a422h,0a42eh,0a43ah,0a44ch	; a1c8
	defw 0a45eh,0a470h,0a482h,0a494h,0a4a0h,0a4ach,0a4b8h,0a4c4h	; a1d8
	defw 0a4d6h,0a4e8h,0a4fah,0a506h,0a50ch,0a518h,0a524h,0a530h	; a1e8
	defw 0a53ch,0a54eh,0a554h,0a560h,0a566h,0a56ch,0a572h	; a1f8

; ----------------------------------------------------------------------
; DATOS frases: De cada frase: marca que la activa, marca que pone, lo que da,
;   lo que se lleva y su texto; 14h, la ultima
;   0xa206..0xa578  (882 bytes)
DATA_frases:
	defb 006h,006h,0feh,0feh,078h,0a5h	; a206
	defb 002h,006h,081h,004h,086h,0a5h	; a20c
	defb 014h,014h,0feh,0feh,005h,0a6h	; a212
	defb 014h,014h,0feh,0feh,017h,0a6h	; a218
	defb 000h,000h,0feh,0feh,036h,0a6h	; a21e
	defb 014h,000h,005h,0feh,055h,0a6h	; a224
	defb 00fh,010h,0feh,0feh,086h,0a6h	; a22a
	defb 014h,014h,0feh,0feh,086h,0a6h	; a230
	defb 004h,004h,0feh,0feh,0c0h,0a6h	; a236
	defb 014h,004h,002h,0feh,0deh,0a6h	; a23c
	defb 002h,002h,0feh,0feh,020h,0a7h	; a242
	defb 001h,002h,004h,006h,02ah,0a7h	; a248
	defb 000h,000h,0feh,0feh,040h,0a7h	; a24e
	defb 014h,014h,0feh,0feh,05ch,0a7h	; a254
	defb 014h,014h,0feh,0feh,070h,0a7h	; a25a
	defb 013h,013h,0feh,0feh,01bh,0b5h	; a260
	defb 009h,009h,0feh,0feh,085h,0a7h	; a266
	defb 014h,009h,000h,0feh,085h,0a7h	; a26c
	defb 014h,014h,0feh,0feh,0a6h,0a7h	; a272
	defb 003h,003h,0feh,0feh,0bah,0a7h	; a278
	defb 014h,003h,001h,0feh,0d8h,0a7h	; a27e
	defb 007h,007h,0feh,0feh,004h,0a8h	; a284
	defb 014h,007h,080h,0feh,018h,0a8h	; a28a
	defb 011h,014h,0feh,0feh,07ah,0b5h	; a290
	defb 014h,014h,0feh,0feh,051h,0a8h	; a296
	defb 014h,014h,0feh,0feh,08dh,0a8h	; a29c
	defb 013h,013h,0feh,0feh,01bh,0b5h	; a2a2
	defb 00ah,00ah,0feh,0feh,09dh,0a8h	; a2a8
	defb 014h,00ah,000h,0feh,09dh,0a8h	; a2ae
	defb 014h,014h,0feh,0feh,0cah,0a8h	; a2b4
	defb 001h,001h,0feh,0feh,0d8h,0a8h	; a2ba
	defb 000h,001h,006h,005h,0efh,0a8h	; a2c0
	defb 014h,014h,0feh,0feh,01dh,0a9h	; a2c6
	defb 014h,014h,0feh,0feh,02ah,0a9h	; a2cc
	defb 014h,014h,0feh,0feh,064h,0a9h	; a2d2
	defb 013h,013h,0feh,0feh,01bh,0b5h	; a2d8
	defb 00bh,00bh,0feh,0feh,096h,0a9h	; a2de
	defb 014h,00bh,000h,0feh,096h,0a9h	; a2e4
	defb 010h,011h,0feh,0feh,0b4h,0a9h	; a2ea
	defb 014h,014h,0feh,0feh,0b4h,0a9h	; a2f0
	defb 014h,014h,0feh,0feh,0ceh,0a9h	; a2f6
	defb 013h,013h,0feh,0feh,01bh,0b5h	; a2fc
	defb 00ch,00ch,0feh,0feh,0f9h,0a9h	; a302
	defb 014h,00ch,000h,0feh,0f9h,0a9h	; a308
	defb 008h,008h,0feh,0feh,02fh,0aah	; a30e
	defb 014h,008h,082h,0feh,03ch,0aah	; a314
	defb 005h,005h,0feh,0feh,06ch,0aah	; a31a
	defb 014h,005h,003h,0feh,083h,0aah	; a320
	defb 014h,014h,0feh,0feh,0adh,0aah	; a326
	defb 014h,014h,0feh,0feh,0fah,0aah	; a32c
	defb 014h,014h,0feh,0feh,029h,0abh	; a332
	defb 013h,013h,0feh,0feh,01bh,0b5h	; a338
	defb 00dh,00dh,0feh,0feh,035h,0abh	; a33e
	defb 014h,00dh,000h,0feh,035h,0abh	; a344
	defb 014h,00fh,0feh,0feh,065h,0abh	; a34a
	defb 002h,002h,0feh,0feh,078h,0abh	; a350
	defb 001h,001h,0feh,0feh,078h,0abh	; a356
	defb 000h,001h,008h,0feh,092h,0abh	; a35c
	defb 014h,014h,0feh,0feh,078h,0abh	; a362
	defb 013h,013h,0feh,0feh,030h,0b5h	; a368
	defb 009h,009h,0feh,0feh,0aeh,0abh	; a36e
	defb 014h,009h,000h,0feh,0aeh,0abh	; a374
	defb 006h,006h,0feh,0feh,0ddh,0abh	; a37a
	defb 014h,006h,081h,0feh,0fah,0abh	; a380
	defb 013h,013h,0feh,0feh,030h,0b5h	; a386
	defb 00ah,00ah,0feh,0feh,02eh,0ach	; a38c
	defb 014h,00ah,000h,0feh,02eh,0ach	; a392
	defb 004h,004h,0feh,0feh,048h,0ach	; a398
	defb 014h,004h,002h,0feh,05ah,0ach	; a39e
	defb 013h,013h,0feh,0feh,030h,0b5h	; a3a4
	defb 00bh,00bh,0feh,0feh,086h,0ach	; a3aa
	defb 014h,00bh,000h,0feh,086h,0ach	; a3b0
	defb 013h,013h,0feh,0feh,030h,0b5h	; a3b6
	defb 00ch,00ch,0feh,0feh,0b3h,0ach	; a3bc
	defb 014h,00ch,000h,0feh,0b3h,0ach	; a3c2
	defb 007h,007h,0feh,0feh,005h,0adh	; a3c8
	defb 014h,007h,080h,0feh,017h,0adh	; a3ce
	defb 002h,002h,0feh,0feh,04fh,0adh	; a3d4
	defb 010h,002h,007h,008h,09ah,0adh	; a3da
	defb 001h,001h,0feh,0feh,080h,0adh	; a3e0
	defb 014h,014h,0feh,0feh,04fh,0adh	; a3e6
	defb 008h,008h,0feh,0feh,0b2h,0adh	; a3ec
	defb 002h,008h,082h,007h,0c2h,0adh	; a3f2
	defb 001h,010h,0feh,0feh,046h,0aeh	; a3f8
	defb 014h,000h,0feh,0feh,05bh,0aeh	; a3fe
	defb 003h,003h,0feh,0feh,096h,0aeh	; a404
	defb 014h,003h,001h,0feh,0adh,0aeh	; a40a
	defb 013h,013h,0feh,0feh,030h,0b5h	; a410
	defb 00dh,00dh,0feh,0feh,0ddh,0aeh	; a416
	defb 014h,00dh,000h,0feh,0ddh,0aeh	; a41c
	defb 005h,005h,0feh,0feh,0f1h,0aeh	; a422
	defb 014h,005h,003h,0feh,0f9h,0aeh	; a428
	defb 000h,000h,0feh,0feh,018h,0afh	; a42e
	defb 014h,000h,001h,0feh,021h,0afh	; a434
	defb 013h,013h,0feh,0feh,049h,0b5h	; a43a
	defb 006h,006h,0feh,0feh,055h,0afh	; a440
	defb 014h,006h,000h,0feh,06bh,0afh	; a446
	defb 013h,013h,0feh,0feh,049h,0b5h	; a44c
	defb 007h,007h,0feh,0feh,0b9h,0afh	; a452
	defb 014h,007h,000h,0feh,0b9h,0afh	; a458
	defb 013h,013h,0feh,0feh,049h,0b5h	; a45e
	defb 008h,008h,0feh,0feh,00dh,0b0h	; a464
	defb 014h,008h,000h,0feh,00dh,0b0h	; a46a
	defb 013h,013h,0feh,0feh,049h,0b5h	; a470
	defb 009h,009h,0feh,0feh,040h,0b0h	; a476
	defb 014h,009h,000h,0feh,040h,0b0h	; a47c
	defb 013h,013h,0feh,0feh,049h,0b5h	; a482
	defb 00ah,00ah,0feh,0feh,06ah,0b0h	; a488
	defb 014h,00ah,000h,0feh,06ah,0b0h	; a48e
	defb 002h,002h,0feh,0feh,097h,0b0h	; a494
	defb 014h,002h,003h,0feh,0c9h,0b0h	; a49a
	defb 001h,001h,0feh,0feh,018h,0b1h	; a4a0
	defb 014h,001h,002h,0feh,032h,0b1h	; a4a6
	defb 001h,001h,0feh,0feh,065h,0b1h	; a4ac
	defb 014h,001h,002h,0feh,075h,0b1h	; a4b2
	defb 004h,004h,0feh,0feh,0b0h,0b1h	; a4b8
	defb 014h,004h,080h,0feh,0bbh,0b1h	; a4be
	defb 013h,013h,0feh,0feh,05fh,0b5h	; a4c4
	defb 006h,006h,0feh,0feh,0f2h,0b1h	; a4ca
	defb 014h,006h,000h,0feh,0f2h,0b1h	; a4d0
	defb 013h,013h,0feh,0feh,05fh,0b5h	; a4d6
	defb 007h,007h,0feh,0feh,023h,0b2h	; a4dc
	defb 014h,007h,000h,0feh,048h,0b2h	; a4e2
	defb 013h,013h,0feh,0feh,05fh,0b5h	; a4e8
	defb 008h,008h,0feh,0feh,078h,0b2h	; a4ee
	defb 014h,008h,000h,0feh,078h,0b2h	; a4f4
	defb 009h,009h,0feh,0feh,09ah,0b2h	; a4fa
	defb 014h,009h,000h,0feh,09ah,0b2h	; a500
	defb 014h,014h,0feh,0feh,0edh,0b2h	; a506
	defb 000h,000h,0feh,0feh,023h,0b3h	; a50c
	defb 014h,000h,001h,0feh,035h,0b3h	; a512
	defb 005h,005h,0feh,0feh,05eh,0b3h	; a518
	defb 014h,005h,082h,0feh,070h,0b3h	; a51e
	defb 002h,002h,0feh,0feh,090h,0b3h	; a524
	defb 014h,002h,003h,0feh,09dh,0b3h	; a52a
	defb 003h,003h,0feh,0feh,02bh,0b4h	; a530
	defb 014h,003h,081h,0feh,03ch,0b4h	; a536
	defb 013h,013h,0feh,0feh,05fh,0b5h	; a53c
	defb 00ah,00ah,0feh,0feh,06dh,0b4h	; a542
	defb 014h,00ah,000h,0feh,06dh,0b4h	; a548
	defb 014h,014h,0feh,0feh,095h,0b4h	; a54e
	defb 004h,004h,0feh,0feh,0b0h,0b4h	; a554
	defb 014h,004h,080h,0feh,0c6h,0b4h	; a55a
	defb 014h,014h,0feh,0feh,09ah,0b5h	; a560
	defb 014h,014h,0feh,0feh,0bdh,0b5h	; a566
	defb 014h,014h,0feh,0feh,0ddh,0b5h	; a56c
	defb 014h,014h,0feh,0feh,0fdh,0b5h	; a572

; ----------------------------------------------------------------------
; DATOS textos: Los textos: FDh, otro renglon; FFh, el final
;   0xa578..0xb621  (4265 bytes)
DATA_textos:
	defb 093h,062h,049h,066h,06ah,04bh,03fh,039h,049h,03fh,03bh,00fh,0fdh,0ffh,044h,066h	; a578  .bIfjK?9I?....Df
	defb 040h,037h,004h,06ah,051h,004h,04ah,036h,066h,0fdh,03eh,063h,03bh,04fh,06ah,093h	; a588  @7.jQ.J6f.>c.Oj.
	defb 062h,049h,066h,06ah,03ah,082h,058h,046h,065h,06ah,000h,0fdh,048h,063h,03fh,060h	; a598  bIfj:.XFej..Hc?`
	defb 04eh,03ah,033h,051h,004h,04ah,036h,066h,0fdh,03fh,065h,03bh,03bh,03fh,060h,033h	; a5a8  N:3Q.J6f.?e..?`3
	defb 04dh,041h,096h,04bh,04fh,06ah,06ah,06ah,06ah,000h,0fdh,03dh,03dh,043h,04dh,06ah	; a5b8  MA.KOjjjj..==CMj
	defb 03eh,045h,03dh,04ch,06ah,03ah,082h,058h,046h,065h,0fdh,04eh,066h,04dh,06ah,047h	; a5c8  >E=Lj:.XFe.NfMjG
	defb 066h,045h,036h,052h,06ah,085h,036h,041h,04ch,066h,053h,000h,0fdh,058h,085h,039h	; a5d8  fE6Rj.6ALfS..X.9
	defb 041h,053h,066h,08dh,06ah,04eh,066h,089h,04dh,05fh,002h,0fdh,094h,039h,041h,060h	; a5e8  ASf.jNf.M_...9A`
	defb 043h,03bh,049h,03fh,05dh,00fh,06ah,06ah,06ah,06ah,06ah,06ah,0ffh,044h,042h,05dh	; a5f8  C.I?].jjjjjj.DB]
	defb 002h,044h,042h,05dh,002h,044h,042h,05ch,039h,04ch,043h,03bh,002h,0fdh,0ffh,03bh	; a608  .DB].DB\9LC.....
	defb 060h,039h,045h,036h,03bh,058h,047h,06ah,00ch,085h,058h,08ch,053h,033h,0fdh,00ah	; a618  `9E6.XGj..X.S3..
	defb 005h,005h,005h,03dh,066h,06ah,0d7h,039h,040h,061h,089h,05fh,030h,0ffh,065h,045h	; a628  ...=fj.9@a._0.eE
	defb 053h,06ah,04fh,066h,080h,038h,03ch,085h,036h,034h,034h,0fdh,05eh,03dh,04fh,06ah	; a638  SjOf.8<.644.^=Oj
	defb 053h,04eh,045h,03fh,042h,04ch,05ch,06ah,089h,05bh,085h,036h,0ffh,065h,045h,053h	; a648  SNE?BL\j.[.6.eES
	defb 06ah,04fh,066h,080h,038h,03ch,085h,036h,033h,0fdh,065h,045h,052h,06ah,03ah,045h	; a658  jOf.8<.63.eERj:E
	defb 05ch,04dh,04fh,06ah,044h,03bh,055h,07fh,06ah,06ah,000h,0fdh,03eh,04ah,04dh,062h	; a668  \MOjD.U.jj..>JMb
	defb 03fh,060h,06ah,05ch,039h,04ch,05eh,041h,07fh,05fh,03bh,030h,0fdh,0ffh,094h,039h	; a678  ?`j\9L^A._.0...9
	defb 081h,03ch,03dh,004h,095h,06ah,04dh,06ah,03fh,066h,094h,004h,062h,0fdh,048h,045h	; a688  .<=..jMj?f..b.HE
	defb 04ch,034h,034h,040h,059h,034h,034h,06ah,06ah,06ah,06ah,06ah,06ah,06ah,000h,0fdh	; a698  L44@Y44jjjjjjj..
	defb 044h,03ah,033h,03bh,039h,045h,038h,04fh,0fdh,04eh,04bh,052h,03eh,05ch,03bh,08ch	; a6a8  D:3.9E8O.NKR>\..
	defb 035h,06ah,04bh,041h,064h,03ch,002h,0ffh,043h,052h,058h,04ah,053h,033h,046h,042h	; a6b8  5jKAd<..CRXJS3FB
	defb 096h,04eh,05dh,04bh,07fh,0fdh,03eh,03eh,03bh,03fh,060h,033h,040h,035h,04bh,042h	; a6c8  .N]K..>>.?`3@5KB
	defb 062h,066h,089h,05fh,030h,0ffh,043h,052h,058h,04ah,053h,033h,046h,042h,096h,04eh	; a6d8  bf._0.CRXJS3FB.N
	defb 05dh,04bh,07fh,0fdh,03eh,03eh,03bh,03fh,060h,033h,040h,035h,04bh,042h,062h,066h	; a6e8  ]K..>>.?`3@5KBbf
	defb 089h,05fh,030h,06ah,000h,0fdh,04dh,043h,064h,08ch,033h,095h,08dh,03ch,035h,06ah	; a6f8  ._0j..MCd.3..<5j
	defb 03ah,082h,062h,03fh,060h,033h,0fdh,065h,045h,04dh,054h,04dh,093h,066h,06ah,04bh	; a708  :.b?`3.eEMTM.fjK
	defb 040h,03ah,065h,066h,03fh,051h,00fh,0ffh,058h,049h,040h,04ch,03eh,041h,063h,030h	; a718  @:ef?Q..XI@L>Ac0
	defb 0fdh,0ffh,03ah,061h,07fh,04dh,03ch,083h,084h,03bh,058h,046h,030h,0fdh,053h,03bh	; a728  ..:a.M<...XF0.S.
	defb 033h,03eh,044h,042h,08ch,046h,030h,0ffh,03eh,03fh,051h,035h,06ah,054h,064h,039h	; a738  3>DB.F0.>?Q5jTd9
	defb 049h,060h,033h,0fdh,042h,03bh,044h,04bh,04fh,06ah,04dh,08dh,042h,062h,05ch,066h	; a748  I`3.B.DKOjM.Bb\f
	defb 089h,05fh,030h,0ffh,044h,042h,07fh,06ah,03bh,062h,04eh,060h,0fdh,03fh,051h,035h	; a758  ._0.DB.j.bN`.?Q5
	defb 06ah,05ch,039h,04ch,040h,04eh,002h,0ffh,043h,043h,053h,06ah,03fh,03bh,03bh,066h	; a768  j\9L@N..CCSj?..f
	defb 047h,03bh,052h,0fdh,054h,059h,04bh,052h,056h,05dh,05fh,030h,0ffh,03eh,03eh,033h	; a778  G.R.TYKRV]_0.>>3
	defb 03fh,065h,03bh,03bh,06ah,085h,038h,03ch,03eh,03ch,044h,058h,089h,0fdh,03bh,085h	; a788  ?e..j.8<><DX....
	defb 05bh,04ch,06ah,03bh,085h,05bh,04ch,06ah,03bh,085h,05bh,04ch,002h,0ffh,065h,049h	; a798  [Lj..[Lj..[L..eI
	defb 045h,033h,03eh,059h,047h,052h,045h,083h,04dh,0fdh,053h,085h,05bh,04ch,04eh,052h	; a7a8  E3>YGRE.M.S.[LNR
	defb 030h,0ffh,065h,049h,045h,06ah,058h,040h,030h,03eh,040h,036h,041h,044h,066h,035h	; a7b8  0.eIEjX@0>@6ADf5
	defb 0fdh,045h,038h,03ch,03fh,03bh,045h,04ch,06ah,03ah,082h,05fh,03ch,03fh,00fh,0ffh	; a7c8  .E8<?.ELj:._<?..
	defb 065h,049h,045h,06ah,058h,040h,030h,0fdh,093h,04eh,04eh,039h,04ch,033h,03fh,065h	; a7d8  eIEjX@0..NN9L3?e
	defb 03bh,03bh,065h,05fh,051h,030h,06ah,06ah,000h,0fdh,03ah,04eh,049h,04fh,05ch,06ah	; a7e8  ..e_Q0jj..:NIO\j
	defb 03bh,039h,0d7h,066h,03ah,082h,062h,065h,051h,030h,0fdh,0ffh,040h,036h,093h,063h	; a7f8  .9.f:.beQ0..@6.c
	defb 004h,06ah,04fh,037h,004h,05fh,004h,041h,056h,0fdh,05fh,03ch,043h,048h,002h,0ffh	; a808  .jO7._.AV._<CH..
	defb 040h,036h,093h,063h,004h,06ah,04fh,037h,004h,05fh,004h,041h,056h,0fdh,05fh,03ch	; a818  @6.c.jO7._.AV._<
	defb 043h,048h,002h,06ah,06ah,06ah,06ah,06ah,06ah,06ah,06ah,06ah,06ah,06ah,000h,0fdh	; a828  CH.jjjjjjjjjjj..
	defb 03fh,03bh,04ch,066h,044h,004h,094h,046h,08ch,033h,0fdh,053h,03dh,049h,049h,040h	; a838  ?.LfD..F.3.S=II@
	defb 035h,06ah,03ah,082h,062h,065h,051h,030h,0ffh,01eh,017h,002h,01fh,021h,014h,023h	; a848  5j:.beQ0.....!.#
	defb 023h,028h,06ah,01fh,021h,014h,023h,023h,028h,0fdh,01dh,014h,026h,06ah,015h,010h	; a858  #(j.!.##(...&j..
	defb 012h,014h,06ah,011h,010h,011h,028h,06ah,06ah,06ah,000h,0fdh,018h,06ah,026h,010h	; a868  ..j...(jjj...j&.
	defb 010h,01dh,010h,06ah,045h,05bh,03bh,0fdh,010h,021h,014h,06ah,028h,01eh,024h,06ah	; a878  ...jE[...!.j(.$j
	defb 01eh,034h,01ah,00fh,0ffh,043h,043h,053h,033h,04dh,061h,045h,060h,096h,045h,04bh	; a888  .4...CCS3MaE`.EK
	defb 08ch,046h,030h,0fdh,0ffh,056h,03bh,052h,04eh,03fh,04fh,053h,03bh,039h,049h,060h	; a898  .F0..V.RN?OS.9I`
	defb 033h,0fdh,043h,066h,04eh,06ah,03eh,066h,04eh,04dh,05ch,06ah,06ah,06ah,06ah,06ah	; a8a8  3.CfNj>fNM\jjjjj
	defb 06ah,06ah,000h,0fdh,0d6h,064h,066h,04ah,038h,06ah,08ch,040h,051h,03dh,04eh,030h	; a8b8  jj...dfJ8j.@Q=N0
	defb 0fdh,0ffh,043h,043h,053h,033h,042h,03bh,044h,04bh,04eh,052h,089h,030h,0fdh,0ffh	; a8c8  ..CCS3B.DKNR.0..
	defb 04dh,043h,064h,08ch,033h,065h,049h,045h,052h,0fdh,03ah,03bh,085h,066h,04fh,06ah	; a8d8  MCd.3eIER.:..fOj
	defb 04eh,060h,066h,03fh,051h,00fh,0ffh,03ah,061h,07fh,04dh,03ch,06ah,065h,049h,045h	; a8e8  N`f?Q..:a.M<jeIE
	defb 052h,044h,03bh,055h,08ch,046h,030h,0fdh,03eh,063h,03bh,04fh,06ah,006h,065h,061h	; a8f8  RD.U.F0.>c.Oj.ea
	defb 06ah,06ah,06ah,06ah,06ah,06ah,06ah,06ah,000h,0fdh,044h,045h,03ah,082h,058h,045h	; a908  jjjjjjjj..DE:.XE
	defb 038h,03ch,030h,0fdh,0ffh,043h,058h,039h,049h,06ah,043h,058h,039h,049h,034h,034h	; a918  8<0..CX9IjCX9I44
	defb 0fdh,0ffh,097h,041h,049h,04ah,06ah,045h,036h,03bh,04eh,06ah,009h,04bh,083h,08ch	; a928  ...AIJjE6.Nj.K..
	defb 004h,046h,0fdh,053h,085h,05bh,04ch,052h,054h,04dh,053h,06ah,06ah,06ah,06ah,06ah	; a938  .F.S.[LRTMSjjjjj
	defb 06ah,06ah,06ah,000h,0fdh,03eh,051h,03dh,044h,058h,052h,06ah,05fh,03ch,04eh,03fh	; a948  jjj..>Q=DXRj_<N?
	defb 049h,04dh,0fdh,040h,05bh,04ch,03bh,058h,045h,049h,030h,0ffh,065h,063h,065h,063h	; a958  IM.@[L.XEI0.ecec
	defb 053h,033h,043h,039h,03fh,042h,066h,061h,038h,041h,035h,0fdh,03ch,04ah,049h,03eh	; a968  S3C9?Bfa8A5.<JI>
	defb 046h,096h,041h,06ah,042h,03bh,044h,04bh,052h,04ah,03fh,04fh,000h,0fdh,03ah,085h	; a978  F.AjB.DKRJ?O..:.
	defb 04dh,035h,06ah,04bh,041h,039h,04ch,03bh,062h,052h,089h,030h,0fdh,0ffh,043h,052h	; a988  M5jKA9L.bR.0..CR
	defb 03ch,03dh,053h,033h,055h,085h,066h,042h,03bh,03fh,066h,052h,0fdh,043h,03ch,03bh	; a998  <=S3U.fB.?fR.C<.
	defb 045h,04bh,06ah,04eh,066h,089h,030h,055h,056h,056h,056h,0ffh,03ch,0d5h,0d5h,039h	; a9a8  EKjNf.0UVVV.<..9
	defb 06ah,040h,059h,033h,0fdh,04eh,04fh,004h,052h,043h,05ch,061h,03ch,049h,039h,04ch	; a9b8  j@Y3.NO.RC\a<I9L
	defb 045h,039h,04ch,062h,00fh,0ffh,055h,060h,03bh,08dh,04ah,040h,066h,053h,06ah,03bh	; a9c8  E9Lb..U`..J@fSj.
	defb 03fh,07fh,08ch,046h,03fh,00fh,0fdh,03bh,058h,04eh,060h,06ah,08dh,061h,066h,041h	; a9d8  ?..F?...XN`j.afA
	defb 04dh,047h,039h,04dh,08ch,06ah,06ah,000h,0fdh,03eh,04dh,041h,08ch,046h,030h,0fdh	; a9e8  MG9M.jj..>MA.F0.
	defb 0ffh,040h,049h,04eh,041h,04ch,06ah,047h,058h,03bh,06ah,03ah,0d3h,004h,04dh,089h	; a9f8  .@INALjGX.j:..M.
	defb 042h,08dh,0fdh,03ah,03bh,07fh,06ah,03ah,063h,093h,06ah,045h,03ah,065h,047h,04eh	; aa08  B..:..j:c.jE:eGN
	defb 052h,044h,030h,000h,0fdh,044h,03ah,06ah,03bh,039h,045h,038h,04fh,033h,043h,043h	; aa18  RD0..D:j.9E8O3CC
	defb 08ch,041h,060h,048h,03ch,0fdh,0ffh,043h,043h,053h,033h,03ah,0d3h,004h,04dh,089h	; aa28  .A`H<..CCS3:..M.
	defb 05fh,030h,0fdh,0ffh,043h,043h,053h,033h,03ah,0d3h,004h,04dh,089h,05fh,030h,0fdh	; aa38  _0..CCS3:..M._0.
	defb 065h,062h,03bh,05ah,045h,07fh,06ah,03eh,03eh,03bh,03fh,060h,033h,06ah,06ah,06ah	; aa48  eb.ZE.j>>.?`3jjj
	defb 000h,0fdh,05ah,045h,05fh,042h,081h,046h,061h,035h,06ah,05ch,039h,04ch,03bh,040h	; aa58  ..ZE_B.Fa5j\9L.@
	defb 04eh,030h,0fdh,0ffh,03dh,03bh,043h,04ah,036h,004h,066h,0fdh,03eh,051h,03dh,044h	; aa68  N0..=.CJ6.f.>Q=D
	defb 058h,039h,04ch,06ah,05fh,066h,08ch,06dh,039h,030h,0ffh,03ah,060h,033h,03fh,065h	; aa78  X9Lj_f.m90.:`3?e
	defb 03bh,03bh,03eh,066h,04eh,052h,043h,039h,0fdh,05bh,064h,066h,08ch,05ch,06ah,049h	; aa88  ..>fNRC9.[df.\jI
	defb 096h,04ch,05eh,040h,04eh,044h,03bh,05fh,030h,000h,0fdh,03ch,055h,055h,055h,055h	; aa98  .L^@ND._0..<UUUU
	defb 055h,034h,034h,0fdh,0ffh,05ah,04eh,045h,03bh,06ah,03ah,03bh,052h,06ah,03fh,087h	; aaa8  U44..ZNE.j:.Rj?.
	defb 07fh,033h,0fdh,043h,043h,064h,052h,06ah,046h,040h,058h,035h,06ah,06ah,06ah,06ah	; aab8  .3.CCdRjF@X5jjjj
	defb 06ah,06ah,06ah,000h,0fdh,055h,040h,050h,042h,04ch,05eh,041h,087h,034h,034h,034h	; aac8  jjj..U@PBL^A.444
	defb 0fdh,03dh,03bh,043h,04ah,036h,066h,034h,034h,040h,059h,04dh,034h,034h,034h,06ah	; aad8  .=.CJ6f44@YM444j
	defb 06ah,000h,0fdh,093h,043h,066h,093h,043h,066h,06ah,045h,049h,03bh,05fh,004h,002h	; aae8  j...Cf.CfjEI._..
	defb 0fdh,0ffh,065h,049h,045h,052h,06ah,03fh,063h,039h,04ch,0fdh,093h,061h,093h,061h	; aaf8  ..eIERj?c9L..a.a
	defb 052h,06ah,043h,03ch,053h,06ah,089h,03fh,060h,033h,06ah,06ah,000h,0fdh,03ah,04eh	; ab08  RjC<Sj.?`3jj..:N
	defb 049h,04eh,066h,03fh,0fdh,03ah,03bh,04ch,04fh,06ah,045h,04eh,03bh,065h,05fh,030h	; ab18  INf?.:.LOjEN.e_0
	defb 0ffh,043h,043h,053h,033h,057h,04ch,062h,08ch,046h,030h,0fdh,0ffh,01eh,017h,002h	; ab28  .CCS3WLb.F0.....
	defb 03fh,065h,03bh,03bh,06ah,051h,004h,04ah,036h,066h,002h,0fdh,01eh,017h,002h,043h	; ab38  ?e..jQ.J6f.....C
	defb 004h,055h,066h,046h,062h,087h,06dh,002h,06ah,06ah,06ah,06ah,000h,0fdh,01eh,017h	; ab48  .UfFb.m.jjjj....
	defb 002h,053h,04eh,08ah,05ch,08ch,062h,087h,06dh,002h,002h,0fdh,0ffh,047h,066h,045h	; ab58  .SN.\.b.m....GfE
	defb 036h,07fh,06ah,03bh,062h,03fh,060h,06ah,040h,035h,04bh,042h,04ch,030h,0fdh,0ffh	; ab68  6.j.b?`j@5KBL0..
	defb 05dh,042h,049h,06ah,046h,053h,089h,04fh,0fdh,03eh,04dh,043h,049h,04ah,052h,06ah	; ab78  ]BIjFS.O.>MCIJRj
	defb 045h,047h,066h,07fh,06ah,03ah,04bh,03bh,065h,0ffh,059h,086h,07fh,06ah,054h,04bh	; ab88  EGf.j:K.e.Y..jTK
	defb 05fh,03ch,04eh,052h,00fh,0fdh,094h,004h,062h,08ch,06ah,05fh,042h,063h,093h,06ah	; ab98  _<NR....b.j_Bc.j
	defb 05ch,039h,04ch,039h,04ch,0ffh,065h,063h,065h,063h,06ah,049h,066h,042h,066h,049h	; aba8  \9L9L.ececjIfBfI
	defb 03bh,053h,033h,0fdh,087h,066h,085h,066h,059h,04dh,03ch,052h,06ah,06ah,06ah,06ah	; abb8  .S3..f.fYM<Rjjjj
	defb 06ah,06ah,06ah,06ah,000h,0fdh,03eh,041h,04ah,04fh,06ah,05dh,039h,04ch,040h,058h	; abc8  jjjj..>AJOj]9L@X
	defb 045h,049h,030h,0fdh,0ffh,049h,03bh,04ah,05fh,03ch,033h,03fh,05bh,060h,058h,066h	; abd8  EI0..I.J_<3?[`Xf
	defb 053h,06ah,0fdh,044h,040h,04fh,06ah,03bh,039h,04ch,045h,058h,03bh,058h,045h,049h	; abe8  Sj.D@Oj.9LEX.XEI
	defb 030h,0ffh,049h,03bh,04ah,05fh,03ch,033h,043h,043h,04fh,0fdh,093h,062h,049h,066h	; abf8  0.I.J_<3CCO..bIf
	defb 06ah,04dh,03bh,03ch,05ch,052h,07fh,06ah,03ah,061h,058h,046h,000h,0fdh,043h,063h	; ac08  jM.<\R.j:aXF..Cc
	defb 053h,033h,03bh,039h,049h,03bh,0fdh,04eh,066h,04eh,052h,08ch,06ah,03ah,061h,058h	; ac18  S3.9I..NfNR.j:aX
	defb 045h,038h,03ch,03fh,00fh,0ffh,03dh,03bh,043h,06ah,04dh,03bh,03ch,05dh,04bh,07fh	; ac28  E8<?..=.CjM.<]K.
	defb 0fdh,03bh,062h,053h,086h,089h,042h,08dh,033h,045h,060h,04eh,03bh,03fh,00fh,0ffh	; ac38  ..bS..B.3E`N.?..
	defb 048h,066h,04ah,038h,03ch,052h,04bh,058h,0fdh,058h,085h,06dh,066h,049h,06ah,05fh	; ac48  HfJ8<RKX.X.mfIj_
	defb 030h,0ffh,048h,066h,04ah,038h,03ch,052h,04bh,058h,0fdh,058h,085h,06dh,066h,049h	; ac58  0.HfJ8<RKX.X.mfI
	defb 06ah,05fh,030h,06ah,06ah,06ah,06ah,06ah,06ah,06ah,06ah,000h,0fdh,095h,08dh,03ch	; ac68  j_0jjjjjjjj....<
	defb 06ah,08ch,05ch,033h,049h,096h,04ch,03bh,03fh,04eh,03bh,00fh,0fdh,0ffh,048h,066h	; ac78  j.\3I.L.?N....Hf
	defb 04ah,038h,03ch,052h,04bh,058h,0fdh,043h,064h,066h,094h,03ah,06ah,05fh,030h,06ah	; ac88  J8<RKX.Cdf.:j_0j
	defb 06ah,06ah,06ah,06ah,06ah,06ah,06ah,000h,0fdh,03ah,04eh,049h,039h,04ch,033h,03ch	; ac98  jjjjjjj..:NI9L3<
	defb 055h,066h,0fdh,03fh,065h,03bh,03bh,065h,051h,030h,0ffh,065h,045h,053h,033h,048h	; aca8  Uf.?e..eQ0.eES3H
	defb 066h,04ah,038h,03ch,085h,036h,030h,0fdh,047h,03fh,03bh,085h,037h,03ch,052h,06ah	; acb8  fJ8<.60.G?..7<Rj
	defb 094h,085h,038h,035h,06ah,06ah,06ah,06ah,000h,0fdh,04bh,058h,04fh,06ah,046h,062h	; acc8  ..85jjjj..KXOjFb
	defb 043h,04dh,07fh,06ah,05eh,05bh,04eh,066h,085h,036h,0fdh,08dh,03ch,089h,051h,00fh	; acd8  CM.j^[Nf.6..<.Q.
	defb 06ah,06ah,06ah,06ah,06ah,06ah,06ah,06ah,06ah,06ah,06ah,000h,0fdh,065h,045h,052h	; ace8  jjjjjjjjjjj..eER
	defb 06ah,04bh,058h,04fh,06ah,04eh,060h,066h,03fh,051h,00fh,0fdh,0ffh,048h,066h,04ah	; acf8  jKXOjN`f?Q...HfJ
	defb 038h,03ch,052h,04bh,058h,0fdh,085h,036h,051h,039h,04dh,06ah,05fh,030h,0ffh,048h	; ad08  8<RKX..6Q9Mj_0.H
	defb 066h,04ah,038h,03ch,052h,04bh,058h,0fdh,085h,036h,051h,039h,04dh,06ah,05fh,030h	; ad18  fJ8<RKX..6Q9Mj_0
	defb 06ah,06ah,06ah,06ah,06ah,06ah,06ah,06ah,000h,0fdh,065h,062h,03bh,06ah,05ah,045h	; ad28  jjjjjjjj..eb.jZE
	defb 07fh,033h,03eh,03eh,03bh,03fh,060h,0fdh,053h,03dh,049h,049h,040h,035h,06ah,05ch	; ad38  .3>>.?`.S=II@5j\
	defb 039h,04ch,03bh,039h,04ch,030h,0ffh,048h,066h,04ah,038h,03ch,052h,06ah,094h,066h	; ad48  9L.9L0.HfJ8<Rj.f
	defb 094h,066h,053h,0fdh,046h,083h,03bh,052h,05fh,030h,03ah,03ah,034h,034h,06ah,06ah	; ad58  .fS.F..R_0::44jj
	defb 06ah,06ah,06ah,06ah,000h,0fdh,03eh,05ch,03bh,089h,046h,089h,042h,08ch,05ch,0fdh	; ad68  jjjj..>\..F.B.\.
	defb 045h,04dh,045h,04dh,06ah,05fh,030h,0ffh,03ah,060h,033h,094h,004h,062h,06ah,04eh	; ad78  EMEMj_0.:`3..bjN
	defb 066h,03fh,05ch,039h,04ch,0fdh,03bh,039h,049h,03bh,06ah,08dh,03ch,046h,062h,052h	; ad88  f?\9L..9I.j.<FbR
	defb 00fh,0ffh,094h,004h,062h,04dh,06ah,05dh,045h,052h,059h,035h,0fdh,043h,03ch,03fh	; ad98  ....bMj]ERY5.C<?
	defb 066h,06ah,045h,04ch,03ah,082h,062h,065h,030h,0ffh,044h,039h,040h,053h,033h,03ah	; ada8  fjEL:.be0.D9@S3:
	defb 061h,07fh,04dh,03ch,05fh,004h,066h,030h,0fdh,0ffh,03eh,03eh,033h,043h,063h,08ch	; adb8  a.M<_.f0..>>3Cc.
	defb 06ah,049h,046h,03fh,039h,049h,05fh,004h,066h,030h,0fdh,065h,062h,03bh,043h,04dh	; adc8  jIF?9I_.f0.eb.CM
	defb 046h,062h,06ah,064h,097h,039h,04dh,053h,06ah,06ah,06ah,000h,0fdh,085h,066h,062h	; add8  Fbjd.9MSjjj...fb
	defb 03bh,052h,06ah,04ch,040h,089h,05fh,004h,066h,030h,0fdh,03ch,08ch,035h,06ah,049h	; ade8  .RjL@._.f0.<.5jI
	defb 049h,040h,03eh,039h,04ch,06ah,06ah,06ah,06ah,06ah,06ah,000h,0fdh,046h,059h,089h	; adf8  I@>9Ljjjjjj..FY.
	defb 07fh,065h,06ah,04fh,06ah,095h,04ah,043h,066h,08ch,0fdh,05dh,063h,093h,06ah,03bh	; ae08  .ejOj.JCf..]c.j.
	defb 03bh,04dh,06ah,03eh,05ch,03ch,05fh,004h,066h,030h,06ah,000h,0fdh,048h,03ch,048h	; ae18  .Mj>\<_.f0j..H<H
	defb 03ch,033h,05dh,045h,052h,059h,052h,06ah,03eh,063h,03bh,04fh,0fdh,05ah,045h,05fh	; ae28  <3]ERYRj>c.O.ZE_
	defb 042h,081h,046h,061h,035h,06ah,03ah,082h,062h,05fh,004h,066h,030h,0ffh,03eh,03bh	; ae38  B.Fa5j:.b_.f0.>.
	defb 060h,053h,033h,03ah,062h,043h,004h,062h,053h,0fdh,089h,05bh,04eh,066h,089h,05fh	; ae48  `S3:bC.bS..[Nf._
	defb 004h,066h,0ffh,056h,066h,04eh,06ah,064h,097h,039h,04dh,07fh,033h,03eh,03bh,060h	; ae58  .f.VfNjd.9M.3>.`
	defb 052h,03bh,03dh,052h,0fdh,03bh,08dh,06ah,035h,06ah,043h,065h,045h,04ch,045h,058h	; ae68  R.=R...j5jCeELEX
	defb 039h,049h,05fh,004h,066h,000h,0fdh,03eh,03fh,082h,08ch,052h,08dh,07fh,06ah,03fh	; ae78  9I_.f..>?..R..j?
	defb 065h,03bh,04ch,033h,0fdh,045h,04fh,048h,03ch,089h,05fh,004h,066h,0ffh,044h,04ch	; ae88  e.L3.EOH<._.f.DL
	defb 00fh,03bh,04ah,093h,066h,0fdh,046h,042h,096h,04eh,052h,053h,033h,089h,063h,08ch	; ae98  ..J.f.FB.NRS3.c.
	defb 045h,038h,03ch,00fh,0ffh,05dh,03ah,033h,093h,04eh,04eh,08ch,05ch,06ah,049h,096h	; aea8  E8<..]:3.NN.\jI.
	defb 04ch,03bh,040h,04eh,030h,0fdh,04dh,043h,064h,08ch,033h,03ch,04ah,052h,03eh,04dh	; aeb8  L.@N0.MCd.3<JR>M
	defb 03ch,04dh,053h,06ah,06ah,06ah,000h,0fdh,03eh,063h,05fh,061h,06ah,046h,042h,096h	; aec8  <MSjjj..>c_ajFB.
	defb 089h,088h,030h,0fdh,0ffh,03ah,04fh,040h,053h,033h,048h,066h,04ah,05fh,03ch,05fh	; aed8  ..0..:O@S3HfJ_<_
	defb 061h,0fdh,046h,042h,096h,089h,088h,030h,0ffh,058h,049h,040h,04ch,051h,030h,0fdh	; aee8  a.FB...0.XI@LQ0.
	defb 0ffh,05fh,041h,06ah,043h,066h,04eh,04dh,043h,064h,058h,08ch,06ah,040h,049h,065h	; aef8  ._AjCfNMCdX.j@Ie
	defb 051h,0fdh,05bh,064h,066h,06ah,08ch,05ch,06ah,049h,096h,04ch,039h,04ch,030h,0ffh	; af08  Q.[dfj.\jI.L9L0.
	defb 03ah,03bh,04dh,053h,034h,034h,034h,0fdh,0ffh,03bh,052h,04ah,059h,085h,03fh,045h	; af18  :.MS444...RJY.?E
	defb 033h,043h,03bh,047h,05fh,03eh,04dh,05bh,033h,0fdh,093h,04eh,04eh,035h,05dh,062h	; af28  3C.G_>M[3..NN5]b
	defb 03fh,060h,033h,06ah,06ah,06ah,06ah,06ah,06ah,06ah,000h,0fdh,03bh,058h,046h,081h	; af38  ?`3jjjjjjj...XF.
	defb 065h,049h,045h,04dh,03dh,039h,04ah,045h,05fh,03ch,030h,0fdh,0ffh,046h,042h,096h	; af48  eIEM=9JE_<0..FB.
	defb 06ah,043h,048h,0fdh,047h,03bh,05bh,03bh,052h,06ah,059h,04eh,05ch,04dh,08ch,03ah	; af58  jCH.G.[.RjYN\M.:
	defb 062h,030h,0ffh,065h,049h,045h,053h,033h,085h,036h,066h,081h,062h,052h,0fdh,048h	; af68  b0.eIES3.6f.bR.H
	defb 041h,060h,04ch,046h,06ah,04dh,06ah,03bh,065h,063h,062h,06ah,03eh,04dh,043h,000h	; af78  A`LFjMj.ecbj>MC.
	defb 0fdh,046h,042h,096h,06ah,043h,048h,0fdh,047h,03bh,05bh,03bh,052h,06ah,059h,04eh	; af88  .FB.jCH.G.[.RjYN
	defb 05ch,04dh,08ch,03ah,062h,030h,06ah,06ah,000h,0fdh,03ah,049h,058h,043h,048h,0fdh	; af98  \M.:b0jj..:IXCH.
	defb 064h,097h,039h,04dh,052h,06ah,085h,036h,041h,04ch,066h,06ah,08ch,03ah,062h,030h	; afa8  d.9MRj.6ALfj.:b0
	defb 0ffh,03ah,004h,03ah,033h,043h,066h,04eh,045h,083h,04dh,0fdh,05dh,039h,04ch,060h	; afb8  .:.:3CfNE.M.]9L`
	defb 066h,051h,004h,04eh,002h,06ah,06ah,06ah,06ah,06ah,06ah,06ah,000h,0fdh,03eh,039h	; afc8  fQ.N.jjjjjjj..>9
	defb 002h,03fh,065h,03bh,03bh,051h,004h,04ah,036h,066h,002h,0fdh,03bh,039h,045h,038h	; afd8  .?e..Q.J6f...9E8
	defb 04fh,048h,043h,052h,06ah,06ah,06ah,06ah,06ah,06ah,06ah,06ah,000h,0fdh,05dh,045h	; afe8  OHCRjjjjjjjj..]E
	defb 052h,040h,052h,045h,049h,08ch,033h,0fdh,03ah,03bh,035h,06ah,03fh,049h,060h,04eh	; aff8  R@REI.3.:.5j?I`N
	defb 03bh,03fh,03bh,00fh,0ffh,045h,038h,03ch,051h,066h,06ah,049h,04ah,05dh,046h,041h	; b008  .?...E8<QfjIJ]FA
	defb 033h,0fdh,07fh,041h,04eh,061h,07fh,049h,045h,030h,06ah,06ah,06ah,06ah,06ah,06ah	; b018  3..ANa.IE0jjjjjj
	defb 06ah,06ah,000h,0fdh,03dh,039h,04ah,048h,055h,04dh,093h,03fh,061h,05dh,039h,04ch	; b028  jj..=9JHUM.?a]9L
	defb 053h,0fdh,03bh,03fh,066h,05fh,030h,0ffh,055h,06bh,066h,049h,046h,04ch,06ch,039h	; b038  S..?f_0.UkfIFLl9
	defb 041h,04eh,0fdh,05fh,062h,052h,085h,036h,066h,081h,062h,08ch,033h,06ah,06ah,06ah	; b048  AN._bR.6f.b.3jjj
	defb 06ah,06ah,06ah,000h,0fdh,040h,059h,035h,06ah,089h,040h,045h,05bh,049h,03bh,030h	; b058  jjj..@Y5j.@E[I.0
	defb 0fdh,0ffh,04fh,057h,066h,04fh,033h,048h,004h,0d5h,060h,066h,08dh,039h,04ch,05eh	; b068  ..OWfO3H..`f.9L^
	defb 03ch,0fdh,055h,06bh,066h,040h,004h,04eh,04dh,043h,07fh,03ah,062h,066h,089h,039h	; b078  <.Ukf@.NMC.:bf.9
	defb 04ch,00fh,000h,0fdh,03bh,039h,04ch,059h,049h,03bh,04eh,03ah,002h,0fdh,0ffh,043h	; b088  L....9LYI.N:...C
	defb 052h,085h,036h,066h,081h,062h,053h,033h,0fdh,03eh,04dh,043h,093h,03fh,061h,08ch	; b098  R.6f.bS3.>MC.?a.
	defb 033h,06ah,06ah,06ah,06ah,06ah,06ah,06ah,06ah,000h,0fdh,059h,066h,04eh,03ch,03dh	; b0a8  3jjjjjjjj..YfN<=
	defb 04ch,03bh,062h,03fh,060h,033h,0fdh,040h,035h,04bh,042h,062h,066h,089h,05fh,030h	; b0b8  L.b?`3.@5KBbf._0
	defb 0ffh,043h,052h,085h,036h,066h,081h,062h,053h,033h,0fdh,03eh,04dh,043h,093h,03fh	; b0c8  .CR.6f.bS3.>MC.?
	defb 061h,08ch,033h,06ah,06ah,06ah,06ah,06ah,06ah,06ah,06ah,000h,0fdh,059h,066h,04eh	; b0d8  a.3jjjjjjjj..YfN
	defb 03ch,03dh,04ch,03bh,062h,03fh,060h,033h,0fdh,040h,035h,04bh,042h,062h,066h,089h	; b0e8  <=L.b?`3.@5KBbf.
	defb 05fh,030h,06ah,06ah,06ah,06ah,06ah,06ah,06ah,000h,0fdh,048h,03ch,089h,002h,0fdh	; b0f8  _0jjjjjjj..H<...
	defb 043h,052h,05bh,064h,066h,035h,05ch,039h,04ch,05eh,042h,093h,05fh,03bh,030h,0ffh	; b108  CR[df5\9L^B._.0.
	defb 043h,052h,044h,040h,04fh,053h,033h,03eh,048h,064h,045h,03bh,0fdh,042h,066h,040h	; b118  CRD@OS3>HdE..Bf@
	defb 037h,03ch,085h,038h,07fh,03ah,062h,088h,030h,0ffh,043h,052h,044h,040h,04fh,053h	; b128  7<.8.:b.0.CRD@OS
	defb 033h,03eh,048h,064h,045h,03bh,0fdh,042h,066h,040h,037h,03ch,085h,038h,07fh,03ah	; b138  3>HdE..Bf@7<.8.:
	defb 062h,088h,030h,06ah,06ah,06ah,06ah,000h,0fdh,095h,08dh,03ch,035h,049h,096h,04ch	; b148  b.0jjjj....<5I.L
	defb 033h,0fdh,04ah,03fh,060h,035h,04bh,042h,04ch,05eh,042h,002h,0ffh,058h,039h,033h	; b158  3.J?`5KBL^B..X93
	defb 05eh,039h,041h,061h,045h,04ch,039h,04ch,041h,063h,030h,0fdh,0ffh,03dh,03bh,043h	; b168  ^9AaEL9LAc0..=.C
	defb 04dh,03bh,03ch,05dh,04bh,07fh,033h,045h,066h,04fh,037h,03ch,0fdh,045h,049h,060h	; b178  M.<]K.3EfO7<.EI`
	defb 045h,03bh,07fh,033h,045h,060h,04eh,03bh,03fh,00fh,06ah,06ah,06ah,000h,0fdh,058h	; b188  E..3E`N.?.jjj..X
	defb 039h,033h,095h,08dh,03ch,08ch,05ch,049h,096h,04ch,033h,0fdh,05eh,039h,041h,061h	; b198  93..<.\I.L3.^9Aa
	defb 045h,04ch,039h,04ch,041h,063h,030h,0ffh,08ch,056h,08ch,056h,08ch,056h,08ch,056h	; b1a8  EL9LAc0..V.V.V.V
	defb 030h,0fdh,0ffh,08ch,056h,08ch,056h,030h,03eh,051h,004h,04ah,036h,066h,0fdh,053h	; b1b8  0...V.V0>Q.J6f.S
	defb 03dh,049h,049h,040h,06ah,03ah,082h,062h,03fh,060h,033h,06ah,06ah,06ah,06ah,000h	; b1c8  =II@j:.b?`3jjjj.
	defb 0fdh,097h,041h,052h,06ah,042h,066h,040h,037h,03ch,084h,03bh,061h,038h,03ch,04fh	; b1d8  ..ARjBf@7<..a8<O
	defb 0fdh,04eh,039h,04ch,041h,066h,04eh,03bh,00fh,0ffh,03eh,04dh,043h,052h,043h,00fh	; b1e8  .N9LAfN...>MCRC.
	defb 044h,03ah,06ah,045h,060h,04eh,03bh,051h,030h,0fdh,048h,063h,05fh,061h,065h,049h	; b1f8  D:jE`N.Q0.Hc_aeI
	defb 045h,04dh,033h,06ah,06ah,06ah,06ah,06ah,06ah,06ah,000h,0fdh,03dh,03bh,07fh,04fh	; b208  EM3jjjjjjj..=..O
	defb 08ch,05ch,06ah,03bh,03fh,04eh,03bh,03fh,00fh,0fdh,0ffh,043h,043h,053h,033h,0fdh	; b218  .\j.?N.?...CCS3.
	defb 03ah,060h,045h,05dh,058h,049h,03bh,044h,052h,06ah,06ah,06ah,06ah,06ah,06ah,06ah	; b228  :`E]XI.DRjjjjjjj
	defb 000h,0fdh,054h,059h,04bh,042h,066h,040h,037h,03ch,085h,038h,089h,030h,0fdh,0ffh	; b238  ..TYKBf@7<.8.0..
	defb 043h,043h,053h,033h,0fdh,03ah,060h,045h,05dh,058h,049h,03bh,044h,052h,06ah,06ah	; b248  CCS3.:`E]XI.DRjj
	defb 06ah,06ah,06ah,06ah,06ah,000h,0fdh,054h,059h,04bh,042h,066h,040h,037h,03ch,085h	; b258  jjjjj..TYKBf@7<.
	defb 038h,089h,030h,0fdh,04dh,043h,064h,08ch,040h,059h,093h,004h,085h,066h,00fh,0ffh	; b268  8.0.MCd.@Y...f..
	defb 053h,05dh,041h,06ah,04fh,057h,066h,04fh,06ah,03fh,03dh,039h,04ch,033h,0fdh,03fh	; b278  S]AjOWfOj?=9L3.?
	defb 03ah,04ah,036h,066h,04dh,0fdh,086h,043h,086h,043h,06ah,045h,049h,03bh,05fh,004h	; b288  :J6fM..C.CjEI._.
	defb 030h,0ffh,043h,05ah,046h,05bh,05bh,002h,0fdh,04dh,03ch,04dh,03ch,06ah,043h,043h	; b298  0.CZF[[..M<M<jCC
	defb 058h,08ch,040h,03eh,039h,049h,04eh,030h,06ah,000h,0fdh,05ah,089h,04eh,04ch,03bh	; b2a8  X.@>9IN0j..Z.NL.
	defb 043h,03ch,053h,06ah,05dh,05bh,04ch,033h,0fdh,065h,045h,052h,06ah,04bh,058h,04fh	; b2b8  C<Sj][L3.eERjKXO
	defb 04eh,063h,002h,06ah,06ah,06ah,06ah,06ah,06ah,000h,0fdh,065h,045h,04dh,06ah,03bh	; b2c8  Nc.jjjjjj..eEMj.
	defb 039h,045h,038h,04fh,033h,0fdh,047h,03fh,03bh,035h,06ah,045h,053h,03bh,06ah,045h	; b2d8  9E8O3.G?.5jES.jE
	defb 05fh,03ch,088h,030h,0ffh,065h,063h,065h,063h,06ah,049h,066h,042h,066h,049h,03bh	; b2e8  _<.0.ececjIfBfI.
	defb 053h,033h,0fdh,059h,03fh,03bh,052h,04ah,04fh,033h,06ah,06ah,06ah,06ah,06ah,06ah	; b2f8  S3.Y?.RJO3jjjjjj
	defb 06ah,06ah,06ah,000h,0fdh,045h,060h,063h,084h,062h,095h,066h,05bh,03bh,035h,0fdh	; b308  jjj..E`c.b.f[.5.
	defb 053h,039h,042h,066h,06ah,045h,058h,045h,049h,030h,0ffh,064h,097h,039h,04dh,04fh	; b318  S9BfjEXEI0.d.9MO
	defb 05ch,0fdh,03ah,03bh,07fh,06ah,03ah,062h,052h,089h,05fh,030h,0ffh,064h,097h,039h	; b328  \.:..j:bR._0.d.9
	defb 04dh,04fh,05ch,0fdh,03ah,03bh,07fh,06ah,03ah,062h,052h,089h,05fh,030h,06ah,06ah	; b338  MO\.:..j:bR._0jj
	defb 06ah,06ah,06ah,06ah,000h,0fdh,03dh,03bh,043h,04ah,036h,066h,0fdh,093h,04eh,04eh	; b348  jjjj..=.CJ6f..NN
	defb 03ah,082h,062h,051h,030h,0ffh,089h,03bh,04fh,057h,066h,04ch,03bh,043h,041h,06ah	; b358  :.bQ0...OWfL.CAj
	defb 093h,066h,084h,004h,03bh,002h,0fdh,0ffh,089h,03bh,04fh,057h,066h,04ch,03bh,043h	; b368  .f........OWfL.C
	defb 041h,06ah,093h,066h,084h,004h,03bh,002h,0fdh,05ah,045h,05fh,042h,081h,046h,061h	; b378  Aj.f.....ZE_B.Fa
	defb 06ah,093h,066h,084h,004h,03bh,002h,0ffh,041h,046h,066h,034h,034h,041h,046h,066h	; b388  j.f.....AFf44AFf
	defb 034h,034h,034h,0fdh,0ffh,03ah,004h,03ah,034h,034h,04eh,066h,04ch,043h,039h,049h	; b398  444..:.:44NfLC9I
	defb 034h,034h,034h,0fdh,064h,097h,039h,04dh,052h,06ah,03ah,049h,058h,04fh,06ah,06ah	; b3a8  444.d.9MRj:IXOjj
	defb 06ah,06ah,06ah,06ah,000h,0fdh,051h,085h,035h,06ah,006h,0d7h,066h,0fdh,045h,05bh	; b3b8  jjjj..Q.5j..f.E[
	defb 065h,046h,063h,04ah,058h,039h,049h,05fh,03eh,034h,034h,034h,06ah,06ah,000h,0fdh	; b3c8  eFcJX9I_>444jj..
	defb 03ah,060h,045h,05dh,058h,049h,03bh,044h,04fh,0fdh,03eh,043h,060h,063h,04ah,058h	; b3d8  :`E]XI.DO.>C`cJX
	defb 03ch,05fh,03eh,034h,034h,034h,06ah,06ah,06ah,06ah,000h,0fdh,03ah,039h,002h,00fh	; b3e8  <_>444jjjj..:9..
	defb 05ch,045h,03fh,045h,04ch,06ah,040h,059h,0fdh,03bh,058h,052h,053h,04eh,045h,06ah	; b3f8  \E?ELj@Y..XRSNEj
	defb 040h,03bh,04ch,049h,00fh,06ah,06ah,06ah,06ah,000h,0fdh,05bh,064h,066h,035h,06ah	; b408  @.LI.jjjj..[df5j
	defb 03ah,082h,062h,03fh,060h,0fdh,04eh,03bh,045h,038h,04fh,06ah,045h,04dh,03bh,04ch	; b418  :.b?`.N.E8OjEM.L
	defb 051h,030h,0ffh,045h,066h,04fh,037h,03ch,045h,036h,07fh,0fdh,03bh,062h,060h,045h	; b428  Q0.EfO7<E6...b`E
	defb 03bh,088h,030h,0ffh,045h,066h,04fh,037h,03ch,045h,036h,07fh,0fdh,03bh,062h,060h	; b438  ..0.EfO7<E6...b`
	defb 045h,03bh,088h,030h,06ah,06ah,06ah,06ah,06ah,06ah,06ah,06ah,06ah,000h,0fdh,093h	; b448  E..0jjjjjjjjj...
	defb 062h,049h,066h,035h,06ah,03ah,082h,062h,03fh,060h,033h,0fdh,04bh,03fh,058h,03dh	; b458  bIf5j:.b?`3.K?X=
	defb 04ch,041h,063h,002h,0ffh,064h,097h,039h,04dh,04fh,05ch,0fdh,081h,03bh,03bh,03bh	; b468  LAc..d.9MO\.....
	defb 066h,07fh,06ah,03ah,062h,052h,089h,05fh,030h,06ah,06ah,06ah,000h,0fdh,03eh,004h	; b478  f.j:bR._0jjj..>.
	defb 002h,03ah,04bh,041h,04eh,039h,04ch,040h,049h,087h,002h,0fdh,0ffh,03ah,03ch,002h	; b488  .:KAN9L@I....:<.
	defb 03ah,03ch,002h,03ah,03ch,002h,0fdh,03dh,03bh,043h,04ah,036h,004h,066h,06ah,049h	; b498  :<.:<..=.CJ6.fjI
	defb 046h,042h,04ch,041h,063h,004h,002h,0ffh,05fh,041h,05ch,058h,03ah,06ah,043h,066h	; b4a8  FBLAc..._A\X:jCf
	defb 04eh,04dh,043h,064h,058h,08ch,0fdh,040h,049h,05ch,066h,089h,030h,0ffh,05fh,041h	; b4b8  NMCdX..@I\f.0._A
	defb 05ch,058h,03ah,06ah,043h,066h,04eh,04dh,043h,064h,058h,08ch,0fdh,040h,049h,05ch	; b4c8  \X:jCfNMCdX..@I\
	defb 066h,089h,030h,06ah,06ah,06ah,06ah,06ah,06ah,06ah,06ah,06ah,06ah,000h,0fdh,043h	; b4d8  f.0jjjjjjjjjj..C
	defb 052h,06ah,085h,036h,066h,081h,062h,06ah,04dh,041h,044h,066h,052h,0fdh,053h,03dh	; b4e8  Rj.6f.bjMADfR.S=
	defb 049h,049h,040h,035h,06ah,03ah,082h,062h,03fh,060h,06ah,06ah,06ah,06ah,000h,0fdh	; b4f8  II@5j:.b?`jjjj..
	defb 07fh,066h,093h,039h,04ch,06ah,044h,03bh,083h,058h,08ch,0fdh,05eh,041h,052h,089h	; b508  .f.9LjD..X..^AR.
	defb 088h,002h,0ffh,03fh,03bh,07fh,066h,052h,06ah,057h,03ch,08ch,0fdh,047h,066h,045h	; b518  ...?..fRjW<..GfE
	defb 036h,035h,06ah,059h,049h,088h,002h,0ffh,064h,097h,039h,04dh,07fh,033h,05ah,060h	; b528  65jYI...d.9M.3Z`
	defb 052h,0fdh,054h,07fh,045h,056h,06ah,03ah,062h,03bh,04ch,03bh,039h,049h,05fh,030h	; b538  R.T.EVj:b.L.9I_0
	defb 0ffh,085h,036h,066h,081h,062h,052h,06ah,03eh,041h,04fh,0fdh,064h,097h,039h,04dh	; b548  ..6f.bRj>AO.d.9M
	defb 07fh,06ah,03bh,062h,088h,002h,0ffh,04ah,03fh,052h,06ah,03bh,04ah,093h,066h,03eh	; b558  .j.b...J?Rj.J.f>
	defb 041h,04fh,0fdh,040h,038h,089h,03bh,064h,097h,039h,04dh,07fh,06ah,03bh,062h,088h	; b568  AO.@8..d.9M.j.b.
	defb 002h,0ffh,055h,03ah,047h,04dh,06ah,056h,03dh,064h,03ah,06ah,048h,049h,05dh,088h	; b578  ..U:GMjV=d:jHI].
	defb 0fdh,052h,047h,05fh,080h,06ah,06ah,028h,01eh,024h,06ah,017h,010h,01fh,01fh,028h	; b588  .RG_.jj(.$j....(
	defb 00fh,0ffh,05fh,093h,063h,04ch,04dh,094h,08ch,04ch,06ah,085h,036h,085h,036h,085h	; b598  .._.cLM..Lj.6.6.
	defb 036h,004h,066h,0fdh,043h,043h,03fh,060h,044h,040h,056h,053h,06ah,03bh,03fh,047h	; b5a8  6.f.CC?`D@VSj.?G
	defb 04eh,03bh,088h,002h,0ffh,043h,066h,093h,066h,065h,039h,030h,085h,036h,066h,081h	; b5b8  N....Cf.fe90.6f.
	defb 062h,052h,03eh,03ch,085h,036h,0fdh,04bh,03ch,04ch,066h,03fh,041h,006h,083h,03ch	; b5c8  bR><.6.K<Lf?A..<
	defb 06ah,08ch,046h,030h,0ffh,03ah,03bh,06ah,03ah,05ah,06ah,03ah,097h,046h,030h,03eh	; b5d8  j.F0.:.j:Zj:.F0>
	defb 063h,052h,0fdh,042h,039h,04ch,066h,053h,033h,03ah,049h,058h,07fh,065h,062h,03bh	; b5e8  cR.B9LfS3:IX.eb.
	defb 043h,04dh,089h,002h,0ffh,057h,039h,057h,039h,057h,002h,065h,049h,045h,052h,06ah	; b5f8  CM...W9W9W.eIERj
	defb 046h,07fh,049h,035h,059h,04ch,0fdh,03bh,040h,04ch,06ah,043h,043h,035h,08ch,049h	; b608  F.I5YL..@LjCC5.I
	defb 05ch,052h,053h,033h,03bh,04eh,03bh,065h,0ffh	; b618  \RS3.N.e.

; ----------------------------------------------------------------------
; DATOS relleno_E1: Bytes FFh
;   0xb621..0xb800  (479 bytes)
DATA_relleno_E1:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b621  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b631  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b641  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b651  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b661  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b671  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b681  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b691  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6a1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6b1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6c1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6d1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6e1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6f1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b701  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b711  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b721  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b731  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b741  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b751  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b761  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b771  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b781  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b791  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7a1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7b1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7c1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7d1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7e1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7f1  ...............

; ----------------------------------------------------------------------
; DATOS casillas_de_adorno: Cincuenta casillas de 16 colores: el marco de la
;   clave y el emblema
;   0xb800..0xbe40  (1600 bytes)
DATA_casillas_de_adorno:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b800  ................................
	defb 000h,001h,011h,011h,000h,019h,09ch,0cch,001h,099h,099h,099h,019h,09bh,0bbh,0bbh,019h,0bbh,0bbh,0bbh,019h,0bbh,0bbh,0bbh,019h,0bbh,0bbh,0bbh,019h,0bbh,0bbh,0bbh	; b820  ................................
	defb 010h,000h,000h,000h,0c1h,000h,000h,000h,09ch,010h,000h,000h,099h,0c1h,000h,000h,0b9h,0cch,010h,000h,0bbh,09ch,0c1h,000h,0bbh,09ch,0cch,010h,0b9h,0cch,0c9h,0c1h	; b840  ................................
	defb 019h,0bbh,0bbh,0bbh,019h,0bbh,0bbh,0b9h,019h,09bh,0bbh,0bbh,001h,09bh,0bbh,0abh,001h,099h,0bbh,0aah,001h,09bh,0bbh,0bah,000h,019h,0bbh,0bbh,000h,001h,09bh,0bbh	; b860  ................................
	defb 09ch,0bah,0b9h,0c1h,0bbh,0aah,0b9h,091h,0bah,011h,0bbh,091h,0aah,01ah,0bbh,010h,0aah,01ah,0abh,010h,0aah,0aah,0a1h,000h,0aah,0aah,010h,000h,0aah,011h,000h,000h	; b880  ................................
	defb 000h,000h,000h,016h,000h,000h,000h,016h,000h,000h,001h,06ch,000h,000h,001h,06ch,000h,000h,016h,066h,000h,001h,077h,077h,000h,000h,011h,01ch,000h,000h,000h,01ch	; b8a0  ...........l...l...f..ww........
	defb 0c3h,081h,000h,000h,0c3h,081h,010h,000h,033h,088h,010h,000h,033h,088h,010h,000h,0c3h,088h,081h,000h,077h,077h,077h,010h,0c3h,011h,011h,000h,033h,031h,000h,000h	; b8c0  ........3...3.......www.....31..
	defb 000h,000h,001h,015h,000h,000h,001h,05ch,000h,000h,001h,0c3h,000h,000h,001h,033h,000h,000h,015h,055h,000h,000h,01ch,077h,000h,001h,0cch,031h,000h,000h,013h,033h	; b8e0  .......\.......3...U...w...1...3
	defb 0c3h,081h,000h,000h,033h,088h,010h,000h,035h,088h,010h,000h,058h,088h,010h,000h,088h,088h,081h,010h,077h,077h,073h,031h,011h,01ch,0c3h,010h,010h,001h,0c1h,000h	; b900  ....3...5...X.......wws1........
	defb 000h,001h,011h,016h,000h,000h,001h,066h,000h,000h,001h,066h,000h,000h,001h,067h,000h,000h,017h,077h,000h,000h,01ch,077h,000h,001h,0cch,031h,000h,000h,013h,033h	; b920  .......f...f...g...w...w...1...3
	defb 0c3h,081h,000h,000h,0c3h,038h,010h,000h,06ch,033h,010h,000h,086h,0c3h,010h,000h,088h,066h,081h,010h,077h,077h,073h,031h,011h,01ch,0c3h,010h,010h,001h,0c1h,000h	; b940  .....8..l3.......f..wws1........
	defb 011h,03ch,0c3h,031h,031h,033h,0cbh,033h,031h,01ch,0bbh,0bbh,0bbh,013h,0bbh,09bh,0bbh,0b1h,039h,09bh,0bbh,0b1h,039h,0bbh,0bbh,0b1h,0bbh,0bbh,0bbh,091h,09bh,0b9h	; b960  .<.113.31.........9...9.........
	defb 011h,011h,0cch,033h,0c1h,013h,03ch,0cbh,0cch,091h,0cbh,0bbh,0cch,0c9h,03bh,0bbh,0bbh,0b1h,0cbh,0bbh,0bch,0b9h,03bh,0bbh,0bbh,0bbh,019h,09bh,0bbh,0bbh,019h,099h	; b980  ...3..<.........................
	defb 099h,091h,039h,099h,099h,091h,011h,093h,0c3h,019h,033h,0c9h,0cch,03ch,0cch,0bch,0cbh,03ch,0bbh,0bbh,0bbh,03ch,0bbh,0bbh,0b9h,0cch,0bbh,0b9h,091h,01bh,0bbh,099h	; b9a0  ..9.......3..<...<...<..........
	defb 0bbh,0b1h,033h,011h,0b9h,09ch,0cch,0c1h,033h,013h,0bbh,0b1h,0c3h,01ch,0cbh,0b3h,0c3h,031h,099h,093h,0cbh,0b1h,0bch,0bch,0bbh,0b9h,01bh,0b9h,099h,01ch,0c1h,019h	; b9c0  ..3.....3........1..............
	defb 008h,076h,000h,000h,08ah,087h,060h,000h,068h,0a8h,076h,000h,067h,08ah,087h,060h,066h,078h,0a8h,076h,056h,067h,08ah,087h,045h,066h,078h,0a8h,084h,056h,067h,080h	; b9e0  .v....`.h.v.g..`fx.vVg..Efx..Vg.
	defb 008h,076h,065h,048h,08ah,087h,066h,054h,078h,0a8h,076h,065h,067h,08ah,087h,066h,006h,078h,0a8h,076h,000h,067h,08ah,086h,000h,006h,078h,0a8h,000h,000h,067h,080h	; ba00  .veH..fTx.veg..f.x.v.g....x...g.
	defb 000h,000h,047h,0a0h,000h,000h,047h,0a0h,000h,000h,047h,0a0h,000h,000h,004h,07ah,044h,040h,004h,07ah,077h,074h,040h,047h,0aah,0a7h,074h,004h,000h,00ah,0a7h,04ah	; ba20  ..G...G...G....zD@.zwt@G..t....J
	defb 000h,000h,067h,080h,000h,006h,078h,0a8h,000h,067h,08ah,086h,006h,078h,0a8h,076h,067h,08ah,087h,066h,078h,0a8h,076h,065h,08ah,087h,066h,054h,008h,076h,065h,048h	; ba40  ..g...x..g...x.vg..fx.ve..fT.veH
	defb 00ah,074h,000h,000h,00ah,074h,000h,000h,00ah,074h,000h,000h,0a7h,040h,000h,000h,0a7h,040h,004h,044h,074h,004h,047h,077h,040h,047h,07ah,0aah,0a4h,07ah,0a0h,000h	; ba60  .t...t...t...@...@.Dt.Gw@Gz..z..
	defb 084h,056h,067h,080h,045h,066h,078h,0a8h,056h,067h,08ah,087h,066h,078h,0a8h,076h,067h,08ah,087h,060h,068h,0a8h,076h,000h,08ah,087h,060h,000h,008h,076h,000h,000h	; ba80  .Vg.Efx.Vg..fx.vg..`h.v...`..v..
	defb 000h,00ah,0a7h,04ah,0aah,0a7h,074h,004h,077h,074h,040h,047h,044h,040h,004h,07ah,000h,000h,004h,07ah,000h,000h,047h,0a0h,000h,000h,047h,0a0h,000h,000h,047h,0a0h	; baa0  ...J..t.wt@GD@.z...z..G...G...G.
	defb 0a4h,07ah,0a0h,000h,040h,047h,07ah,0aah,074h,004h,047h,077h,0a7h,040h,004h,044h,0a7h,040h,000h,000h,00ah,074h,000h,000h,00ah,074h,000h,000h,00ah,074h,000h,000h	; bac0  .z..@Gz.t.Gw.@.D.@...t...t...t..
	defb 000h,047h,08ah,087h,004h,047h,08ah,087h,056h,078h,0a8h,075h,067h,08ah,087h,054h,078h,0a8h,075h,040h,078h,0a8h,075h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bae0  .G...G..Vx.ug..Tx.u@x.u.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,078h,0a8h,075h,000h,078h,0a8h,075h,040h,067h,08ah,087h,054h,056h,078h,0a8h,075h,004h,047h,08ah,087h,000h,047h,08ah,087h	; bb00  ........x.u.x.u@g..TVx.u.G...G..
	defb 007h,075h,040h,000h,008h,087h,054h,000h,00ah,0a8h,075h,050h,008h,08ah,087h,070h,007h,078h,0a8h,080h,004h,047h,08ah,0a0h,000h,046h,078h,080h,000h,005h,067h,070h	; bb20  .u@...T...uP...p.x...G...Fx...gp
	defb 000h,000h,045h,077h,000h,004h,057h,088h,000h,055h,078h,0aah,000h,077h,08ah,088h,000h,088h,0a8h,077h,000h,0aah,087h,044h,000h,088h,076h,040h,000h,077h,065h,000h	; bb40  ..Ew..W..Ux..w.....w...D..v@.we.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,000h,000h,00fh,0ffh	; bb60  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,0b0h,000h,00fh,0bbh,000h,00fh,0fbh,0b0h,000h,0fbh,0bbh,000h,000h,0bbh,000h,000h,000h	; bb80  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,000h,000h,00fh,0ffh,000h,00fh,0ffh,0ffh,00fh,0ffh,0ffh,0fbh,000h,0ffh,0ffh,0bbh,000h,00fh,0ffh,0fbh	; bba0  ................................
	defb 000h,00fh,0ffh,0bbh,00fh,0ffh,0fbh,0b0h,0ffh,0fbh,0bbh,000h,0ffh,0bbh,000h,000h,0fbh,0b0h,000h,000h,0bbh,000h,000h,000h,000h,00fh,0ffh,0ffh,0b0h,000h,0ffh,0bbh	; bbc0  ................................
	defb 0b0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0bfh,0ffh,0fbh,0ffh,0bfh,0fbh,0ffh	; bbe0  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh	; bc00  ................................
	defb 000h,000h,0ffh,0ffh,000h,000h,00fh,0ffh,000h,000h,0ffh,0ffh,000h,00fh,0ffh,0ffh,000h,0ffh,0ffh,0fbh,00fh,0ffh,000h,000h,0ffh,0ffh,00fh,0ffh,0ffh,0ffh,00fh,0ffh	; bc20  ................................
	defb 0b0h,000h,0fbh,0bfh,0bbh,00fh,0fbh,0ffh,0fbh,0bfh,0bbh,0fbh,0bbh,0ffh,0bfh,0ffh,0bfh,0fbh,0bfh,0bbh,000h,000h,000h,000h,00fh,0ffh,0b0h,0ffh,00fh,0ffh,0b0h,0ffh	; bc40  ................................
	defb 0ffh,0bfh,0fbh,0ffh,0bfh,0ffh,0ffh,0fbh,0bfh,0ffh,0bfh,0fbh,0ffh,0ffh,0b0h,0ffh,000h,0ffh,0b0h,00fh,000h,000h,000h,000h,0bfh,0ffh,0ffh,0bfh,0bfh,0fbh,0fbh,00fh	; bc60  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0f0h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0bfh,0fbh,0ffh,0fbh,00fh,0fbh	; bc80  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0b0h,0ffh,0fbh,0ffh,0bfh,0fbh,000h	; bca0  ................................
	defb 000h,000h,000h,0ffh,000h,000h,00fh,0ffh,000h,000h,0ffh,0ffh,000h,00fh,0ffh,0bbh,000h,0ffh,0bbh,0b0h,00fh,0bbh,0b0h,000h,0fbh,000h,00fh,0ffh,000h,000h,00bh,0bbh	; bcc0  ................................
	defb 0ffh,0fbh,00fh,0ffh,0ffh,0bbh,00fh,0ffh,0bbh,0b0h,000h,0ffh,0b0h,000h,000h,0ffh,000h,000h,000h,0ffh,000h,000h,000h,0bbh,0ffh,0ffh,0ffh,0ffh,0bbh,0bbh,0bbh,0bbh	; bce0  ................................
	defb 00fh,0fbh,00fh,0fbh,00fh,0fbh,00fh,0fbh,00fh,0b0h,0ffh,0bfh,0ffh,0b0h,0ffh,0bfh,0fbh,000h,000h,000h,0b0h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0bbh,0bbh,0bbh,0bbh	; bd00  ................................
	defb 0ffh,0bbh,0fbh,0ffh,0ffh,0ffh,0b0h,0fbh,0fbh,0ffh,0bfh,0fbh,0fbh,00fh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0bbh,0bbh,0bbh,0bbh	; bd20  ................................
	defb 0bbh,0b0h,0ffh,0bfh,0ffh,0fbh,0ffh,0bfh,0bfh,0bfh,0fbh,0ffh,0ffh,0bfh,0fbh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0bbh,0bbh,0bbh,0bbh	; bd40  ................................
	defb 0ffh,0ffh,0b0h,000h,0bfh,0ffh,0b0h,000h,0bfh,0fbh,000h,000h,0bfh,0fbh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0f0h,0bbh,0bbh,0bbh,0b0h	; bd60  ................................
	defb 000h,000h,000h,011h,000h,000h,001h,0cch,000h,000h,01ch,0c9h,000h,001h,0cch,099h,000h,01ch,0c9h,09bh,000h,019h,09bh,09bh,001h,09bh,0b9h,0bbh,019h,0bbh,09bh,0bah	; bd80  ................................
	defb 011h,011h,010h,000h,0cch,0cch,0c1h,000h,09ch,0cch,0cch,010h,099h,0cch,099h,010h,0b9h,099h,099h,091h,09bh,099h,0bbh,091h,0b9h,09bh,0bbh,091h,0bbh,099h,0bbh,091h	; bda0  ................................
	defb 019h,0bbh,0bbh,0bah,019h,0bbh,0bbh,0aah,001h,09bh,0bah,01ah,001h,09bh,0aah,01ah,000h,019h,0aah,01ah,000h,019h,0aah,0aah,000h,009h,0bah,0aah,000h,000h,0bbh,0aah	; bdc0  ................................
	defb 0abh,0bbh,0bbh,091h,0aah,0bbh,0bbh,091h,0a1h,0abh,0bbh,091h,0a1h,0aah,0b9h,010h,0a1h,0aah,099h,010h,0aah,0aah,091h,000h,0aah,0abh,091h,000h,0aah,0bbh,010h,000h	; bde0  ................................
	defb 013h,011h,034h,043h,01ch,033h,034h,066h,001h,0c3h,034h,068h,001h,01ch,044h,066h,000h,014h,046h,066h,001h,046h,066h,066h,000h,011h,01ch,0cch,000h,001h,0eeh,0eeh	; be00  ..4C.34f..4h..Df..Ff.Fff........
	defb 034h,083h,011h,031h,068h,083h,033h,0c1h,088h,083h,03ch,011h,088h,084h,0c1h,010h,088h,088h,081h,000h,066h,066h,068h,010h,0cch,0c1h,011h,000h,0eeh,0eeh,010h,000h	; be20  4..1h.3...<.........ffh.........

; ----------------------------------------------------------------------
; DATOS relleno_E2: Bytes FFh hasta el final
;   0xbe40..0xc000  (448 bytes)
DATA_relleno_E2:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be40  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be50  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be60  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be70  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be80  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be90  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bea0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; beb0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bec0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bed0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bee0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bef0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf00  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf10  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf20  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf30  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf40  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf50  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf60  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf70  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf80  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf90  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfa0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfb0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfc0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfd0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfe0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bff0  ................
