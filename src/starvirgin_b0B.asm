; ==========================================================================
; Star Virgin - Pony Canyon - MSX2 - MegaROM de 128 KB (ASCII 8 KB) - banco 0B
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0a000


; ----------------------------------------------------------------------
; DATOS sprite_partido_colores: Los colores del ultimo sprite del banco 0x0A
;   0xa000..0xa010  (16 bytes)

; ----------------------------------------------------------------------
; ===== BANCO 0x0B: mas sprites, las envolventes y la musica =====
; ----------------------------------------------------------------------
DATA_sprite_partido_colores:
	defb 003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h	; a000  ................

; ----------------------------------------------------------------------
; DATOS sprites_B: 79 sprites mas, igual
;   0xa010..0xaee0  (3792 bytes)
DATA_sprites_B:
	defb 000h,03fh,07fh,07fh,07fh,07fh,06eh,074h,079h,07bh,074h,06fh,05fh,07fh,03fh,000h,000h,0fch,0e2h,0ceh,09eh,03eh,07eh,0feh,0feh,0feh,0feh,07eh,0beh,0feh,0fch,000h	; a010  .?....nty{to_.?......>~....~....
	defb 04ah,04ah,04ah,04ah,04ah,04ah,04ah,04ah,04ah,04ah,04ah,04ah,04ah,04ah,04ah,04ah	; a030  JJJJJJJJJJJJJJJJ
	defb 000h,000h,001h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a040  ................
	defb 000h,0a0h,050h,0a8h,050h,0a8h,050h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a050  ..P.P.P.........
	defb 00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh	; a060  ................
	defb 003h,002h,002h,002h,002h,002h,002h,001h,000h,000h,000h,000h,000h,000h,000h,000h	; a070  ................
	defb 0f8h,008h,004h,004h,004h,004h,004h,0fch,008h,004h,004h,004h,004h,000h,000h,000h	; a080  ................
	defb 04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh	; a090  OOOOOOOOOOOOOOOO
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a0a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,02ah,054h,068h,050h,000h	; a0b0  ...........*ThP.
	defb 00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh	; a0c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,004h,003h,000h,000h,000h,000h	; a0d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,03fh,041h,081h,002h,084h,078h	; a0e0  ..........?A...x
	defb 04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh	; a0f0  OOOOOOOOOOOOOOOO
	defb 000h,000h,000h,000h,000h,000h,003h,004h,004h,00ch,009h,00eh,000h,000h,000h,000h	; a100  ................
	defb 000h,000h,000h,000h,000h,000h,0e0h,010h,010h,010h,0e0h,000h,000h,000h,000h,000h	; a110  ................
	defb 000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,000h,000h,000h,000h	; a120  ................
	defb 000h,000h,000h,000h,000h,000h,000h,003h,003h,003h,006h,000h,000h,000h,000h,000h	; a130  ................
	defb 000h,000h,000h,000h,000h,000h,000h,0e0h,0e0h,0e0h,000h,000h,000h,000h,000h,000h	; a140  ................
	defb 040h,040h,040h,040h,040h,040h,040h,047h,047h,047h,043h,040h,040h,040h,040h,040h	; a150  @@@@@@@GGGC@@@@@
	defb 006h,00bh,016h,01bh,00ch,000h,003h,004h,004h,004h,009h,00eh,000h,000h,000h,000h	; a160  ................
	defb 0f0h,028h,0f4h,048h,0b8h,080h,0e0h,010h,010h,010h,0e0h,000h,000h,000h,000h,000h	; a170  .(.H............
	defb 003h,003h,003h,003h,003h,003h,001h,001h,001h,001h,001h,001h,000h,000h,000h,000h	; a180  ................
	defb 001h,004h,009h,004h,002h,000h,000h,003h,003h,003h,006h,000h,000h,000h,000h,000h	; a190  ................
	defb 000h,0d0h,008h,0b4h,000h,000h,000h,0e0h,0e0h,0e0h,000h,000h,000h,000h,000h,000h	; a1a0  ................
	defb 04fh,04fh,04fh,04fh,04fh,040h,040h,047h,047h,047h,043h,040h,040h,040h,040h,040h	; a1b0  OOOOO@@GGGC@@@@@
	defb 000h,000h,000h,000h,000h,000h,003h,001h,000h,000h,000h,000h,000h,000h,000h,000h	; a1c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a1d0  ................
	defb 003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h	; a1e0  ................
	defb 000h,000h,000h,000h,000h,000h,00ch,00eh,00fh,00fh,00fh,00fh,000h,000h,000h,000h	; a1f0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a200  ................
	defb 04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh	; a210  OOOOOOOOOOOOOOOO
	defb 000h,000h,000h,000h,000h,000h,003h,001h,000h,000h,000h,000h,000h,000h,000h,000h	; a220  ................
	defb 000h,00ch,01eh,02dh,036h,00dh,0feh,01ah,039h,037h,01ah,000h,000h,000h,000h,000h	; a230  ...-6...97......
	defb 003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h	; a240  ................
	defb 000h,000h,000h,000h,000h,000h,00ch,00eh,00fh,00fh,00fh,00fh,000h,000h,000h,000h	; a250  ................
	defb 000h,000h,000h,012h,009h,012h,001h,005h,006h,008h,004h,00ch,000h,000h,000h,000h	; a260  ................
	defb 04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh	; a270  OOOOOOOOOOOOOOOO
	defb 000h,000h,000h,000h,001h,002h,004h,009h,00ah,00ah,009h,004h,000h,000h,000h,000h	; a280  ................
	defb 000h,000h,000h,000h,000h,080h,040h,020h,020h,020h,020h,0c0h,000h,000h,000h,000h	; a290  ......@    .....
	defb 007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h	; a2a0  ................
	defb 000h,000h,000h,000h,000h,001h,003h,006h,005h,005h,006h,003h,000h,000h,000h,000h	; a2b0  ................
	defb 000h,000h,000h,000h,000h,000h,080h,0c0h,0c0h,0c0h,0c0h,000h,000h,000h,000h,000h	; a2c0  ................
	defb 04eh,04eh,04eh,04eh,04eh,04eh,04eh,04eh,04eh,04eh,04eh,04eh,04eh,04eh,04eh,04eh	; a2d0  NNNNNNNNNNNNNNNN
	defb 000h,000h,000h,000h,000h,000h,004h,006h,00bh,004h,003h,000h,000h,000h,000h,000h	; a2e0  ................
	defb 000h,000h,000h,000h,000h,030h,010h,0d0h,0a0h,040h,0c0h,000h,000h,000h,000h,000h	; a2f0  .....0...@......
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; a300  ................
	defb 000h,000h,000h,000h,000h,000h,008h,009h,004h,00bh,004h,003h,000h,000h,000h,000h	; a310  ................
	defb 000h,000h,000h,000h,000h,000h,020h,020h,050h,0a0h,020h,0c0h,000h,000h,000h,000h	; a320  ......  P. .....
	defb 04eh,04eh,04eh,04eh,04eh,04eh,04eh,04eh,04eh,04eh,04eh,04eh,04eh,04eh,04eh,04eh	; a330  NNNNNNNNNNNNNNNN
	defb 000h,000h,000h,000h,000h,001h,003h,003h,007h,003h,005h,000h,000h,000h,000h,000h	; a340  ................
	defb 000h,000h,000h,000h,0d0h,0e0h,0f0h,0e0h,0e0h,0c0h,000h,000h,000h,000h,000h,000h	; a350  ................
	defb 000h,000h,000h,000h,003h,003h,00ah,00ah,00ah,00ah,00ah,000h,000h,000h,000h,000h	; a360  ................
	defb 000h,000h,000h,000h,001h,002h,004h,004h,000h,004h,002h,000h,000h,000h,000h,000h	; a370  ................
	defb 000h,000h,000h,000h,020h,010h,000h,010h,010h,020h,0c0h,000h,000h,000h,000h,000h	; a380  .... .... ......
	defb 040h,040h,040h,040h,04eh,04eh,04eh,04eh,04eh,04eh,04eh,040h,040h,040h,040h,040h	; a390  @@@@NNNNNNN@@@@@
	defb 000h,000h,000h,000h,001h,000h,001h,004h,004h,002h,000h,000h,000h,000h,000h,000h	; a3a0  ................
	defb 000h,000h,000h,000h,000h,080h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a3b0  ................
	defb 005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h	; a3c0  ................
	defb 000h,000h,000h,000h,000h,007h,00eh,00fh,00fh,00fh,007h,003h,000h,000h,000h,000h	; a3d0  ................
	defb 000h,000h,000h,000h,000h,060h,070h,0f0h,0f0h,0f0h,0e0h,0c0h,000h,000h,000h,000h	; a3e0  .....`p.........
	defb 046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h	; a3f0  FFFFFFFFFFFFFFFF
	defb 000h,000h,000h,000h,006h,00dh,003h,005h,00bh,005h,001h,000h,000h,000h,000h,000h	; a400  ................
	defb 000h,000h,000h,000h,000h,000h,080h,080h,040h,0c0h,0b0h,060h,000h,000h,000h,000h	; a410  ........@..`....
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h	; a420  ................
	defb 000h,000h,000h,000h,000h,001h,004h,00fh,006h,002h,001h,000h,000h,000h,000h,000h	; a430  ................
	defb 000h,000h,000h,000h,000h,080h,080h,000h,0c0h,0a0h,060h,000h,000h,000h,000h,000h	; a440  ..........`.....
	defb 04bh,04bh,04bh,04bh,04bh,04bh,04bh,04bh,04bh,04bh,04bh,04bh,04bh,04bh,04bh,04bh	; a450  KKKKKKKKKKKKKKKK
	defb 00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh	; a460  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a470  ................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h	; a480  ................
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; a490  ................
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; a4a0  ////////////////
	defb 04bh,04bh,04bh,04bh,04bh,04bh,04bh,04bh,04bh,04bh,04bh,04bh,04bh,04bh,04bh,04bh	; a4b0  KKKKKKKKKKKKKKKK
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4c0  ................
	defb 0d0h,0d0h,0d0h,0d0h,0d0h,0d0h,0d0h,0d0h,0d0h,0d0h,0d0h,0d0h,0d0h,0d0h,0d0h,0d0h	; a4d0  ................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h	; a4e0  ................
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; a4f0  ................
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; a500  ////////////////
	defb 04bh,04bh,04bh,04bh,04bh,04bh,04bh,04bh,04bh,04bh,04bh,04bh,04bh,04bh,04bh,04bh	; a510  KKKKKKKKKKKKKKKK
	defb 000h,000h,000h,008h,016h,009h,008h,004h,004h,008h,009h,016h,008h,000h,000h,000h	; a520  ................
	defb 000h,000h,000h,000h,060h,090h,010h,020h,020h,010h,090h,068h,010h,000h,000h,000h	; a530  ....`..  ..h....
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; a540  ................
	defb 000h,040h,020h,010h,008h,006h,007h,003h,003h,007h,006h,008h,010h,000h,000h,000h	; a550  .@ .............
	defb 000h,000h,000h,008h,010h,060h,0e0h,0c0h,0c0h,0e0h,060h,010h,008h,004h,000h,000h	; a560  .....`....`.....
	defb 04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch	; a570  LLLLLLLLLLLLLLLL
	defb 000h,000h,000h,000h,000h,000h,001h,002h,002h,001h,000h,000h,000h,000h,000h,000h	; a580  ................
	defb 000h,000h,000h,000h,000h,000h,080h,040h,040h,080h,000h,000h,000h,000h,000h,000h	; a590  .......@@.......
	defb 007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h	; a5a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,001h,001h,000h,000h,000h,000h,000h,000h,000h	; a5b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,080h,080h,000h,000h,000h,000h,000h,000h,000h	; a5c0  ................
	defb 04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch	; a5d0  LLLLLLLLLLLLLLLL
	defb 000h,040h,020h,010h,008h,006h,007h,003h,003h,007h,006h,008h,010h,000h,000h,000h	; a5e0  .@ .............
	defb 000h,000h,000h,000h,010h,060h,0e0h,0c0h,0c0h,0e0h,060h,010h,008h,004h,000h,000h	; a5f0  .....`....`.....
	defb 003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h	; a600  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a610  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a620  ................
	defb 040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h	; a630  @@@@@@@@@@@@@@@@
	defb 000h,000h,000h,000h,004h,002h,001h,07fh,001h,002h,004h,000h,000h,000h,000h,000h	; a640  ................
	defb 080h,080h,080h,080h,090h,0a0h,0c0h,0ffh,0c0h,0a0h,090h,080h,080h,080h,080h,000h	; a650  ................
	defb 003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h	; a660  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a670  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a680  ................
	defb 040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h	; a690  @@@@@@@@@@@@@@@@
	defb 000h,001h,003h,006h,00ch,018h,030h,0ffh,0ffh,030h,018h,00ch,006h,003h,001h,000h	; a6a0  ......0..0......
	defb 000h,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,000h	; a6b0  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; a6c0  ................
	defb 001h,002h,004h,008h,010h,020h,040h,000h,000h,040h,020h,010h,008h,004h,002h,001h	; a6d0  ..... @..@ .....
	defb 0ffh,000h,000h,000h,000h,000h,000h,0ffh,0ffh,000h,000h,000h,000h,000h,000h,0ffh	; a6e0  ................
	defb 04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch	; a6f0  LLLLLLLLLLLLLLLL
	defb 000h,0c0h,0f0h,00ch,003h,000h,000h,03fh,03fh,000h,000h,003h,00ch,0f0h,0c0h,000h	; a700  .......??.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a710  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; a720  ................
	defb 0c0h,030h,00ch,003h,000h,000h,000h,0c0h,0c0h,000h,000h,000h,003h,00ch,030h,0c0h	; a730  .0............0.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a740  ................
	defb 04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch	; a750  LLLLLLLLLLLLLLLL
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,010h,000h,00dh,012h,03fh,037h,061h	; a760  .............?7a
	defb 000h,000h,000h,000h,000h,000h,001h,007h,006h,00eh,00ch,018h,018h,030h,030h,0feh	; a770  .............00.
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; a780  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,008h,01eh	; a790  ................
	defb 000h,000h,000h,000h,000h,001h,006h,008h,008h,010h,010h,020h,020h,040h,040h,001h	; a7a0  ...........  @@.
	defb 04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch	; a7b0  LLLLLLLLLLLLLLLL
	defb 000h,000h,001h,007h,01ch,070h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a7c0  .....p..........
	defb 000h,000h,0c0h,060h,030h,018h,008h,000h,000h,000h,000h,000h,000h,000h,000h,0fch	; a7d0  ...`0...........
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; a7e0  ................
	defb 000h,001h,006h,018h,060h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh	; a7f0  ....`...........
	defb 000h,0c0h,020h,010h,008h,004h,004h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a800  .. .............
	defb 04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch	; a810  LLLLLLLLLLLLLLLL
	defb 000h,061h,036h,04eh,014h,006h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a820  .a6N.. .........
	defb 0feh,030h,030h,018h,018h,00ch,00eh,006h,007h,001h,000h,000h,000h,000h,000h,000h	; a830  .00.............
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; a840  ................
	defb 0ffh,01eh,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a850  ................
	defb 001h,040h,040h,020h,020h,010h,010h,008h,008h,006h,001h,000h,000h,000h,000h,000h	; a860  .@@  ...........
	defb 04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch	; a870  LLLLLLLLLLLLLLLL
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,0c0h,070h,01ch,007h,001h,000h,000h	; a880  ..........p.....
	defb 0fch,000h,000h,000h,000h,000h,000h,000h,000h,008h,018h,030h,060h,0c0h,000h,000h	; a890  ...........0`...
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; a8a0  ................
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,060h,018h,006h,001h,000h	; a8b0  ...........`....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,004h,004h,008h,010h,020h,0c0h,000h	; a8c0  ............. ..
	defb 04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch	; a8d0  LLLLLLLLLLLLLLLL
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01ch,05fh,031h	; a8e0  .............._1
	defb 000h,000h,000h,000h,000h,000h,001h,007h,006h,00eh,00ch,018h,018h,030h,030h,0feh	; a8f0  .............00.
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; a900  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00eh	; a910  ................
	defb 000h,000h,000h,000h,000h,001h,006h,008h,008h,010h,010h,020h,020h,040h,040h,001h	; a920  ...........  @@.
	defb 04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch	; a930  LLLLLLLLLLLLLLLL
	defb 080h,031h,01eh,024h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a940  .1.$............
	defb 0feh,031h,030h,018h,018h,00ch,00eh,006h,007h,001h,000h,000h,000h,000h,000h,000h	; a950  .10.............
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; a960  ................
	defb 07fh,00eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a970  ................
	defb 001h,040h,040h,020h,020h,010h,010h,008h,008h,006h,001h,000h,000h,000h,000h,000h	; a980  .@@  ...........
	defb 04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch	; a990  LLLLLLLLLLLLLLLL
	defb 004h,002h,040h,031h,008h,004h,0e4h,031h,018h,08eh,062h,045h,001h,000h,000h,000h	; a9a0  ..@1...1..bE....
	defb 000h,000h,000h,020h,046h,098h,030h,040h,047h,04ch,098h,018h,020h,000h,000h,000h	; a9b0  ... F.0@GL.. ...
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; a9c0  ................
	defb 000h,000h,002h,000h,071h,009h,001h,002h,003h,011h,08dh,02ah,07eh,03fh,07fh,0ffh	; a9d0  ....q......*~?..
	defb 000h,000h,000h,000h,000h,047h,0c8h,0a6h,0b8h,092h,066h,0e4h,0d6h,0fch,0feh,0ffh	; a9e0  .....G....f.....
	defb 049h,049h,049h,049h,049h,049h,049h,049h,049h,049h,049h,049h,049h,049h,049h,049h	; a9f0  IIIIIIIIIIIIIIII
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa00  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07bh,000h,000h,000h,000h,000h	; aa10  ..........{.....
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; aa20  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,000h,000h,000h,000h,000h	; aa30  ................
	defb 000h,000h,000h,000h,000h,040h,008h,024h,090h,0a4h,084h,0d2h,040h,000h,010h,000h	; aa40  .....@.$....@...
	defb 04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch	; aa50  LLLLLLLLLLLLLLLL
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0abh,000h,000h,000h,000h,000h	; aa60  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0cah,000h,000h,000h,000h,000h	; aa70  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; aa80  ................
	defb 000h,000h,000h,000h,000h,000h,002h,000h,000h,02bh,054h,0a8h,000h,001h,001h,000h	; aa90  .........+T.....
	defb 000h,000h,000h,000h,040h,000h,028h,0c0h,036h,04dh,035h,026h,024h,068h,000h,020h	; aaa0  ....@.(.6M5&$h.
	defb 04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch	; aab0  LLLLLLLLLLLLLLLL
	defb 00ch,010h,011h,019h,01dh,00eh,003h,044h,03ah,006h,08dh,09dh,078h,000h,001h,000h	; aac0  .......D:...x...
	defb 000h,080h,000h,01eh,039h,0b1h,060h,05ch,032h,0c0h,070h,0b8h,098h,088h,008h,030h	; aad0  ....9.`\2.p....0
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; aae0  ................
	defb 010h,021h,022h,022h,022h,011h,00ch,003h,045h,039h,002h,002h,084h,078h,000h,000h	; aaf0  .!"""...E9...x..
	defb 000h,000h,01eh,021h,040h,040h,09ch,0a2h,0c0h,030h,088h,044h,044h,044h,084h,008h	; ab00  ...!@@...0.DDD..
	defb 04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch	; ab10  LLLLLLLLLLLLLLLL
	defb 000h,008h,001h,011h,091h,08eh,043h,07ch,03ah,006h,005h,045h,019h,001h,003h,00ch	; ab20  ......C|:..E....
	defb 030h,0c0h,080h,098h,0a2h,0a0h,060h,05ch,03eh,0c2h,071h,089h,088h,080h,010h,000h	; ab30  0.....`\>.q.....
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; ab40  ................
	defb 000h,001h,012h,022h,022h,011h,08ch,083h,045h,039h,002h,002h,024h,018h,000h,003h	; ab50  ...""...E9..$...
	defb 0c0h,000h,018h,024h,040h,040h,09ch,0a2h,0c1h,031h,088h,044h,044h,048h,080h,000h	; ab60  ...$@@...1.DDH..
	defb 04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch	; ab70  LLLLLLLLLLLLLLLL
	defb 000h,000h,000h,000h,001h,010h,002h,000h,022h,00ch,070h,0ffh,0c7h,08bh,080h,0c0h	; ab80  ........".p.....
	defb 000h,000h,040h,000h,000h,011h,000h,020h,001h,046h,082h,04ch,098h,080h,03ch,0f7h	; ab90  ..@.... .F.L..<.
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; aba0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,010h,010h,000h,000h,038h,074h,07fh,03fh	; abb0  ............8t.?
	defb 000h,000h,000h,000h,000h,000h,000h,000h,004h,000h,014h,080h,060h,07ch,0c2h,008h	; abc0  ............`|..
	defb 04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch	; abd0  LLLLLLLLLLLLLLLL
	defb 000h,000h,000h,000h,000h,002h,001h,010h,002h,01ch,03fh,063h,0c6h,088h,080h,000h	; abe0  ..........?c....
	defb 000h,000h,000h,000h,000h,0c0h,08ch,008h,030h,047h,09ch,0ceh,098h,008h,03eh,0f7h	; abf0  ........0G....>.
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; ac00  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01ch,039h,077h,07fh,0ffh	; ac10  ............9w..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,030h,060h,0f0h,0c0h,008h	; ac20  ...........0`...
	defb 04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch	; ac30  LLLLLLLLLLLLLLLL
	defb 000h,000h,000h,004h,008h,010h,008h,06ah,05fh,0d7h,0efh,097h,0cfh,0a3h,075h,03fh	; ac40  .......j_.....u?
	defb 000h,014h,000h,00ch,018h,024h,018h,060h,008h,034h,0e8h,0e4h,0d4h,0c6h,0cfh,0feh	; ac50  .....$.`.4......
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; ac60  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,028h,010h,068h,030h,05ch,00ah,000h	; ac70  .........(.h0\..
	defb 000h,000h,000h,000h,000h,000h,004h,008h,010h,008h,010h,018h,028h,038h,030h,000h	; ac80  ............(80.
	defb 04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch	; ac90  LLLLLLLLLLLLLLLL
	defb 000h,001h,001h,002h,012h,046h,018h,036h,0b8h,06dh,077h,007h,0abh,063h,0f3h,03eh	; aca0  .....F.6.mw..c.>
	defb 000h,000h,000h,008h,004h,000h,028h,014h,0e8h,0e8h,040h,0c8h,0f3h,045h,0aeh,0f0h	; acb0  ......(...@..E..
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; acc0  ................
	defb 000h,000h,000h,000h,000h,000h,004h,008h,004h,010h,008h,078h,054h,01ch,00ch,000h	; acd0  ...........xT...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,010h,014h,03eh,036h,00ch,03ah,050h,000h	; ace0  ..........>6.:P.
	defb 04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch	; acf0  LLLLLLLLLLLLLLLL
	defb 000h,000h,000h,000h,000h,000h,000h,000h,048h,018h,008h,034h,076h,026h,02eh,010h	; ad00  ........H..4v&..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,008h,050h,038h,03ch,054h,024h,048h,020h	; ad10  .........P8<T$H
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; ad20  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,008h,008h,018h,010h,00ch	; ad30  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,028h,018h,030h,010h	; ad40  ............(.0.
	defb 04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch	; ad50  LLLLLLLLLLLLLLLL
	defb 000h,000h,000h,000h,000h,000h,000h,040h,010h,018h,048h,03ch,074h,036h,02eh,014h	; ad60  .......@..H<t6..
	defb 000h,000h,000h,000h,000h,000h,000h,020h,040h,010h,038h,038h,07ch,024h,068h,018h	; ad70  ....... @.88|$h.
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; ad80  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,008h,008h,010h,008h	; ad90  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,018h,010h,000h	; ada0  ................
	defb 04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch	; adb0  LLLLLLLLLLLLLLLL
	defb 000h,000h,000h,000h,000h,000h,00fh,03fh,03fh,07fh,07fh,07fh,07fh,07fh,0ffh,0ffh	; adc0  .......??.......
	defb 000h,000h,000h,000h,000h,000h,000h,081h,0c1h,0c1h,0c0h,0e0h,0f0h,0f0h,0e0h,0c0h	; add0  ................
	defb 003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h	; ade0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; adf0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,001h,023h,027h,03fh,01fh,00fh,007h,007h,003h	; ae00  ........#'?.....
	defb 045h,045h,045h,045h,045h,045h,045h,045h,045h,045h,045h,045h,045h,045h,045h,045h	; ae10  EEEEEEEEEEEEEEEE
	defb 000h,000h,000h,000h,000h,000h,0d8h,0fch,0fch,0feh,0feh,0feh,0feh,07eh,01eh,01eh	; ae20  .............~..
	defb 000h,000h,000h,000h,002h,006h,00eh,01eh,03eh,0feh,0ffh,0ffh,0fdh,0fdh,0fch,0f8h	; ae30  ........>.......
	defb 005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h	; ae40  ................
	defb 000h,000h,000h,000h,000h,000h,0d8h,0fch,0dch,0ddh,0dfh,05fh,05fh,09fh,0efh,0e7h	; ae50  ...........__...
	defb 000h,000h,000h,000h,001h,001h,001h,001h,001h,081h,081h,081h,081h,081h,080h,0c0h	; ae60  ................
	defb 046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h	; ae70  FFFFFFFFFFFFFFFF
	defb 000h,000h,000h,000h,080h,0c0h,0e0h,0e0h,0f0h,0f0h,0f8h,0f8h,0f8h,0fch,0fch,03eh	; ae80  ...............>
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae90  ................
	defb 007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h	; aea0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aeb0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aec0  ................
	defb 040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h	; aed0  @@@@@@@@@@@@@@@@

; ----------------------------------------------------------------------
; DATOS sprites_sin_uso: Seis sprites de hierba y plantas a los que no apunta
;   ningun fotograma
;   0xaee0..0xb000  (288 bytes)
DATA_sprites_sin_uso:
	defb 000h,008h,004h,004h,006h,042h,022h,011h,089h,048h,045h,045h,005h,000h,000h,000h,020h,040h,048h,090h,090h,0a8h,023h,046h,044h,004h,028h,048h,040h,000h,000h,000h	; aee0  .....B"..HEE.... @H...#FD.(H@...
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; af00  ................
	defb 000h,000h,020h,010h,008h,02ch,014h,02ah,012h,013h,0aah,02ah,07ah,03fh,07fh,0ffh	; af10  .. ..,.*...*z?..
	defb 000h,000h,000h,002h,004h,050h,0d8h,0a0h,0b2h,0d2h,0d6h,0b4h,0b6h,0fch,0feh,0ffh	; af20  .....P..........
	defb 049h,049h,049h,049h,049h,049h,049h,049h,049h,049h,049h,049h,049h,049h,049h,049h	; af30  IIIIIIIIIIIIIIII
	defb 00dh,00dh,02dh,031h,032h,032h,002h,000h,000h,000h,08ch,063h,015h,0cdh,007h,000h	; af40  ..-122.....c....
	defb 080h,08ch,08ch,08ch,06ch,064h,060h,060h,060h,000h,05eh,0a0h,0c3h,088h,048h,000h	; af50  ....ld```.^...H.
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; af60  ................
	defb 000h,000h,000h,008h,009h,009h,018h,01ah,01ah,01ah,012h,018h,00ah,032h,018h,00fh	; af70  .............2..
	defb 000h,000h,000h,000h,000h,008h,008h,008h,008h,048h,000h,048h,02ch,070h,0b0h,0e0h	; af80  .........H.H,p..
	defb 049h,049h,049h,049h,049h,049h,049h,049h,049h,049h,049h,049h,049h,049h,049h,049h	; af90  IIIIIIIIIIIIIIII
	defb 002h,006h,00eh,00dh,018h,019h,001h,000h,040h,040h,02ch,0a3h,051h,00ch,007h,000h	; afa0  ........@@,.Q...
	defb 040h,0c2h,0c2h,086h,096h,036h,034h,060h,060h,000h,040h,0a6h,040h,09dh,042h,000h	; afb0  @....64``.@.@.B.
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; afc0  ................
	defb 000h,000h,000h,000h,004h,004h,004h,009h,01ah,01ah,012h,018h,00eh,013h,008h,00fh	; afd0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,00ch,008h,020h,000h,048h,0b8h,060h,0bch,0e0h	; afe0  ......... .H.`..
	defb 049h,049h,049h,049h,049h,049h,049h,049h,049h,049h,049h,049h,049h,049h,049h,049h	; aff0  IIIIIIIIIIIIIIII

; ----------------------------------------------------------------------
; DATOS envolventes: Catorce envolventes de 64 pasos: medio byte por cuadro
;   0xb000..0xb1c0  (448 bytes)
DATA_envolventes:
	defb 0eeh,0eeh,0ech,0cch,0cbh,0bah,098h,076h,053h,021h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b000  .......vS!......................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0eeh,0edh,0ddh,0cch,0cah,0aah,099h,099h,099h,099h,099h,088h,066h,054h,032h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b020  .................fT2............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0eeh,0eeh,0eeh,0ddh,0dch,0cch,0aah,0a9h,099h,088h,088h,077h,067h,087h,067h,087h,067h,087h,065h,067h,065h,045h,065h,043h,023h,043h,020h	; b040  ................wg.g.g.egeEeC#C
	defb 0ffh,0ffh,0ffh,0eeh,0eeh,0edh,0ddh,0ddh,0cch,0cch,0cbh,0bbh,0bbh,0aah,0aah,099h,099h,088h,088h,077h,077h,066h,066h,055h,054h,044h,033h,032h,022h,011h,010h,000h	; b060  ...................wwffUTD32"...
	defb 0ffh,0feh,0eeh,0ddh,0cch,0bbh,099h,066h,053h,021h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b080  .......fS!......................
	defb 0f5h,0f5h,0f5h,0f5h,0f5h,0f5h,0f5h,0f5h,0f5h,0f5h,0f5h,0f5h,0f5h,0f5h,0f5h,0f5h,0f5h,0f5h,0f5h,0f5h,0f5h,0f5h,0f5h,0f5h,0f5h,0f5h,0f5h,0f5h,0f5h,0f5h,0f5h,0f0h	; b0a0  ................................
	defb 0ffh,0fch,0cch,0eeh,0eah,0aah,0cch,0c8h,088h,0cch,0c7h,077h,0bbh,0b6h,066h,0aah,0a5h,055h,099h,094h,044h,099h,093h,033h,088h,082h,022h,077h,071h,011h,066h,060h	; b0c0  ...........w..f..U..D..3.."wq.f`
	defb 0eeh,0eeh,0e1h,01dh,0ddh,0d1h,01ch,0cch,0cch,0bbh,0bah,0aah,011h,099h,099h,088h,088h,011h,077h,071h,016h,066h,011h,055h,051h,014h,044h,011h,033h,031h,022h,010h	; b0e0  ..................wq.f.UQ.D.31".
	defb 0eeh,0edh,0ddh,0cch,0bbh,0aah,099h,066h,053h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b100  .......fS.......................
	defb 0eeh,0dch,0deh,0edh,0cdh,0eeh,0dch,0bch,0dch,0bch,0bah,0bch,0bah,0bah,09ah,0bah,098h,09ah,098h,078h,078h,098h,076h,078h,076h,056h,076h,054h,056h,054h,032h,010h	; b120  ...................xx.vxvVvTVT2.
	defb 0bch,0deh,0eeh,0eeh,011h,0ddh,0ddh,0cch,011h,0bbh,0bbh,0bbh,0bbh,0bbh,011h,0aah,0aah,0a9h,099h,098h,088h,087h,077h,066h,066h,066h,065h,055h,044h,033h,022h,010h	; b140  ......................wfffeUD3".
	defb 0ddh,0dch,0cch,0bbh,0bah,0aah,099h,088h,077h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,055h,054h,044h,033h,032h,022h,011h,010h	; b160  ........wfffffffffffffffUTD32"..
	defb 0cch,0cch,011h,0bbh,0bah,0aah,0a1h,019h,099h,088h,077h,076h,061h,015h,054h,044h,032h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b180  ..........wva.TD2...............
	defb 0ddh,0dch,0cch,0bbh,0aah,099h,088h,055h,043h,021h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1a0  .......UC!......................

; ----------------------------------------------------------------------
; DATOS pista_1_A: transformacion (1), canal A
;   0xb1c0..0xb1d9  (25 bytes)
DATA_pista_1_A:
	defb 0b0h,0a0h,0a0h,07ch,0a9h,00dh,0a7h,0b2h,01eh,00bh,03dh,03ch,03ah,03ch,0b3h,007h	; b1c0  ...|......=<:<..
	defb 031h,036h,03ah,03dh,042h,046h,001h,049h,0feh	; b1d0  16:=BF.I.

; ----------------------------------------------------------------------
; DATOS pista_1_B: transformacion (1), canal B
;   0xb1d9..0xb1f0  (23 bytes)
DATA_pista_1_B:
	defb 0b0h,0a0h,0a9h,009h,0ach,003h,0aah,007h,0a0h,07ch,0a7h,0b2h,024h,00bh,055h,054h	; b1d9  .........|..$.UT
	defb 052h,054h,0b3h,0abh,001h,049h,0feh	; b1e9

; ----------------------------------------------------------------------
; DATOS pista_1_C: transformacion (1), canal C
;   0xb1f0..0xb20a  (26 bytes)
DATA_pista_1_C:
	defb 0b0h,0a0h,00bh,0a0h,07ch,0a9h,001h,0a7h,0b2h,01eh,00bh,031h,030h,02eh,025h,0b3h	; b1f0  ....|......10.%.
	defb 007h,025h,02ah,02eh,031h,036h,03ah,001h,03dh,0feh	; b200  .%*.16:.=.

; ----------------------------------------------------------------------
; DATOS pista_2_A: game over (2), canal A
;   0xb20a..0xb21b  (17 bytes)
DATA_pista_2_A:
	defb 0b0h,08ch,009h,0a0h,0a9h,005h,0a7h,03dh,038h,036h,03ch,03ah,038h,041h,003h,031h	; b20a  .......=86<:8A.1
	defb 0feh	; b21a

; ----------------------------------------------------------------------
; DATOS pista_2_B: game over (2), canal B
;   0xb21b..0xb22a  (15 bytes)
DATA_pista_2_B:
	defb 0b0h,08ch,009h,0a0h,0a9h,001h,0a7h,0b2h,004h,055h,052h,0b3h,004h,049h,0feh	; b21b  .........UR..I.

; ----------------------------------------------------------------------
; DATOS pista_2_C: game over (2), canal C
;   0xb22a..0xb23b  (17 bytes)
DATA_pista_2_C:
	defb 0b0h,08ch,009h,09fh,0a9h,001h,0a7h,031h,02ch,02ah,030h,02eh,02ch,029h,003h,025h	; b22a  .......1,*0.,).%
	defb 0feh	; b23a

; ----------------------------------------------------------------------
; DATOS pista_3_C: golpe con la espada (3), canal C
;   0xb23b..0xb248  (13 bytes)
DATA_pista_3_C:
	defb 0b0h,096h,07ch,00bh,0a0h,0a9h,009h,0a2h,0a7h,050h,009h,059h,0feh	; b23b  ..|......P.Y.

; ----------------------------------------------------------------------
; DATOS pista_3_D: golpe con la espada (3), canal D
;   0xb248..0xb253  (11 bytes)
DATA_pista_3_D:
	defb 0b0h,064h,00bh,0b2h,003h,085h,009h,07eh,0a1h,0b3h,0feh	; b248  .d.....~...

; ----------------------------------------------------------------------
; DATOS pista_4_C: barutan (4), canal C
;   0xb253..0xb261  (14 bytes)
DATA_pista_4_C:
	defb 0b0h,064h,0a0h,00ch,0a9h,00dh,0a7h,0b2h,005h,031h,03dh,049h,0b3h,0feh	; b253  .d.......1=I..

; ----------------------------------------------------------------------
; DATOS pista_5_C: le han dado (5), canal C
;   0xb261..0xb272  (17 bytes)
DATA_pista_5_C:
	defb 0b0h,064h,00ch,0a0h,0a9h,00bh,0afh,003h,0fdh,0a7h,0adh,03dh,038h,036h,035h,031h	; b261  .d.........=8651
	defb 0feh	; b271

; ----------------------------------------------------------------------
; DATOS pista_6_C: letra del texto (6), canal C
;   0xb272..0xb27e  (12 bytes)
DATA_pista_6_C:
	defb 0b0h,0c8h,00ch,0a0h,0a9h,00bh,0a7h,046h,049h,04dh,0a1h,0feh	; b272  .......FIM..

; ----------------------------------------------------------------------
; DATOS pista_7_C: coge algo (7), canal C
;   0xb27e..0xb28f  (17 bytes)
DATA_pista_7_C:
	defb 0b0h,08ch,00bh,09fh,0a9h,00dh,0ach,002h,0a7h,0aah,03dh,03fh,044h,048h,007h,049h	; b27e  ..........=?DH.I
	defb 0feh	; b28e

; ----------------------------------------------------------------------
; DATOS pista_8_C: cinco corazones (8), canal C
;   0xb28f..0xb2a4  (21 bytes)
DATA_pista_8_C:
	defb 0b0h,064h,00ch,0a0h,0a9h,00dh,0ach,004h,0afh,002h,0fdh,0a7h,0aah,0adh,0b2h,008h	; b28f  .d..............
	defb 049h,044h,0a1h,0b3h,0feh	; b29f

; ----------------------------------------------------------------------
; DATOS pista_9_C: cursor (9), canal C
;   0xb2a4..0xb2af  (11 bytes)
DATA_pista_9_C:
	defb 0b0h,064h,00ch,0a0h,0a9h,00dh,0a7h,046h,049h,04dh,0feh	; b2a4  .d.....FIM.

; ----------------------------------------------------------------------
; DATOS pista_10_C: salto en el recorrido (10), canal C
;   0xb2af..0xb2ba  (11 bytes)
DATA_pista_10_C:
	defb 0b0h,08ch,001h,0a9h,001h,0a7h,0ach,003h,0aah,031h,0feh	; b2af  .........1.

; ----------------------------------------------------------------------
; DATOS pista_11_C: matamoscas (11), canal C
;   0xb2ba..0xb2c6  (12 bytes)
DATA_pista_11_C:
	defb 0b0h,064h,00ch,09dh,0a2h,0a9h,00bh,0a7h,03dh,00bh,049h,0feh	; b2ba  .d......=.I.

; ----------------------------------------------------------------------
; DATOS pista_11_D: matamoscas (11), canal D
;   0xb2c6..0xb2cd  (7 bytes)
DATA_pista_11_D:
	defb 0b0h,064h,00ch,083h,00bh,081h,0feh	; b2c6

; ----------------------------------------------------------------------
; DATOS pista_12_C: spray (12), canal C
;   0xb2cd..0xb2d6  (9 bytes)
DATA_pista_12_C:
	defb 0b0h,064h,07ch,00bh,09dh,0a2h,049h,057h,0feh	; b2cd  .d|...IW.

; ----------------------------------------------------------------------
; DATOS pista_12_D: spray (12), canal D
;   0xb2d6..0xb2dc  (6 bytes)
DATA_pista_12_D:
	defb 0b0h,064h,00bh,085h,07eh,0feh	; b2d6

; ----------------------------------------------------------------------
; DATOS pista_13_A: sin uso (13), canal A
;   0xb2dc..0xb2f0  (20 bytes)
DATA_pista_13_A:
	defb 0b0h,078h,007h,0a0h,0a9h,003h,0a7h,0a1h,0b2h,0ffh,02bh,02ch,02dh,02eh,02fh,030h	; b2dc  .x........+,-./0
	defb 031h,032h,0b3h,0feh	; b2ec

; ----------------------------------------------------------------------
; DATOS pista_13_B: sin uso (13), canal B
;   0xb2f0..0xb2fd  (13 bytes)
DATA_pista_13_B:
	defb 0b0h,078h,003h,0a0h,0a9h,005h,0a7h,0b2h,0ffh,02ah,02bh,0b3h,0feh	; b2f0  .x.......*+..

; ----------------------------------------------------------------------
; DATOS pista_13_C: sin uso (13), canal C
;   0xb2fd..0xb30a  (13 bytes)
DATA_pista_13_C:
	defb 0b0h,078h,079h,005h,0a0h,0b2h,0ffh,04fh,051h,04fh,053h,0b3h,0feh	; b2fd  .xy....OQOS..

; ----------------------------------------------------------------------
; DATOS pista_14_A: sin uso (14), canal A
;   0xb30a..0xb31d  (19 bytes)
DATA_pista_14_A:
	defb 0b0h,0c8h,007h,09fh,0a9h,007h,0a7h,031h,033h,038h,03ch,03ah,03ch,03dh,03fh,044h	; b30a  .......138<:<=?D
	defb 003h,046h,0feh	; b31a

; ----------------------------------------------------------------------
; DATOS pista_14_B: sin uso (14), canal B
;   0xb31d..0xb330  (19 bytes)
DATA_pista_14_B:
	defb 0b0h,0c8h,007h,09fh,0a9h,009h,0a7h,04dh,04eh,050h,050h,04eh,050h,050h,052h,057h	; b31d  .......MNPPNPPRW
	defb 003h,059h,0feh	; b32d

; ----------------------------------------------------------------------
; DATOS pista_14_C: sin uso (14), canal C
;   0xb330..0xb343  (19 bytes)
DATA_pista_14_C:
	defb 0b0h,0c8h,007h,09fh,0a9h,009h,0a7h,029h,029h,029h,02ah,02ah,02ah,030h,030h,033h	; b330  .......)))***003
	defb 003h,035h,0feh	; b340

