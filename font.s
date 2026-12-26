; Vector font from Mental Hangover (Scoopex 1990), part 6.
; Ripped by obviousdisaster/neokortex
;
; Characters:  !-.:?ABCDEFGHIJKLMNOPQRSTUVWXYZ  (no digits; anything else is blank)
; Glyph:  dc.b edges, then x,y points.  x 0-24, y 0-10, y=0 is the bottom.
;         Each point joins to the next.  $ff = lift the pen, new outline.
;         'edges' counts lines drawn, so stop when it runs out.  Outlines are closed.
; Fill even-odd (blitter exclusive fill). The demo advances 30 units per character.
; Lookup: (char-32)*2 -> word offset from vfont.

vfont:
	dc.w	g_20-vfont,g_21-vfont,g_20-vfont,g_20-vfont,g_20-vfont,g_20-vfont,g_20-vfont,g_20-vfont
	dc.w	g_20-vfont,g_20-vfont,g_20-vfont,g_20-vfont,g_20-vfont,g_2d-vfont,g_2e-vfont,g_20-vfont
	dc.w	g_20-vfont,g_20-vfont,g_20-vfont,g_20-vfont,g_20-vfont,g_20-vfont,g_20-vfont,g_20-vfont
	dc.w	g_20-vfont,g_20-vfont,g_3a-vfont,g_20-vfont,g_20-vfont,g_20-vfont,g_20-vfont,g_3f-vfont
	dc.w	g_20-vfont,g_41-vfont,g_42-vfont,g_43-vfont,g_44-vfont,g_45-vfont,g_46-vfont,g_47-vfont
	dc.w	g_48-vfont,g_49-vfont,g_4a-vfont,g_4b-vfont,g_4c-vfont,g_4d-vfont,g_4e-vfont,g_4f-vfont
	dc.w	g_50-vfont,g_51-vfont,g_52-vfont,g_53-vfont,g_54-vfont,g_55-vfont,g_56-vfont,g_57-vfont
	dc.w	g_58-vfont,g_59-vfont,g_5a-vfont
g_20:			; ' '
	dc.b	0
g_21:			; '!'
	dc.b	8
	dc.b	8,0,8,2,16,2,16,0,8,0,$ff
	dc.b	8,4,8,10,16,10,16,4,8,4
g_3f:			; '?'
	dc.b	10
	dc.b	8,0,8,3,16,3,16,0,8,0,$ff
	dc.b	8,4,12,7,0,8,0,10,24,10,16,4,8,4
g_3a:			; ':'
	dc.b	8
	dc.b	8,2,8,4,16,4,16,2,8,2,$ff
	dc.b	8,6,8,8,16,8,16,6,8,6
g_2e:			; '.'
	dc.b	4
	dc.b	8,0,8,3,16,3,16,0,8,0
g_2d:			; '-'
	dc.b	4
	dc.b	0,3,0,7,24,7,24,3,0,3
g_41:			; 'A'
	dc.b	12
	dc.b	0,0,0,10,24,10,24,0,16,0,16,3,8,3,8,0,0,0,$ff
	dc.b	8,5,8,7,16,7,16,5,8,5
g_42:			; 'B'
	dc.b	12
	dc.b	0,10,24,10,24,5,18,4,24,3,24,0,0,0,0,10,$ff
	dc.b	8,2,8,7,16,7,8,4,16,2,8,2
g_43:			; 'C'
	dc.b	8
	dc.b	0,10,24,10,24,7,8,6,8,2,24,2,24,0,0,0,0,10
g_44:			; 'D'
	dc.b	8
	dc.b	0,10,24,10,24,2,0,0,0,10,$ff
	dc.b	8,7,16,7,16,3,8,2,8,7
g_45:			; 'E'
	dc.b	12
	dc.b	0,10,24,10,24,8,8,7,8,6,16,6,16,4,8,4,8,2,24,2,24,0,0,0,0,10
g_46:			; 'F'
	dc.b	10
	dc.b	0,0,0,10,24,10,24,8,8,7,8,6,16,6,16,4,8,4,8,0,0,0
g_47:			; 'G'
	dc.b	12
	dc.b	0,0,0,10,24,10,24,7,8,7,8,2,16,2,16,3,12,3,12,5,24,5,24,0,0,0
g_48:			; 'H'
	dc.b	12
	dc.b	0,0,0,10,8,10,8,6,16,6,16,10,24,10,24,0,16,0,16,4,8,4,8,0,0,0
g_49:			; 'I'
	dc.b	12
	dc.b	0,10,24,10,24,6,16,6,16,2,24,2,24,0,0,0,0,2,8,2,8,6,0,6,0,10
g_4a:			; 'J'
	dc.b	8
	dc.b	0,0,0,4,8,4,8,2,16,2,16,10,24,10,24,0,0,0
g_4b:			; 'K'
	dc.b	11
	dc.b	0,0,0,10,8,10,8,6,16,10,24,10,12,5,24,0,16,0,8,4,8,0,0,0
g_4c:			; 'L'
	dc.b	6
	dc.b	0,10,8,10,8,2,24,3,24,0,0,0,0,10
g_4d:			; 'M'
	dc.b	12
	dc.b	0,0,0,10,8,10,12,6,16,10,24,10,24,0,16,0,16,7,12,3,8,7,8,0,0,0
g_4e:			; 'N'
	dc.b	10
	dc.b	0,0,0,10,8,10,16,3,16,10,24,10,24,0,16,0,8,7,8,0,0,0
g_4f:			; 'O'
	dc.b	8
	dc.b	0,0,0,10,24,10,24,0,0,0,$ff
	dc.b	8,2,8,7,16,7,16,2,8,2
g_50:			; 'P'
	dc.b	10
	dc.b	0,10,24,10,24,4,8,3,8,0,0,0,0,10,$ff
	dc.b	8,7,16,7,16,5,8,5,8,7
g_51:			; 'Q'
	dc.b	10
	dc.b	0,0,0,10,24,10,24,0,0,0,$ff
	dc.b	8,2,8,7,16,7,16,3,12,4,12,2,8,2
g_52:			; 'R'
	dc.b	13
	dc.b	0,10,24,10,24,4,16,3,24,0,14,0,8,3,8,0,0,0,0,10,$ff
	dc.b	8,7,16,7,16,5,8,5,8,7
g_53:			; 'S'
	dc.b	12
	dc.b	0,10,24,10,24,8,8,7,8,5,24,5,24,0,0,0,0,2,16,2,16,3,0,4,0,10
g_54:			; 'T'
	dc.b	8
	dc.b	8,0,8,6,0,6,0,10,24,10,24,6,16,6,16,0,8,0
g_55:			; 'U'
	dc.b	8
	dc.b	0,10,8,10,8,3,16,3,16,10,24,10,24,0,0,0,0,10
g_56:			; 'V'
	dc.b	6
	dc.b	12,0,0,10,8,10,12,4,16,10,24,10,12,0
g_57:			; 'W'
	dc.b	12
	dc.b	0,0,0,10,8,10,8,3,12,5,16,3,16,10,24,10,24,0,16,0,12,2,8,0,0,0
g_58:			; 'X'
	dc.b	12
	dc.b	0,0,0,3,8,5,0,10,8,10,12,7,16,10,24,10,16,5,24,3,24,0,12,3,0,0
g_59:			; 'Y'
	dc.b	9
	dc.b	16,0,8,0,8,4,0,10,8,10,12,7,16,10,24,10,16,4,16,0
g_5a:			; 'Z'
	dc.b	10
	dc.b	0,10,24,10,24,7,12,2,24,2,24,0,0,0,0,2,16,7,0,7,0,10
	even