; ----------------------------------------------------------------------
; DATOS pista_15_C: golpe (15), canal C
;   0xb343..0xb352  (15 bytes)
DATA_pista_15_C:
	defb 0b0h,096h,00bh,0a0h,0a2h,0ach,001h,0aah,0a9h,00dh,0a7h,025h,031h,03dh,0feh	; b343  ...........%1=.

; ----------------------------------------------------------------------
; DATOS pista_15_D: golpe (15), canal D
;   0xb352..0xb359  (7 bytes)
DATA_pista_15_D:
	defb 0b0h,096h,00bh,09bh,098h,096h,0feh	; b352

; ----------------------------------------------------------------------
; DATOS pista_16_C: salto en la pelea (16), canal C
;   0xb359..0xb367  (14 bytes)
DATA_pista_16_C:
	defb 0b0h,064h,00ch,0a0h,0a2h,0a9h,005h,0a7h,038h,03dh,044h,007h,049h,0feh	; b359  .d......8=D.I.

; ----------------------------------------------------------------------
; DATOS pista_16_D: salto en la pelea (16), canal D
;   0xb367..0xb370  (9 bytes)
DATA_pista_16_D:
	defb 0b0h,064h,00ch,091h,08ch,087h,007h,082h,0feh	; b367  .d.......

; ----------------------------------------------------------------------
; DATOS pista_17_C: el robot dispara (17), canal C
;   0xb370..0xb37f  (15 bytes)
DATA_pista_17_C:
	defb 0b0h,064h,009h,0a0h,0a2h,0a9h,005h,0a7h,0ach,003h,0aah,029h,005h,025h,0feh	; b370  .d.........).%.

; ----------------------------------------------------------------------
; DATOS pista_17_D: el robot dispara (17), canal D
;   0xb37f..0xb386  (7 bytes)
DATA_pista_17_D:
	defb 0b0h,064h,009h,096h,005h,09ch,0feh	; b37f

; ----------------------------------------------------------------------
; DATOS pista_18_C: patada (18), canal C
;   0xb386..0xb396  (16 bytes)
DATA_pista_18_C:
	defb 0b0h,091h,00bh,0a0h,0a2h,0a9h,00dh,0a7h,0ach,003h,0aah,025h,02ah,025h,02ah,0feh	; b386  ...........%*%*.

; ----------------------------------------------------------------------
; DATOS pista_18_D: patada (18), canal D
;   0xb396..0xb39e  (8 bytes)
DATA_pista_18_D:
	defb 0b0h,091h,00bh,09ch,09bh,09ch,09bh,0feh	; b396  ........

; ----------------------------------------------------------------------
; DATOS pista_19_C: cae la bola de fuego (19), canal C
;   0xb39e..0xb3b6  (24 bytes)
DATA_pista_19_C:
	defb 0b0h,096h,00ch,0a0h,0a2h,0a9h,005h,0a7h,0ach,002h,0aah,025h,026h,027h,031h,032h	; b39e  ...........%&'12
	defb 033h,03dh,03eh,03fh,049h,04ah,04bh,0feh	; b3ae  3=>?IJK.

; ----------------------------------------------------------------------
; DATOS pista_19_D: cae la bola de fuego (19), canal D
;   0xb3b6..0xb3c4  (14 bytes)
DATA_pista_19_D:
	defb 00ch,09ch,098h,095h,092h,08fh,08ch,089h,086h,083h,080h,07eh,07eh,0feh	; b3b6  ...........~~.

; ----------------------------------------------------------------------
; DATOS pista_20_C: le da el robot (20), canal C
;   0xb3c4..0xb3dc  (24 bytes)
DATA_pista_20_C:
	defb 0b0h,096h,00ch,0a0h,0a2h,0a9h,00bh,0a7h,0ach,0feh,0aah,044h,042h,041h,03fh,038h	; b3c4  ...........DBA?8
	defb 036h,035h,033h,02ch,02ah,029h,027h,0feh	; b3d4  653,*)'.

; ----------------------------------------------------------------------
; DATOS pista_20_D: le da el robot (20), canal D
;   0xb3dc..0xb3e2  (6 bytes)
DATA_pista_20_D:
	defb 00ch,0b2h,00ch,09bh,0b3h,0feh	; b3dc

; ----------------------------------------------------------------------
; DATOS pista_21_C: enemigo tocado (21), canal C
;   0xb3e2..0xb3f2  (16 bytes)
DATA_pista_21_C:
	defb 0b0h,096h,00ch,0a0h,0a2h,0a9h,009h,0a7h,0ach,002h,0aah,038h,044h,039h,045h,0feh	; b3e2  ...........8D9E.

; ----------------------------------------------------------------------
; DATOS pista_21_D: enemigo tocado (21), canal D
;   0xb3f2..0xb3f8  (6 bytes)
DATA_pista_21_D:
	defb 00ch,09bh,08ch,09bh,08ch,0feh	; b3f2

; ----------------------------------------------------------------------
; DATOS pista_22_C: golpe al robot (22), canal C
;   0xb3f8..0xb410  (24 bytes)
DATA_pista_22_C:
	defb 0b0h,0c8h,00ch,0a0h,0a2h,0a9h,00bh,0a7h,0ach,0feh,0aah,02ch,02ah,029h,033h,038h	; b3f8  ...........,*)38
	defb 036h,041h,03fh,044h,04eh,04dh,04bh,0feh	; b408  6A?DNMK.

; ----------------------------------------------------------------------
; DATOS pista_22_D: golpe al robot (22), canal D
;   0xb410..0xb417  (7 bytes)
DATA_pista_22_D:
	defb 00ch,0b2h,00ch,09bh,08ch,0b3h,0feh	; b410

; ----------------------------------------------------------------------
; DATOS pista_23_A: portada (23), canal A
;   0xb417..0xb48b  (116 bytes)
DATA_pista_23_A:
	defb 0b0h,0cdh,0a9h,019h,0a7h,0a0h,001h,0b2h,003h,0a1h,0b3h,003h,0a1h,009h,04dh,04bh	; b417  ..............MK
	defb 049h,046h,044h,042h,041h,03dh,0a8h,0a9h,00fh,0a7h,007h,0a1h,03fh,03fh,03dh,03fh	; b427  IFDBA=......??=?
	defb 042h,041h,03fh,0a1h,005h,041h,007h,03fh,041h,03fh,036h,038h,03ah,03dh,0a1h,038h	; b437  BA?..A.?A?68:=.8
	defb 005h,03ah,007h,0a1h,03fh,0b7h,007h,00ah,046h,044h,0b7h,007h,00bh,042h,0b7h,007h	; b447  .:..?...FD...B..
	defb 00ah,041h,03fh,0b7h,007h,00bh,03dh,004h,03fh,007h,042h,041h,041h,042h,041h,001h	; b457  .A?...=.?.BAABA.
	defb 03fh,007h,042h,03fh,03fh,03dh,03fh,005h,03dh,007h,03fh,005h,041h,007h,03dh,0b7h	; b467  ?.B??=?.=.?.A.=.
	defb 003h,007h,03ah,007h,0a1h,042h,041h,03fh,03fh,041h,042h,0b7h,001h,007h,044h,001h	; b477  ..:..BA??AB...D.
	defb 0a1h,0b6h,031h,0b4h	; b487

; ----------------------------------------------------------------------
; DATOS pista_23_B: portada (23), canal B
;   0xb48b..0xb517  (140 bytes)
DATA_pista_23_B:
	defb 0b0h,0cdh,0a9h,009h,0a7h,09fh,007h,027h,02ah,02eh,027h,02ah,02eh,027h,02ah,023h	; b48b  .......'*.'*.'*#
	defb 027h,02ah,023h,027h,02ah,023h,027h,025h,029h,02ch,025h,029h,02ch,025h,029h,022h	; b49b  '*#'*#'%),%),%)"
	defb 025h,029h,022h,025h,029h,022h,025h,0b2h,002h,007h,027h,027h,02eh,027h,0b3h,0b2h	; b4ab  %)"%)"%...''.'..
	defb 002h,025h,025h,02ch,025h,0b3h,023h,023h,02ah,023h,023h,023h,022h,022h,020h,020h	; b4bb  .%%,%.##*###""
	defb 027h,020h,022h,022h,029h,022h,023h,023h,02ah,023h,022h,022h,029h,022h,0b2h,002h	; b4cb  ' "")"##*#"")"..
	defb 027h,027h,02eh,027h,0b3h,020h,020h,027h,005h,020h,007h,020h,027h,020h,022h,022h	; b4db  ''.'.  '. . ' ""
	defb 029h,005h,022h,007h,022h,029h,022h,023h,023h,02ah,005h,023h,007h,023h,02ah,023h	; b4eb  ).".")"##*.#.#*#
	defb 025h,025h,02ch,005h,025h,007h,025h,02ch,025h,0a8h,0a9h,00fh,0a7h,0a1h,031h,033h	; b4fb  %%,.%.%,%.....13
	defb 035h,038h,03dh,03fh,041h,0a8h,0a9h,009h,0a7h,0b6h,0b2h,0b4h	; b50b  58=?A.......

; ----------------------------------------------------------------------
; DATOS pista_23_C: portada (23), canal C
;   0xb517..0xb594  (125 bytes)
DATA_pista_23_C:
	defb 0b0h,0cdh,0a9h,019h,0a7h,09fh,007h,033h,036h,03ah,033h,036h,03ah,033h,036h,02fh	; b517  .......36:36:36/
	defb 033h,036h,02fh,027h,036h,02fh,033h,031h,035h,038h,031h,035h,038h,031h,035h,02eh	; b527  36/'6/315815815.
	defb 031h,035h,02eh,031h,035h,02eh,031h,009h,0b2h,008h,042h,03fh,0b3h,0b2h,008h,041h	; b537  15.15.1...B?...A
	defb 03dh,0b3h,0b2h,006h,03fh,03bh,0b3h,0b2h,002h,03dh,03ah,0b3h,0b2h,004h,03bh,038h	; b547  =...?....=:....8
	defb 0b3h,0b2h,004h,03dh,03ah,0b3h,0b2h,004h,03fh,03bh,0b3h,0b2h,004h,03dh,03ah,0b3h	; b557  ...=:...?....=:.
	defb 0b2h,008h,042h,03fh,0b3h,0b2h,008h,03bh,038h,0b3h,0b2h,008h,03dh,03ah,0b3h,0b2h	; b567  ..B?....8...=:..
	defb 008h,03fh,03bh,0b3h,0b2h,008h,041h,03dh,0b3h,0a8h,0a9h,01bh,0a7h,007h,0a1h,031h	; b577  .?....A=.......1
	defb 033h,035h,038h,03dh,03fh,041h,0a8h,0a9h,019h,0a7h,0b6h,03eh,0b5h	; b587  358=?A.....>.

; ----------------------------------------------------------------------
; DATOS pista_24_A: final (24), canal A
;   0xb594..0xb65e  (202 bytes)
DATA_pista_24_A:
	defb 0b0h,0c8h,0a9h,00fh,0a0h,007h,0a7h,0b2h,002h,046h,03ah,0b3h,0b2h,002h,048h,03ch	; b594  .........F:...H<
	defb 0b3h,0b2h,002h,049h,03dh,0b3h,0b2h,002h,04bh,03fh,0b3h,0b2h,003h,004h,03fh,005h	; b5a4  ...I=...K?....?.
	defb 03ch,004h,038h,007h,0a1h,03fh,03fh,03ch,03ch,038h,038h,035h,004h,036h,09eh,007h	; b5b4  <.8..??<<885.6..
	defb 03dh,0a0h,003h,03dh,0a8h,0a9h,013h,0a7h,007h,049h,049h,048h,048h,046h,046h,044h	; b5c4  =..=.....IIHHFFD
	defb 044h,0a8h,0a9h,00fh,0a7h,004h,03fh,005h,03ch,004h,038h,007h,0a1h,03fh,03fh,03ch	; b5d4  D.....?.<.8..??<
	defb 03ch,038h,038h,035h,004h,036h,007h,03dh,005h,03ch,007h,03dh,03fh,002h,041h,007h	; b5e4  <885.6.=.<.=?.A.
	defb 0a1h,09eh,0b2h,003h,005h,044h,007h,044h,044h,044h,009h,044h,044h,007h,044h,044h	; b5f4  .....D.DDD.DD.DD
	defb 0b3h,005h,044h,007h,044h,044h,044h,009h,044h,044h,007h,044h,009h,044h,044h,007h	; b604  ..D.DDD.DD.D.DD.
	defb 044h,0a0h,0b3h,004h,03fh,005h,03ch,004h,038h,007h,0a1h,03fh,03fh,03ch,03ch,038h	; b614  D...?.<.8..??<<8
	defb 038h,035h,004h,036h,007h,03dh,003h,03dh,007h,049h,049h,048h,048h,046h,046h,044h	; b624  85.6.=.=.IIHHFFD
	defb 044h,004h,03fh,005h,03ch,004h,038h,007h,0a1h,03fh,03fh,03ch,03ch,038h,038h,035h	; b634  D.?.<.8..??<<885
	defb 004h,036h,007h,03dh,005h,03ch,007h,03dh,03fh,001h,041h,007h,0a1h,09eh,040h,040h	; b644  .6.=.<.=?.A...@@
	defb 040h,042h,042h,042h,042h,044h,044h,044h,044h,0feh	; b654  @BBBBDDDD.

; ----------------------------------------------------------------------
; DATOS pista_24_B: final (24), canal B
;   0xb65e..0xb72c  (206 bytes)
DATA_pista_24_B:
	defb 0b0h,0c8h,0a9h,00fh,0a7h,0a0h,007h,0b2h,002h,042h,036h,0b3h,0b2h,002h,044h,038h	; b65e  .........B6...D8
	defb 0b3h,0b2h,002h,046h,03ah,0b3h,0b2h,002h,048h,03ch,0b3h,0b2h,003h,004h,03ch,005h	; b66e  ...F:...H<....<.
	defb 038h,004h,035h,007h,0a1h,03ch,03ch,038h,038h,035h,035h,031h,004h,033h,09eh,007h	; b67e  8.5..<<88551.3..
	defb 046h,0a0h,003h,046h,007h,046h,046h,044h,044h,042h,042h,041h,041h,004h,03ch,005h	; b68e  F..F.FFDDBBAA.<.
	defb 038h,004h,035h,007h,0a1h,03ch,03ch,038h,038h,035h,035h,031h,004h,033h,007h,03ah	; b69e  8.5..<<88551.3.:
	defb 005h,038h,007h,03ah,03ch,002h,03dh,007h,0a1h,0a8h,0a9h,015h,0a7h,005h,03ah,007h	; b6ae  .8.:<.=.......:.
	defb 033h,036h,033h,03ah,033h,036h,005h,03ch,007h,035h,038h,035h,03ch,035h,038h,005h	; b6be  363:36.<.585<58.
	defb 03dh,007h,036h,03ah,036h,03dh,036h,03ah,005h,03fh,007h,038h,03ah,03ch,03dh,03ch	; b6ce  =.6:6=6:.?.8:<=<
	defb 03ah,038h,0a8h,0a9h,00fh,0a7h,0b3h,004h,03ch,005h,038h,004h,035h,007h,0a1h,03ch	; b6de  :8......<.8.5..<
	defb 03ch,038h,038h,035h,035h,031h,004h,033h,007h,046h,003h,046h,007h,046h,046h,044h	; b6ee  <88551.3.F.F.FFD
	defb 044h,042h,042h,041h,041h,004h,03ch,005h,038h,004h,035h,007h,0a1h,03ch,03ch,038h	; b6fe  DBBAA.<.8.5..<<8
	defb 038h,035h,035h,031h,004h,033h,007h,03ah,005h,038h,007h,03ah,03ch,001h,03dh,007h	; b70e  8551.3.:.8.:<.=.
	defb 0a1h,09eh,03dh,03dh,03dh,03fh,03fh,03fh,03fh,03dh,03dh,03dh,03dh,0feh	; b71e  ..===????====.

; ----------------------------------------------------------------------
; DATOS pista_24_C: final (24), canal C
;   0xb72c..0xb7f8  (204 bytes)
DATA_pista_24_C:
	defb 0b0h,0c8h,0a9h,009h,0a7h,0b2h,004h,09fh,007h,020h,02ch,020h,009h,02ch,02ch,0b3h	; b72c  ......... , .,,.
	defb 0b2h,003h,007h,025h,025h,02ch,025h,0a1h,025h,02ch,025h,022h,022h,029h,022h,0a1h	; b73c  ...%%,%.%,%"")".
	defb 022h,029h,022h,027h,027h,02eh,027h,0a1h,027h,02eh,027h,020h,020h,022h,022h,024h	; b74c  ")"''.'.'.'  ""$
	defb 024h,020h,009h,020h,020h,007h,025h,025h,02ch,025h,0a1h,025h,02ch,025h,022h,022h	; b75c  $ .  .%%,%.%,%""
	defb 029h,022h,0a1h,022h,029h,022h,027h,027h,02eh,027h,029h,029h,030h,029h,02ah,02ah	; b76c  )".")"''.'))0)**
	defb 031h,02ah,0a1h,02ah,031h,005h,02ch,007h,02ch,029h,029h,02ah,02ah,02bh,005h,02ch	; b77c  1*.*1.,.,))**+.,
	defb 007h,02ch,029h,029h,02ah,02ah,02bh,005h,02ch,007h,02ch,029h,029h,02ah,02ah,02bh	; b78c  .,))**+.,.,))**+
	defb 005h,02ch,007h,02ch,02ch,02ch,02ch,020h,02ch,02ch,0b3h,007h,025h,025h,02ch,025h	; b79c  .,.,,,, ,,..%%,%
	defb 0a1h,025h,02ch,025h,022h,022h,029h,022h,0a1h,022h,029h,022h,027h,027h,02eh,027h	; b7ac  .%,%"")".")"''.'
	defb 0a1h,027h,02eh,027h,020h,020h,022h,022h,024h,024h,020h,009h,020h,020h,007h,025h	; b7bc  .'.'  ""$$ .  .%
	defb 025h,02ch,025h,0a1h,025h,02ch,025h,022h,022h,029h,022h,0a1h,022h,029h,022h,027h	; b7cc  %,%.%,%"")".")"'
	defb 027h,02eh,027h,029h,029h,030h,029h,02ah,02ah,031h,02ah,0a1h,02ah,031h,02ah,0a1h	; b7dc  '.'))0)**1*.*1*.
	defb 021h,021h,021h,023h,023h,023h,023h,025h,025h,025h,025h,0feh	; b7ec  !!!####%%%%.

; ----------------------------------------------------------------------
; DATOS pista_25_A: pelea (25), canal A
;   0xb7f8..0xb827  (47 bytes)
DATA_pista_25_A:
	defb 0b0h,0aah,0a9h,015h,0a7h,0b4h,003h,0b8h,0b6h,0fdh,0b7h,0a0h,007h,0b2h,002h,0b2h	; b7f8  ................
	defb 008h,040h,03fh,0b3h,0b2h,008h,043h,042h,0b3h,0b3h,0b2h,008h,044h,043h,0b3h,0b2h	; b808  .@?...CB....DC..
	defb 008h,043h,042h,0b3h,0b2h,008h,044h,043h,0b3h,0b2h,008h,045h,044h,0b3h,0b5h	; b818  .CB...DC...ED..

; ----------------------------------------------------------------------
; DATOS pista_25_B: pelea (25), canal B
;   0xb827..0xb857  (48 bytes)
DATA_pista_25_B:
	defb 0b0h,0aah,0a9h,009h,0a7h,09fh,007h,0b2h,002h,0b2h,010h,025h,0b3h,0b2h,010h,028h	; b827  ...........%...(
	defb 0b3h,0b3h,0b2h,010h,029h,0b3h,0b2h,010h,028h,0b3h,0b2h,010h,029h,0b3h,0b2h,010h	; b837  ....)...(...)...
	defb 02ah,0b3h,0b6h,02ch,0b8h,0b0h,0aah,0a9h,01bh,0a7h,0b4h,003h,0b8h,0b6h,051h,0b8h	; b847  *..,..........Q.

; ----------------------------------------------------------------------
; DATOS pista_26_A: ultima pelea (26), canal A
;   0xb857..0xb8e3  (140 bytes)
DATA_pista_26_A:
	defb 0b0h,0c3h,0a9h,01bh,0a7h,0a0h,007h,0b2h,006h,033h,0b3h,034h,034h,0a8h,0a9h,00fh	; b857  .........3.44...
	defb 0a7h,0b4h,06eh,0b8h,0b6h,068h,0b8h,007h,0a1h,041h,041h,03fh,041h,044h,043h,041h	; b867  ..n..h...AA?ADCA
	defb 0a1h,005h,043h,007h,041h,043h,041h,038h,03ah,03ch,005h,03fh,007h,03ah,005h,03ch	; b877  ..C.ACA8:<.?.:.<
	defb 007h,0a1h,041h,0b7h,007h,00ah,048h,046h,0b7h,007h,00bh,044h,0b7h,007h,00ah,043h	; b887  ..A...HF...D...C
	defb 041h,0b7h,007h,00bh,03fh,004h,041h,007h,044h,043h,043h,044h,043h,001h,041h,007h	; b897  A...?.A.DCCDC.A.
	defb 044h,041h,041h,03fh,041h,004h,03fh,007h,0a1h,044h,041h,03fh,041h,004h,03fh,007h	; b8a7  DAA?A.?..DA?A.?.
	defb 0a1h,044h,043h,041h,044h,043h,041h,044h,005h,043h,007h,03fh,0b7h,007h,003h,03ch	; b8b7  .DCADCAD.C.?...<
	defb 007h,0a1h,044h,043h,041h,005h,043h,007h,041h,043h,005h,044h,043h,007h,041h,043h	; b8c7  ..DCA.C.AC.DC.AC
	defb 005h,044h,005h,0a1h,046h,044h,046h,002h,046h,005h,0a1h,0b5h	; b8d7  .D..FDF.F...

; ----------------------------------------------------------------------
; DATOS pista_26_B: ultima pelea (26), canal B
;   0xb8e3..0xb967  (132 bytes)
DATA_pista_26_B:
	defb 0b0h,0c3h,0a9h,009h,0a7h,09fh,007h,0b2h,006h,027h,0b3h,028h,028h,0b2h,008h,029h	; b8e3  .........'.((..)
	defb 0b3h,0b2h,008h,027h,0b3h,0b2h,006h,025h,0b3h,024h,024h,022h,022h,025h,029h,024h	; b8f3  ...'...%.$$""%)$
	defb 024h,027h,02bh,025h,025h,029h,02ch,024h,024h,027h,02bh,029h,029h,024h,024h,029h	; b903  $'+%%),$$'+))$$)
	defb 029h,024h,029h,022h,022h,025h,029h,024h,024h,027h,02bh,022h,022h,025h,029h,024h	; b913  )$)""%)$$'+""%)$
	defb 024h,027h,02bh,022h,022h,025h,029h,027h,027h,022h,027h,020h,020h,022h,022h,024h	; b923  $'+""%)''"'  ""$
	defb 024h,020h,020h,022h,022h,025h,029h,024h,024h,027h,02bh,029h,029h,024h,024h,029h	; b933  $  ""%)$$'+))$$)
	defb 029h,024h,029h,02ah,02ah,025h,025h,022h,022h,01eh,01eh,027h,027h,022h,022h,027h	; b943  )$)**%%""..''""'
	defb 027h,028h,028h,0b6h,0f0h,0b8h,0b0h,0c3h,0a9h,00fh,09fh,001h,0a7h,0a1h,0b4h,06eh	; b953  '((............n
	defb 0b8h,0b6h,061h,0b9h	; b963

; ----------------------------------------------------------------------
; DATOS pista_27_A: fase 0 (27), canal A
;   0xb967..0xb9ad  (70 bytes)
DATA_pista_27_A:
	defb 0b0h,0d2h,0a9h,00fh,0a0h,007h,0a7h,02fh,033h,031h,035h,033h,036h,035h,038h,0b4h	; b967  ......./3153658.
	defb 07ch,0b9h,0b6h,076h,0b9h,0b2h,002h,0b2h,008h,046h,042h,044h,042h,0b3h,0b2h,004h	; b977  |..v.....FBDB...
	defb 044h,041h,042h,041h,0b3h,0b2h,004h,044h,03dh,041h,03dh,0b3h,0b3h,03bh,03dh,03fh	; b987  DABA...D=A=...=?
	defb 03bh,03dh,03fh,03dh,03fh,041h,03dh,03fh,041h,03fh,041h,042h,03fh,041h,042h,041h	; b997  .=?=?A=?A?AB?ABA
	defb 042h,044h,041h,042h,044h,0b5h	; b9a7

; ----------------------------------------------------------------------
; DATOS pista_27_B: fase 0 (27), canal B
;   0xb9ad..0xba03  (86 bytes)
DATA_pista_27_B:
	defb 0b0h,0d2h,0a9h,009h,0a7h,09fh,007h,020h,027h,022h,029h,023h,02ah,025h,02ch,0b2h	; b9ad  ....... '")#*%,.
	defb 002h,0b2h,008h,027h,02eh,0b3h,0b2h,008h,023h,02ah,0b3h,0b2h,008h,025h,02ch,0b3h	; b9bd  ...'....#*...%,.
	defb 0b2h,008h,022h,029h,0b3h,0b3h,020h,027h,020h,027h,020h,027h,022h,029h,022h,029h	; b9cd  ..").. ' ' '")")
	defb 022h,029h,023h,02ah,023h,02ah,023h,02ah,025h,02ch,025h,02ch,025h,02ch,0b6h,0bch	; b9dd  ")#*#*#*%,%,%,..
	defb 0b9h,0b0h,0d2h,0a9h,01bh,0a0h,007h,0a7h,047h,04bh,049h,04dh,04bh,04eh,04dh,050h	; b9ed  ........GKIMKNMP
	defb 0b4h,07ch,0b9h,0b6h,0fdh,0b9h	; b9fd

; ----------------------------------------------------------------------
; DATOS pista_28_A: ciudad (28), canal A
;   0xba03..0xbaaa  (167 bytes)
DATA_pista_28_A:
	defb 0b0h,07dh,0a9h,00fh,0a7h,0b4h,00eh,0bah,0b6h,008h,0bah,0a0h,005h,041h,009h,0a1h	; ba03  .}...........A..
	defb 03ch,007h,041h,045h,043h,041h,045h,005h,043h,009h,043h,007h,045h,0b7h,005h,009h	; ba13  <.AECAE.C.C.E...
	defb 03eh,007h,0a1h,009h,03eh,040h,005h,041h,009h,0a1h,03ah,03eh,041h,007h,045h,043h	; ba23  >...>@.A..:>A.EC
	defb 041h,043h,001h,041h,005h,041h,009h,0a1h,03ch,007h,041h,045h,043h,041h,045h,005h	; ba33  AC.A.A..<.AECAE.
	defb 043h,009h,043h,007h,045h,0b7h,005h,009h,03eh,007h,0a1h,009h,03eh,040h,005h,041h	; ba43  C.C.E...>...>@.A
	defb 009h,0a1h,03ah,03eh,041h,007h,045h,043h,041h,043h,002h,041h,007h,041h,043h,003h	; ba53  ..:>A.ECAC.A.AC.
	defb 045h,007h,0a1h,048h,045h,041h,005h,043h,009h,043h,007h,045h,0b7h,005h,009h,03eh	; ba63  E..HEA.C.C.E...>
	defb 009h,0a1h,007h,041h,009h,043h,003h,045h,009h,0a1h,006h,04ah,007h,045h,041h,005h	; ba73  ...A.C.E...J.EA.
	defb 043h,009h,043h,007h,045h,0b7h,005h,009h,03eh,009h,0a1h,007h,03eh,009h,040h,005h	; ba83  C.C.E...>...>.@.
	defb 041h,009h,03ah,03eh,045h,0b7h,005h,009h,043h,007h,041h,043h,005h,045h,009h,046h	; ba93  A.:>E...C.AC.E.F
	defb 045h,043h,0b7h,003h,009h,048h,0b5h	; baa3

; ----------------------------------------------------------------------
; DATOS pista_28_B: ciudad (28), canal B
;   0xbaaa..0xbb53  (169 bytes)
DATA_pista_28_B:
	defb 0b0h,07dh,0a9h,009h,0a7h,0a0h,007h,0b2h,002h,029h,009h,021h,024h,0a1h,029h,007h	; baaa  .}.......).!$.).
	defb 021h,0b3h,0b2h,002h,02bh,009h,023h,026h,0a1h,02bh,007h,023h,0b3h,029h,009h,022h	; baba  !...+.#&.+.#.)."
	defb 026h,0a1h,029h,007h,022h,029h,028h,026h,028h,0b2h,002h,029h,009h,021h,024h,0a1h	; baca  &.).")(&(..).!$.
	defb 029h,007h,021h,0b3h,0b2h,002h,029h,009h,021h,024h,0a1h,029h,007h,021h,0b3h,0b2h	; bada  ).!...).!$.).!..
	defb 002h,02bh,009h,023h,026h,0a1h,02bh,007h,023h,0b3h,029h,009h,022h,026h,0a1h,029h	; baea  .+.#&.+.#.)."&.)
	defb 007h,022h,029h,028h,026h,028h,029h,009h,021h,024h,0a1h,029h,007h,021h,029h,021h	; bafa  .")(&().!$.).!)!
	defb 028h,021h,0b2h,002h,0b2h,002h,02dh,009h,026h,029h,0a1h,02dh,007h,026h,0b3h,0b2h	; bb0a  (!....-.&).-.&..
	defb 002h,02bh,009h,023h,026h,0a1h,02bh,007h,023h,0b3h,0b3h,029h,009h,022h,026h,0a1h	; bb1a  .+.#&.+.#..)."&.
	defb 029h,007h,022h,028h,009h,021h,024h,0a1h,028h,007h,021h,029h,009h,022h,026h,0a1h	; bb2a  )."(.!$.(.!)."&.
	defb 029h,007h,022h,02bh,009h,024h,026h,0a1h,028h,029h,02bh,0b6h,0afh,0bah,0b0h,07dh	; bb3a  )."+.$&.()+....}
	defb 0a9h,017h,0a7h,0b4h,00eh,0bah,0b6h,04dh,0bbh	; bb4a  .......M.

; ----------------------------------------------------------------------
; DATOS pista_29_A: mar (29), canal A
;   0xbb53..0xbbbc  (105 bytes)
DATA_pista_29_A:
	defb 0b0h,078h,0a9h,00fh,0a0h,0a7h,0b4h,05fh,0bbh,0b6h,059h,0bbh,003h,03ch,007h,03ch	; bb53  .x....._..Y..<.<
	defb 03fh,03eh,041h,03ch,009h,043h,0b7h,002h,009h,043h,003h,03ch,007h,03ch,043h,041h	; bb63  ?>A<.C...C.<.<CA
	defb 03eh,006h,03ch,009h,03ah,002h,03ch,003h,03ch,007h,03ch,03eh,03fh,041h,003h,03ch	; bb73  >.<.:.<.<.<>?A.<
	defb 005h,03ah,007h,046h,044h,002h,043h,007h,041h,03fh,002h,043h,007h,043h,046h,003h	; bb83  .:.FD.C.A?.C.CF.
	defb 048h,007h,048h,04ah,04bh,04dh,002h,048h,007h,046h,044h,003h,046h,007h,043h,044h	; bb93  H.HJKM.H.FD.F.CD
	defb 046h,048h,002h,046h,007h,044h,043h,003h,044h,007h,041h,043h,044h,046h,002h,044h	; bba3  FH.F.DC.D.ACDF.D
	defb 007h,043h,041h,003h,043h,041h,03fh,03eh,0b5h	; bbb3  .CA.CA?>.

; ----------------------------------------------------------------------
; DATOS pista_29_B: mar (29), canal B
;   0xbbbc..0xbc0d  (81 bytes)
DATA_pista_29_B:
	defb 0b0h,078h,0a9h,011h,0a7h,09fh,009h,0b2h,008h,024h,030h,02bh,030h,0b3h,0b2h,008h	; bbbc  .x.......$0+0...
	defb 020h,02ch,027h,02ch,0b3h,0b2h,008h,022h,02eh,029h,02eh,0b3h,0b2h,004h,027h,033h	; bbcc   ,',...".)....'3
	defb 02eh,033h,0b3h,0b2h,008h,02bh,037h,0b3h,0b2h,008h,02ch,038h,033h,038h,0b3h,0b2h	; bbdc  .3...+7...,838..
	defb 008h,027h,033h,02eh,033h,0b3h,0b2h,008h,029h,035h,030h,035h,0b3h,0b2h,010h,02bh	; bbec  .'3.3...)505...+
	defb 037h,0b3h,0b6h,0c1h,0bbh,0b0h,078h,0a9h,00fh,0a0h,0a7h,0b4h,05fh,0bbh,0b6h,007h	; bbfc  7.....x....._...
	defb 0bch	; bc0c

; ----------------------------------------------------------------------
; DATOS pista_30_A: aldea y selva (30), canal A
;   0xbc0d..0xbc89  (124 bytes)
DATA_pista_30_A:
	defb 0b0h,0afh,0a9h,00fh,0a7h,0b4h,018h,0bch,0b6h,012h,0bch,0a0h,0b2h,002h,007h,0a1h	; bc0d  ................
	defb 03ah,038h,036h,035h,036h,009h,035h,036h,035h,033h,001h,035h,0b3h,0b2h,002h,007h	; bc1d  :8656.5653.5....
	defb 0a1h,038h,036h,034h,033h,034h,009h,033h,034h,033h,031h,001h,033h,0b3h,007h,0a1h	; bc2d  .86434.3431.3...
	defb 03ah,038h,036h,035h,036h,038h,03ah,005h,03ch,007h,0a1h,009h,03ch,03ah,005h,038h	; bc3d  :86568:.<...<:.8
	defb 035h,007h,0a1h,03ah,038h,036h,035h,036h,009h,035h,036h,035h,033h,001h,035h,007h	; bc4d  5..:8656.5653.5.
	defb 0a1h,038h,036h,034h,033h,034h,036h,038h,005h,03ah,007h,0a1h,009h,03ah,038h,005h	; bc5d  .8643468.:...:8.
	defb 036h,033h,007h,0a1h,038h,009h,036h,038h,036h,034h,007h,033h,034h,036h,038h,003h	; bc6d  63..8.6864.3468.
	defb 03ah,09eh,009h,03ah,03ah,0a1h,03ah,0a1h,0a1h,0a1h,0a1h,0b5h	; bc7d  :..::.:.....

; ----------------------------------------------------------------------
; DATOS pista_30_B: aldea y selva (30), canal B
;   0xbc89..0xbcc5  (60 bytes)
DATA_pista_30_B:
	defb 0b0h,0afh,0a9h,009h,0a7h,09fh,007h,0b2h,008h,022h,029h,02ah,029h,0b3h,0b2h,008h	; bc89  .........")*)...
	defb 020h,027h,028h,027h,0b3h,0b2h,008h,022h,029h,02ah,029h,0b3h,0b2h,006h,020h,027h	; bc99   '('...")*)... '
	defb 028h,027h,0b3h,003h,022h,009h,022h,022h,0a1h,022h,0a1h,0a1h,0a1h,0a1h,0b6h,08eh	; bca9  ('..".""."......
	defb 0bch,0b0h,0afh,0a9h,00fh,0a7h,0b4h,018h,0bch,0b6h,012h,0bch	; bcb9  ............

; ----------------------------------------------------------------------
; DATOS pista_31_A: base (31), canal A
;   0xbcc5..0xbd55  (144 bytes)
DATA_pista_31_A:
	defb 0b0h,0beh,0a9h,01bh,0a7h,09fh,007h,033h,033h,035h,035h,036h,036h,037h,037h,0a8h	; bcc5  .......33556677.
	defb 0a9h,00fh,0a7h,0b4h,0deh,0bch,0b6h,0d8h,0bch,007h,0b2h,003h,046h,0b3h,0b2h,003h	; bcd5  ............F...
	defb 043h,0b3h,0b2h,003h,03fh,0b3h,046h,046h,043h,043h,03fh,03fh,03ch,0b2h,003h,03dh	; bce5  C...?.FFCC??<..=
	defb 0b3h,0b2h,00bh,044h,0b3h,043h,044h,0b2h,003h,046h,0b3h,0b2h,003h,043h,0b3h,0b2h	; bcf5  ...D.CD..F...C..
	defb 003h,03fh,0b3h,046h,046h,043h,043h,03fh,03fh,03ch,0b2h,003h,03dh,0b3h,0b2h,00ah	; bd05  .?.FFCC??<..=...
	defb 044h,0b3h,043h,044h,046h,0b2h,003h,048h,0b3h,0b2h,003h,044h,0b3h,0b2h,003h,041h	; bd15  D.CDF..H...D...A
	defb 0b3h,048h,048h,044h,044h,041h,041h,03ch,0b2h,006h,03fh,0b3h,046h,046h,044h,044h	; bd25  .HHDDAA<..?.FFDD
	defb 043h,0b2h,003h,044h,0b3h,043h,044h,0b2h,006h,03dh,0b3h,03fh,03fh,0b2h,004h,041h	; bd35  C..D.CD..=.??..A
	defb 0b3h,043h,043h,044h,044h,0b2h,002h,0b2h,005h,046h,0b3h,03fh,046h,03fh,0b3h,0b5h	; bd45  .CCDD....F.?F?..

; ----------------------------------------------------------------------
; DATOS pista_31_B: base (31), canal B
;   0xbd55..0xbdf7  (162 bytes)
DATA_pista_31_B:
	defb 0b0h,0beh,0a9h,009h,0a7h,09fh,007h,027h,027h,029h,029h,02ah,02ah,02bh,02bh,0b2h	; bd55  .......''))**++.
	defb 002h,0b2h,003h,007h,02ch,0b3h,009h,02ch,02ch,0b2h,007h,007h,02ch,0b3h,009h,02ch	; bd65  ....,..,,...,..,
	defb 02ch,007h,02ch,02ch,02ch,02ch,0b2h,003h,02ah,0b3h,009h,02ah,02ah,0b2h,007h,007h	; bd75  ,.,,,,..*..**...
	defb 02ah,0b3h,009h,02ah,02ah,007h,02ah,02ah,02ah,02ah,0b3h,0b2h,003h,007h,025h,0b3h	; bd85  *..**.****....%.
	defb 009h,025h,025h,0b2h,007h,007h,025h,0b3h,009h,025h,025h,007h,025h,025h,025h,025h	; bd95  .%%...%..%%.%%%%
	defb 0b2h,003h,024h,0b3h,009h,024h,024h,0b2h,004h,007h,024h,0b3h,0b2h,003h,007h,029h	; bda5  ..$..$$...$....)
	defb 0b3h,009h,029h,029h,0b2h,004h,007h,029h,0b3h,0b2h,003h,007h,02eh,0b3h,009h,02eh	; bdb5  ..))...)........
	defb 02eh,0b2h,007h,007h,02eh,0b3h,009h,02eh,02eh,007h,02eh,02eh,02eh,02eh,0b2h,004h	; bdc5  ................
	defb 027h,0b3h,0b2h,004h,007h,029h,0b3h,0b2h,004h,007h,02ah,0b3h,0b2h,004h,007h,02bh	; bdd5  '....)....*....+
	defb 0b3h,0b6h,064h,0bdh,0b0h,0beh,0a9h,01bh,0a0h,001h,0a7h,0a1h,0b4h,0deh,0bch,0b6h	; bde5  ..d.............
	defb 0f1h,0bdh	; bdf5

; ----------------------------------------------------------------------
; DATOS pista_32_A: menu (32), canal A
;   0xbdf7..0xbe79  (130 bytes)
DATA_pista_32_A:
	defb 0b0h,0c8h,0a9h,00fh,0a0h,0a7h,0b4h,003h,0beh,0b6h,0fdh,0bdh,0b2h,002h,005h,041h	; bdf7  ...............A
	defb 007h,041h,005h,041h,007h,041h,041h,042h,005h,044h,007h,044h,044h,042h,042h,041h	; be07  .A.A.AAB.D.DDBBA
	defb 041h,048h,048h,048h,005h,048h,007h,048h,048h,048h,048h,048h,048h,048h,046h,046h	; be17  AHHH.H.HHHHHHHFF
	defb 044h,044h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,004h,044h,005h	; be27  DDBBBBBBBBBBB.D.
	defb 042h,007h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,04bh,003h,044h,007h	; be37  B.DDDDDDDDDDK.D.
	defb 0a1h,0b3h,005h,04dh,04dh,04dh,007h,04eh,04dh,007h,04bh,005h,048h,003h,044h,007h	; be47  ...MMM.NM.K.H.D.
	defb 0a1h,005h,046h,046h,046h,007h,044h,046h,007h,049h,005h,04bh,003h,04dh,007h,0a1h	; be57  ..FFF.DF.I.K.M..
	defb 04eh,04dh,04bh,003h,04eh,007h,0a1h,050h,04eh,04dh,003h,050h,007h,0a1h,001h,055h	; be67  NMK.N..PNM.P...U
	defb 0a1h,0b5h	; be77

; ----------------------------------------------------------------------
; DATOS pista_32_B: menu (32), canal B
;   0xbe79..0xbef5  (124 bytes)
DATA_pista_32_B:
	defb 0b0h,0c8h,0a9h,009h,0a7h,07ch,0b2h,002h,09fh,007h,0b2h,002h,025h,02ch,025h,02ch	; be79  .....|......%,%,
	defb 025h,029h,025h,029h,0b3h,0b2h,002h,029h,030h,029h,030h,029h,02ch,029h,02ch,0b3h	; be89  %)%)...)0)0),),.
	defb 0b2h,002h,025h,02eh,025h,02eh,025h,02ah,025h,02ah,0b3h,027h,030h,027h,030h,027h	; be99  ..%.%.%*%*.'0'0'
	defb 02ch,027h,02ch,027h,02ch,027h,02ch,027h,030h,027h,033h,0b3h,0b2h,002h,0b2h,002h	; bea9  ,',',','0'3.....
	defb 031h,02eh,029h,02eh,0b3h,0b2h,002h,030h,02ch,029h,02ch,0b3h,0b3h,02ah,02eh,031h	; beb9  1.)....0,),..*.1
	defb 02ah,02eh,025h,02ah,02eh,027h,02ch,030h,027h,02ch,030h,027h,02ch,031h,02ch,029h	; bec9  *.%*.',0',0',1,)
	defb 02ch,031h,02ch,029h,02ch,027h,02ch,030h,033h,027h,02ch,030h,033h,0b6h,07fh,0beh	; bed9  ,1,),',03',03...
	defb 0b0h,0c8h,0a9h,017h,0a0h,0a7h,0b4h,003h,0beh,0b6h,0efh,0beh	; bee9  ............

; ----------------------------------------------------------------------
; DATOS pista_33_A: clave (33), canal A
;   0xbef5..0xbf67  (114 bytes)
DATA_pista_33_A:
	defb 0b0h,0b4h,0a9h,00fh,0a7h,0a0h,007h,03ah,03ah,03eh,03fh,041h,045h,043h,045h,009h	; bef5  .......::>?AECE.
	defb 046h,048h,046h,045h,001h,046h,0b4h,011h,0bfh,0b6h,00bh,0bfh,007h,035h,03ah,03ch	; bf05  FHFE.F.......5:<
	defb 005h,03eh,007h,03ch,005h,03ah,007h,03ah,03ch,03eh,005h,03ch,007h,03ah,005h,03ch	; bf15  .>.<.:.:<>.<.:.<
	defb 007h,03ch,03eh,03fh,005h,041h,009h,041h,0a1h,041h,0a1h,09fh,045h,045h,043h,043h	; bf25  .<>?.A.A.A..EECC
	defb 041h,041h,03fh,03fh,0a0h,003h,03eh,007h,0a1h,03eh,03fh,03eh,005h,03ch,007h,03eh	; bf35  AA??..>..>?>.<.>
	defb 005h,03fh,007h,03fh,041h,03fh,005h,03eh,007h,03fh,005h,041h,007h,03fh,041h,043h	; bf45  .?.?A?.>.?.A.?AC
	defb 005h,045h,043h,041h,048h,009h,09fh,0b2h,002h,046h,048h,046h,045h,0b3h,0a0h,046h	; bf55  .ECAH....FHFE..F
	defb 0a1h,0b5h	; bf65

; ----------------------------------------------------------------------
; DATOS pista_33_B: clave (33), canal B
;   0xbf67..0xbf80  (25 bytes)
DATA_pista_33_B:
	defb 0b0h,0b4h,0a9h,017h,0a7h,0a0h,007h,03ah,03ah,03eh,041h,03ch,03fh,043h,041h,045h	; bf67  .......::>A<?CAE
	defb 048h,001h,046h,0b4h,011h,0bfh,0b6h,07ah,0bfh	; bf77  H.F....z.

; ----------------------------------------------------------------------
; DATOS pista_33_C: clave (33), canal C
;   0xbf80..0xbfd8  (88 bytes)
DATA_pista_33_C:
	defb 0b0h,0b4h,0a9h,009h,0a7h,09fh,007h,022h,022h,026h,027h,029h,02dh,02bh,02dh,02bh	; bf80  .......""&')-+-+
	defb 02dh,001h,02eh,004h,0a1h,007h,0b2h,002h,022h,026h,029h,0b3h,022h,026h,0b2h,002h	; bf90  -......."&)."&..
	defb 024h,027h,02bh,0b3h,024h,027h,029h,02dh,030h,029h,02dh,02bh,029h,027h,0b2h,002h	; bfa0  $'+.$')-0)-+)'..
	defb 026h,02ah,02dh,0b3h,026h,02ah,0b2h,002h,024h,027h,02bh,0b3h,024h,027h,0b2h,002h	; bfb0  &*-.&*..$'+.$'..
	defb 022h,026h,029h,0b3h,022h,026h,0b2h,002h,029h,02dh,030h,0b3h,029h,02dh,02eh,02dh	; bfc0  "&)."&..)-0.)-.-
	defb 029h,02dh,009h,02eh,0a1h,0b6h,093h,0bfh	; bfd0  )-......

; ----------------------------------------------------------------------
; DATOS relleno_B: Bytes FFh hasta el final
;   0xbfd8..0xc000  (40 bytes)
DATA_relleno_B:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfd8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfe8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bff8  ........
