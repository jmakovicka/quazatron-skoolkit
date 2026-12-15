  ORG $61AC

; Master data pointer directory
;
; Eleven 16-bit pointers used throughout the game code to locate all major data
; tables: city level maps, UI tile strings, droid designations, droid component
; loadouts, lift tables, map schematic coordinates, component stats, custom
; font bitmaps, compressed encyclopedia sentences, and sound effects.
  DEFW $61C5              ; Pointer to 61C5 (8 isometric city level maps, 2048
                          ; bytes)
  DEFW $69C5              ; Pointer to 69C5 (HUD, border, and logo tile
                          ; strings)
  DEFW $6BBE              ; Pointer to 6BBE (33 droid class 2-character
                          ; designations)
  DEFW $6C00              ; Pointer to 6C00 (34 droid component loadout
                          ; definitions)
  DEFW $6C88              ; Pointer to 6C88 (21 inter-level lift connections)
  DEFW $6D07              ; Pointer to 6D07 (8 level map schematic entries)
  DEFW $6D30              ; Pointer to 6D30 (8 lift shaft schematic entries)
  DEFW $6D59              ; Pointer to 6D59 (40 droid component stat records)
  DEFW $6DF9              ; Pointer to 6DF9 (184 8x8 custom font & UI tile
                          ; bitmaps)
  DEFW $73B9              ; Pointer to 73B9 (159 word-indexed encyclopedia &
                          ; game messages)
  DEFW $772C              ; Pointer to 772C (16 beeper sound effect
                          ; definitions)



  ORG $61C5

; Level 0 isometric map data (16x16 tiles)
;
; 256-byte grid (16x16 tiles) defining Level 0 of the city. Each byte packs the
; tile elevation in the high nibble (bits 4-7, height 0-15) and the tile
; feature type in the low nibble (bits 0-2): 0 = plain floor, 1 = NE/SW ramp, 2
; = NW/SE ramp, 3 = lift pad, 4 = computer terminal, 5 = floor grating, 6 =
; energy recharger pad. See the Maps page for full details.
  DEFB $70,$70,$70,$70,$70,$70,$70,$70,$70,$70,$81,$80,$91,$90,$A1,$A0
  DEFB $50,$53,$61,$60,$60,$60,$60,$72,$70,$70,$70,$80,$80,$90,$94,$A2
  DEFB $52,$50,$61,$60,$60,$60,$60,$60,$60,$60,$70,$70,$83,$80,$91,$90
  DEFB $40,$40,$40,$40,$40,$40,$40,$40,$46,$60,$60,$70,$70,$80,$80,$80
  DEFB $30,$30,$30,$30,$30,$30,$30,$41,$40,$50,$60,$60,$70,$70,$82,$82
  DEFB $30,$35,$35,$35,$35,$30,$30,$30,$40,$50,$54,$60,$60,$70,$70,$70
  DEFB $30,$30,$30,$35,$35,$35,$35,$30,$40,$50,$50,$54,$60,$60,$72,$72
  DEFB $32,$32,$30,$30,$30,$30,$30,$30,$40,$50,$50,$50,$60,$60,$60,$60
  DEFB $20,$20,$20,$20,$20,$20,$26,$30,$40,$50,$50,$50,$60,$60,$60,$60
  DEFB $10,$10,$10,$10,$21,$20,$20,$32,$40,$50,$50,$50,$60,$60,$60,$60
  DEFB $12,$10,$15,$15,$10,$14,$20,$20,$40,$50,$50,$50,$50,$50,$50,$50
  DEFB $00,$10,$15,$15,$10,$10,$22,$20,$40,$56,$50,$50,$50,$50,$50,$50
  DEFB $00,$10,$10,$15,$15,$15,$10,$20,$40,$52,$52,$52,$52,$52,$52,$50
  DEFB $00,$10,$10,$10,$15,$15,$10,$20,$40,$40,$40,$40,$40,$40,$40,$50
  DEFB $00,$00,$10,$10,$10,$10,$10,$20,$20,$20,$31,$41,$40,$40,$40,$50
  DEFB $00,$00,$00,$00,$00,$11,$10,$21,$20,$20,$31,$41,$40,$40,$40,$50

; Level 1 isometric map data (16x16 tiles)
;
; 256-byte grid (16x16 tiles) defining Level 1 of the city. Each byte packs the
; tile elevation in the high nibble (bits 4-7, height 0-15) and the tile
; feature type in the low nibble (bits 0-2): 0 = plain floor, 1 = NE/SW ramp, 2
; = NW/SE ramp, 3 = lift pad, 4 = computer terminal, 5 = floor grating, 6 =
; energy recharger pad. See the Maps page for full details.
  DEFB $B0,$B0,$B0,$B0,$C0,$C0,$C0,$C0,$D1,$D0,$D0,$E0,$F0,$F0,$F0,$F0
  DEFB $B0,$B6,$B0,$B0,$C0,$C0,$C0,$C0,$C0,$D0,$D0,$E0,$F1,$F0,$F3,$F0
  DEFB $45,$44,$B0,$B0,$B0,$B0,$B0,$C2,$C0,$D0,$D0,$E0,$E0,$E4,$F0,$F0
  DEFB $42,$42,$B0,$B0,$B0,$B0,$B0,$B0,$C2,$D0,$D0,$E0,$E0,$E0,$F2,$F0
  DEFB $30,$30,$30,$30,$30,$B0,$B5,$B0,$B0,$D0,$D0,$E2,$E0,$E0,$E0,$E0
  DEFB $32,$30,$30,$30,$30,$B0,$B5,$B5,$B0,$D0,$D0,$D0,$D0,$D0,$D0,$E2
  DEFB $20,$20,$20,$20,$20,$B0,$B0,$B0,$B0,$B0,$B0,$B0,$D2,$D2,$D0,$D0
  DEFB $20,$20,$20,$23,$20,$20,$20,$30,$30,$30,$34,$B0,$C0,$C0,$D1,$D0
  DEFB $20,$20,$20,$20,$20,$20,$20,$30,$35,$35,$30,$B0,$C0,$C0,$D1,$D0
  DEFB $10,$10,$10,$22,$20,$20,$20,$30,$35,$35,$30,$B0,$C0,$C0,$D1,$D0
  DEFB $12,$10,$10,$10,$21,$20,$20,$31,$30,$35,$30,$B0,$C0,$C0,$C0,$C0
  DEFB $00,$00,$00,$10,$10,$10,$10,$10,$30,$35,$30,$B0,$B0,$B0,$B0,$C2
  DEFB $00,$05,$00,$04,$10,$10,$10,$10,$30,$35,$30,$B0,$B0,$B0,$B0,$B0
  DEFB $00,$05,$00,$00,$00,$10,$16,$10,$30,$35,$30,$45,$55,$60,$60,$60
  DEFB $00,$00,$05,$05,$00,$10,$10,$10,$30,$35,$30,$45,$55,$60,$63,$60
  DEFB $00,$00,$00,$00,$00,$11,$10,$10,$30,$30,$30,$41,$51,$61,$60,$60

; Level 2 isometric map data (16x16 tiles)
;
; 256-byte grid (16x16 tiles) defining Level 2 of the city. Each byte packs the
; tile elevation in the high nibble (bits 4-7, height 0-15) and the tile
; feature type in the low nibble (bits 0-2): 0 = plain floor, 1 = NE/SW ramp, 2
; = NW/SE ramp, 3 = lift pad, 4 = computer terminal, 5 = floor grating, 6 =
; energy recharger pad. See the Maps page for full details.
  DEFB $F0,$F0,$F0,$F0,$F0,$F0,$F0,$F0,$F0,$F0,$F0,$F0,$F0,$F0,$F0,$F0
  DEFB $F2,$F2,$F2,$F2,$F2,$F2,$F2,$F2,$F0,$F5,$F0,$F0,$F0,$F6,$F5,$F0
  DEFB $E2,$E2,$E2,$E2,$E2,$E2,$E2,$E2,$F0,$F0,$F5,$F0,$F0,$F5,$F0,$F0
  DEFB $D2,$D2,$D2,$D2,$D2,$D2,$D2,$D2,$F0,$F3,$F0,$F5,$F5,$F0,$F0,$F0
  DEFB $C2,$C2,$C2,$C2,$C2,$C2,$C2,$C2,$F0,$F0,$F5,$F0,$F0,$F5,$F0,$F0
  DEFB $B2,$B2,$B2,$B2,$B2,$B2,$B2,$B2,$F0,$F5,$F0,$F0,$F0,$F0,$F5,$F0
  DEFB $A2,$A2,$A2,$A2,$A2,$A2,$A2,$A2,$F0,$F0,$F0,$F3,$F0,$F0,$F0,$F0
  DEFB $90,$90,$90,$90,$90,$90,$90,$95,$95,$90,$90,$A1,$A0,$A4,$B0,$B0
  DEFB $90,$90,$90,$90,$90,$90,$90,$90,$95,$95,$90,$90,$A0,$A0,$B0,$B0
  DEFB $60,$71,$81,$80,$80,$80,$91,$90,$90,$95,$95,$90,$A0,$A6,$B1,$B0
  DEFB $60,$60,$60,$60,$60,$80,$80,$84,$90,$90,$95,$95,$90,$90,$90,$90
  DEFB $50,$50,$50,$50,$60,$63,$80,$80,$92,$90,$90,$95,$95,$90,$90,$90
  DEFB $52,$52,$52,$50,$62,$60,$60,$80,$80,$80,$80,$80,$80,$80,$80,$80
  DEFB $42,$42,$42,$50,$50,$50,$56,$50,$50,$70,$75,$70,$82,$80,$80,$80
  DEFB $32,$32,$32,$50,$50,$50,$50,$50,$50,$75,$70,$75,$70,$80,$80,$80
  DEFB $10,$21,$20,$20,$20,$20,$20,$20,$20,$20,$20,$31,$30,$30,$30,$30

; Level 3 isometric map data (16x16 tiles)
;
; 256-byte grid (16x16 tiles) defining Level 3 of the city. Each byte packs the
; tile elevation in the high nibble (bits 4-7, height 0-15) and the tile
; feature type in the low nibble (bits 0-2): 0 = plain floor, 1 = NE/SW ramp, 2
; = NW/SE ramp, 3 = lift pad, 4 = computer terminal, 5 = floor grating, 6 =
; energy recharger pad. See the Maps page for full details.
  DEFB $30,$30,$C0,$D1,$D0,$D0,$D0,$E1,$E0,$E0,$F0,$F0,$F0,$F0,$F0,$F0
  DEFB $32,$33,$C0,$D1,$D0,$D0,$D0,$D0,$E0,$E0,$F0,$F0,$F5,$F5,$F6,$F0
  DEFB $20,$30,$C0,$C0,$C0,$C0,$C0,$D0,$E0,$E0,$F0,$F0,$F0,$F5,$F5,$F0
  DEFB $20,$30,$C2,$C2,$C2,$C0,$C0,$D0,$E0,$E0,$E0,$E4,$F0,$F0,$F0,$F0
  DEFB $20,$30,$30,$34,$B2,$C0,$C0,$D0,$D0,$D0,$E0,$E0,$F2,$F2,$F2,$F2
  DEFB $20,$20,$30,$30,$A0,$C0,$C0,$C0,$C4,$D0,$E1,$E0,$E0,$E0,$E0,$E0
  DEFB $20,$20,$30,$30,$A0,$C0,$C5,$C5,$C0,$D0,$D0,$D0,$D0,$D0,$D0,$D0
  DEFB $20,$20,$26,$30,$A0,$C0,$C5,$C5,$C0,$C0,$C0,$C0,$C0,$C0,$C6,$D2
  DEFB $20,$20,$20,$30,$A0,$C0,$C0,$C0,$C0,$C0,$C0,$C0,$C0,$C0,$C0,$C0
  DEFB $22,$22,$20,$30,$A3,$A0,$A0,$A0,$A0,$A0,$A0,$A0,$A0,$B1,$C1,$C0
  DEFB $10,$10,$20,$30,$30,$30,$41,$40,$51,$50,$61,$60,$60,$60,$64,$C0
  DEFB $10,$10,$20,$30,$35,$30,$30,$40,$40,$50,$50,$60,$60,$60,$60,$C0
  DEFB $10,$10,$20,$30,$35,$35,$30,$40,$40,$50,$50,$50,$50,$60,$60,$60
  DEFB $12,$12,$20,$30,$30,$30,$30,$40,$40,$50,$50,$50,$50,$60,$63,$60
  DEFB $00,$00,$20,$32,$32,$32,$32,$40,$40,$40,$40,$50,$50,$50,$50,$50
  DEFB $00,$00,$23,$20,$20,$20,$20,$24,$40,$40,$40,$40,$40,$40,$40,$40

; Level 4 isometric map data (16x16 tiles)
;
; 256-byte grid (16x16 tiles) defining Level 4 of the city. Each byte packs the
; tile elevation in the high nibble (bits 4-7, height 0-15) and the tile
; feature type in the low nibble (bits 0-2): 0 = plain floor, 1 = NE/SW ramp, 2
; = NW/SE ramp, 3 = lift pad, 4 = computer terminal, 5 = floor grating, 6 =
; energy recharger pad. See the Maps page for full details.
  DEFB $D0,$D0,$D0,$D0,$D0,$D0,$E1,$E0,$E0,$E0,$E0,$F1,$F0,$F0,$F0,$F0
  DEFB $D2,$D2,$D2,$D2,$D2,$D0,$D0,$E0,$E0,$E0,$E0,$E0,$F0,$F0,$F6,$F0
  DEFB $C2,$C2,$C2,$C2,$C2,$C0,$C0,$C0,$E0,$E5,$E0,$E0,$E0,$E5,$F0,$F0
  DEFB $60,$71,$81,$80,$84,$C2,$C0,$C0,$E0,$E0,$E5,$E0,$E5,$E0,$F0,$F0
  DEFB $62,$50,$50,$80,$80,$B2,$C0,$C0,$E0,$E0,$E0,$E3,$E0,$E0,$F0,$F0
  DEFB $50,$50,$50,$50,$50,$A2,$C1,$C0,$E0,$E0,$E5,$E0,$E5,$E0,$E0,$F2
  DEFB $50,$50,$55,$55,$50,$90,$C1,$C0,$E0,$E5,$E0,$E0,$E5,$E0,$E0,$E0
  DEFB $50,$50,$55,$55,$50,$90,$C1,$C0,$C0,$C4,$E0,$E0,$E5,$E5,$E5,$E0
  DEFB $52,$50,$50,$50,$50,$90,$C1,$C0,$C0,$C0,$E0,$E0,$E0,$E0,$E0,$E0
  DEFB $20,$20,$50,$50,$50,$90,$C1,$C0,$C0,$C0,$C0,$C0,$C0,$C0,$C0,$C0
  DEFB $20,$20,$20,$50,$50,$90,$96,$C2,$C2,$C2,$C2,$C2,$C2,$C0,$C0,$C0
  DEFB $22,$22,$20,$20,$50,$54,$90,$90,$90,$90,$90,$90,$A1,$B1,$C1,$C0
  DEFB $12,$12,$20,$20,$50,$50,$50,$50,$50,$50,$50,$50,$50,$50,$53,$50
  DEFB $00,$00,$10,$10,$10,$21,$20,$30,$30,$41,$40,$40,$40,$40,$51,$50
  DEFB $00,$06,$10,$10,$10,$10,$20,$30,$30,$30,$30,$30,$30,$30,$30,$30
  DEFB $00,$00,$11,$10,$10,$10,$20,$20,$20,$20,$20,$20,$20,$20,$31,$30

; Level 5 isometric map data (16x16 tiles)
;
; 256-byte grid (16x16 tiles) defining Level 5 of the city. Each byte packs the
; tile elevation in the high nibble (bits 4-7, height 0-15) and the tile
; feature type in the low nibble (bits 0-2): 0 = plain floor, 1 = NE/SW ramp, 2
; = NW/SE ramp, 3 = lift pad, 4 = computer terminal, 5 = floor grating, 6 =
; energy recharger pad. See the Maps page for full details.
  DEFB $D0,$D0,$D0,$D0,$D0,$D0,$D0,$E0,$F1,$F0,$F0,$F0,$F0,$F0,$F0,$F0
  DEFB $C0,$C0,$C0,$C0,$C0,$D2,$D0,$E0,$E0,$E0,$E0,$E0,$E0,$F0,$F5,$F0
  DEFB $C2,$C2,$C0,$C0,$C0,$C0,$D0,$D0,$D0,$D0,$E0,$E5,$E0,$F3,$F0,$F0
  DEFB $B0,$B0,$B0,$B0,$B0,$B0,$B0,$B0,$B0,$D0,$E0,$E5,$E0,$E0,$E0,$F0
  DEFB $B0,$B0,$B0,$B0,$B0,$B0,$B0,$B0,$B0,$D0,$E1,$E0,$E5,$E5,$E0,$F0
  DEFB $80,$91,$90,$90,$A1,$A0,$A0,$A0,$B2,$D0,$D0,$E2,$E0,$E0,$E0,$F0
  DEFB $80,$80,$80,$80,$80,$80,$A6,$A0,$A0,$A4,$D0,$D0,$D0,$D0,$E0,$F0
  DEFB $82,$82,$82,$82,$82,$80,$80,$A0,$A0,$A0,$B1,$B0,$B0,$D0,$E0,$F2
  DEFB $70,$70,$70,$70,$70,$80,$85,$84,$A0,$A0,$A0,$B0,$B0,$D0,$E0,$E0
  DEFB $60,$60,$60,$70,$75,$80,$80,$85,$80,$A0,$A0,$B0,$B0,$D0,$D0,$D0
  DEFB $62,$60,$60,$75,$70,$86,$80,$80,$80,$80,$A0,$B0,$B0,$C0,$D1,$D0
  DEFB $50,$60,$60,$70,$75,$70,$75,$70,$81,$80,$A2,$B0,$B0,$C0,$C6,$D0
  DEFB $50,$60,$60,$75,$70,$75,$70,$70,$81,$80,$90,$B0,$B0,$C0,$C0,$D0
  DEFB $50,$60,$60,$60,$60,$60,$72,$70,$81,$80,$90,$B0,$B0,$C0,$C0,$D0
  DEFB $50,$54,$60,$60,$60,$60,$60,$70,$81,$80,$92,$B0,$B0,$C1,$C0,$D0
  DEFB $50,$50,$50,$50,$50,$50,$53,$70,$81,$80,$80,$B0,$B0,$C1,$C0,$D0

; Level 6 isometric map data (16x16 tiles)
;
; 256-byte grid (16x16 tiles) defining Level 6 of the city. Each byte packs the
; tile elevation in the high nibble (bits 4-7, height 0-15) and the tile
; feature type in the low nibble (bits 0-2): 0 = plain floor, 1 = NE/SW ramp, 2
; = NW/SE ramp, 3 = lift pad, 4 = computer terminal, 5 = floor grating, 6 =
; energy recharger pad. See the Maps page for full details.
  DEFB $A0,$A0,$A0,$B1,$B0,$B0,$C1,$C0,$C0,$D1,$D0,$D0,$E1,$E0,$F0,$F0
  DEFB $60,$60,$83,$80,$80,$91,$A1,$B1,$B0,$B0,$D0,$D0,$D0,$E0,$F2,$F0
  DEFB $62,$60,$71,$70,$82,$80,$80,$80,$80,$B0,$D0,$D3,$D0,$E6,$E0,$E0
  DEFB $52,$50,$50,$50,$72,$70,$70,$81,$80,$B0,$D2,$D0,$D0,$D0,$D0,$E2
  DEFB $40,$51,$50,$50,$60,$60,$70,$70,$80,$B0,$C0,$C0,$C0,$C0,$C0,$D2
  DEFB $40,$40,$40,$52,$60,$60,$70,$70,$80,$B0,$B0,$B0,$B0,$B0,$B0,$C2
  DEFB $30,$41,$40,$40,$60,$60,$71,$70,$80,$80,$80,$91,$A1,$A0,$A0,$B2
  DEFB $30,$30,$30,$30,$30,$41,$40,$40,$51,$61,$71,$81,$91,$A1,$A0,$A0
  DEFB $20,$31,$30,$30,$30,$34,$42,$40,$40,$40,$50,$54,$80,$91,$90,$90
  DEFB $22,$20,$20,$32,$30,$30,$30,$35,$42,$40,$50,$50,$80,$80,$80,$92
  DEFB $10,$10,$20,$20,$32,$30,$35,$30,$35,$41,$51,$50,$50,$61,$60,$82
  DEFB $10,$10,$22,$20,$20,$20,$30,$35,$30,$30,$40,$50,$56,$50,$60,$72
  DEFB $10,$15,$10,$14,$20,$20,$20,$23,$32,$30,$42,$50,$50,$50,$60,$60
  DEFB $12,$10,$15,$10,$22,$20,$20,$20,$20,$30,$30,$30,$41,$40,$40,$40
  DEFB $00,$00,$10,$15,$10,$10,$10,$22,$20,$32,$30,$30,$30,$30,$30,$42
  DEFB $00,$00,$00,$00,$00,$00,$11,$10,$20,$20,$20,$20,$20,$20,$31,$30

; Level 7 isometric map data (16x16 tiles)
;
; 256-byte grid (16x16 tiles) defining Level 7 of the city. Each byte packs the
; tile elevation in the high nibble (bits 4-7, height 0-15) and the tile
; feature type in the low nibble (bits 0-2): 0 = plain floor, 1 = NE/SW ramp, 2
; = NW/SE ramp, 3 = lift pad, 4 = computer terminal, 5 = floor grating, 6 =
; energy recharger pad. See the Maps page for full details.
  DEFB $60,$60,$60,$B0,$B0,$D0,$D0,$D0,$E0,$E0,$E0,$E0,$F1,$F0,$F0,$F0
  DEFB $62,$62,$60,$B2,$B0,$B6,$D0,$D0,$D4,$E0,$E0,$E0,$E0,$E0,$E6,$F2
  DEFB $52,$52,$60,$A5,$B0,$B0,$C1,$D1,$D0,$D0,$D0,$D0,$E2,$E0,$E0,$E0
  DEFB $42,$42,$60,$90,$90,$90,$A5,$B5,$C5,$D0,$D0,$D0,$D0,$D0,$D0,$D0
  DEFB $32,$32,$60,$92,$92,$90,$A1,$B1,$C1,$D1,$D0,$D0,$D0,$D0,$D0,$D0
  DEFB $20,$20,$60,$80,$80,$80,$93,$A1,$A0,$A0,$A0,$A0,$A0,$A0,$A0,$A0
  DEFB $22,$20,$60,$80,$80,$80,$85,$80,$80,$90,$90,$90,$90,$90,$A1,$A0
  DEFB $10,$20,$60,$71,$70,$80,$80,$85,$80,$80,$90,$90,$90,$90,$90,$90
  DEFB $10,$20,$60,$60,$70,$82,$80,$80,$85,$80,$80,$91,$90,$90,$90,$90
  DEFB $10,$20,$60,$60,$70,$70,$81,$80,$80,$80,$80,$80,$80,$80,$80,$80
  DEFB $12,$26,$62,$60,$70,$70,$70,$70,$70,$70,$70,$70,$70,$70,$70,$70
  DEFB $00,$00,$50,$50,$50,$50,$50,$50,$61,$60,$60,$60,$60,$71,$70,$70
  DEFB $00,$00,$20,$20,$20,$24,$50,$50,$50,$50,$50,$50,$50,$50,$50,$50
  DEFB $00,$00,$22,$20,$20,$20,$20,$20,$20,$23,$52,$52,$52,$52,$52,$52
  DEFB $00,$00,$10,$10,$10,$10,$10,$10,$10,$20,$40,$40,$40,$40,$40,$40
  DEFB $00,$00,$00,$00,$00,$00,$00,$11,$10,$20,$31,$30,$30,$30,$41,$40

; UI panel, border, grapple board, and Quazatron logo tile strings
;
; Length-prefixed sequences of tile indices into the custom 8x8 tile set at
; 6DF9, looked up via B1E6 (pointer at 61AE). Includes the 5-row bottom red HUD
; status panel (69D3 160 bytes), the Grapple circuit-board frame, and the
; 2x14-tile metallic Quazatron title logo (6BA0 and 6BAF).
  DEFB $02,$6F,$6F        ; Tile string entry $01 (length 2)
  DEFB $01,$68            ; Tile string entry $02 (length 1)
  DEFB $04,$6E,$25,$25,$70 ; Tile string entry $03 (length 4)
  DEFB $03,$69,$78,$78    ; Tile string entry $04 (length 3)
  DEFB $A0,$2F,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30 ; Entry $05:
  DEFB $30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30 ; Bottom HUD
  DEFB $31,$40,$2B,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2D,$25,$2B,$2C ; control
  DEFB $33,$33,$2C,$2D,$25,$2B,$2C,$2C,$33,$2C,$2C,$2C,$2C,$2C,$2C,$2D ; panel (160
  DEFB $41,$40,$3D,$25,$25,$25,$25,$25,$25,$25,$25,$25,$3E,$25,$3D,$10 ; tiles = 5
  DEFB $32,$58,$0A,$3E,$25,$3D,$25,$25,$58,$25,$25,$25,$25,$25,$25,$3E ; rows x 32
  DEFB $41,$40,$54,$55,$55,$55,$55,$55,$55,$55,$55,$55,$56,$25,$54,$55 ; cols)
  DEFB $57,$57,$55,$56,$25,$54,$55,$55,$57,$55,$55,$55,$55,$55,$55,$56 ;
  DEFB $41,$54,$57,$57,$57,$57,$57,$57,$57,$57,$57,$57,$57,$57,$57,$57 ;
  DEFB $57,$57,$57,$57,$57,$57,$57,$57,$57,$57,$57,$57,$57,$57,$57,$57 ;
  DEFB $56                                                             ;
  DEFB $08,$62,$27,$63,$63,$63,$27,$63,$64 ; Tile string entry $06 (length 8)
  DEFB $08,$27,$63,$63,$63,$27,$65,$63,$27 ; Tile string entry $07 (length 8)
  DEFB $08,$27,$27,$63,$27,$65,$63,$63,$27 ; Tile string entry $08 (length 8)
  DEFB $08,$27,$63,$63,$27,$63,$63,$63,$64 ; Tile string entry $09 (length 8)
  DEFB $08,$62,$63,$27,$63,$63,$63,$63,$64 ; Tile string entry $0A (length 8)
  DEFB $08,$27,$63,$27,$63,$63,$63,$27,$64 ; Tile string entry $0B (length 8)
  DEFB $42,$29,$3F,$3F,$3F,$39,$39,$39,$3F,$3F,$3F,$35,$35,$38,$35,$35 ; Tile
  DEFB $3F,$3A,$3C,$3F,$3A,$3C,$3F,$36,$3F,$3F,$3F,$34,$3F,$34,$3F,$3F ; string
  DEFB $2A,$3D,$43,$3F,$3F,$5E,$5E,$5E,$3F,$3F,$3F,$5A,$5A,$5D,$5A,$5A ; entry $0C
  DEFB $3F,$5F,$61,$3F,$5F,$61,$3F,$5B,$3F,$3F,$3F,$59,$3F,$59,$3F,$44 ; (length
  DEFB $3E,$46,$47                                                     ; 66)
  DEFB $04,$2E,$3E,$3D,$2E ; Tile string entry $0D (length 4)
  DEFB $02,$8F,$91        ; Tile string entry $0E (length 2)
  DEFB $02,$90,$92        ; Tile string entry $0F (length 2)
  DEFB $02,$93,$95        ; Tile string entry $10 (length 2)
  DEFB $02,$94,$96        ; Tile string entry $11 (length 2)
  DEFB $04,$4C,$4D,$4A,$4B ; Tile string entry $12 (length 4)
  DEFB $04,$4E,$4F,$46,$47 ; Tile string entry $13 (length 4)
  DEFB $04,$50,$51,$3D,$2E ; Tile string entry $14 (length 4)
  DEFB $04,$50,$51,$48,$49 ; Tile string entry $15 (length 4)
  DEFB $04,$2E,$3E,$48,$49 ; Tile string entry $16 (length 4)
  DEFB $04,$4C,$4D,$3D,$2E ; Tile string entry $17 (length 4)
  DEFB $42,$2E,$3E,$3D,$42,$3A,$3B,$3B,$3B,$3C,$3F,$3F,$34,$3F,$3F,$3F ; Tile
  DEFB $34,$36,$3F,$3F,$3F,$37,$3F,$3F,$35,$35,$3F,$3F,$3F,$3F,$36,$3F ; string
  DEFB $38,$45,$3E,$52,$3F,$5F,$60,$60,$60,$61,$3F,$3F,$59,$3F,$3F,$3F ; entry $18
  DEFB $59,$5B,$3F,$3F,$3F,$5C,$3F,$3F,$5A,$5A,$3F,$3F,$3F,$3F,$5B,$3F ; (length
  DEFB $5D,$3F,$53                                                     ; 66)
  DEFB $04,$6E,$79,$79,$70 ; Tile string entry $19 (length 4)
  DEFB $03,$78,$78,$69    ; Tile string entry $1A (length 3)
  DEFB $20,$73,$25,$69,$78,$78,$78,$78,$78,$78,$78,$78,$78,$78,$78,$6B ; Tile
  DEFB $30,$30,$6C,$78,$78,$78,$78,$78,$78,$78,$78,$78,$78,$78,$69,$25 ; string
  DEFB $74                                                             ; entry $1B
                                                                       ; (length
                                                                       ; 32)
  DEFB $01,$6A            ; Tile string entry $1C (length 1)
  DEFB $02,$6D,$6D        ; Tile string entry $1D (length 2)
  DEFB $08,$27,$63,$63,$63,$27,$63,$63,$27 ; Tile string entry $1E (length 8)
  DEFB $08,$27,$63,$65,$27,$63,$63,$63,$64 ; Tile string entry $1F (length 8)
  DEFB $0E,$9C,$9D,$9E,$9F,$A0,$A1,$A2,$A3,$A4,$A5,$A6,$A7,$A8,$A9 ; Entry $20:
                                                                   ; QUAZATRON
                                                                   ; logo top
                                                                   ; row (14
                                                                   ; tiles
                                                                   ; $9C-$A9)
  DEFB $0E,$AA,$AB,$AC,$AD,$AE,$AF,$B0,$B1,$B2,$B3,$B4,$B5,$B6,$B7 ; Entry $21:
                                                                   ; QUAZATRON
                                                                   ; logo
                                                                   ; bottom row
                                                                   ; (14 tiles
                                                                   ; $AA-$B7)

; Droid class 2-character designation table
;
; 33 two-byte entries (referenced via 61B0) giving the mini-font glyph indices
; stamped onto each enemy droid's chassis by DB8C and decoded to full class
; names by B9D0. Includes two Graftgold Easter-egg classes: entry 27 (6BF4 'ST'
; = PROGRAMMER, Steve Turner) and entry 31 (6BFC 'AB' = ANDREWOID, Andrew
; Braybrook). See the Droids page.
  DEFB $01,$01
  DEFB $8E,$85
  DEFB $8E,$84
  DEFB $8D,$85
  DEFB $8D,$84
  DEFB $8D,$83
  DEFB $8C,$84
  DEFB $8C,$83
  DEFB $8C,$82
  DEFB $8C,$81
  DEFB $89,$83
  DEFB $89,$82
  DEFB $89,$81
  DEFB $8A,$82
  DEFB $8A,$81
  DEFB $8B,$7C
  DEFB $8A,$80
  DEFB $8A,$7F
  DEFB $89,$80
  DEFB $89,$7F
  DEFB $88,$82
  DEFB $8A,$7E
  DEFB $89,$7E
  DEFB $87,$81
  DEFB $88,$80
  DEFB $88,$7F
  DEFB $88,$7E
  DEFB $88,$7A
  DEFB $87,$7F
  DEFB $87,$7E
  DEFB $87,$7D
  DEFB $86,$7B
  DEFB $86,$7D

; Droid component loadout specifications
;
; 34 four-byte records (referenced via 61B2) specifying the installed
; components for KLP 2 (entry 0 at 6C00 copied to AF87 by E67C) and all 33
; enemy droid classes. Byte 0 high nibble = Drive tier; Byte 1 high nibble =
; Chassis tier, low nibble = Weapon tier; Byte 2 high nibble = Power tier; Byte
; 3 low nibble = Device tier.
  DEFB $00,$01,$00,$00
  DEFB $00,$00,$01,$00
  DEFB $42,$10,$01,$00
  DEFB $00,$10,$01,$00
  DEFB $11,$21,$01,$00
  DEFB $11,$21,$01,$00
  DEFB $22,$21,$11,$00
  DEFB $22,$22,$12,$00
  DEFB $22,$32,$12,$00
  DEFB $22,$32,$12,$45
  DEFB $31,$63,$32,$16
  DEFB $31,$73,$32,$24
  DEFB $31,$54,$32,$16
  DEFB $43,$41,$22,$00
  DEFB $43,$41,$23,$00
  DEFB $43,$41,$23,$03
  DEFB $42,$42,$33,$00
  DEFB $42,$42,$33,$03
  DEFB $42,$55,$43,$24
  DEFB $42,$55,$53,$45
  DEFB $42,$53,$44,$81
  DEFB $53,$43,$44,$02
  DEFB $52,$65,$54,$45
  DEFB $52,$53,$54,$45
  DEFB $52,$53,$54,$81
  DEFB $62,$54,$54,$81
  DEFB $51,$54,$54,$81
  DEFB $62,$63,$64,$45
  DEFB $63,$63,$64,$02
  DEFB $62,$63,$65,$81
  DEFB $72,$63,$65,$03
  DEFB $72,$74,$75,$16
  DEFB $72,$74,$75,$24
  DEFB $72,$74,$75,$45

; Inter-level lift connection table
;
; 21 six-byte records terminated by FF (referenced via 61B4 and searched by
; D356). Each record contains: level (0-7), tile X (high nibble), tile Y (high
; nibble), lift shaft index (0-7), levels above, and levels below.
  DEFB $01,$30,$70,$00,$00,$06
  DEFB $05,$60,$F0,$00,$06,$00
  DEFB $01,$E0,$E0,$01,$00,$03
  DEFB $03,$10,$10,$01,$03,$00
  DEFB $03,$20,$F0,$02,$00,$03
  DEFB $05,$D0,$20,$02,$03,$03
  DEFB $07,$60,$50,$02,$03,$00
  DEFB $00,$10,$10,$03,$00,$03
  DEFB $01,$E0,$10,$03,$03,$03
  DEFB $03,$E0,$D0,$03,$03,$00
  DEFB $00,$C0,$20,$04,$00,$03
  DEFB $02,$50,$B0,$04,$03,$03
  DEFB $03,$40,$90,$04,$03,$03
  DEFB $06,$B0,$20,$04,$03,$00
  DEFB $02,$90,$30,$05,$00,$03
  DEFB $04,$B0,$40,$05,$03,$03
  DEFB $06,$70,$C0,$05,$03,$00
  DEFB $02,$B0,$60,$06,$00,$03
  DEFB $04,$E0,$C0,$06,$03,$00
  DEFB $06,$20,$10,$07,$00,$03
  DEFB $07,$90,$D0,$07,$03,$00
  DEFB $FF                ; End-of-table terminator ($FF)

; Level map schematic display table
;
; 8 five-byte entries terminated by FF (referenced via 61B6 and drawn by D45F)
; defining the glyph code, display bitmap address, and attribute address for
; each of the 8 city levels on the lift/map schematic screen.
  DEFB $86,$6C,$40,$6C,$58
  DEFB $87,$C6,$40,$C6,$58
  DEFB $9E,$D1,$40,$D1,$58
  DEFB $88,$2A,$48,$2A,$59
  DEFB $9F,$35,$48,$35,$59
  DEFB $8A,$84,$48,$84,$59
  DEFB $8B,$8F,$48,$8F,$59
  DEFB $86,$EA,$48,$EA,$59
  DEFB $FF                ; End-of-table terminator ($FF)

; Lift shaft schematic display table
;
; 8 five-byte entries terminated by FF (referenced via 61B8 and drawn by D45F)
; defining the vertical shaft bitmap address, height in character rows, and
; attribute address on the lift/map schematic screen.
  DEFB $C6,$40,$07,$C6,$58
  DEFB $CA,$40,$04,$CA,$58
  DEFB $2B,$48,$07,$2B,$59
  DEFB $6D,$40,$07,$6D,$58
  DEFB $71,$40,$0A,$71,$58
  DEFB $D5,$40,$07,$D5,$58
  DEFB $D8,$40,$04,$D8,$58
  DEFB $8F,$48,$04,$8F,$59
  DEFB $FF                ; End-of-table terminator ($FF)

; Droid component stats and encyclopedia table
;
; 40 four-byte records (5 categories x 8 tiers, referenced via 61BA): Drives
; (6D59-6D78), Power units (6D79-6D98), Chassis (6D99-6DB8), Weapons
; (6DB9-6DD8), and Devices (6DD9-6DF8). Byte 0 = signed thrust/weight delta;
; Byte 1 = signed power delta; Byte 2 = class/graphic flags; Byte 3 = starting
; sentence index in 73B9.
  DEFB $06,$FF,$00,$05    ; Drive units (tiers 0-7: Linear Mk 1 through
  DEFB $07,$FF,$01,$09    ; Ultragrav)
  DEFB $08,$FE,$02,$0D    ;
  DEFB $09,$FD,$03,$11    ;
  DEFB $0A,$FD,$04,$15    ;
  DEFB $0C,$F8,$04,$19    ;
  DEFB $0D,$F0,$05,$1D    ;
  DEFB $0F,$E8,$05,$21    ;
  DEFB $FF,$02,$00,$25    ; Power units (tiers 0-7: Chemifax Mk 1 through
  DEFB $FF,$04,$01,$29    ; Cybonic)
  DEFB $FF,$06,$02,$2D    ;
  DEFB $FF,$0A,$03,$31    ;
  DEFB $01,$10,$04,$35    ;
  DEFB $FE,$18,$04,$39    ;
  DEFB $FD,$20,$05,$3D    ;
  DEFB $FC,$28,$05,$41    ;
  DEFB $FF,$00,$00,$45    ; Chassis units (tiers 0-7: Duralite through Coralloy
  DEFB $FF,$00,$01,$49    ; Mk 2)
  DEFB $FF,$FF,$02,$4D    ;
  DEFB $FF,$FE,$03,$51    ;
  DEFB $FF,$FD,$03,$55    ;
  DEFB $FE,$FC,$04,$59    ;
  DEFB $FE,$FA,$04,$5D    ;
  DEFB $FE,$F8,$05,$61    ;
  DEFB $00,$00,$07,$65    ; Weapon units (tiers 0-7: None through Disruptor)
  DEFB $FF,$FF,$03,$69    ;
  DEFB $FE,$FE,$04,$6D    ;
  DEFB $FD,$FD,$04,$71    ;
  DEFB $F8,$FA,$05,$75    ;
  DEFB $FB,$F8,$05,$79    ;
  DEFB $00,$00,$07,$01    ;
  DEFB $00,$00,$07,$01    ;
  DEFB $00,$00,$07,$7D    ; Device units (tiers 0-7: None through Ram Thruster)
  DEFB $FF,$00,$03,$81    ;
  DEFB $04,$F8,$04,$85    ;
  DEFB $00,$08,$05,$89    ;
  DEFB $FF,$F8,$05,$8D    ;
  DEFB $FF,$F0,$05,$91    ;
  DEFB $FF,$F0,$05,$95    ;
  DEFB $00,$00,$FF,$01    ;

; Custom 8x8 font and UI tile bitmaps (184 glyphs)
;
; 1,472 bytes defining 184 8x8-pixel glyphs (referenced via 61BC and plotted by
; B1FB). Quazatron does not use ASCII: digits '0'-'9' are 00-09 letters 'A'-'Z'
; are 0A-23 wide letters 'M' and 'W' span two 8x8 cells (16+26 and 20+28), '.'
; is 24 space is 25 UI/HUD/Grapple tiles occupy 29-79 the compact droid
; designation font occupies 7A-8F and the 28-tile metallic Quazatron logo
; occupies 9C-B7. See the Fonts & Text Encoding page.
  DEFB $00,$1C,$3E,$36,$3E,$1C,$00,$00 ; Glyphs $00-$09: Digits 0-9
  DEFB $00,$3C,$3C,$0C,$0C,$0C,$00,$00 ;
  DEFB $00,$7C,$7E,$0E,$1C,$38,$7E,$7E ;
  DEFB $3C,$3E,$06,$3C,$3E,$06,$3E,$3C ;
  DEFB $00,$0E,$1C,$38,$7E,$7E,$06,$06 ;
  DEFB $3E,$3E,$30,$3C,$3E,$06,$3E,$3C ;
  DEFB $00,$06,$0E,$1C,$3E,$36,$3E,$1C ;
  DEFB $00,$7E,$7E,$0E,$1C,$38,$70,$00 ;
  DEFB $1C,$3E,$36,$1C,$3E,$36,$3E,$1C ;
  DEFB $00,$1C,$3E,$36,$3E,$1C,$38,$30 ;
  DEFB $1C,$3E,$63,$7F,$7F,$63,$03,$03 ; Glyphs $0A-$23: Uppercase letters A-Z
  DEFB $7E,$7F,$67,$6E,$6E,$63,$0F,$0E ; (with left halves of wide M and W)
  DEFB $3E,$7E,$60,$60,$7E,$3E,$00,$00 ;
  DEFB $7E,$7F,$63,$63,$6F,$6E,$00,$00 ;
  DEFB $3F,$7F,$60,$3E,$3E,$60,$7F,$3F ;
  DEFB $3F,$7F,$60,$7E,$7E,$60,$60,$60 ;
  DEFB $3F,$7F,$60,$63,$7F,$3F,$03,$03 ;
  DEFB $63,$63,$6F,$6F,$63,$63,$03,$03 ;
  DEFB $18,$18,$18,$18,$18,$18,$00,$00 ;
  DEFB $06,$06,$06,$06,$3E,$3C,$00,$00 ;
  DEFB $63,$67,$7E,$7E,$67,$63,$03,$03 ;
  DEFB $60,$60,$60,$60,$7E,$7E,$00,$00 ;
  DEFB $3F,$3F,$33,$31,$31,$31,$00,$00 ;
  DEFB $7C,$7E,$67,$63,$63,$63,$00,$00 ;
  DEFB $3C,$7E,$66,$66,$7E,$3C,$00,$00 ;
  DEFB $7E,$7F,$63,$63,$6F,$6E,$60,$60 ;
  DEFB $3C,$7E,$66,$66,$7E,$3C,$06,$06 ;
  DEFB $7E,$7F,$63,$7F,$7E,$66,$03,$03 ;
  DEFB $0E,$1E,$18,$18,$0C,$06,$7E,$7C ;
  DEFB $7E,$7E,$18,$18,$18,$18,$00,$00 ;
  DEFB $63,$63,$63,$63,$7F,$3F,$00,$00 ;
  DEFB $6E,$6F,$63,$37,$3E,$1C,$00,$00 ;
  DEFB $1D,$3D,$31,$31,$3F,$1E,$00,$00 ;
  DEFB $63,$77,$1C,$1C,$77,$63,$00,$00 ;
  DEFB $6E,$6F,$63,$37,$3E,$1E,$0C,$0C ;
  DEFB $7F,$7F,$0E,$1C,$3F,$7F,$00,$00 ;
  DEFB $00,$00,$00,$00,$18,$18,$00,$00 ; Glyphs $24-$28: Period (.), Space,
  DEFB $00,$00,$00,$00,$00,$00,$00,$00 ; right half of M ($26), Grapple node
  DEFB $F0,$F8,$9C,$8C,$8C,$8C,$00,$00 ; ($27), right half of W ($28)
  DEFB $00,$7E,$42,$7E,$7E,$42,$7E,$00 ;
  DEFB $B8,$BC,$8C,$8C,$FC,$78,$00,$00 ;
  DEFB $00,$07,$18,$30,$70,$E0,$E0,$E1 ; Glyphs $29-$79: Circuit borders, HUD
  DEFB $00,$E0,$18,$0C,$0E,$07,$07,$87 ; panel, Grapple rails and status icons
  DEFB $01,$03,$07,$0F,$1E,$3C,$78,$F0 ;
  DEFB $FF,$FF,$FF,$00,$00,$00,$00,$FF ;
  DEFB $80,$C0,$E0,$F0,$78,$3C,$1E,$0F ;
  DEFB $81,$81,$81,$81,$81,$81,$81,$81 ;
  DEFB $00,$07,$18,$30,$70,$E0,$E0,$E0 ;
  DEFB $FF,$00,$00,$00,$00,$00,$00,$00 ;
  DEFB $00,$E0,$18,$0C,$0E,$07,$07,$07 ;
  DEFB $80,$80,$80,$80,$80,$80,$80,$80 ;
  DEFB $FF,$FF,$FF,$00,$00,$00,$00,$00 ;
  DEFB $FF,$00,$00,$00,$00,$18,$3C,$66 ;
  DEFB $FF,$00,$00,$00,$00,$00,$18,$7E ;
  DEFB $FF,$00,$00,$00,$00,$7E,$42,$42 ;
  DEFB $FF,$00,$00,$00,$00,$00,$00,$66 ;
  DEFB $FF,$18,$18,$18,$3C,$66,$C3,$C3 ;
  DEFB $FF,$00,$00,$00,$00,$00,$FF,$00 ;
  DEFB $FF,$00,$18,$FF,$80,$83,$84,$84 ;
  DEFB $FF,$00,$18,$FF,$00,$C3,$24,$24 ;
  DEFB $FF,$00,$18,$FF,$01,$C1,$21,$21 ;
  DEFB $E1,$E1,$E1,$E1,$E1,$E1,$E1,$E1 ;
  DEFB $87,$87,$87,$87,$87,$87,$87,$87 ;
  DEFB $FF,$00,$00,$00,$00,$00,$00,$FF ;
  DEFB $E0,$E0,$E0,$E0,$E0,$E0,$E0,$E0 ;
  DEFB $07,$07,$07,$07,$07,$07,$07,$07 ;
  DEFB $80,$80,$80,$80,$80,$80,$80,$FF ;
  DEFB $FF,$80,$80,$80,$80,$80,$80,$80 ;
  DEFB $FF,$01,$01,$01,$01,$01,$01,$01 ;
  DEFB $01,$01,$01,$01,$01,$01,$01,$FF ;
  DEFB $E7,$E4,$EC,$EC,$EC,$EC,$E4,$E7 ;
  DEFB $E1,$21,$31,$31,$31,$31,$21,$E1 ;
  DEFB $E0,$E1,$E1,$E0,$E0,$E1,$E1,$E0 ;
  DEFB $01,$81,$81,$01,$01,$81,$81,$01 ;
  DEFB $EF,$E8,$E0,$E1,$E1,$E0,$E8,$EF ;
  DEFB $F1,$11,$01,$81,$81,$01,$11,$F1 ;
  DEFB $82,$86,$8C,$89,$89,$8C,$86,$82 ;
  DEFB $47,$67,$37,$97,$97,$37,$67,$47 ;
  DEFB $81,$81,$83,$81,$81,$83,$81,$81 ;
  DEFB $87,$87,$C7,$87,$87,$C7,$87,$87 ;
  DEFB $8F,$8C,$80,$8C,$8C,$80,$8C,$8F ;
  DEFB $F7,$37,$07,$37,$37,$07,$37,$F7 ;
  DEFB $E1,$E0,$E0,$70,$30,$18,$07,$00 ;
  DEFB $87,$07,$07,$0E,$0C,$18,$E0,$00 ;
  DEFB $F0,$78,$3C,$1E,$0F,$07,$03,$01 ;
  DEFB $FF,$00,$00,$00,$00,$FF,$FF,$FF ;
  DEFB $0F,$1E,$3C,$78,$F0,$E0,$C0,$80 ;
  DEFB $00,$00,$00,$00,$00,$FF,$FF,$FF ;
  DEFB $01,$01,$01,$01,$01,$01,$01,$01 ;
  DEFB $66,$3C,$18,$00,$00,$00,$00,$FF ;
  DEFB $3C,$18,$00,$00,$00,$00,$00,$FF ;
  DEFB $42,$42,$7E,$00,$00,$00,$00,$FF ;
  DEFB $66,$00,$00,$00,$00,$00,$00,$FF ;
  DEFB $C3,$C3,$66,$3C,$18,$18,$18,$FF ;
  DEFB $00,$FF,$00,$00,$00,$00,$00,$FF ;
  DEFB $84,$84,$83,$80,$FF,$18,$00,$FF ;
  DEFB $24,$24,$C3,$00,$FF,$18,$00,$FF ;
  DEFB $21,$21,$C1,$01,$FF,$18,$00,$FF ;
  DEFB $00,$3F,$3F,$3F,$3F,$3F,$00,$00 ;
  DEFB $00,$FF,$FF,$FF,$FF,$FF,$00,$00 ;
  DEFB $00,$FC,$FC,$FC,$FC,$FC,$00,$00 ;
  DEFB $00,$C3,$C3,$C3,$C3,$C3,$00,$00 ;
  DEFB $00,$00,$00,$00,$00,$18,$18,$30 ;
  DEFB $00,$00,$00,$7E,$7E,$00,$00,$00 ;
  DEFB $18,$3C,$7E,$7E,$FF,$FF,$FF,$FF ;
  DEFB $3C,$3C,$3C,$3C,$3C,$3C,$3C,$3C ;
  DEFB $FF,$FF,$FF,$FF,$7E,$7E,$3C,$18 ;
  DEFB $0F,$3F,$FF,$FF,$FF,$FF,$3F,$0F ;
  DEFB $F0,$FC,$FF,$FF,$FF,$FF,$FC,$F0 ;
  DEFB $FF,$FF,$3C,$00,$00,$00,$00,$00 ;
  DEFB $03,$03,$07,$07,$07,$07,$03,$03 ;
  DEFB $00,$00,$00,$00,$00,$3C,$FF,$FF ;
  DEFB $C0,$C0,$E0,$E0,$E0,$E0,$C0,$C0 ;
  DEFB $00,$00,$00,$CF,$9F,$00,$00,$00 ;
  DEFB $00,$00,$00,$F3,$F9,$00,$00,$00 ;
  DEFB $C0,$F0,$FC,$FF,$FF,$FC,$F0,$C0 ;
  DEFB $03,$0F,$3F,$FF,$FF,$3F,$0F,$03 ;
  DEFB $00,$00,$FF,$FF,$FF,$FF,$FF,$FF ;
  DEFB $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ;
  DEFB $FF,$FF,$FF,$FF,$FF,$FF,$00,$00 ;
  DEFB $00,$00,$00,$FF,$FF,$00,$00,$00 ;
  DEFB $00,$00,$00,$00,$00,$00,$00,$FF ;
  DEFB $FF,$F1,$87,$E7,$E7,$E7,$E7,$EF ; Glyphs $7A-$8F: Compact droid
  DEFB $FF,$E3,$99,$91,$83,$99,$93,$87 ; designation mini-font (T B 0-9 A C S B
  DEFB $FF,$E3,$C9,$99,$99,$99,$93,$97 ; L D R U X)
  DEFB $FF,$F7,$E7,$C7,$E7,$E7,$E3,$CF ;
  DEFB $FF,$E3,$99,$F3,$E7,$CF,$99,$87 ;
  DEFB $FF,$E3,$99,$F9,$E3,$F9,$93,$C7 ;
  DEFB $FF,$FB,$93,$93,$81,$F3,$F3,$F7 ;
  DEFB $FF,$F1,$8F,$9F,$81,$F9,$93,$C7 ;
  DEFB $FF,$F1,$CF,$9F,$81,$99,$93,$C7 ;
  DEFB $FF,$E1,$99,$F3,$E7,$E7,$E7,$E7 ;
  DEFB $FF,$E3,$C9,$99,$C3,$C9,$99,$C3 ;
  DEFB $FF,$E3,$C9,$99,$81,$F9,$F3,$87 ;
  DEFB $FF,$C7,$99,$99,$89,$91,$99,$F9 ;
  DEFB $FF,$C7,$93,$99,$9F,$9F,$89,$E3 ;
  DEFB $FF,$C7,$99,$8F,$F3,$99,$C9,$E3 ;
  DEFB $FF,$87,$91,$99,$83,$99,$89,$E3 ;
  DEFB $FF,$9F,$9F,$9F,$9F,$9F,$8F,$F1 ;
  DEFB $FF,$C7,$93,$99,$99,$99,$89,$E3 ;
  DEFB $FF,$87,$9B,$89,$83,$93,$99,$F9 ;
  DEFB $FF,$9F,$99,$99,$99,$99,$89,$E3 ;
  DEFB $FF,$9F,$99,$E3,$E7,$C3,$99,$F9 ;
  DEFB $0F,$1F,$3F,$3F,$00,$3F,$33,$3B ;
  DEFB $07,$0C,$18,$38,$7F,$40,$40,$40 ; Glyphs $90-$9B: Auxiliary
  DEFB $F0,$F8,$FC,$FC,$00,$FC,$CC,$DC ; explosion/status icons
  DEFB $E0,$10,$08,$04,$FE,$02,$02,$02 ;
  DEFB $3B,$3B,$3B,$37,$0F,$04,$03,$01 ;
  DEFB $48,$55,$42,$40,$7F,$38,$1C,$0F ;
  DEFB $DC,$DC,$DC,$EC,$F0,$20,$C0,$80 ;
  DEFB $8A,$52,$22,$02,$FE,$04,$08,$F0 ;
  DEFB $02,$46,$D6,$FF,$FF,$7F,$57,$12 ;
  DEFB $44,$4C,$EE,$EF,$FF,$FF,$77,$21 ;
  DEFB $40,$62,$F3,$F7,$FF,$DD,$5C,$08 ;
  DEFB $10,$51,$7B,$FB,$FF,$FE,$EC,$44 ;
  DEFB $00,$3C,$FF,$FF,$FF,$FF,$3C,$00 ;
  DEFB $00,$07,$0F,$1C,$38,$70,$E0,$E0 ; Glyphs $9C-$B7: Metallic QUAZATRON
  DEFB $00,$F8,$FC,$0E,$06,$07,$07,$07 ; title logo tiles (2 rows x 14 cols)
  DEFB $00,$00,$30,$30,$30,$30,$30,$30 ;
  DEFB $00,$00,$33,$33,$33,$33,$33,$33 ;
  DEFB $00,$1F,$CF,$E0,$70,$38,$1C,$0E ;
  DEFB $00,$FF,$FF,$00,$01,$03,$07,$0E ;
  DEFB $00,$F8,$F1,$E3,$C7,$8E,$1C,$38 ;
  DEFB $00,$00,$E7,$E7,$60,$60,$60,$60 ;
  DEFB $00,$00,$FF,$FF,$C0,$C1,$C1,$C1 ;
  DEFB $00,$00,$FF,$FF,$00,$00,$BF,$9F ;
  DEFB $00,$00,$83,$C7,$CE,$CC,$CC,$8C ;
  DEFB $00,$00,$F0,$F8,$1C,$0C,$0C,$0C ;
  DEFB $00,$F8,$F8,$DC,$DC,$CE,$CE,$C7 ;
  DEFB $00,$E0,$70,$38,$1C,$0E,$07,$07 ;
  DEFB $70,$39,$1C,$0F,$07,$00,$03,$01 ;
  DEFB $07,$C6,$EE,$FC,$F8,$1C,$CE,$E7 ;
  DEFB $30,$38,$1F,$0F,$00,$00,$7F,$3F ;
  DEFB $33,$73,$E3,$C3,$00,$00,$FF,$FF ;
  DEFB $FF,$FF,$01,$00,$01,$03,$E7,$CF ;
  DEFB $1C,$B8,$71,$E3,$D7,$BE,$DD,$EB ;
  DEFB $7F,$FF,$C0,$80,$00,$00,$FF,$FF ;
  DEFB $E0,$E0,$60,$60,$00,$00,$FF,$FF ;
  DEFB $C1,$C1,$C1,$C1,$00,$00,$FF,$FF ;
  DEFB $8E,$87,$83,$81,$00,$00,$FF,$FF ;
  DEFB $0C,$0E,$87,$C3,$00,$00,$FF,$FF ;
  DEFB $0C,$1C,$F8,$F0,$00,$00,$FF,$FF ;
  DEFB $C7,$C3,$C3,$C1,$C1,$00,$FF,$FF ;
  DEFB $0E,$9C,$B8,$F0,$E0,$00,$80,$00 ;

; Compressed word-indexed encyclopedia and game messages
;
; 159 length-prefixed token strings (referenced via 61BE and printed by B265).
; Each token byte indexes (1-based) into the 226-entry custom-encoded word
; dictionary at 77C0, while token 45 inserts a line break. See the Fonts & Text
; Encoding page.
  DEFB $05,$28,$29,$3A,$13,$10 ; Msg $01: "PREPARE TO ENGAGE / SECURITY DEVICE"
  DEFB $03,$36,$37,$35    ; Msg $02: "LOCKED IN COMBAT"
  DEFB $03,$2E,$38,$39    ; Msg $03: "SELECT REQUIRED PARTS"
  DEFB $03,$0D,$46,$47    ; Msg $04: "DROID DATA DISPLAY"
  DEFB $02,$49,$4A        ; Msg $05: "LINEAR MK 1"
  DEFB $03,$4B,$4F,$61    ; Msg $06: "POWER REQ 10 K"
  DEFB $03,$4C,$54,$62    ; Msg $07: "THRUST... 60 E"
  DEFB $07,$63,$21,$64,$45,$65,$66,$67 ; Msg $08: "STANDARD DRIVE UNIT / WEAK
                                       ; BUT RELIABLE"
  DEFB $02,$49,$68        ; Msg $09: "LINEAR MK 2"
  DEFB $03,$4B,$4F,$61    ; Msg $0A: "POWER REQ 10 K"
  DEFB $03,$4C,$D6,$62    ; Msg $0B: "THRUST... 70 E"
  DEFB $0C,$69,$6A,$6B,$45,$6C,$6D,$6E,$6F,$45,$37,$22,$38 ; Msg $0C: "IMPROVED
                                                           ; LOAD CAPACITY /
                                                           ; ACHIEVED WITH NO
                                                           ; INCREASE / IN
                                                           ; POWER REQUIRED"
  DEFB $02,$49,$70        ; Msg $0D: "LINEAR MK 3"
  DEFB $03,$4B,$50,$61    ; Msg $0E: "POWER REQ 20 K"
  DEFB $03,$4C,$55,$62    ; Msg $0F: "THRUST... 80 E"
  DEFB $0E,$71,$72,$68,$64,$45,$69,$6A,$73,$74,$75,$45,$76,$22,$38 ; Msg $10:
                                                                   ; "AN
                                                                   ; OVERDRIVEN
                                                                   ; MK 2 UNIT
                                                                   ; / IMPROVED
                                                                   ; LOAD AT
                                                                   ; EXPENSE OF
                                                                   ; / EXTRA
                                                                   ; POWER
                                                                   ; REQUIRED"
  DEFB $02,$77,$4A        ; Msg $11: "GRAVITRONIC MK 1"
  DEFB $03,$4B,$51,$61    ; Msg $12: "POWER REQ 30 K"
  DEFB $03,$4C,$D7,$62    ; Msg $13: "THRUST... 90 E"
  DEFB $10,$78,$75,$79,$7A,$7B,$7C,$45,$7D,$7E,$7F,$37,$80,$45,$81,$29 ; Msg $14:
  DEFB $82                                                             ; "ONE OF
                                                                       ; THE FIRST
                                                                       ; ANTI GRAV
                                                                       ; / DRIVES
                                                                       ; MANY STILL
                                                                       ; IN USE /
                                                                       ; DUE TO
                                                                       ; RELIABILITY"
  DEFB $02,$77,$68        ; Msg $15: "GRAVITRONIC MK 2"
  DEFB $03,$4B,$51,$61    ; Msg $16: "POWER REQ 30 K"
  DEFB $03,$4C,$56,$62    ; Msg $17: "THRUST... 100 E"
  DEFB $0F,$69,$7B,$7C,$21,$45,$79,$63,$83,$84,$45,$21,$85,$29,$83,$86 ; Msg $18:
                                                                       ; "IMPROVED
                                                                       ; ANTI GRAV
                                                                       ; DRIVE /
                                                                       ; THE
                                                                       ; STANDARD
                                                                       ; LOW COST /
                                                                       ; DRIVE
                                                                       ; FITTED TO
                                                                       ; LOW
                                                                       ; DROIDS"
  DEFB $02,$87,$88        ; Msg $19: "HEAVY DUTY"
  DEFB $03,$4B,$55,$61    ; Msg $1A: "POWER REQ 80 K"
  DEFB $03,$4C,$57,$62    ; Msg $1B: "THRUST... 120 E"
  DEFB $0E,$89,$8A,$21,$64,$79,$45,$63,$14,$21,$85,$45,$29,$14,$86 ; Msg $1C:
                                                                   ; "A ROBUST
                                                                   ; DRIVE UNIT
                                                                   ; THE /
                                                                   ; STANDARD
                                                                   ; BATTLE
                                                                   ; DRIVE
                                                                   ; FITTED /
                                                                   ; TO BATTLE
                                                                   ; DROIDS"
  DEFB $02,$8B,$49        ; Msg $1D: "DUAL LINEAR"
  DEFB $03,$4B,$5B,$61    ; Msg $1E: "POWER REQ 160 K"
  DEFB $03,$4C,$58,$62    ; Msg $1F: "THRUST... 130 E"
  DEFB $0E,$8D,$29,$8E,$8F,$45,$75,$87,$24,$86,$45,$6D,$90,$49,$7D ; Msg $20:
                                                                   ; "DESIGNED
                                                                   ; TO MEET
                                                                   ; DEMANDS /
                                                                   ; OF HEAVY
                                                                   ; CHASSIS
                                                                   ; DROIDS /
                                                                   ; WITH TWO
                                                                   ; LINEAR
                                                                   ; DRIVES"
  DEFB $01,$91            ; Msg $21: "ULTRAGRAV"
  DEFB $03,$4B,$5C,$61    ; Msg $22: "POWER REQ 180 K"
  DEFB $03,$4C,$5A,$62    ; Msg $23: "THRUST... 150 E"
  DEFB $0A,$85,$29,$2E,$86,$45,$89,$92,$84,$21,$64 ; Msg $24: "FITTED TO SELECT
                                                   ; DROIDS / A HIGH COST DRIVE
                                                   ; UNIT"
  DEFB $02,$8C,$4A        ; Msg $25: "CHEMIFAX MK 1"
  DEFB $03,$4D,$50,$61    ; Msg $26: "MAX POWER 20 K"
  DEFB $03,$4E,$4F,$62    ; Msg $27: "WEIGHT... 10 E"
  DEFB $0C,$83,$84,$67,$22,$45,$64,$85,$29,$93,$94,$45,$86 ; Msg $28: "LOW COST
                                                           ; RELIABLE POWER /
                                                           ; UNIT FITTED TO
                                                           ; SHORT LIFE /
                                                           ; DROIDS"
  DEFB $02,$8C,$68        ; Msg $29: "CHEMIFAX MK 2"
  DEFB $03,$4D,$52,$61    ; Msg $2A: "MAX POWER 40 K"
  DEFB $03,$4E,$4F,$62    ; Msg $2B: "WEIGHT... 10 E"
  DEFB $09,$69,$22,$64,$6D,$45,$6F,$37,$22,$6B ; Msg $2C: "IMPROVED POWER UNIT
                                               ; WITH / INCREASE IN POWER
                                               ; CAPACITY"
  DEFB $02,$95,$4A        ; Msg $2D: "ROBOTRONIC MK 1"
  DEFB $03,$4D,$54,$61    ; Msg $2E: "MAX POWER 60 K"
  DEFB $03,$4E,$4F,$62    ; Msg $2F: "WEIGHT... 10 E"
  DEFB $06,$7A,$63,$0D,$22,$45,$64 ; Msg $30: "FIRST STANDARD DROID POWER /
                                   ; UNIT"
  DEFB $02,$95,$68        ; Msg $31: "ROBOTRONIC MK 2"
  DEFB $03,$4D,$56,$61    ; Msg $32: "MAX POWER 100 K"
  DEFB $03,$4E,$4F,$62    ; Msg $33: "WEIGHT... 10 E"
  DEFB $0C,$69,$22,$64,$45,$85,$29,$86,$6D,$92,$45,$22,$8F ; Msg $34: "IMPROVED
                                                           ; POWER UNIT /
                                                           ; FITTED TO DROIDS
                                                           ; WITH HIGH / POWER
                                                           ; DEMANDS"
  DEFB $02,$95,$70        ; Msg $35: "ROBOTRONIC MK 3"
  DEFB $03,$4D,$5B,$61    ; Msg $36: "MAX POWER 160 K"
  DEFB $03,$4E,$4F,$62    ; Msg $37: "WEIGHT... 10 E"
  DEFB $0D,$89,$96,$22,$64,$7F,$45,$97,$98,$45,$99,$9A,$9B,$86 ; Msg $38: "A
                                                               ; NEW POWER UNIT
                                                               ; STILL / BEING
                                                               ; TESTED / LIGHT
                                                               ; FOR FAST
                                                               ; DROIDS"
  DEFB $01,$9C            ; Msg $39: "TRIOBATIC"
  DEFB $03,$4D,$5E,$61    ; Msg $3A: "MAX POWER 240 K"
  DEFB $03,$4E,$50,$62    ; Msg $3B: "WEIGHT... 20 E"
  DEFB $08,$87,$88,$22,$64,$9A,$45,$14,$80 ; Msg $3C: "HEAVY DUTY POWER UNIT
                                           ; FOR / BATTLE USE"
  DEFB $02,$9D,$4A        ; Msg $3D: "CYBONIC MK 1"
  DEFB $03,$4D,$5F,$61    ; Msg $3E: "MAX POWER 320 K"
  DEFB $03,$4E,$51,$62    ; Msg $3F: "WEIGHT... 30 E"
  DEFB $0B,$92,$1C,$22,$64,$45,$8D,$9A,$87,$22,$45,$8F ; Msg $40: "HIGH CLASS
                                                       ; POWER UNIT / DESIGNED
                                                       ; FOR HEAVY POWER /
                                                       ; DEMANDS"
  DEFB $02,$9D,$68        ; Msg $41: "CYBONIC MK 2"
  DEFB $03,$4D,$60,$61    ; Msg $42: "MAX POWER 400 K"
  DEFB $03,$4E,$52,$62    ; Msg $43: "WEIGHT... 40 E"
  DEFB $0D,$8A,$92,$84,$87,$45,$88,$22,$64,$85,$29,$45,$2E,$86 ; Msg $44:
                                                               ; "ROBUST HIGH
                                                               ; COST HEAVY /
                                                               ; DUTY POWER
                                                               ; UNIT FITTED TO
                                                               ; / SELECT
                                                               ; DROIDS"
  DEFB $01,$9E            ; Msg $45: "DURALITE"
  DEFB $02,$4B,$9F        ; Msg $46: "POWER REQ NONE"
  DEFB $03,$4E,$4F,$62    ; Msg $47: "WEIGHT... 10 E"
  DEFB $07,$83,$84,$24,$45,$A0,$A1,$A2 ; Msg $48: "LOW COST CHASSIS / REPLACED
                                       ; WHEN DAMAGED"
  DEFB $02,$A3,$4A        ; Msg $49: "TRIALIUM MK 1"
  DEFB $02,$4B,$9F        ; Msg $4A: "POWER REQ NONE"
  DEFB $03,$4E,$4F,$62    ; Msg $4B: "WEIGHT... 10 E"
  DEFB $0F,$83,$1C,$24,$85,$45,$29,$83,$1C,$86,$97,$45,$A0,$6D,$68,$64 ; Msg $4C:
                                                                       ; "LOW CLASS
                                                                       ; CHASSIS
                                                                       ; FITTED /
                                                                       ; TO LOW
                                                                       ; CLASS
                                                                       ; DROIDS
                                                                       ; BEING /
                                                                       ; REPLACED
                                                                       ; WITH MK 2
                                                                       ; UNIT"
  DEFB $02,$A3,$68        ; Msg $4D: "TRIALIUM MK 2"
  DEFB $03,$4B,$4F,$61    ; Msg $4E: "POWER REQ 10 K"
  DEFB $03,$4E,$4F,$62    ; Msg $4F: "WEIGHT... 10 E"
  DEFB $08,$8A,$83,$1C,$24,$45,$6D,$69,$94 ; Msg $50: "ROBUST LOW CLASS CHASSIS
                                           ; / WITH IMPROVED LIFE"
  DEFB $01,$A4            ; Msg $51: "CHROMITE"
  DEFB $03,$4B,$50,$61    ; Msg $52: "POWER REQ 20 K"
  DEFB $03,$4E,$4F,$62    ; Msg $53: "WEIGHT... 10 E"
  DEFB $0E,$92,$84,$24,$6E,$45,$A5,$A6,$7F,$37,$45,$80,$6D,$A7,$86 ; Msg $54:
                                                                   ; "HIGH COST
                                                                   ; CHASSIS NO
                                                                   ; / LONGER
                                                                   ; MADE STILL
                                                                   ; IN / USE
                                                                   ; WITH OLD
                                                                   ; DROIDS"
  DEFB $01,$A8            ; Msg $55: "PLASTEEL"
  DEFB $03,$4B,$51,$61    ; Msg $56: "POWER REQ 30 K"
  DEFB $03,$4E,$4F,$62    ; Msg $57: "WEIGHT... 10 E"
  DEFB $0F,$89,$96,$24,$6D,$A9,$45,$AA,$85,$29,$AB,$45,$AC,$75,$15,$86 ; Msg $58:
                                                                       ; "A NEW
                                                                       ; CHASSIS
                                                                       ; WITH RAM /
                                                                       ; SHIELDS
                                                                       ; FITTED TO
                                                                       ; PROTECT /
                                                                       ; MEMORY OF
                                                                       ; LOGIC
                                                                       ; DROIDS"
  DEFB $02,$AD,$A8        ; Msg $59: "STRESSED PLASTEEL"
  DEFB $03,$4B,$52,$61    ; Msg $5A: "POWER REQ 40 K"
  DEFB $03,$4E,$50,$62    ; Msg $5B: "WEIGHT... 20 E"
  DEFB $0C,$89,$87,$88,$14,$45,$24,$85,$29,$83,$45,$14,$86 ; Msg $5C: "A HEAVY
                                                           ; DUTY BATTLE /
                                                           ; CHASSIS FITTED TO
                                                           ; LOW / BATTLE
                                                           ; DROIDS"
  DEFB $02,$C8,$4A        ; Msg $5D: "CORALLOY MK 1"
  DEFB $03,$4B,$53,$61    ; Msg $5E: "POWER REQ 50 K"
  DEFB $03,$4E,$50,$62    ; Msg $5F: "WEIGHT... 20 E"
  DEFB $05,$89,$8A,$92,$1C,$24 ; Msg $60: "A ROBUST HIGH CLASS CHASSIS"
  DEFB $02,$C8,$68        ; Msg $61: "CORALLOY MK 2"
  DEFB $03,$4B,$55,$61    ; Msg $62: "POWER REQ 80 K"
  DEFB $03,$4E,$50,$62    ; Msg $63: "WEIGHT... 20 E"
  DEFB $08,$AE,$8A,$24,$45,$85,$29,$2E,$86 ; Msg $64: "LUXURY ROBUST CHASSIS /
                                           ; FITTED TO SELECT DROIDS"
  DEFB $01,$9F            ; Msg $65: "NONE"
  DEFB $01,$11            ; Msg $66: " "
  DEFB $01,$11            ; Msg $67: " "
  DEFB $01,$11            ; Msg $68: " "
  DEFB $02,$AF,$B0        ; Msg $69: "PULSE LASER"
  DEFB $03,$4B,$4F,$61    ; Msg $6A: "POWER REQ 10 K"
  DEFB $03,$4E,$4F,$62    ; Msg $6B: "WEIGHT... 10 E"
  DEFB $0A,$63,$B0,$9A,$45,$7B,$0D,$B2,$B1,$45,$80 ; Msg $6C: "STANDARD LASER
                                                   ; FOR / ANTI DROID AND
                                                   ; INDUSTRIAL / USE"
  DEFB $02,$8B,$B0        ; Msg $6D: "DUAL LASER"
  DEFB $03,$4B,$50,$61    ; Msg $6E: "POWER REQ 20 K"
  DEFB $03,$4E,$50,$62    ; Msg $6F: "WEIGHT... 20 E"
  DEFB $0F,$87,$88,$23,$9A,$45,$7B,$0D,$80,$85,$29,$45,$83,$1C,$14,$86 ; Msg $70:
                                                                       ; "HEAVY
                                                                       ; DUTY
                                                                       ; WEAPON FOR
                                                                       ; / ANTI
                                                                       ; DROID USE
                                                                       ; FITTED TO
                                                                       ; / LOW
                                                                       ; CLASS
                                                                       ; BATTLE
                                                                       ; DROIDS"
  DEFB $01,$B3            ; Msg $71: "DISINTEGRATOR"
  DEFB $03,$4B,$51,$61    ; Msg $72: "POWER REQ 30 K"
  DEFB $03,$4E,$51,$62    ; Msg $73: "WEIGHT... 30 E"
  DEFB $0B,$76,$87,$88,$23,$45,$B4,$6D,$92,$22,$45,$8F ; Msg $74: "EXTRA HEAVY
                                                       ; DUTY WEAPON / DEADLY
                                                       ; WITH HIGH POWER /
                                                       ; DEMANDS"
  DEFB $01,$B5            ; Msg $75: "AUTOCANNON"
  DEFB $03,$4B,$53,$61    ; Msg $76: "POWER REQ 50 K"
  DEFB $03,$4E,$55,$62    ; Msg $77: "WEIGHT... 80 E"
  DEFB $0E,$79,$B6,$B5,$45,$8D,$9A,$B7,$29,$B7,$45,$35,$87,$66,$B4 ; Msg $78:
                                                                   ; "THE
                                                                   ; GILLEN
                                                                   ; AUTOCANNON
                                                                   ; / DESIGNED
                                                                   ; FOR SHIP
                                                                   ; TO SHIP /
                                                                   ; COMBAT
                                                                   ; HEAVY BUT
                                                                   ; DEADLY"
  DEFB $01,$B8            ; Msg $79: "DISRUPTOR"
  DEFB $03,$4B,$55,$61    ; Msg $7A: "POWER REQ 80 K"
  DEFB $03,$4E,$53,$62    ; Msg $7B: "WEIGHT... 50 E"
  DEFB $0D,$92,$1C,$23,$8D,$45,$29,$B9,$BA,$BB,$86,$45,$37,$BC ; Msg $7C: "HIGH
                                                               ; CLASS WEAPON
                                                               ; DESIGNED / TO
                                                               ; TARGET ON ALL
                                                               ; DROIDS / IN
                                                               ; RANGE"
  DEFB $01,$9F            ; Msg $7D: "NONE"
  DEFB $01,$11            ; Msg $7E: " "
  DEFB $01,$11            ; Msg $7F: " "
  DEFB $01,$11            ; Msg $80: " "
  DEFB $01,$BD            ; Msg $81: "DETECTOR"
  DEFB $02,$4B,$9F        ; Msg $82: "POWER REQ NONE"
  DEFB $03,$4E,$4F,$62    ; Msg $83: "WEIGHT... 10 E"
  DEFB $0C,$85,$29,$13,$45,$86,$29,$47,$45,$BE,$BF,$37,$C0 ; Msg $84: "FITTED
                                                           ; TO SECURITY /
                                                           ; DROIDS TO DISPLAY
                                                           ; / ACTIVE LEVELS IN
                                                           ; RED"
  DEFB $01,$C1            ; Msg $85: "OVERDRIVE"
  DEFB $03,$4B,$55,$61    ; Msg $86: "POWER REQ 80 K"
  DEFB $03,$4C,$52,$62    ; Msg $87: "THRUST... 40 E"
  DEFB $08,$8D,$29,$6F,$45,$6A,$75,$21,$64 ; Msg $88: "DESIGNED TO INCREASE /
                                           ; LOAD OF DRIVE UNIT"
  DEFB $02,$22,$C2        ; Msg $89: "POWER BOOST"
  DEFB $03,$4D,$55,$61    ; Msg $8A: "MAX POWER 80 K"
  DEFB $03,$4E,$53,$62    ; Msg $8B: "WEIGHT... 50 E"
  DEFB $0F,$69,$22,$6B,$45,$6C,$B2,$76,$C3,$45,$6E,$6A,$81,$29,$76,$C4 ; Msg $8C:
                                                                       ; "IMPROVED
                                                                       ; POWER
                                                                       ; CAPACITY /
                                                                       ; ACHIEVED
                                                                       ; AND EXTRA
                                                                       ; WEIGHT /
                                                                       ; NO LOAD
                                                                       ; DUE TO
                                                                       ; EXTRA
                                                                       ; THRUST"
  DEFB $02,$B0,$AA        ; Msg $8D: "LASER SHIELDS"
  DEFB $03,$4B,$55,$61    ; Msg $8E: "POWER REQ 80 K"
  DEFB $03,$4E,$50,$62    ; Msg $8F: "WEIGHT... 20 E"
  DEFB $0B,$8D,$29,$AB,$45,$C5,$B0,$35,$45,$92,$22,$8F ; Msg $90: "DESIGNED TO
                                                       ; PROTECT / FROM LASER
                                                       ; COMBAT / HIGH POWER
                                                       ; DEMANDS"
  DEFB $02,$B8,$AA        ; Msg $91: "DISRUPTOR SHIELDS"
  DEFB $03,$4B,$5B,$61    ; Msg $92: "POWER REQ 160 K"
  DEFB $03,$4E,$50,$62    ; Msg $93: "WEIGHT... 20 E"
  DEFB $0D,$85,$29,$14,$B2,$45,$92,$1C,$86,$29,$45,$AB,$C5,$B8 ; Msg $94:
                                                               ; "FITTED TO
                                                               ; BATTLE AND /
                                                               ; HIGH CLASS
                                                               ; DROIDS TO /
                                                               ; PROTECT FROM
                                                               ; DISRUPTOR"
  DEFB $02,$A9,$C6        ; Msg $95: "RAM THRUSTER"
  DEFB $03,$4B,$5B,$61    ; Msg $96: "POWER REQ 160 K"
  DEFB $03,$4E,$50,$62    ; Msg $97: "WEIGHT... 20 E"
  DEFB $09,$85,$9A,$7B,$0D,$80,$45,$37,$C7,$35 ; Msg $98: "FITTED FOR ANTI
                                               ; DROID USE / IN CLOSE COMBAT"
  DEFB $06,$28,$29,$48,$29,$45,$C9 ; Msg $99: "PREPARE TO TRANSPORT TO / THE
                                   ; CITY OF"
  DEFB $03,$13,$64,$27    ; Msg $9A: "SECURITY UNIT INTERFACED"
  DEFB $03,$27,$39,$CB    ; Msg $9B: "INTERFACED PARTS BURNT OUT"
  DEFB $02,$92,$DA        ; Msg $9C: "HIGH SCORE"
  DEFB $01,$CA            ; Msg $9D: "WELL DONE KLP 2"
  DEFB $12,$86,$DB,$D9,$DC,$45,$DD,$D4,$DE,$DC,$45,$E2,$D4,$DF,$DC,$45 ; Msg $9E:
  DEFB $D8,$29,$E0                                                     ; "DROIDS
                                                                       ; CLEARED
                                                                       ; 10-50 PTS
                                                                       ; / LEVEL
                                                                       ; COMPLETED
                                                                       ; 500 PTS /
                                                                       ; CITY
                                                                       ; COMPLETED
                                                                       ; 2000 PTS /
                                                                       ; PRESS FIRE
                                                                       ; TO START"
  DEFB $01,$E1            ; Msg $9F: "INPUT YOUR INITIALS / WITH MOVE AND FIRE"

; Beeper sound effects table (16 effects)
;
; 16 eight-byte sound effect parameter records (referenced via 61C0 and played
; by the IM2 interrupt handler at BD2D). Sound effect 11 (17) is generated
; procedurally as white noise. See the Sound Effects page.
  DEFB $01,$FF,$02,$3B,$03,$04,$03,$00 ; SFX #01 ($01): ambient hum tick
  DEFB $10,$05,$08,$02,$00,$20,$04,$00 ; SFX #02 ($02): pulse laser fire
  DEFB $F8,$06,$18,$01,$00,$00,$00,$00 ; SFX #03 ($03): heavy/dual laser fire
  DEFB $5A,$0A,$10,$03,$03,$43,$08,$00 ; SFX #04 ($04): droid/shield impact
  DEFB $B0,$0A,$20,$01,$00,$00,$00,$00 ; SFX #05 ($05): grapple pulse launch
  DEFB $21,$0F,$09,$01,$00,$00,$00,$00 ; SFX #06 ($06): grapple node capture /
                                       ; flash
  DEFB $C0,$F4,$08,$07,$01,$39,$02,$00 ; SFX #07 ($07): menu click
  DEFB $40,$08,$01,$04,$20,$43,$08,$00 ; SFX #08 ($08): interface/component
                                       ; beep
  DEFB $26,$00,$01,$2F,$02,$11,$01,$00 ; SFX #09 ($09): power/grapple warning
                                       ; tone
  DEFB $E8,$03,$04,$05,$00,$20,$04,$00 ; SFX #10 ($0A): disruptor weapon fire
  DEFB $36,$2A,$50,$01,$03,$43,$17,$00 ; SFX #11 ($0B): energy recharger tick
  DEFB $26,$97,$03,$2F,$02,$11,$02,$00 ; SFX #12 ($0C): collision thud
  DEFB $91,$80,$20,$01,$00,$00,$00,$00 ; SFX #13 ($0D): terminal/level access
                                       ; chime
  DEFB $26,$00,$01,$1F,$01,$50,$01,$00 ; SFX #14 ($0E): lift ascending step
                                       ; tone
  DEFB $26,$00,$01,$1F,$02,$31,$01,$00 ; SFX #15 ($0F): lift descending step
                                       ; tone
  DEFB $0D,$03,$11,$01,$00,$00,$00,$00 ; SFX #16 ($10): city/level complete
                                       ; fanfare tick



  ORG $77C0

; Custom-encoded word and phrase dictionary (226 entries)
;
; 226 length-prefixed strings encoded in Quazatron's proprietary glyph
; alphabet, looked up 1-based by B1ED.
  DEFB $11,$0C,$18,$17,$1D,$1B,$18,$15,$25,$1C,$0E,$15,$0E,$0C,$1D,$12 ; Word $01:
  DEFB $18,$17                                                         ; "CONTROL
                                                                       ; SELECTION"
  DEFB $0B,$01,$24,$25,$14,$0E,$22,$0B,$18,$0A,$1B,$0D ; Word $02: "1.
                                                       ; KEYBOARD"
  DEFB $15,$02,$24,$25,$0C,$1E,$1B,$1C,$18,$1B,$25,$14,$0E,$22,$1C,$25 ; Word $03:
  DEFB $18,$1B,$25,$0A,$10,$0F                                         ; "2. CURSOR
                                                                       ; KEYS OR
                                                                       ; AGF"
  DEFB $15,$03,$24,$25,$1C,$12,$17,$0C,$15,$0A,$12,$1B,$25,$12,$17,$1D ; Word $04:
  DEFB $0E,$1B,$0F,$0A,$0C,$0E                                         ; "3.
                                                                       ; SINCLAIR
                                                                       ; INTERFACE"
  DEFB $17,$04,$24,$25,$14,$0E,$16,$26,$19,$1C,$1D,$18,$17,$25,$18,$1B ; Word $05:
  DEFB $25,$19,$18,$1B,$1D,$25,$03,$01                                 ; "4.
                                                                       ; KEMPSTON
                                                                       ; OR PORT
                                                                       ; 31"
  DEFB $22,$1C,$0E,$15,$0E,$0C,$1D,$25,$01,$25,$1D,$18,$25,$04,$FF,$0E ; Word $06:
  DEFB $17,$1D,$0E,$1B,$25,$1D,$18,$25,$1C,$1D,$0A,$1B,$1D,$25,$10,$0A ; "SELECT 1
  DEFB $16,$26,$0E                                                     ; TO 4 /
                                                                       ; ENTER TO
                                                                       ; START
                                                                       ; GAME"
  DEFB $07,$16,$26,$18,$0B,$12,$15,$0E ; Word $07: "MOBILE"
  DEFB $07,$20,$28,$0E,$0A,$19,$18,$17 ; Word $08: "WEAPON"
  DEFB $07,$10,$1B,$0A,$19,$19,$15,$0E ; Word $09: "GRAPPLE"
  DEFB $06,$1E,$17,$12,$1D,$24,$24 ; Word $0A: "UNIT.."
  DEFB $0A,$0A,$1E,$1D,$18,$16,$26,$0A,$1D,$18,$17 ; Word $0B: "AUTOMATON"
  DEFB $06,$0C,$22,$0B,$18,$1B,$10 ; Word $0C: "CYBORG"
  DEFB $05,$0D,$1B,$18,$12,$0D ; Word $0D: "DROID"
  DEFB $05,$1B,$18,$0B,$18,$1D ; Word $0E: "ROBOT"
  DEFB $05,$0D,$1B,$18,$17,$0E ; Word $0F: "DRONE"
  DEFB $06,$0D,$0E,$1F,$12,$0C,$0E ; Word $10: "DEVICE"
  DEFB $02,$25,$25        ; Word $11: "  "
  DEFB $09,$0C,$18,$16,$26,$16,$26,$0A,$17,$0D ; Word $12: "COMMAND"
  DEFB $08,$1C,$0E,$0C,$1E,$1B,$12,$1D,$22 ; Word $13: "SECURITY"
  DEFB $06,$0B,$0A,$1D,$1D,$15,$0E ; Word $14: "BATTLE"
  DEFB $05,$15,$18,$10,$12,$0C ; Word $15: "LOGIC"
  DEFB $06,$16,$26,$0E,$0D,$12,$0C ; Word $16: "MEDIC"
  DEFB $06,$1B,$0E,$19,$0A,$12,$1B ; Word $17: "REPAIR"
  DEFB $07,$1E,$1D,$12,$15,$12,$1D,$22 ; Word $18: "UTILITY"
  DEFB $07,$16,$26,$0E,$17,$12,$0A,$15 ; Word $19: "MENIAL"
  DEFB $06,$0C,$18,$15,$18,$1E,$1B ; Word $1A: "COLOUR"
  DEFB $05,$1D,$12,$16,$26,$0E ; Word $1B: "TIME"
  DEFB $05,$0C,$15,$0A,$1C,$1C ; Word $1C: "CLASS"
  DEFB $09,$25,$25,$25,$25,$25,$25,$25,$25,$25 ; Word $1D: " "
  DEFB $08,$0D,$0E,$0A,$0D,$15,$18,$0C,$14 ; Word $1E: "DEADLOCK"
  DEFB $06,$0F,$0A,$12,$15,$0E,$0D ; Word $1F: "FAILED"
  DEFB $09,$0C,$18,$16,$26,$19,$15,$0E,$1D,$0E ; Word $20: "COMPLETE"
  DEFB $05,$0D,$1B,$12,$1F,$0E ; Word $21: "DRIVE"
  DEFB $06,$19,$18,$20,$28,$0E,$1B ; Word $22: "POWER"
  DEFB $07,$20,$28,$0E,$0A,$19,$18,$17 ; Word $23: "WEAPON"
  DEFB $07,$0C,$11,$0A,$1C,$1C,$12,$1C ; Word $24: "CHASSIS"
  DEFB $07,$0D,$0E,$1F,$12,$0C,$0E,$1C ; Word $25: "DEVICES"
  DEFB $08,$0D,$0A,$16,$26,$0A,$10,$0E,$0D ; Word $26: "DAMAGED"
  DEFB $0A,$12,$17,$1D,$0E,$1B,$0F,$0A,$0C,$0E,$0D ; Word $27: "INTERFACED"
  DEFB $07,$19,$1B,$0E,$19,$0A,$1B,$0E ; Word $28: "PREPARE"
  DEFB $02,$1D,$18        ; Word $29: "TO"
  DEFB $07,$19,$0A,$1B,$1D,$24,$24,$24 ; Word $2A: "PART..."
  DEFB $06,$19,$0A,$1E,$1C,$0E,$0D ; Word $2B: "PAUSED"
  DEFB $07,$17,$18,$1D,$0E,$1C,$24,$24 ; Word $2C: "NOTES.."
  DEFB $07,$0C,$12,$1B,$0C,$1E,$12,$1D ; Word $2D: "CIRCUIT"
  DEFB $06,$1C,$0E,$15,$0E,$0C,$1D ; Word $2E: "SELECT"
  DEFB $08,$24,$24,$0E,$21,$12,$1D,$24,$24 ; Word $2F: "..EXIT.."
  DEFB $1C,$25,$25,$25,$25,$25,$25,$25,$25,$25,$25,$25,$25,$25,$25,$25 ; Word $30:
  DEFB $25,$25,$25,$25,$25,$25,$25,$25,$25,$25,$25,$25,$25             ; " "
  DEFB $14,$25,$25,$25,$25,$25,$25,$25,$25,$25,$25,$25,$25,$25,$25,$25 ; Word $31:
  DEFB $25,$25,$25,$25,$25                                             ; " "
  DEFB $0E,$0A,$0C,$0C,$0E,$1C,$1C,$25,$10,$1B,$0A,$17,$1D,$0E,$0D ; Word $32:
                                                                   ; "ACCESS
                                                                   ; GRANTED"
  DEFB $1B,$1D,$1B,$0A,$17,$1C,$16,$26,$12,$1C,$1C,$12,$18,$17,$FF,$FF ; Word $33:
  DEFB $25,$1D,$0E,$1B,$16,$26,$12,$17,$0A,$1D,$0E,$0D                 ; "TRANSMISSION
                                                                       ; /  /
                                                                       ; TERMINATED"
  DEFB $10,$16,$26,$0E,$14,$17,$18,$1D,$0E,$0C,$11,$25,$14,$15,$19,$25 ; Word $34:
  DEFB $02                                                             ; "MEKNOTECH
                                                                       ; KLP 2"
  DEFB $07,$0C,$18,$16,$26,$0B,$0A,$1D ; Word $35: "COMBAT"
  DEFB $06,$15,$18,$0C,$14,$0E,$0D ; Word $36: "LOCKED"
  DEFB $02,$12,$17        ; Word $37: "IN"
  DEFB $08,$1B,$0E,$1A,$1E,$12,$1B,$0E,$0D ; Word $38: "REQUIRED"
  DEFB $05,$19,$0A,$1B,$1D,$1C ; Word $39: "PARTS"
  DEFB $07,$0E,$17,$10,$0A,$10,$0E,$FF ; Word $3A: "ENGAGE / "
  DEFB $04,$23,$0E,$1D,$0A ; Word $3B: "ZETA"
  DEFB $07,$0E,$19,$1C,$12,$15,$18,$17 ; Word $3C: "EPSILON"
  DEFB $05,$0D,$0E,$15,$1D,$0A ; Word $3D: "DELTA"
  DEFB $07,$10,$0A,$16,$26,$16,$26,$0A ; Word $3E: "GAMMA"
  DEFB $04,$0B,$0E,$1D,$0A ; Word $3F: "BETA"
  DEFB $05,$0A,$15,$19,$11,$0A ; Word $40: "ALPHA"
  DEFB $06,$1D,$11,$1B,$1E,$1C,$1D ; Word $41: "THRUST"
  DEFB $0C,$19,$1B,$18,$10,$1B,$0A,$16,$26,$16,$26,$0E,$1B ; Word $42:
                                                           ; "PROGRAMMER"
  DEFB $0A,$0A,$17,$0D,$1B,$0E,$20,$28,$18,$12,$0D ; Word $43: "ANDREWOID"
  DEFB $07,$0A,$0A,$0A,$0A,$1B,$10,$11 ; Word $44: "AAAARGH"
  DEFB $01,$FF            ; Word $45: " / "
  DEFB $04,$0D,$0A,$1D,$0A ; Word $46: "DATA"
  DEFB $07,$0D,$12,$1C,$19,$15,$0A,$22 ; Word $47: "DISPLAY"
  DEFB $09,$1D,$1B,$0A,$17,$1C,$19,$18,$1B,$1D ; Word $48: "TRANSPORT"
  DEFB $06,$15,$12,$17,$0E,$0A,$1B ; Word $49: "LINEAR"
  DEFB $05,$16,$26,$14,$25,$01 ; Word $4A: "MK 1"
  DEFB $0A,$19,$18,$20,$28,$0E,$1B,$25,$1B,$0E,$1A ; Word $4B: "POWER REQ"
  DEFB $09,$1D,$11,$1B,$1E,$1C,$1D,$24,$24,$24 ; Word $4C: "THRUST..."
  DEFB $0B,$16,$26,$0A,$21,$25,$19,$18,$20,$28,$0E,$1B ; Word $4D: "MAX POWER"
  DEFB $0A,$20,$28,$0E,$12,$10,$11,$1D,$24,$24,$24 ; Word $4E: "WEIGHT..."
  DEFB $02,$01,$00        ; Word $4F: "10"
  DEFB $02,$02,$00        ; Word $50: "20"
  DEFB $02,$03,$00        ; Word $51: "30"
  DEFB $02,$04,$00        ; Word $52: "40"
  DEFB $02,$05,$00        ; Word $53: "50"
  DEFB $02,$06,$00        ; Word $54: "60"
  DEFB $02,$08,$00        ; Word $55: "80"
  DEFB $03,$01,$00,$00    ; Word $56: "100"
  DEFB $03,$01,$02,$00    ; Word $57: "120"
  DEFB $03,$01,$03,$00    ; Word $58: "130"
  DEFB $03,$01,$04,$00    ; Word $59: "140"
  DEFB $03,$01,$05,$00    ; Word $5A: "150"
  DEFB $03,$01,$06,$00    ; Word $5B: "160"
  DEFB $03,$01,$08,$00    ; Word $5C: "180"
  DEFB $03,$02,$00,$00    ; Word $5D: "200"
  DEFB $03,$02,$04,$00    ; Word $5E: "240"
  DEFB $03,$03,$02,$00    ; Word $5F: "320"
  DEFB $03,$04,$00,$00    ; Word $60: "400"
  DEFB $01,$14            ; Word $61: "K"
  DEFB $01,$0E            ; Word $62: "E"
  DEFB $08,$1C,$1D,$0A,$17,$0D,$0A,$1B,$0D ; Word $63: "STANDARD"
  DEFB $04,$1E,$17,$12,$1D ; Word $64: "UNIT"
  DEFB $05,$20,$28,$0E,$0A,$14 ; Word $65: "WEAK"
  DEFB $03,$0B,$1E,$1D    ; Word $66: "BUT"
  DEFB $08,$1B,$0E,$15,$12,$0A,$0B,$15,$0E ; Word $67: "RELIABLE"
  DEFB $05,$16,$26,$14,$25,$02 ; Word $68: "MK 2"
  DEFB $09,$12,$16,$26,$19,$1B,$18,$1F,$0E,$0D ; Word $69: "IMPROVED"
  DEFB $04,$15,$18,$0A,$0D ; Word $6A: "LOAD"
  DEFB $08,$0C,$0A,$19,$0A,$0C,$12,$1D,$22 ; Word $6B: "CAPACITY"
  DEFB $08,$0A,$0C,$11,$12,$0E,$1F,$0E,$0D ; Word $6C: "ACHIEVED"
  DEFB $05,$20,$28,$12,$1D,$11 ; Word $6D: "WITH"
  DEFB $02,$17,$18        ; Word $6E: "NO"
  DEFB $08,$12,$17,$0C,$1B,$0E,$0A,$1C,$0E ; Word $6F: "INCREASE"
  DEFB $05,$16,$26,$14,$25,$03 ; Word $70: "MK 3"
  DEFB $02,$0A,$17        ; Word $71: "AN"
  DEFB $0A,$18,$1F,$0E,$1B,$0D,$1B,$12,$1F,$0E,$17 ; Word $72: "OVERDRIVEN"
  DEFB $02,$0A,$1D        ; Word $73: "AT"
  DEFB $07,$0E,$21,$19,$0E,$17,$1C,$0E ; Word $74: "EXPENSE"
  DEFB $02,$18,$0F        ; Word $75: "OF"
  DEFB $05,$0E,$21,$1D,$1B,$0A ; Word $76: "EXTRA"
  DEFB $0B,$10,$1B,$0A,$1F,$12,$1D,$1B,$18,$17,$12,$0C ; Word $77:
                                                       ; "GRAVITRONIC"
  DEFB $03,$18,$17,$0E    ; Word $78: "ONE"
  DEFB $03,$1D,$11,$0E    ; Word $79: "THE"
  DEFB $05,$0F,$12,$1B,$1C,$1D ; Word $7A: "FIRST"
  DEFB $04,$0A,$17,$1D,$12 ; Word $7B: "ANTI"
  DEFB $04,$10,$1B,$0A,$1F ; Word $7C: "GRAV"
  DEFB $06,$0D,$1B,$12,$1F,$0E,$1C ; Word $7D: "DRIVES"
  DEFB $05,$16,$26,$0A,$17,$22 ; Word $7E: "MANY"
  DEFB $05,$1C,$1D,$12,$15,$15 ; Word $7F: "STILL"
  DEFB $03,$1E,$1C,$0E    ; Word $80: "USE"
  DEFB $03,$0D,$1E,$0E    ; Word $81: "DUE"
  DEFB $0B,$1B,$0E,$15,$12,$0A,$0B,$12,$15,$12,$1D,$22 ; Word $82:
                                                       ; "RELIABILITY"
  DEFB $04,$15,$18,$20,$28 ; Word $83: "LOW"
  DEFB $04,$0C,$18,$1C,$1D ; Word $84: "COST"
  DEFB $06,$0F,$12,$1D,$1D,$0E,$0D ; Word $85: "FITTED"
  DEFB $06,$0D,$1B,$18,$12,$0D,$1C ; Word $86: "DROIDS"
  DEFB $05,$11,$0E,$0A,$1F,$22 ; Word $87: "HEAVY"
  DEFB $04,$0D,$1E,$1D,$22 ; Word $88: "DUTY"
  DEFB $01,$0A            ; Word $89: "A"
  DEFB $06,$1B,$18,$0B,$1E,$1C,$1D ; Word $8A: "ROBUST"
  DEFB $04,$0D,$1E,$0A,$15 ; Word $8B: "DUAL"
  DEFB $09,$0C,$11,$0E,$16,$26,$12,$0F,$0A,$21 ; Word $8C: "CHEMIFAX"
  DEFB $08,$0D,$0E,$1C,$12,$10,$17,$0E,$0D ; Word $8D: "DESIGNED"
  DEFB $05,$16,$26,$0E,$0E,$1D ; Word $8E: "MEET"
  DEFB $08,$0D,$0E,$16,$26,$0A,$17,$0D,$1C ; Word $8F: "DEMANDS"
  DEFB $04,$1D,$20,$28,$18 ; Word $90: "TWO"
  DEFB $09,$1E,$15,$1D,$1B,$0A,$10,$1B,$0A,$1F ; Word $91: "ULTRAGRAV"
  DEFB $04,$11,$12,$10,$11 ; Word $92: "HIGH"
  DEFB $05,$1C,$11,$18,$1B,$1D ; Word $93: "SHORT"
  DEFB $04,$15,$12,$0F,$0E ; Word $94: "LIFE"
  DEFB $0A,$1B,$18,$0B,$18,$1D,$1B,$18,$17,$12,$0C ; Word $95: "ROBOTRONIC"
  DEFB $04,$17,$0E,$20,$28 ; Word $96: "NEW"
  DEFB $05,$0B,$0E,$12,$17,$10 ; Word $97: "BEING"
  DEFB $06,$1D,$0E,$1C,$1D,$0E,$0D ; Word $98: "TESTED"
  DEFB $05,$15,$12,$10,$11,$1D ; Word $99: "LIGHT"
  DEFB $03,$0F,$18,$1B    ; Word $9A: "FOR"
  DEFB $04,$0F,$0A,$1C,$1D ; Word $9B: "FAST"
  DEFB $09,$1D,$1B,$12,$18,$0B,$0A,$1D,$12,$0C ; Word $9C: "TRIOBATIC"
  DEFB $07,$0C,$22,$0B,$18,$17,$12,$0C ; Word $9D: "CYBONIC"
  DEFB $08,$0D,$1E,$1B,$0A,$15,$12,$1D,$0E ; Word $9E: "DURALITE"
  DEFB $04,$17,$18,$17,$0E ; Word $9F: "NONE"
  DEFB $08,$1B,$0E,$19,$15,$0A,$0C,$0E,$0D ; Word $A0: "REPLACED"
  DEFB $05,$20,$28,$11,$0E,$17 ; Word $A1: "WHEN"
  DEFB $08,$0D,$0A,$16,$26,$0A,$10,$0E,$0D ; Word $A2: "DAMAGED"
  DEFB $09,$1D,$1B,$12,$0A,$15,$12,$1E,$16,$26 ; Word $A3: "TRIALIUM"
  DEFB $09,$0C,$11,$1B,$18,$16,$26,$12,$1D,$0E ; Word $A4: "CHROMITE"
  DEFB $06,$15,$18,$17,$10,$0E,$1B ; Word $A5: "LONGER"
  DEFB $05,$16,$26,$0A,$0D,$0E ; Word $A6: "MADE"
  DEFB $03,$18,$15,$0D    ; Word $A7: "OLD"
  DEFB $08,$19,$15,$0A,$1C,$1D,$0E,$0E,$15 ; Word $A8: "PLASTEEL"
  DEFB $04,$1B,$0A,$16,$26 ; Word $A9: "RAM"
  DEFB $07,$1C,$11,$12,$0E,$15,$0D,$1C ; Word $AA: "SHIELDS"
  DEFB $07,$19,$1B,$18,$1D,$0E,$0C,$1D ; Word $AB: "PROTECT"
  DEFB $08,$16,$26,$0E,$16,$26,$18,$1B,$22 ; Word $AC: "MEMORY"
  DEFB $08,$1C,$1D,$1B,$0E,$1C,$1C,$0E,$0D ; Word $AD: "STRESSED"
  DEFB $06,$15,$1E,$21,$1E,$1B,$22 ; Word $AE: "LUXURY"
  DEFB $05,$19,$1E,$15,$1C,$0E ; Word $AF: "PULSE"
  DEFB $05,$15,$0A,$1C,$0E,$1B ; Word $B0: "LASER"
  DEFB $0A,$12,$17,$0D,$1E,$1C,$1D,$1B,$12,$0A,$15 ; Word $B1: "INDUSTRIAL"
  DEFB $03,$0A,$17,$0D    ; Word $B2: "AND"
  DEFB $0D,$0D,$12,$1C,$12,$17,$1D,$0E,$10,$1B,$0A,$1D,$18,$1B ; Word $B3:
                                                               ; "DISINTEGRATOR"
  DEFB $06,$0D,$0E,$0A,$0D,$15,$22 ; Word $B4: "DEADLY"
  DEFB $0A,$0A,$1E,$1D,$18,$0C,$0A,$17,$17,$18,$17 ; Word $B5: "AUTOCANNON"
  DEFB $06,$10,$12,$15,$15,$0E,$17 ; Word $B6: "GILLEN"
  DEFB $04,$1C,$11,$12,$19 ; Word $B7: "SHIP"
  DEFB $09,$0D,$12,$1C,$1B,$1E,$19,$1D,$18,$1B ; Word $B8: "DISRUPTOR"
  DEFB $06,$1D,$0A,$1B,$10,$0E,$1D ; Word $B9: "TARGET"
  DEFB $02,$18,$17        ; Word $BA: "ON"
  DEFB $03,$0A,$15,$15    ; Word $BB: "ALL"
  DEFB $05,$1B,$0A,$17,$10,$0E ; Word $BC: "RANGE"
  DEFB $08,$0D,$0E,$1D,$0E,$0C,$1D,$18,$1B ; Word $BD: "DETECTOR"
  DEFB $06,$0A,$0C,$1D,$12,$1F,$0E ; Word $BE: "ACTIVE"
  DEFB $06,$15,$0E,$1F,$0E,$15,$1C ; Word $BF: "LEVELS"
  DEFB $03,$1B,$0E,$0D    ; Word $C0: "RED"
  DEFB $09,$18,$1F,$0E,$1B,$0D,$1B,$12,$1F,$0E ; Word $C1: "OVERDRIVE"
  DEFB $05,$0B,$18,$18,$1C,$1D ; Word $C2: "BOOST"
  DEFB $07,$20,$28,$0E,$12,$10,$11,$1D ; Word $C3: "WEIGHT"
  DEFB $06,$1D,$11,$1B,$1E,$1C,$1D ; Word $C4: "THRUST"
  DEFB $05,$0F,$1B,$18,$16,$26 ; Word $C5: "FROM"
  DEFB $08,$1D,$11,$1B,$1E,$1C,$1D,$0E,$1B ; Word $C6: "THRUSTER"
  DEFB $05,$0C,$15,$18,$1C,$0E ; Word $C7: "CLOSE"
  DEFB $08,$0C,$18,$1B,$0A,$15,$15,$18,$22 ; Word $C8: "CORALLOY"
  DEFB $0B,$1D,$11,$0E,$25,$0C,$12,$1D,$22,$25,$18,$0F ; Word $C9: "THE CITY
                                                       ; OF"
  DEFB $10,$20,$28,$0E,$15,$15,$25,$0D,$18,$17,$0E,$25,$14,$15,$19,$25 ; Word $CA:
  DEFB $02                                                             ; "WELL DONE
                                                                       ; KLP 2"
  DEFB $09,$0B,$1E,$1B,$17,$1D,$25,$18,$1E,$1D ; Word $CB: "BURNT OUT"
  DEFB $09,$1A,$1E,$0A,$23,$0A,$1D,$1B,$18,$17 ; Word $CC: "QUAZATRON"
  DEFB $09,$0B,$0E,$0E,$0B,$0A,$1D,$1B,$18,$17 ; Word $CD: "BEEBATRON"
  DEFB $09,$0C,$18,$16,$26,$16,$26,$18,$0D,$18 ; Word $CE: "COMMODO"
  DEFB $0A,$0A,$16,$26,$1C,$1D,$1B,$0A,$0D,$18,$1C ; Word $CF: "AMSTRADOS"
  DEFB $09,$1C,$19,$0E,$0C,$1D,$18,$1B,$18,$17 ; Word $D0: "SPECTORON"
  DEFB $08,$0A,$1D,$0A,$1B,$12,$15,$12,$21 ; Word $D1: "ATARILIX"
  DEFB $07,$0A,$16,$26,$12,$10,$18,$1C ; Word $D2: "AMIGOS"
  DEFB $06,$12,$0B,$16,$26,$18,$1C ; Word $D3: "IBMOS"
  DEFB $0A,$0C,$18,$16,$26,$19,$15,$0E,$1D,$0E,$0D ; Word $D4: "COMPLETED"
  DEFB $01,$25            ; Word $D5: " "
  DEFB $02,$07,$00        ; Word $D6: "70"
  DEFB $02,$09,$00        ; Word $D7: "90"
  DEFB $0A,$19,$1B,$0E,$1C,$1C,$25,$0F,$12,$1B,$0E ; Word $D8: "PRESS FIRE"
  DEFB $05,$01,$00,$67,$05,$00 ; Word $D9: "10-50"
  DEFB $05,$1C,$0C,$18,$1B,$0E ; Word $DA: "SCORE"
  DEFB $07,$0C,$15,$0E,$0A,$1B,$0E,$0D ; Word $DB: "CLEARED"
  DEFB $03,$19,$1D,$1C    ; Word $DC: "PTS"
  DEFB $05,$15,$0E,$1F,$0E,$15 ; Word $DD: "LEVEL"
  DEFB $03,$05,$00,$00    ; Word $DE: "500"
  DEFB $04,$02,$00,$00,$00 ; Word $DF: "2000"
  DEFB $05,$1C,$1D,$0A,$1B,$1D ; Word $E0: "START"
  DEFB $28,$12,$17,$19,$1E,$1D,$25,$22,$18,$1E,$1B,$25,$12,$17,$12,$1D ; Word $E1:
  DEFB $12,$0A,$15,$1C,$FF,$20,$28,$12,$1D,$11,$25,$16,$26,$18,$1F,$0E ; "INPUT
  DEFB $25,$0A,$17,$0D,$25,$0F,$12,$1B,$0E                             ; YOUR
                                                                       ; INITIALS /
                                                                       ; WITH MOVE
                                                                       ; AND FIRE"
  DEFB $04,$0C,$12,$1D,$22 ; Word $E2: "CITY"



  ORG $7F00

; Tape-loading briefing dossier (3 pages, reused as isometric backbuffer)
;
; Three pages of custom-encoded backstory displayed on screen by the tape
; loader at 8500 while the remaining three game blocks load from tape.
; Reclaimed at runtime from 8080 upwards as the offscreen isometric viewport
; pixel buffer.
  DEFB $1C,$1E,$0B,$13,$0E,$0C,$1D,$24,$25,$1D,$11,$0E,$25,$19,$15,$0A ; Page 1
  DEFB $17,$0E,$1D,$25,$1A,$1E,$0A,$1B,$1D,$0E,$0C,$11,$FF,$1D,$22,$19 ; ($7F00-$813C):
  DEFB $0E,$24,$25,$0C,$15,$0A,$1C,$1C,$25,$01,$25,$16,$26,$12,$17,$0E ; SUBJECT.
  DEFB $1B,$0A,$15,$25,$0C,$18,$17,$1D,$0E,$17,$1D,$FF,$0C,$12,$1F,$12 ; THE PLANET
  DEFB $15,$12,$23,$0A,$1D,$12,$18,$17,$24,$25,$0D,$1B,$18,$12,$0D,$25 ; QUARTECH
  DEFB $0C,$1E,$15,$1D,$1E,$1B,$0E,$25,$18,$0F,$FF,$25,$25,$1E,$17,$14 ; ... A
  DEFB $17,$18,$20,$28,$17,$25,$18,$1B,$12,$10,$12,$17,$24,$25,$19,$0A ; CLOSE
  DEFB $1B,$0A,$0D,$1B,$18,$12,$0D,$FF,$25,$25,$0C,$18,$16,$26,$0B,$0A ; QUARTERS
  DEFB $1D,$25,$10,$1B,$18,$1E,$19,$25,$1B,$0E,$19,$18,$1B,$1D,$0E,$0D ; GRAPPLE
  DEFB $25,$1F,$0A,$1C,$1D,$FF,$25,$25,$1C,$1E,$0B,$1D,$0E,$1B,$1B,$0A ; UNIT.
  DEFB $17,$0E,$0A,$17,$25,$1C,$1D,$1B,$1E,$0C,$1D,$1E,$1B,$0E,$1C,$25 ;
  DEFB $0B,$0E,$0F,$18,$1B,$0E,$FF,$25,$25,$0B,$0E,$12,$17,$10,$25,$20 ;
  DEFB $28,$12,$19,$0E,$0D,$25,$18,$1E,$1D,$24,$FF,$0D,$0E,$0F,$0E,$17 ;
  DEFB $0C,$0E,$24,$25,$16,$26,$0A,$1C,$1C,$12,$1F,$0E,$25,$0B,$0E,$0A ;
  DEFB $16,$26,$25,$20,$28,$0E,$0A,$19,$18,$17,$FF,$25,$25,$19,$1B,$0E ;
  DEFB $1F,$0E,$17,$1D,$1C,$25,$0F,$1E,$15,$15,$25,$1C,$0C,$0A,$15,$0E ;
  DEFB $25,$0A,$1D,$1D,$0A,$0C,$14,$24,$FF,$25,$25,$19,$0A,$1C,$1C,$0E ;
  DEFB $0D,$25,$1D,$18,$25,$1C,$19,$0E,$0C,$12,$0A,$15,$25,$18,$19,$0E ;
  DEFB $1B,$0A,$1D,$12,$18,$17,$1C,$FF,$25,$25,$0F,$18,$1B,$25,$0D,$1B ;
  DEFB $18,$12,$0D,$25,$0D,$0E,$0A,$0C,$1D,$12,$1F,$0A,$1D             ;
  DEFM $12,$18,$17,$FF,$11,$12,$1C,$1D,$18,$1B,"\"$%",$0A,$1D,$1D,$0E,$16,"&",$19,$1D,$1C,"%",$1D,$18,"%",$19,$0E,$17,$0E,$1D,$1B,$0A,$1D,$0E,$FF,"%%",$0C,$12,$1D,$0A,$0D,$0E,$15,$1C,"%",$0F,$0A,$12,$15,$0E,$0D,"$%",$1D,$11,$0E,"%",$0A,$15,$12,$0E,$17,$FF
  DEFM "%%",$0D,$1B,$18,$12,$0D,$1C,"%",$11,$0A,$1F,$0E,"%",$1C,$1E,$19,$0E,$1B,$12,$18,$1B,"% (",$0E,$0A,$19,$18,$17,$1C,"$",$FF,"%%",$1D,$11,$0E,"%",$19,$0A,$1B,$0A,$0D,$1B,$18,$12,$0D,"%",$12,$17,$0F,$15,$1E,$0E,$17,$0C,$0E,"%",$0D,$0E,$1F,$12,$0C,$0E
  DEFM $FF,"%%",$0F,$0A,$12,$15,$0E,$0D,"%",$1D,$18,"%",$0C,$18,$17,$1D,$1B,$18,$15,"%",$1D,$11,$0E,"%",$0A,$15,$12,$0E,$17,$FF,"%%",$0D,$1B,$18,$12,$0D,$1C,"%",$0B,$1E,$1D,"%",$12,$1D,"% (",$0A,$1C,"%",$0A,$0B,$15,$0E,"%",$1D,$18,$FF,"%%",$1D,$1B,$0A
  DEFM $17,$1C,$16,"&",$12,$1D,"%",$0E,$17,$18,$1E,$10,$11,"%",$0D,$0A,$1D,$0A,"%",$1D,$18,"%",$0B,$1E,$12,$15,$0D,$FF,"%%",$0A,"%",$0C,$15,$18,$1C,$0E,"%",$1A,$1E,$0A,$1B,$1D,$0E,$1B,$1C,"%",$10,$1B,$0A,$19,$19,$15,$0E,"%",$1E,$17,$12,$1D,"$",$FE
  DEFB $1C,$1E,$0B,$13,$0E,$0C,$1D,$24,$25,$10,$1B,$0A,$19,$19,$15,$0E ; Page 2
  DEFB $25,$0D,$0E,$1F,$12,$0C,$0E,$FF,$0D,$0E,$1C,$12,$10,$17,$0E,$0D ; ($813D-$82D4):
  DEFB $25,$1D,$18,$25,$0D,$12,$1C,$0A,$0B,$15,$0E,$25,$0D,$1B,$18,$12 ; SUBJECT.
  DEFB $0D,$1C,$25,$18,$0F,$FF,$0A,$15,$12,$0E,$17,$25,$1D,$22,$19,$0E ; GRAPPLE
  DEFB $25,$0F,$1B,$18,$16,$26,$25,$19,$15,$0A,$17,$0E,$1D,$25,$1A,$1E ; DEVICE ...
  DEFB $0A,$1B,$1D,$0E,$0C,$11,$24,$FF,$1D,$0E,$1C,$1D,$1C,$25,$1C,$11 ; REGARDED
  DEFB $18,$20,$28,$25,$0E,$21,$0C,$0E,$1C,$1C,$12,$1F,$0E,$25,$19,$18 ; AS
  DEFB $20,$28,$0E,$1B,$FF,$0D,$0E,$16,$26,$0A,$17,$0D,$1C,$25,$15,$0E ; EXTREMELY
  DEFB $0A,$0D,$12,$17,$10,$25,$1D,$18,$25,$0F,$0A,$12,$15,$1E,$1B,$0E ; HAZARDOUS
  DEFB $25,$18,$0F,$FF,$1D,$11,$0E,$25,$19,$18,$20,$28,$0E,$1B,$25,$1E ;
  DEFB $17,$12,$1D,$25,$12,$17,$25,$16,$26,$12,$17,$1E,$1D,$0E,$1C,$FF ;
  DEFB $1D,$11,$0E,$1B,$0E,$0F,$18,$1B,$0E,$25,$0D,$0E,$1C,$12,$10,$17 ;
  DEFB $0E,$0D,$25,$1D,$18,$25,$12,$17,$1D,$0E,$1B,$0F,$0A,$0C,$0E,$FF ;
  DEFB $0C,$0A,$19,$1D,$1E,$1B,$0E,$0D,$25,$0A,$15,$12,$0E,$17,$25,$19 ;
  DEFB $18,$20,$28,$0E,$1B,$25,$1E,$17,$12,$1D,$1C,$24,$FF,$0A,$15,$1C ;
  DEFB $18,$25,$0A,$0B,$15,$0E,$25,$1D,$18,$25,$1E,$1C,$0E,$25,$0A,$15 ;
  DEFB $12,$0E,$17,$25,$20,$28,$0E,$0A,$19,$18,$17,$FF,$0A,$17,$0D,$25 ;
  DEFB $0D,$0E,$0F,$0E,$17,$0C,$0E,$25,$1E,$17,$12,$1D,$1C,$24,$1B,$0E ;
  DEFB $1A,$1E,$12,$1B,$0E,$1C,$25,$0A,$17,$FF,$0E,$21,$19,$0E,$17,$0D ;
  DEFB $0A,$0B,$15,$0E,$25,$0D,$1B,$18,$12,$0D,$25,$1D,$18,$FF,$0F,$12 ;
  DEFB $0E,$15,$0D,$25,$1D,$0E,$1C,$1D,$25,$1D,$11,$0E,$25,$0D,$0E,$1F ;
  DEFB $12,$0C,$0E,$25,$12,$17,$25,$1D,$11,$0E,$FF,$0D,$1B,$18,$12,$0D ;
  DEFB $25,$0C,$12,$1D,$0A,$0D,$0E,$15,$25,$18,$0F,$25,$1A,$1E,$0A,$23 ;
  DEFB $0A,$1D,$1B,$18,$17,$24,$FF,$1B,$0E,$10,$0A,$1B,$0D,$0E,$0D,$25 ;
  DEFB $0A,$1C,$25,$0E,$21,$1D,$1B,$0E,$16,$26,$0E,$15,$22,$25,$11,$0A ;
  DEFB $23,$0A,$1B,$0D,$18,$1E,$1C,$FE                                 ;
  DEFB $1C,$1E,$0B,$13,$0E,$0C,$1D,$24,$25,$14,$15,$19,$25,$02,$25,$0A ; Page 3
  DEFB $15,$12,$0A,$1C,$25,$14,$15,$0E,$19,$1D,$18,$FF,$1E,$17,$12,$1D ; ($82D5-$84FF):
  DEFB $24,$25,$16,$26,$0E,$14,$17,$18,$1D,$0E,$0C,$11,$FF,$11,$12,$1C ; SUBJECT.
  DEFB $1D,$18,$1B,$22,$24,$25,$0B,$1E,$12,$15,$1D,$25,$0B,$22,$25,$1C ; KLP 2
  DEFB $0E,$1B,$1F,$18,$0D,$1B,$18,$12,$0D,$24,$FF,$1C,$19,$0E,$17,$1D ; ALIAS
  DEFB $25,$03,$25,$22,$0E,$0A,$1B,$1C,$25,$1D,$1B,$0A,$12,$17,$12,$17 ; KLEPTO ...
  DEFB $10,$25,$0A,$1C,$25,$0D,$1B,$18,$12,$0D,$FF,$16,$26,$0E,$0C,$11 ; EXPENDABLE.
  DEFB $0A,$17,$12,$0C,$24,$25,$0E,$21,$19,$0E,$15,$15,$0E,$0D,$25,$0F ;
  DEFB $1B,$18,$16,$26,$25,$0D,$1B,$18,$12,$0D,$FF,$0A,$0C,$0A,$0D,$0E ;
  DEFB $16,$26,$22,$25,$0F,$18,$1B,$25,$0D,$12,$1C,$16,$26,$0A,$17,$1D ;
  DEFB $15,$12,$17,$10,$FF,$0A,$1E,$1D,$18,$1D,$1E,$1D,$18,$1B,$24,$25 ;
  DEFB $1C,$18,$15,$0D,$25,$1D,$18,$25,$12,$17,$1D,$0E,$1B,$1C,$1D,$0E ;
  DEFB $15,$15,$0A,$1B,$FF,$1B,$0E,$0F,$1E,$1C,$0E,$25,$0F,$18,$1B,$25 ;
  DEFB $16,$26,$0E,$17,$12,$0A,$15,$25,$0D,$1E,$1D,$12,$0E,$1C,$24,$FF ;
  DEFB $0C,$18,$17,$1C,$0C,$1B,$12,$19,$1D,$0E,$0D,$25,$12,$17,$25,$1F ;
  DEFB $0E,$10,$0A,$25,$20,$28,$0A,$1B,$24,$25,$18,$17,$0E,$FF,$18,$0F ;
  DEFB $25,$1D,$11,$0E,$25,$0F,$0E,$20,$28,$25,$1C,$1E,$1B,$1F,$12,$1F ;
  DEFB $18,$1B,$1C,$25,$18,$0F,$25,$1D,$11,$0E,$FF,$0F,$15,$0E,$0E,$1D ;
  DEFB $25,$0E,$21,$19,$18,$1C,$0E,$0D,$25,$1D,$18,$25,$1B,$0A,$0D,$12 ;
  DEFB $0A,$1D,$12,$18,$17,$25,$18,$0F,$FF,$1E,$17,$14,$17,$18,$20,$28 ;
  DEFB $17,$25,$1D,$22,$19,$0E,$25,$0C,$0A,$1E,$1C,$12,$17,$10,$25,$0D ;
  DEFB $1B,$18,$12,$0D,$FF,$16,$26,$0A,$0D,$17,$0E,$1C,$1C,$24,$25,$1C ;
  DEFB $1E,$1B,$1F,$12,$1F,$0E,$0D,$25,$0B,$0E,$0C,$0A,$1E,$1C,$0E,$25 ;
  DEFB $11,$0E,$FF,$20,$28,$0A,$1C,$25,$0C,$18,$17,$0F,$12,$17,$0E,$0D ;
  DEFB $25,$1D,$18,$25,$1D,$11,$0E,$25,$0B,$1B,$12,$10,$25,$0F,$18,$1B ;
  DEFB $FF,$19,$1B,$18,$10,$1B,$0A,$16,$26,$16,$26,$12,$17,$10,$25,$0B ;
  DEFB $0A,$1D,$1D,$15,$0E,$25,$0C,$18,$16,$26,$19,$1E,$1D,$0E,$1B,$FF ;
  DEFB $1D,$18,$25,$19,$15,$0A,$22,$25,$1C,$19,$0A,$0C,$0E,$25,$12,$17 ;
  DEFB $1F,$0A,$0D,$0E,$1B,$1C,$24,$25,$0D,$0E,$1C,$19,$12,$1D,$0E,$FF ;
  DEFB $1B,$0E,$19,$1B,$18,$10,$1B,$0A,$16,$26,$16,$26,$12,$17,$10,$25 ;
  DEFB $1C,$1D,$12,$15,$15,$25,$0E,$21,$11,$12,$0B,$12,$1D,$1C,$FF,$1D ;
  DEFB $0E,$17,$0D,$0E,$17,$0C,$22,$25,$1D,$18,$25,$0D,$12,$1C,$16,$26 ;
  DEFB $0A,$17,$1D,$15,$0E,$25,$0A,$17,$22,$1D,$11,$12,$17,$10,$FF,$20 ;
  DEFB $28,$12,$1D,$11,$12,$17,$25,$1B,$0E,$0A,$0C,$11,$24,$24,$24,$0E ;
  DEFB $21,$19,$0E,$17,$0D,$0A,$0B,$15,$0E,$24,$FE                     ;



  ORG $9603

; Isometric architectural tile pointer table
;
; Pointer table of 46 valid entries (plus 4 zeroed slots and 1 alignment byte)
; addressing strip-encoded AND-mask tile bitmaps in 9670-9BFF.
  DEFW $9670
  DEFW $9692
  DEFW $96B4
  DEFW $96CD
  DEFW $96E0
  DEFW $96FE
  DEFW $9719
  DEFW $9737
  DEFW $974F
  DEFW $976D
  DEFW $978B
  DEFW $97A2
  DEFW $97BE
  DEFW $97DB
  DEFW $97F7
  DEFW $9811
  DEFW $9829
  DEFW $9848
  DEFW $9867
  DEFW $987F
  DEFW $988B
  DEFW $98A8
  DEFW $98C0
  DEFW $98DD
  DEFW $98F6
  DEFW $9914
  DEFW $9930
  DEFW $9948
  DEFW $995C
  DEFW $9978
  DEFW $9990
  DEFW $99AB
  DEFW $99C3
  DEFW $99E1
  DEFW $99FF
  DEFW $9A27
  DEFW $9A67
  DEFW $9AA6
  DEFW $9AD4
  DEFW $9AF2
  DEFW $9B10
  DEFW $9B4C
  DEFW $9B88
  DEFW $9B9E
  DEFW $9BB4
  DEFW $9BC2
  DEFW $0000
  DEFW $0000
  DEFW $0000
  DEFW $0000
  DEFW $0000
  DEFW $0000
  DEFW $0000
  DEFW $0000
  DEFB $01                ; Alignment byte

; Isometric architectural tile bitmaps (46 sprites)
;
; Variable-length strip-encoded tile bitmaps plotted by B07D.
  DEFB $02,$F8,$00,$8F,$80,$A0,$B0,$B4,$B5,$B5,$B5,$B5,$35,$15,$0D,$1B ; Architectural
  DEFB $36,$3D,$1E,$00,$05,$8B,$40,$58,$5A,$5B,$5B,$5B,$5B,$DB,$9B,$03 ; tile #00
  DEFB $01,$01                                                         ;
  DEFB $02,$F8,$05,$8B,$02,$1A,$5A,$DA,$DA,$DA,$DA,$DA,$D9,$C0,$80,$00 ; Architectural
  DEFB $00,$8F,$01,$05,$0D,$2D,$2D,$2D,$2D,$2D,$AC,$A8,$B0,$D8,$6C,$BE ; tile #01
  DEFB $78,$01                                                         ;
  DEFB $02,$F8,$02,$88,$20,$50,$2A,$55,$2A,$55,$0A,$05,$00,$06,$89,$A0 ; Architectural
  DEFB $50,$AA,$55,$AA,$55,$0A,$05,$02,$01                             ; tile #02
  DEFB $02,$F8,$09,$84,$20,$20,$20,$20,$00,$03,$87,$04,$04,$04,$84,$80 ; Architectural
  DEFB $80,$80,$01                                                     ; tile #03
  DEFB $02,$F8,$01,$8A,$40,$20,$42,$22,$42,$22,$42,$20,$02,$02,$00,$04 ; Architectural
  DEFB $8C,$80,$A0,$A8,$A8,$AA,$29,$8A,$A1,$2A,$09,$02,$01,$01         ; tile #04
  DEFB $02,$F8,$04,$8A,$01,$05,$15,$15,$15,$14,$11,$05,$14,$10,$00,$02 ; Architectural
  DEFB $89,$10,$48,$50,$48,$50,$48,$10,$48,$40,$01                     ; tile #05
  DEFB $02,$F8,$01,$8A,$40,$20,$42,$22,$42,$20,$4F,$23,$08,$02,$00,$04 ; Architectural
  DEFB $8C,$80,$A0,$A8,$28,$CA,$F1,$3A,$89,$22,$05,$02,$01,$01         ; tile #06
  DEFB $02,$F8,$04,$88,$01,$05,$15,$14,$13,$0F,$1E,$18,$00,$02,$88,$10 ; Architectural
  DEFB $48,$50,$48,$20,$F8,$E0,$80,$01                                 ; tile #07
  DEFB $02,$F8,$01,$8F,$80,$E0,$78,$3E,$FF,$FF,$FF,$FE,$FF,$FF,$FF,$7E ; Architectural
  DEFB $38,$E0,$80,$00,$05,$87,$80,$E0,$38,$9E,$F8,$E0,$80,$01         ; tile #08
  DEFB $02,$F8,$05,$87,$01,$07,$1C,$7A,$1F,$07,$01,$00,$01,$8F,$01,$07 ; Architectural
  DEFB $1E,$7D,$FF,$FF,$FF,$7F,$FF,$FF,$FF,$7E,$1D,$07,$01,$01         ; tile #09
  DEFB $02,$F8,$03,$87,$60,$68,$6C,$6D,$0D,$05,$01,$00,$06,$88,$80,$C0 ; Architectural
  DEFB $D8,$DA,$5B,$1B,$03,$01,$01                                     ; tile #10
  DEFB $02,$00,$02,$8A,$01,$07,$19,$69,$C9,$49,$4E,$58,$60,$80,$F8,$06 ; Architectural
  DEFB $8A,$01,$06,$1C,$64,$A4,$25,$26,$38,$60,$80,$01                 ; tile #11
  DEFB $02,$F8,$00,$8B,$80,$E0,$E8,$6E,$0F,$67,$79,$7A,$1B,$03,$01,$00 ; Architectural
  DEFB $05,$8A,$60,$78,$7A,$9B,$C3,$D9,$5E,$1F,$07,$01,$01             ; tile #12
  DEFB $02,$F8,$05,$8B,$04,$04,$05,$06,$18,$70,$91,$16,$18,$60,$80,$00 ; Architectural
  DEFB $03,$89,$21,$26,$3C,$C4,$85,$86,$98,$E0,$80,$01                 ; tile #13
  DEFB $02,$F8,$01,$89,$20,$78,$7E,$7E,$7E,$7E,$3E,$1E,$04,$00,$05,$89 ; Architectural
  DEFB $60,$78,$7E,$7F,$7F,$7F,$3F,$1F,$07,$01                         ; tile #14
  DEFB $02,$F8,$05,$88,$0C,$18,$08,$08,$08,$08,$08,$08,$00,$01,$88,$0C ; Architectural
  DEFB $18,$08,$08,$08,$08,$08,$08,$01                                 ; tile #15
  DEFB $02,$F8,$01,$8F,$A0,$50,$AA,$57,$AF,$7F,$FF,$7F,$AF,$57,$AB,$54 ; Architectural
  DEFB $A8,$40,$80,$00,$04,$88,$80,$E0,$F8,$FE,$FE,$F8,$E0,$80,$01     ; tile #16
  DEFB $02,$F8,$04,$88,$01,$07,$1F,$7F,$7F,$1F,$07,$01,$00,$00,$8F,$01 ; Architectural
  DEFB $02,$15,$2A,$D5,$EA,$FD,$FE,$FF,$FA,$F5,$EA,$15,$0A,$05,$01     ; tile #17
  DEFB $02,$F8,$02,$88,$20,$50,$2A,$54,$2A,$54,$2A,$04,$00,$06,$88,$A0 ; Architectural
  DEFB $50,$AA,$54,$AA,$54,$0A,$04,$01                                 ; tile #18
  DEFB $01,$00,$05,$87,$80,$80,$80,$80,$80,$80,$80,$01 ; Architectural tile #19
  DEFB $02,$F8,$00,$8A,$80,$40,$A0,$50,$A0,$50,$A0,$50,$20,$10,$00,$05 ; Architectural
  DEFB $8B,$60,$68,$64,$6A,$65,$6A,$65,$6A,$05,$02,$01,$01             ; tile #20
  DEFB $02,$00,$03,$88,$40,$A0,$40,$A0,$40,$A0,$40,$A0,$F8,$05,$88,$06 ; Architectural
  DEFB $06,$06,$06,$06,$06,$06,$06,$01                                 ; tile #21
  DEFB $02,$F8,$00,$8B,$80,$40,$A0,$50,$A0,$50,$A0,$50,$11,$07,$01,$00 ; Architectural
  DEFB $05,$8A,$60,$68,$64,$EA,$E5,$EA,$65,$0A,$05,$01,$01             ; tile #22
  DEFB $02,$F8,$05,$88,$06,$06,$06,$07,$07,$07,$07,$06,$00,$03,$89,$40 ; Architectural
  DEFB $A0,$40,$A0,$40,$20,$80,$E0,$80,$01                             ; tile #23
  DEFB $02,$F8,$02,$8E,$E0,$F8,$F9,$E3,$CF,$1F,$1F,$E3,$F9,$FE,$FE,$F8 ; Architectural
  DEFB $E0,$80,$00,$04,$88,$80,$E0,$F8,$FE,$FE,$F8,$E0,$80,$01         ; tile #24
  DEFB $02,$F8,$05,$86,$01,$07,$1F,$3F,$1F,$07,$00,$02,$8E,$07,$0F,$7F ; Architectural
  DEFB $FF,$FF,$FF,$FC,$F3,$CF,$3F,$7F,$1F,$07,$01,$01                 ; tile #25
  DEFB $02,$F8,$02,$88,$80,$E0,$F8,$F6,$67,$1F,$07,$01,$00,$06,$88,$80 ; Architectural
  DEFB $E0,$F8,$F6,$67,$1F,$07,$01,$01                                 ; tile #26
  DEFB $02,$F8,$09,$85,$18,$10,$00,$02,$08,$00,$05,$87,$18,$10,$00,$00 ; Architectural
  DEFB $00,$20,$80,$01                                                 ; tile #27
  DEFB $02,$F8,$00,$8B,$80,$E0,$A0,$A2,$E2,$E2,$A2,$A2,$62,$02,$02,$00 ; Architectural
  DEFB $07,$89,$06,$05,$05,$07,$07,$05,$05,$07,$01,$01                 ; tile #28
  DEFB $02,$F8,$06,$88,$10,$10,$50,$50,$10,$10,$50,$50,$00,$02,$88,$1A ; Architectural
  DEFB $1A,$18,$18,$1A,$1A,$18,$18,$01                                 ; tile #29
  DEFB $02,$F8,$00,$8B,$80,$E0,$A0,$A2,$E2,$A0,$A7,$59,$1E,$07,$01,$00 ; Architectural
  DEFB $07,$88,$C6,$75,$95,$E7,$7D,$19,$07,$01,$01                     ; tile #30
  DEFB $02,$F8,$06,$88,$11,$07,$5F,$5C,$12,$06,$40,$60,$00,$02,$88,$1A ; Architectural
  DEFB $1A,$18,$60,$F2,$C6,$20,$60,$01                                 ; tile #31
  DEFB $02,$F8,$01,$8F,$A0,$50,$AA,$55,$AA,$55,$AA,$55,$AA,$55,$AA,$54 ; Architectural
  DEFB $A8,$40,$80,$00,$05,$87,$A0,$50,$AA,$54,$A8,$40,$80,$01         ; tile #32
  DEFB $02,$F8,$04,$87,$01,$02,$15,$2A,$55,$0A,$05,$00,$00,$8F,$01,$02 ; Architectural
  DEFB $15,$2A,$55,$AA,$55,$AA,$55,$AA,$55,$AA,$55,$0A,$05,$01         ; tile #33
  DEFB $02,$F8,$F9,$96,$80,$A0,$78,$FE,$FF,$FF,$FF,$0F,$CF,$AF,$6F,$FF ; Architectural
  DEFB $FE,$FD,$FB,$F6,$EC,$D8,$B0,$60,$C0,$80,$00,$FD,$8A,$80,$E0,$F8 ; tile #34
  DEFB $F6,$EC,$D8,$B0,$60,$C0,$80,$01                                 ;
  DEFB $04,$F8,$01,$07,$01,$02,$04,$09,$12,$24,$48,$F8,$02,$8A,$01,$03 ; Architectural
  DEFB $06,$0D,$1B,$37,$6F,$1F,$07,$01,$00,$F9,$0B,$01,$02,$04,$09,$12 ; tile #35
  DEFB $24,$48,$90,$20,$40,$80,$00,$FA,$96,$01,$03,$06,$0D,$1B,$37,$6F ;
  DEFB $DF,$BF,$7F,$FE,$ED,$EB,$E7,$E1,$FF,$FF,$FF,$7F,$1E,$05,$01,$01 ;
  DEFB $04,$F8,$F9,$0B,$80,$40,$20,$90,$48,$24,$12,$09,$04,$02,$01,$F8 ; Architectural
  DEFB $FA,$96,$80,$C0,$60,$B0,$D8,$EC,$F6,$FB,$FD,$FE,$6F,$AF,$CF,$0F ; tile #36
  DEFB $FF,$FF,$FF,$FF,$FE,$F8,$60,$80,$00,$01,$06,$80,$40,$20,$90,$48 ;
  DEFB $24,$00,$02,$8A,$80,$C0,$60,$B0,$D8,$EC,$F6,$F8,$E0,$80,$01     ;
  DEFB $02,$F8,$FD,$8F,$01,$07,$1F,$5F,$6F,$B7,$5B,$AD,$56,$AB,$55,$2A ; Architectural
  DEFB $15,$02,$01,$00,$F9,$97,$01,$05,$1E,$7F,$FF,$FF,$FF,$F0,$F3,$F5 ; tile #37
  DEFB $F6,$FF,$FF,$7F,$BF,$DF,$6F,$B7,$5B,$2D,$16,$03,$01,$01         ;
  DEFB $02,$F8,$01,$8F,$80,$E0,$78,$9E,$E7,$B9,$B6,$B7,$B6,$B9,$E7,$9E ; Architectural
  DEFB $78,$E0,$80,$00,$05,$87,$80,$E0,$78,$9E,$78,$E0,$80,$01         ; tile #38
  DEFB $02,$F8,$05,$87,$01,$07,$1E,$78,$1E,$07,$01,$00,$01,$8F,$01,$07 ; Architectural
  DEFB $1E,$78,$E0,$84,$24,$24,$24,$84,$E0,$78,$1E,$07,$01,$01         ; tile #39
  DEFB $05,$F8,$FA,$0A,$FF,$00,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F8,$FB ; Architectural
  DEFB $82,$FF,$01,$F8,$04,$87,$01,$FF,$FF,$40,$40,$E0,$C0,$00,$FA,$0C ; tile #40
  DEFB $C0,$60,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$00,$FB,$8C,$80 ;
  DEFB $C0,$C0,$C0,$C0,$C0,$C0,$C0,$C0,$C0,$C0,$80,$01                 ;
  DEFB $05,$F8,$FA,$0C,$03,$06,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04 ; Architectural
  DEFB $F8,$FB,$8C,$01,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$01,$00 ; tile #41
  DEFB $FA,$0A,$FF,$00,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$00,$FB,$82,$FF ;
  DEFB $80,$00,$04,$87,$80,$FF,$FF,$03,$03,$07,$03,$01                 ;
  DEFB $02,$F8,$03,$8B,$80,$E0,$30,$03,$01,$00,$01,$03,$30,$E0,$80,$00 ; Architectural
  DEFB $07,$83,$C0,$E0,$C0,$01                                         ; tile #42
  DEFB $02,$F8,$07,$83,$03,$07,$03,$00,$03,$8B,$01,$07,$0C,$C0,$80,$00 ; Architectural
  DEFB $80,$C0,$0C,$07,$01,$01                                         ; tile #43
  DEFB $01,$F8,$04,$89,$C0,$F0,$1E,$67,$83,$67,$1E,$F0,$C0,$01 ; Architectural
                                                               ; tile #44
  DEFB $01,$00,$04,$89,$03,$0F,$78,$E6,$C1,$E6,$78,$0F,$03,$3E,$00,$32 ; Architectural
  DEFB $54,$BF,$21,$07,$B8,$7E,$23,$E6,$0F,$32,$53,$BF,$22,$57,$BF,$01 ; tile #45
  DEFB $FE,$7F,$ED,$78,$F6,$E0,$4F,$FE,$FF,$28,$1E,$3A,$54,$BF,$FE,$01 ;
  DEFB $28,$ED,$79,$FE,$FB,$20,$03,$CD,$40,$BF,$FE,$FE,$28,$22         ;



  ORG $A403

; Entity, droid, weapon, explosion and icon sprite pointer table
;
; 85 pointer slots addressing strip-encoded OR/AND sprites in A4C4-AEFF. See
; the Graphics page.
  DEFW $A4C4
  DEFW $A51E
  DEFW $A577
  DEFW $A5D0
  DEFW $0000
  DEFW $0000
  DEFW $0000
  DEFW $A62A
  DEFW $A684
  DEFW $A6B2
  DEFW $A6DC
  DEFW $A6FA
  DEFW $A71C
  DEFW $A74A
  DEFW $A750
  DEFW $A756
  DEFW $A75D
  DEFW $A769
  DEFW $A777
  DEFW $A783
  DEFW $A78A
  DEFW $A790
  DEFW $A79A
  DEFW $A7A8
  DEFW $A7B6
  DEFW $A7C1
  DEFW $A7CC
  DEFW $A7E0
  DEFW $A7F4
  DEFW $A812
  DEFW $A829
  DEFW $A840
  DEFW $A85D
  DEFW $A871
  DEFW $A885
  DEFW $A899
  DEFW $A8AD
  DEFW $A8C1
  DEFW $A8D5
  DEFW $A8FD
  DEFW $A925
  DEFW $A94D
  DEFW $A975
  DEFW $A9C5
  DEFW $0000
  DEFW $0000
  DEFW $AA17
  DEFW $AA35
  DEFW $AA58
  DEFW $AA7A
  DEFW $AA80
  DEFW $AAA3
  DEFW $0000
  DEFW $0000
  DEFW $AAC5
  DEFW $AAE6
  DEFW $AB07
  DEFW $AB21
  DEFW $AB3A
  DEFW $AB64
  DEFW $0000
  DEFW $0000
  DEFW $AB8B
  DEFW $AB9F
  DEFW $ABB6
  DEFW $ABCB
  DEFW $ABE1
  DEFW $AC24
  DEFW $AC6B
  DEFW $ACB5
  DEFW $ACC9
  DEFW $ACDB
  DEFW $ACF0
  DEFW $ACFC
  DEFW $AD36
  DEFW $AD5C
  DEFW $AD7F
  DEFW $ADC4
  DEFW $ADE7
  DEFW $AE07
  DEFW $AE14
  DEFW $AE1A
  DEFW $AE21
  DEFW $AE2F
  DEFW $AE56
  DEFB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; Padding /
  DEFB $00,$00,$00,$00,$00,$00,$01                                     ; spare
                                                                       ; pointer
                                                                       ; slots

; Entity, droid, weapon, explosion and icon sprite bitmaps
;
; Strip-encoded OR/AND sprite bitmaps plotted by B07D.
  DEFB $04,$F8,$EA,$17,$3C,$3F,$3F,$3F,$3F,$47,$80,$80,$80,$80,$80,$80 ; Sprite
  DEFB $80,$80,$80,$80,$40,$20,$10,$0C,$07,$03,$01,$F8,$EF,$8F,$38,$7F ; #00: KLP 2
  DEFB $7F,$7F,$7F,$7F,$7F,$7F,$7F,$7F,$7F,$3F,$1F,$0F,$03,$00,$EA,$17 ; body —
  DEFB $3C,$FC,$FC,$FC,$FC,$E2,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01 ; front view
  DEFB $02,$04,$08,$30,$E0,$C0,$80,$00,$EF,$8F,$1C,$FE,$FE,$FE,$FE,$FE ;
  DEFB $FE,$FE,$FE,$FE,$FE,$FC,$F8,$F0,$C0,$23                         ;
  DEFB $04,$F8,$EA,$17,$3C,$3F,$3F,$3F,$3F,$47,$98,$A4,$A4,$BC,$A4,$A4 ; Sprite
  DEFB $A4,$A4,$98,$80,$40,$20,$10,$0C,$07,$03,$01,$F8,$EF,$8F,$38,$67 ; #01: KLP 2
  DEFB $5B,$5B,$43,$5B,$5B,$5B,$5B,$67,$7F,$3F,$1F,$0F,$03,$00,$EA,$17 ; body —
  DEFB $3C,$FC,$FC,$FC,$FC,$E2,$01,$01,$01,$01,$01,$01,$01,$01,$1F,$01 ; front-right
  DEFB $02,$04,$08,$30,$E0,$C0,$80,$00,$EF,$8F,$1C,$FE,$FE,$FE,$FE,$FE ;
  DEFB $FE,$FE,$FE,$E0,$FE,$FC,$F8,$F0,$C0                             ;
  DEFB $04,$F8,$EA,$17,$3C,$3F,$3F,$3F,$3F,$47,$F0,$89,$8A,$FA,$F3,$B2 ; Sprite
  DEFB $B2,$B2,$B2,$F1,$40,$20,$10,$0C,$07,$03,$01,$F8,$EF,$8F,$38,$0F ; #02: KLP 2
  DEFB $76,$75,$05,$0C,$4D,$4D,$4D,$4D,$0E,$3F,$1F,$0F,$03,$00,$EA,$17 ; body —
  DEFB $3C,$FC,$FC,$FC,$FC,$E2,$01,$81,$41,$41,$C1,$41,$41,$41,$4F,$81 ; side view
  DEFB $02,$04,$08,$30,$E0,$C0,$80,$00,$EF,$8F,$1C,$FE,$7E,$BE,$BE,$3E ;
  DEFB $BE,$BE,$BE,$B0,$7E,$FC,$F8,$F0,$C0                             ;
  DEFB $04,$F8,$EA,$17,$3C,$3F,$3F,$3F,$3F,$47,$70,$9E,$82,$82,$FE,$AC ; Sprite
  DEFB $AC,$AC,$AC,$EC,$7C,$20,$10,$0C,$07,$03,$01,$F8,$EF,$8F,$38,$0F ; #03: KLP 2
  DEFB $71,$7D,$7D,$01,$53,$53,$53,$53,$13,$03,$1F,$0F,$03,$00,$EA,$17 ; body —
  DEFB $3C,$FC,$FC,$FC,$FC,$E2,$19,$25,$25,$3D,$25,$25,$25,$25,$19,$01 ; back-right
  DEFB $02,$04,$08,$30,$E0,$C0,$80,$00,$EF,$8F,$1C,$E6,$DA,$DA,$C2,$DA ;
  DEFB $DA,$DA,$DA,$E6,$FE,$FC,$F8,$F0,$C0,$01                         ;
  DEFB $04,$F8,$EA,$17,$3C,$3F,$3F,$3F,$3F,$47,$A0,$AF,$E8,$A8,$AF,$A9 ; Sprite
  DEFB $A9,$C9,$89,$89,$49,$26,$10,$0C,$07,$03,$01,$F8,$EF,$8F,$38,$5F ; #07: KLP 2
  DEFB $50,$17,$57,$50,$56,$56,$36,$76,$76,$36,$19,$0F,$03,$00,$EA,$17 ; body —
  DEFB $3C,$FC,$FC,$FC,$FC,$E2,$E5,$F5,$17,$15,$F5,$95,$95,$93,$91,$91 ; rear view
  DEFB $92,$64,$08,$30,$E0,$C0,$80,$00,$EF,$8F,$1C,$FA,$0A,$E8,$EA,$0A ;
  DEFB $6A,$6A,$6C,$6E,$6E,$6C,$98,$F0,$C0,$01                         ;
  DEFB $04,$F8,$EE,$09,$40,$A0,$A0,$E0,$A0,$A0,$A0,$A0,$40,$F8,$EF,$87 ; Sprite
  DEFB $40,$40,$00,$40,$40,$40,$40,$00,$EE,$09,$02,$05,$05,$07,$05,$05 ; #08: KLP 2
  DEFB $05,$05,$02,$00,$EF,$87,$02,$02,$00,$02,$02,$02,$02,$01         ; eyes —
                                                                       ; neutral
                                                                       ; wide
  DEFB $04,$F8,$EE,$08,$40,$A0,$D0,$90,$90,$54,$53,$70,$F8,$EF,$86,$40 ; Sprite
  DEFB $20,$60,$60,$20,$20,$00,$EE,$08,$02,$05,$0B,$09,$09,$2A,$CA,$0E ; #09: KLP 2
  DEFB $00,$EF,$86,$02,$04,$06,$06,$04,$04,$01                         ; eyes —
                                                                       ; cheerful/upward
  DEFB $04,$F8,$EE,$06,$FC,$82,$82,$7C,$00,$07,$F8,$EF,$82,$7C,$7C,$00 ; Sprite
  DEFB $EE,$06,$3E,$41,$41,$3E,$00,$E0,$00,$EF,$82,$3E,$3E,$01         ; #10: KLP 2
                                                                       ; eyes —
                                                                       ; squinted
  DEFB $04,$F8,$ED,$06,$7C,$82,$82,$8C,$B0,$C3,$F8,$EE,$84,$7C,$7C,$70 ; Sprite
  DEFB $40,$00,$ED,$06,$3C,$42,$61,$31,$0D,$C3,$00,$EE,$84,$3C,$1E,$0E ; #11: KLP 2
  DEFB $02,$01                                                         ; eyes —
                                                                       ; furrowed
  DEFB $04,$F8,$EB,$0A,$0C,$32,$42,$86,$88,$90,$A0,$C0,$01,$01,$F8,$EC ; Sprite
  DEFB $86,$0C,$3C,$78,$70,$60,$40,$00,$EB,$0A,$20,$58,$46,$41,$21,$19 ; #12: KLP 2
  DEFB $05,$03,$80,$80,$00,$EC,$86,$20,$38,$3E,$1E,$06,$02,$01         ; eyes —
                                                                       ; alarmed/surprised
  DEFB $01,$00,$00,$01,$00,$01 ; Sprite #13: Blank 1-byte dummy sprite
  DEFB $01,$00,$00,$01,$00,$01 ; Sprite #14: Blank 1-byte dummy sprite
  DEFB $01,$F8,$EC,$82,$25,$25,$01 ; Sprite #15: KLP 2 idle eyebrow/glance
                                   ; frame 1
  DEFB $02,$F8,$EC,$82,$29,$29,$00,$EC,$82,$40,$60,$01 ; Sprite #16: KLP 2 idle
                                                       ; eyebrow/glance frame 2
  DEFB $02,$F8,$EB,$83,$08,$14,$1C,$00,$EB,$83,$10,$28,$38,$01 ; Sprite #17:
                                                               ; KLP 2 idle
                                                               ; eyebrow/glance
                                                               ; frame 3
  DEFB $02,$F8,$EC,$82,$02,$06,$00,$EC,$82,$94,$94,$01 ; Sprite #18: KLP 2 idle
                                                       ; eyebrow/glance frame 4
  DEFB $01,$00,$EC,$82,$A4,$A4,$01 ; Sprite #19: KLP 2 idle eyebrow/glance
                                   ; frame 5
  DEFB $01,$00,$00,$01,$00,$01 ; Sprite #20: Blank 1-byte dummy sprite ($A42B)
  DEFB $02,$F8,$ED,$81,$14,$00,$ED,$81,$50,$01 ; Sprite #21: KLP 2 idle blink
                                               ; frame 1
  DEFB $02,$F8,$EB,$83,$18,$0C,$1E,$00,$EB,$83,$30,$18,$38,$01 ; Sprite #22:
                                                               ; KLP 2 idle
                                                               ; blink frame 2
  DEFB $02,$F8,$EB,$83,$0C,$18,$1C,$00,$EB,$83,$18,$30,$78,$01 ; Sprite #23:
                                                               ; KLP 2 idle
                                                               ; blink frame 3
  DEFB $01,$00,$00,$06,$80,$E0,$78,$1E,$07,$01,$01 ; Sprite #24: Terminal 3D
                                                   ; mini-map cliff wall (left)
  DEFB $01,$00,$00,$06,$01,$07,$1E,$78,$E0,$80,$01 ; Sprite #25: Terminal 3D
                                                   ; mini-map cliff wall
                                                   ; (right)
  DEFB $02,$00,$FF,$04,$80,$20,$08,$02,$00,$00,$88,$80,$E0,$F8,$FE,$FE ; Sprite
  DEFB $F8,$E0,$80,$01                                                 ; #26:
                                                                       ; Terminal
                                                                       ; 3D
                                                                       ; mini-map
                                                                       ; isometric
                                                                       ; tile #1
  DEFB $02,$00,$00,$04,$02,$08,$20,$80,$00,$00,$88,$01,$07,$1F,$7F,$7F ; Sprite
  DEFB $1F,$07,$01,$01                                                 ; #27:
                                                                       ; Terminal
                                                                       ; 3D
                                                                       ; mini-map
                                                                       ; isometric
                                                                       ; tile #2
  DEFB $02,$00,$FD,$0B,$80,$20,$08,$02,$00,$01,$03,$06,$08,$10,$20,$00 ; Sprite
  DEFB $FE,$8B,$80,$E0,$F8,$FE,$FE,$FC,$F8,$F0,$E0,$C0,$80,$01         ; #28:
                                                                       ; Terminal
                                                                       ; 3D
                                                                       ; mini-map
                                                                       ; isometric
                                                                       ; tile #3
  DEFB $02,$00,$01,$04,$00,$00,$40,$00,$00,$FE,$8B,$01,$01,$07,$07,$1F ; Sprite
  DEFB $1F,$7F,$7F,$8F,$07,$01,$01                                     ; #29:
                                                                       ; Terminal
                                                                       ; 3D
                                                                       ; mini-map
                                                                       ; isometric
                                                                       ; tile #4
  DEFB $02,$00,$01,$04,$00,$00,$02,$00,$00,$FE,$8B,$00,$C0,$C0,$F0,$F0 ; Sprite
  DEFB $FC,$FC,$FE,$F8,$E0,$80,$01                                     ; #30:
                                                                       ; Terminal
                                                                       ; 3D
                                                                       ; mini-map
                                                                       ; isometric
                                                                       ; tile #5
  DEFB $02,$00,$FE,$0A,$02,$08,$20,$00,$80,$C0,$60,$10,$08,$04,$00,$FE ; Sprite
  DEFB $8B,$01,$07,$1F,$7F,$7F,$3F,$1F,$0F,$07,$03,$01,$01             ; #31:
                                                                       ; Terminal
                                                                       ; 3D
                                                                       ; mini-map
                                                                       ; isometric
                                                                       ; tile #6
  DEFB $02,$00,$FF,$04,$80,$20,$08,$02,$00,$00,$88,$80,$E0,$F8,$FE,$3E ; Sprite
  DEFB $38,$E0,$80,$01                                                 ; #32:
                                                                       ; Terminal
                                                                       ; 3D
                                                                       ; mini-map
                                                                       ; isometric
                                                                       ; tile #7
  DEFB $02,$00,$00,$04,$02,$08,$20,$80,$00,$00,$88,$01,$07,$1C,$7C,$7C ; Sprite
  DEFB $1C,$07,$01,$01                                                 ; #33:
                                                                       ; Terminal
                                                                       ; 3D
                                                                       ; mini-map
                                                                       ; isometric
                                                                       ; tile #8
  DEFB $02,$00,$FF,$04,$80,$20,$08,$02,$00,$00,$88,$80,$E0,$38,$3E,$7E ; Sprite
  DEFB $78,$E0,$80,$01                                                 ; #34:
                                                                       ; Terminal
                                                                       ; 3D
                                                                       ; mini-map
                                                                       ; isometric
                                                                       ; tile #9
  DEFB $02,$00,$00,$04,$02,$08,$20,$80,$00,$00,$88,$01,$07,$1C,$7C,$7E ; Sprite
  DEFB $1E,$07,$01,$01                                                 ; #35:
                                                                       ; Terminal
                                                                       ; 3D
                                                                       ; mini-map
                                                                       ; isometric
                                                                       ; tile #10
  DEFB $02,$00,$FF,$04,$80,$20,$08,$02,$00,$00,$88,$80,$E0,$38,$9E,$5E ; Sprite
  DEFB $38,$E0,$80,$01                                                 ; #36:
                                                                       ; Terminal
                                                                       ; 3D
                                                                       ; mini-map
                                                                       ; isometric
                                                                       ; tile #11
  DEFB $02,$00,$00,$04,$02,$08,$20,$80,$00,$00,$88,$01,$07,$1C,$7A,$79 ; Sprite
  DEFB $1C,$97,$91,$01                                                 ; #37:
                                                                       ; Terminal
                                                                       ; 3D
                                                                       ; mini-map
                                                                       ; isometric
                                                                       ; tile #12
  DEFB $02,$F8,$F8,$50,$F0,$E0,$C0,$C0,$FF,$C0,$CC,$C4,$C4,$C4,$C4,$C8 ; Sprite
  DEFB $F0,$FB,$FC,$FE,$00,$F8,$50,$0F,$07,$03,$03,$FF,$03,$33,$23,$23 ; #38:
  DEFB $23,$23,$13,$0F,$DF,$3F,$7F,$01                                 ; Terminal
                                                                       ; menu icon
                                                                       ; — KLP 2
                                                                       ; status
  DEFB $02,$F8,$F8,$50,$FF,$FF,$FF,$FF,$F9,$E7,$9F,$7F,$9F,$E7,$F9,$FE ; Sprite
  DEFB $FF,$FF,$FF,$FF,$00,$F8,$50,$FF,$FF,$FF,$7F,$9F,$E7,$F9,$FE,$F9 ; #39:
  DEFB $E7,$9F,$7F,$FF,$FF,$FF,$FF,$01                                 ; Terminal
                                                                       ; menu icon
                                                                       ; — City map
                                                                       ; diamond
  DEFB $02,$F8,$F8,$50,$FF,$F0,$FB,$FB,$81,$DD,$DD,$D8,$DF,$DF,$03,$FB ; Sprite
  DEFB $FB,$F8,$FF,$FF,$00,$F8,$50,$FF,$1F,$BF,$BF,$81,$BD,$BD,$30,$B7 ; #40:
  DEFB $B7,$03,$7F,$7F,$1F,$FF,$FF,$01                                 ; Terminal
                                                                       ; menu icon
                                                                       ; — Droid
                                                                       ; data /
                                                                       ; circuit
  DEFB $02,$F8,$F8,$90,$03,$0D,$1B,$3F,$7C,$78,$89,$7F,$7F,$7E,$7E,$7F ; Sprite
  DEFB $3E,$1E,$0F,$03,$00,$F8,$90,$C0,$F0,$F8,$FC,$7E,$3E,$91,$9E,$9E ; #41:
  DEFB $3E,$7E,$FE,$7C,$78,$F0,$C0,$22                                 ; Terminal
                                                                       ; menu icon
                                                                       ; — Help /
                                                                       ; '?'
  DEFB $08,$F8,$E9,$07,$07,$1E,$38,$70,$F0,$F0,$E0,$F8,$EA,$86,$01,$07 ; Sprite
  DEFB $0F,$0F,$0F,$1F,$00,$E9,$07,$E0,$38,$0C,$06,$03,$03,$07,$00,$EA ; #42: Enemy
  DEFB $86,$C0,$F0,$F8,$FC,$FC,$F8,$F8,$F8,$09,$FF,$FF,$F0,$70,$38,$1C ; droid body
  DEFB $0C,$07,$03,$F8,$FA,$85,$0F,$0F,$07,$03,$03,$00,$F8,$09,$FF,$F3 ; shell
  DEFB $03,$06,$0C,$18,$30,$E0,$C0,$00,$F9,$86,$0C,$FC,$F8,$F0,$E0,$C0 ; (frame 1)
  DEFB $08,$F8,$E9,$07,$07,$1F,$33,$67,$C6,$CE,$EE,$F8,$EA,$86,$02,$0C ; Sprite
  DEFB $18,$39,$31,$11,$00,$E9,$07,$E0,$38,$0C,$06,$03,$03,$07,$00,$EA ; #43: Enemy
  DEFB $86,$C0,$F0,$F8,$FC,$FC,$F8,$F8,$F8,$09,$FF,$DF,$CF,$67,$33,$1B ; droid body
  DEFB $0D,$07,$03,$F8,$F9,$86,$20,$30,$18,$0C,$04,$02,$00,$F8,$09,$FF ; shell
  DEFB $F3,$03,$06,$0C,$18,$30,$E0,$C0,$00,$F9,$86,$0C,$FC,$F8,$F0,$E0 ; (frame 2)
  DEFB $C0,$03                                                         ;
  DEFB $02,$F8,$F3,$0B,$06,$27,$6E,$73,$67,$6F,$27,$0A,$0C,$0F,$07,$00 ; Sprite
  DEFB $F3,$0C,$80,$C0,$40,$A0,$B0,$B8,$A0,$C8,$C8,$D0,$80,$30         ; #46:
                                                                       ; Teleport /
                                                                       ; impact
                                                                       ; sparkle
                                                                       ; burst
                                                                       ; (frame 1)
  DEFB $02,$F8,$F0,$0E,$21,$79,$01,$61,$40,$20,$30,$F0,$01,$00,$3A,$33 ; Sprite
  DEFB $33,$40,$00,$F0,$0E,$04,$86,$8E,$8C,$1C,$00,$00,$1C,$1F,$C3,$60 ; #47:
  DEFB $60,$60,$10                                                     ; Teleport /
                                                                       ; impact
                                                                       ; sparkle
                                                                       ; burst
                                                                       ; (frame 2)
  DEFB $02,$F8,$F1,$0E,$60,$08,$00,$00,$30,$00,$02,$61,$04,$60,$00,$00 ; Sprite
  DEFB $00,$08,$00,$F2,$0C,$80,$24,$20,$00,$10,$81,$00,$80,$08,$04,$80 ; #48:
  DEFB $40,$01                                                         ; Teleport /
                                                                       ; impact
                                                                       ; sparkle
                                                                       ; burst
                                                                       ; (frame 3)
  DEFB $01,$00,$00,$01,$00,$22 ; Sprite #49: Blank 1-byte dummy sprite
  DEFB $04,$FC,$F6,$08,$01,$06,$0F,$13,$2F,$77,$38,$60,$04,$F5,$06,$C0 ; Sprite
  DEFB $F0,$70,$F0,$20,$C0,$FC,$F7,$85,$01,$00,$0C,$10,$08,$04,$F7,$83 ; #50: Pulse
  DEFB $80,$00,$C0                                                     ; Laser bolt
                                                                       ; — diagonal
                                                                       ; (frame 1)
  DEFB $04,$FC,$F6,$07,$03,$0E,$3B,$3B,$73,$9E,$EC,$04,$F4,$06,$20,$70 ; Sprite
  DEFB $D0,$60,$80,$80,$FC,$F7,$85,$01,$04,$04,$0C,$60,$04,$F6,$82,$20 ; #51: Pulse
  DEFB $80,$02                                                         ; Laser bolt
                                                                       ; — diagonal
                                                                       ; (frame 2)
  DEFB $02,$FC,$F0,$0D,$08,$08,$10,$18,$18,$38,$34,$1C,$14,$18,$18,$18 ; Sprite
  DEFB $18,$FC,$F0,$8D,$10,$14,$28,$24,$24,$04,$4A,$22,$2A,$24,$24,$24 ; #54: Pulse
  DEFB $24                                                             ; Laser bolt
                                                                       ; — vertical
                                                                       ; (frame 1)
  DEFB $02,$FC,$F0,$0D,$10,$10,$10,$24,$24,$18,$18,$1C,$3C,$34,$18,$18 ; Sprite
  DEFB $08,$FC,$F1,$8C,$28,$28,$54,$54,$24,$24,$22,$42,$4A,$24,$24,$14 ; #55: Pulse
  DEFB $02                                                             ; Laser bolt
                                                                       ; — vertical
                                                                       ; (frame 2)
  DEFB $04,$FA,$F6,$04,$07,$3F,$C7,$7F,$FA,$F8,$81,$38,$02,$F6,$05,$80 ; Sprite
  DEFB $60,$FC,$88,$F0,$02,$F7,$83,$80,$00,$70                         ; #56: Pulse
                                                                       ; Laser bolt
                                                                       ; —
                                                                       ; horizontal
                                                                       ; (frame 1)
  DEFB $04,$FA,$F6,$04,$07,$78,$FF,$1F,$FA,$F7,$81,$07,$02,$F6,$04,$F0 ; Sprite
  DEFB $98,$3C,$C0,$02,$F7,$82,$60,$C0,$22                             ; #57: Pulse
                                                                       ; Laser bolt
                                                                       ; —
                                                                       ; horizontal
                                                                       ; (frame 2)
  DEFB $04,$F8,$F4,$09,$01,$06,$1B,$3C,$00,$01,$07,$09,$1E,$F8,$F5,$87 ; Sprite
  DEFB $01,$04,$00,$00,$00,$00,$06,$00,$F2,$0A,$18,$70,$E0,$C0,$0C,$14 ; #58: Dual
  DEFB $68,$D0,$E0,$80,$00,$F7,$83,$08,$10,$20                         ; Laser twin
                                                                       ; bolt —
                                                                       ; diagonal
                                                                       ; (frame 1)
  DEFB $04,$F8,$F4,$09,$03,$0F,$1E,$38,$00,$03,$0C,$1F,$08,$F8,$FA,$81 ; Sprite
  DEFB $30,$00,$F2,$09,$18,$F0,$20,$40,$08,$38,$F0,$20,$C0,$00,$F4,$86 ; #59: Dual
  DEFB $C0,$00,$00,$00,$00,$C0,$02                                     ; Laser twin
                                                                       ; bolt —
                                                                       ; diagonal
                                                                       ; (frame 2)
  DEFB $02,$FC,$F4,$09,$42,$42,$E6,$A7,$A7,$45,$A3,$67,$42,$FC,$F7,$84 ; Sprite
  DEFB $40,$40,$A2,$44                                                 ; #62: Dual
                                                                       ; Laser twin
                                                                       ; bolt —
                                                                       ; vertical
                                                                       ; (frame 1)
  DEFB $02,$FC,$F4,$09,$42,$C6,$C5,$E5,$65,$E3,$E5,$42,$42,$FC,$F6,$86 ; Sprite
  DEFB $02,$02,$82,$04,$02,$A5,$02                                     ; #63: Dual
                                                                       ; Laser twin
                                                                       ; bolt —
                                                                       ; vertical
                                                                       ; (frame 2)
  DEFB $02,$F8,$F6,$07,$07,$1E,$0D,$00,$07,$19,$07,$00,$F6,$07,$98,$7C ; Sprite
  DEFB $F0,$00,$D8,$FC,$B0                                             ; #64: Dual
                                                                       ; Laser twin
                                                                       ; bolt —
                                                                       ; horizontal
                                                                       ; (frame 1)
  DEFB $02,$F8,$F6,$07,$06,$1B,$06,$00,$0B,$1E,$05,$00,$F6,$07,$E8,$D4 ; Sprite
  DEFB $78,$00,$78,$FC,$80,$03                                         ; #65: Dual
                                                                       ; Laser twin
                                                                       ; bolt —
                                                                       ; horizontal
                                                                       ; (frame 2)
  DEFB $04,$FC,$F0,$0E,$80,$81,$42,$7C,$24,$17,$09,$11,$22,$54,$10,$10 ; Sprite
  DEFB $29,$44,$FC,$F0,$8D,$01,$42,$3C,$00,$13,$08,$00,$22,$44,$80,$20 ; #66:
  DEFB $29,$44,$04,$F0,$0E,$10,$10,$A0,$40,$00,$00,$00,$F0,$40,$40,$40 ; Disintegrator
  DEFB $A0,$10,$80,$04,$F0,$8D,$20,$A0,$40,$00,$00,$90,$F0,$00,$20,$20 ; lightning
  DEFB $A0,$10,$80                                                     ; arc (frame
                                                                       ; 1)
  DEFB $04,$FC,$F0,$0E,$07,$48,$30,$11,$12,$1C,$24,$48,$44,$20,$30,$28 ; Sprite
  DEFB $25,$62,$FC,$F0,$8D,$48,$B0,$01,$22,$24,$22,$C2,$04,$20,$10,$48 ; #67:
  DEFB $44,$42,$04,$F0,$10,$00,$00,$10,$A0,$C0,$80,$80,$F0,$00,$10,$20 ; Disintegrator
  DEFB $40,$20,$10,$20,$40,$04,$F0,$8F,$00,$10,$A0,$40,$00,$40,$70,$00 ; lightning
  DEFB $10,$20,$40,$20,$10,$20,$40                                     ; arc (frame
                                                                       ; 2)
  DEFB $04,$FC,$F0,$10,$10,$11,$F1,$09,$09,$11,$21,$3F,$42,$84,$08,$10 ; Sprite
  DEFB $20,$1F,$01,$02,$FC,$F0,$8F,$21,$E0,$08,$10,$10,$20,$5E,$40,$84 ; #68:
  DEFB $08,$10,$20,$1F,$00,$02,$04,$F0,$0F,$00,$00,$80,$60,$10,$00,$10 ; Disintegrator
  DEFB $E0,$00,$10,$20,$40,$30,$10,$00,$04,$F0,$8E,$00,$80,$60,$90,$80 ; lightning
  DEFB $90,$E0,$00,$10,$20,$40,$30,$00,$00,$03                         ; arc (frame
                                                                       ; 3)
  DEFB $02,$FC,$F0,$08,$3C,$6F,$C7,$C3,$C7,$C7,$FF,$7E,$FC,$F1,$85,$10 ; Sprite
  DEFB $38,$3C,$38,$38                                                 ; #69:
                                                                       ; Autocannon
                                                                       ; / Plasma
                                                                       ; orb (frame
                                                                       ; 1)
  DEFB $02,$FC,$F0,$08,$3E,$7F,$FF,$E1,$C1,$C1,$7E,$7C,$FC,$F3,$83,$1E ; Sprite
  DEFB $3E,$3E                                                         ; #70:
                                                                       ; Autocannon
                                                                       ; / Plasma
                                                                       ; orb (frame
                                                                       ; 2)
  DEFB $02,$FC,$F0,$08,$3C,$62,$C1,$E1,$E1,$F1,$7E,$3C,$FC,$F1,$85,$1D ; Sprite
  DEFB $3E,$1E,$1E,$0E,$07                                             ; #71:
                                                                       ; Autocannon
                                                                       ; / Plasma
                                                                       ; orb (frame
                                                                       ; 3)
  DEFB $01,$FC,$F0,$08,$95,$7A,$7E,$7C,$FC,$3B,$58,$48 ; Sprite #72: Droid
                                                       ; explosion (frame 1 —
                                                       ; initial spark)
  DEFB $04,$F8,$F1,$0E,$31,$39,$15,$12,$10,$08,$70,$E0,$30,$10,$39,$6E ; Sprite
  DEFB $04,$08,$F8,$F3,$89,$08,$0D,$0F,$07,$0F,$1F,$0F,$0F,$06,$00,$F0 ; #73: Droid
  DEFB $0F,$80,$80,$81,$8E,$74,$08,$10,$20,$30,$3F,$20,$40,$1C,$0C,$02 ; explosion
  DEFB $00,$F4,$87,$88,$F0,$E0,$C0,$C0,$E0,$C0                         ; (frame 2 —
                                                                       ; starburst)
  DEFB $02,$F8,$F0,$0F,$02,$89,$61,$71,$7D,$3F,$1F,$3F,$7F,$0F,$1F,$3F ; Sprite
  DEFB $73,$C1,$01,$00,$F0,$10,$10,$12,$B6,$AC,$9C,$B8,$F8,$F8,$FE,$F0 ; #74: Droid
  DEFB $FC,$FE,$C1,$C0,$80,$80                                         ; explosion
                                                                       ; (frame 3 —
                                                                       ; full
                                                                       ; blast)
  DEFB $02,$F8,$F0,$0E,$01,$20,$19,$08,$01,$6F,$3F,$0F,$03,$27,$67,$44 ; Sprite
  DEFB $8C,$08,$00,$F0,$0E,$08,$90,$90,$80,$C0,$C4,$C8,$F8,$F0,$E0,$87 ; #75: Droid
  DEFB $C0,$60,$30                                                     ; explosion
                                                                       ; (frame 4 —
                                                                       ; ragged
                                                                       ; blast)
  DEFB $04,$F8,$F0,$0F,$78,$FC,$C4,$CC,$F8,$78,$01,$71,$F8,$C9,$C9,$30 ; Sprite
  DEFB $0E,$1A,$0C,$F8,$F2,$8C,$38,$30,$00,$00,$00,$00,$00,$30,$30,$00 ; #76: Droid
  DEFB $00,$04,$00,$F0,$10,$1E,$3F,$23,$3F,$00,$E0,$26,$C9,$09,$C6,$20 ; explosion
  DEFB $D8,$3E,$66,$76,$3C,$00,$F2,$8D,$1C,$00,$00,$00,$C0,$06,$06,$00 ; (frame 5 —
  DEFB $80,$00,$00,$18,$08                                             ; smoke
                                                                       ; rings)
  DEFB $02,$F8,$F1,$0F,$30,$38,$38,$00,$00,$00,$01,$00,$70,$71,$F1,$00 ; Sprite
  DEFB $0C,$1E,$0C,$00,$F2,$0D,$10,$38,$10,$C0,$C0,$C0,$08,$1C,$88,$00 ; #77: Droid
  DEFB $38,$38,$18                                                     ; explosion
                                                                       ; (frame 6 —
                                                                       ; debris)
  DEFB $02,$F8,$F2,$0D,$30,$30,$08,$08,$00,$00,$00,$00,$00,$60,$60,$06 ; Sprite
  DEFB $06,$00,$F1,$0B,$0C,$0C,$00,$80,$80,$0C,$0C,$00,$C0,$C6,$06,$04 ; #78: Droid
                                                                       ; explosion
                                                                       ; (frame 7 —
                                                                       ; fading
                                                                       ; sparks)
  DEFB $02,$F8,$F4,$03,$18,$0F,$07,$00,$F4,$03,$0C,$F8,$F0 ; Sprite #79: KLP 2
                                                           ; power-indicating
                                                           ; mouth — happy
                                                           ; smile (full
                                                           ; energy)
  DEFB $01,$FC,$F5,$02,$FF,$3C ; Sprite #80: KLP 2 power-indicating mouth —
                               ; slight smile (good energy)
  DEFB $01,$FC,$F4,$03,$CC,$7E,$33 ; Sprite #81: KLP 2 power-indicating mouth —
                                   ; wavy/worried (low energy)
  DEFB $02,$F8,$F4,$03,$07,$0F,$18,$00,$F4,$03,$E0,$F0,$18,$22 ; Sprite #82:
                                                               ; KLP 2
                                                               ; power-indicating
                                                               ; mouth — sad
                                                               ; frown
                                                               ; (critical
                                                               ; energy)
  DEFB $04,$F8,$E3,$07,$01,$0F,$3D,$78,$F8,$E7,$60,$F8,$E5,$86,$02,$07 ; Sprite
  DEFB $07,$18,$1F,$03,$00,$E3,$07,$80,$F0,$8C,$02,$1D,$E1,$06,$00,$E5 ; #83: KLP 2
  DEFB $86,$70,$FC,$E2,$1E,$F8,$C0                                     ; spinning
                                                                       ; hat /
                                                                       ; radar dome
                                                                       ; (frame 1;
                                                                       ; mirrored
                                                                       ; to #85 at
                                                                       ; startup)
  DEFB $04,$F8,$E3,$07,$01,$0E,$31,$43,$BF,$86,$66,$F8,$E4,$87,$01,$0E ; Sprite
  DEFB $3C,$40,$79,$99,$03,$00,$E3,$07,$80,$70,$8C,$02,$1D,$E1,$06,$00 ; #84: KLP 2
  DEFB $E4,$87,$80,$70,$FC,$E2,$1E,$F8,$C0                             ; spinning
                                                                       ; hat /
                                                                       ; radar dome
                                                                       ; (frame 2;
                                                                       ; mirrored
                                                                       ; to #86 at
                                                                       ; startup)
  DEFB $3E,$00,$32,$04,$C4,$21,$5B,$B8,$7E,$23,$E6,$0F,$32,$03,$C4,$22 ; Additional
  DEFB $07,$C4,$01,$FE,$7F,$ED,$78,$F6,$E0,$4F,$FE,$FF,$28,$1E,$3A,$04 ; sprite /
  DEFB $C4,$FE,$01,$28,$ED,$79,$FE,$FB,$20,$03,$CD,$F0,$C3,$FE,$FE,$28 ; auxiliary
  DEFB $22,$FE,$FD,$20,$07,$3E,$01,$32,$04,$C4,$18,$07,$3E,$00,$32,$04 ; graphic
  DEFB $C4,$18,$CF,$2A,$07,$C4,$CD,$FF,$C2,$3A,$03,$C4,$3D,$CA,$1F,$C2 ; data
  DEFB $C3,$23,$C2,$21,$00,$A4,$11,$98,$B7,$37,$3F,$ED,$52,$22,$01,$C4 ; ($AE7F-$AEFF)
  DEFB $11,$5B,$B8,$3E,$CE,$32,$00,$C4,$21,$9B,$B7,$1A,$13,$FE,$FF,$28 ;
  DEFB $6A,$4F,$E6,$0F,$FE,$00,$28,$67,$FE,$09,$30,$63,$32,$03,$C4,$79 ;
  DEFB $E6                                                             ;

; Game state variables and viewport parameters
;
; Individually addressed core game variables covering level/city state, sprite
; blitter coordinates, viewport scrolling, active entity physics, KLP 2
; installed components (AF87-AF8A), KLP 2 energy (AF93, AFA9, AFAA), and
; control input flags.
  DEFB $00                ; enemy Disruptor flash state (0=none, 1=flash
                          ; pending, 2=apply damage)
  DEFB $00,$00            ; general scratch pointer (terminal/map tables)
  DEFB $00                ; sprite decode loop counter
  DEFB $00                ; remaining vertical strip count in sprite blitter
  DEFB $00                ; clipped remaining strip rows in sprite blitter
  DEFB $00                ; general loop / height counter
  DEFB $00                ; vertical cliff wall stack counter
  DEFB $00                ; global frame / animation counter
  DEFB $00                ; active dirty-rectangle / entity counter
  DEFB $00                ; vertical clip skip offset in dirty-rect blitter
  DEFB $00                ; current city level (0-7)
  DEFB $00                ; current city index (0=Quazatron .. 7=IBMOS)
  DEFB $00                ; active HUD control mode (0=MOBILE, 1=WEAPON,
                          ; 2=GRAPPLE)
  DEFB $00                ; sprite blitter base X pixel offset (16-bit)
  DEFB $00                ; sprite blitter base X high byte
  DEFB $00,$00            ; sprite blitter base Y pixel offset
  DEFB $00,$00            ; offscreen target buffer address (16-bit)
  DEFB $00                ; blitter destination screen column (0-31)
  DEFB $00                ; blitter destination pixel Y (0-151)
  DEFB $00                ; sprite vertical clip limit (height - 1)
  DEFB $00                ; sprite/buffer height in pixel rows
  DEFB $00,$00            ; current pointer into $A2D1 dirty-rect queue
                          ; (16-bit)
  DEFB $00                ; remaining dirty rectangles to blit
  DEFB $00                ; blitter horizontal byte column (0-4)
  DEFB $10                ; viewport camera origin X (half-tiles)
  DEFB $10                ; viewport camera origin Y (half-tiles)
  DEFB $00                ; KLP 2 level spawn camera X
  DEFB $00                ; KLP 2 level spawn camera Y
  DEFB $00                ; KLP 2 level spawn world X
  DEFB $00                ; KLP 2 level spawn world Y
  DEFB $00                ; active lift shaft index (0-7)
  DEFB $00,$00            ; pointer to active lift entry in $6C88 (16-bit)
  DEFB $00,$00            ; projected isometric screen X offset (16-bit)
  DEFB $00,$00            ; projected isometric screen Y offset (16-bit)
  DEFB $00,$00            ; current isometric column vertical Y cursor (16-bit)
  DEFB $00                ; active viewport scroll / burnout state code
  DEFB $00                ; remaining isometric scroll steps
  DEFB $00                ; single-column vs full-viewport render mode flag
  DEFB $00                ; viewport bottom Y pixel clip boundary
  DEFB $00                ; viewport render height parameter
  DEFB $00                ; viewport starting screen column
  DEFB $00                ; viewport starting pixel Y
  DEFB $00                ; viewport column start X offset
  DEFB $00                ; viewport column start Y offset
  DEFB $00                ; scroll step camera delta X
  DEFB $00                ; scroll step camera delta Y
  DEFB $00,$20,$B0,$98,$00,$00,$03,$FF,$00,$00,$07,$01,$B0,$98,$1E,$00 ; full/scroll
  DEFB $21,$1D,$02,$02,$07,$01,$B0,$98,$00,$00,$03,$FF,$FE,$FE,$08,$20 ; viewport
  DEFB $20,$08,$00,$90,$DF,$23,$FE,$02,$08,$20,$20,$08,$00,$00,$03,$FF ; parameter
  DEFB $02,$FE                                                         ; template
                                                                       ; table
                                                                       ; ($AF36-$AF67)
  DEFB $00                ; grapple / mode-switch latch flag
  DEFB $00                ; column clipped below viewport flag ($FF = stop
                          ; column)
  DEFB $00                ; column base isometric X coordinate
  DEFB $00                ; column base isometric Y coordinate
  DEFB $00                ; current diagonal scan isometric X coordinate
  DEFB $00,$00            ; current diagonal scan isometric Y coordinate
  DEFB $00,$00            ; current entity record pointer in $A000 (16-bit)
  DEFB $00,$00,$00,$00    ; saved entity record pointer in $A000 (16-bit)
  DEFB $00                ; entity render flag / droid class scratch
  DEFB $00                ; active entity type ID ($7F=KLP 2, 1-32=enemy droid,
                          ; >=$30=projectile)
  DEFB $00                ; active entity world X coordinate
  DEFB $00                ; active entity world Y coordinate
  DEFB $00                ; active entity elevation Z
  DEFB $00                ; active entity ramp/knockback state
  DEFB $00                ; active entity X velocity
  DEFB $00                ; active entity Y velocity
  DEFB $00                ; active entity animation timer (hi) / frame index
                          ; (lo)
  DEFB $00                ; active entity facing / animation speed
  DEFB $00,$00            ; active entity sprite table pointer (16-bit)
  DEFB $00                ; active entity animation frame count
  DEFB $00                ; inspected/defeated droid Drive component byte
  DEFB $00                ; inspected/defeated droid Chassis/Weapon byte
  DEFB $00                ; inspected/defeated droid Power component byte
  DEFB $00                ; active/inspected enemy droid Device byte (bits
                          ; 0-2=tier; bit 4=Ram, bit 5=Laser Shield, bit
                          ; 6=Disruptor Shield, bit 7=Detector)
  DEFB $00                ; KLP 2 weapon firing cooldown counter
  DEFB $00                ; KLP 2 installed Drive byte (hi nibble = tier 0-7)
  DEFB $00                ; KLP 2 installed Chassis (hi) & Weapon (lo) byte
  DEFB $00                ; KLP 2 installed Power byte (hi nibble = tier 0-7)
  DEFB $00                ; KLP 2 installed Device byte (bits 0-2 = tier; bit
                          ; 4=Ram, bit 5=Laser Shield, bit 6=Disruptor Shield,
                          ; bit 7=Detector)
  DEFB $7F                ; KLP 2 entity type marker ($7F)
  DEFB $00                ; KLP 2 world X coordinate
  DEFB $00                ; KLP 2 world Y coordinate
  DEFB $00                ; KLP 2 world elevation Z
  DEFB $00                ; KLP 2 X velocity
  DEFB $00                ; KLP 2 Y velocity
  DEFB $00,$00            ; KLP 2 facing / movement state
  DEFB $00                ; KLP 2 current energy level (0-$3F)
  DEFB $00                ; KLP 2 screen X coordinate
  DEFB $00                ; KLP 2 screen Y coordinate
  DEFB $00                ; map tile byte currently beneath KLP 2
  DEFB $00                ; KLP 2 turret animation flag
  DEFB $00                ; KLP 2 weapon recoil / turret state
  DEFB $00                ; KLP 2 turret sprite index
  DEFB $00,$00            ; KLP 2 chassis sprite pointer (16-bit)
  DEFB $00,$00            ; KLP 2 turret overlay sprite pointer (16-bit)
  DEFB $00,$00            ; KLP 2 thruster/antenna sprite pointer (16-bit)
  DEFB $00,$00            ; KLP 2 auxiliary sprite pointer (16-bit)
  DEFB $00                ; KLP 2 current facing direction (0-7)
  DEFB $00                ; KLP 2 target facing direction (0-7)
  DEFB $05                ; KLP 2 visual turn/angle counter
  DEFB $00                ; KLP 2 movement/collision status flag
  DEFB $00                ; KLP 2 movement speed (3-6, calculated by $BA84)
  DEFB $00                ; fire-held / grapple-engaged flag
  DEFB $00                ; active weapon/disruptor timer
  DEFB $00                ; KLP 2 maximum energy capacity (decays if
                          ; overloaded)
  DEFB $00                ; KLP 2 passive energy drain rate (1-6, calculated by
                          ; $BA84)
  DEFB $00                ; terminal selected menu option
  DEFB $00                ; terminal/map loop index
  DEFB $00                ; grapple / part-selection state flag
  DEFB $00                ; current isometric tile effective height
  DEFB $00                ; previous tile height along isometric column
                          ; ($FF=void)
  DEFB $00                ; current tile elevation * 8 (pixels)
  DEFB $00                ; current tile feature type (0-6)
  DEFB $00,$00            ; pointer to sampled map tile byte (16-bit)
  DEFB $00,$00            ; pointer to active 256-byte level map ($61C5 +
                          ; lvl*256)
  DEFB $00                ; 8-byte Z-sorted sprite staging record (depth key at
                          ; $AFB6)
  DEFB $00                ; physics collision result flag
  DEFB $00,$00            ; projected sprite screen X (16-bit)
  DEFB $00                ; projected sprite screen Y
  DEFB $00,$00            ; staged entity sprite bitmap pointer (16-bit)
  DEFB $00                ; staged entity droid class ID
  DEFB $00,$00            ; Z-sort insertion scratch pointer (16-bit)
  DEFB $00,$00            ; current tail pointer of $A320 Z-sorted render list
                          ; (16-bit)
  DEFB $00,$00            ; active sprite pointer table ($9603 tiles or $A403
                          ; sprites)
  DEFB $01                ; selected input device (1=Keys, 2=Cursor,
                          ; 3=Sinclair, 4=Kempston)
  DEFB $00                ; previous-frame fire button state (for edge
                          ; detection)
  DEFB $00                ; raw input state: Up/Left/Right/Down/Fire
                          ; ($AFC6-$AFCA)
  DEFB $00                ; raw input state: Down
  DEFB $00                ; raw input state: Left
  DEFB $00                ; raw input state: Right
  DEFB $00                ; edge-triggered Fire button flag (1 = pressed this
                          ; frame)
  DEFB $00,$00            ; pointer to active input device scan table (16-bit)
  DEFB $00                ; signed horizontal input delta (-1, 0, +1)
  DEFB $00                ; signed vertical input delta (-1, 0, +1)

; Input device port/bit-mask tables
;
; Key-scan and Kempston joystick bit-mask tables read by B61F.
  DEFB $02,$01,$04,$08,$10,$00 ; Kempston joystick bit masks (Left, Right,
                               ; Down, Up, Fire, terminator)
  DEFB $FE,$FD,$E0        ; Keyboard scan table (port LO, port HI, mask x 5 +
  DEFB $FE,$FE,$E0        ; terminator)
  DEFB $FE,$7F,$E0        ;
  DEFB $FE,$BF,$E1        ;
  DEFB $FE,$BF,$FE        ;
  DEFB $00                ;
  DEFB $FE,$EF,$F7        ; Cursor Keys / AGF scan table
  DEFB $FE,$EF,$EF        ;
  DEFB $FE,$F7,$EF        ;
  DEFB $FE,$EF,$FB        ;
  DEFB $FE,$EF,$FE        ;
  DEFB $00                ;
  DEFB $FE,$EF,$FD        ; Sinclair Interface 2 scan table
  DEFB $FE,$EF,$FB        ;
  DEFB $FE,$EF,$EF        ;
  DEFB $FE,$EF,$F7        ;
  DEFB $FE,$EF,$FE        ;
  DEFB $00                ;

; General runtime variables, level palettes, score and sound flags
;
; Individually addressed runtime variables: wall texture style (B008), 8 level
; colour palettes (B014), column attribute table (B024), BCD score (B050),
; pending bonus points (B05A), and SFX request/active channel (B060, B065).
  DEFB $00,$00,$00        ; active weapon/device HUD indicator selector
  DEFB $00                ; active level isometric wall texture base (2, 10, 18
                          ; or 26)
  DEFB $00,$00            ; sprite save-buffer allocation pointer (16-bit)
  DEFB $00,$00,$00        ; sprite table entry lookup scratch pointer (16-bit)
  DEFB $00,$00            ; current display file address in text printer
                          ; (16-bit)
  DEFB $00,$00            ; current string byte pointer in text printer
                          ; (16-bit)
  DEFB $00,$00            ; current tail pointer of active entity table $A000
                          ; (16-bit)
  DEFB $71,$70            ; 8 level colour attribute pairs (void attr,
  DEFB $69,$68            ; playfield attr)
  DEFB $61,$60            ;
  DEFB $79,$78            ;
  DEFB $29,$28            ;
  DEFB $21,$20            ;
  DEFB $31,$30            ;
  DEFB $39,$38            ;
  DEFB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 32-column
  DEFB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; terrain/void
                                                                       ; vertical
                                                                       ; attribute
                                                                       ; boundary
                                                                       ; buffer
  DEFB $00                ; active level void/border attribute byte
  DEFB $00                ; active level playfield attribute byte
  DEFB $00,$00            ; screen attribute blit pointer scratch (16-bit)
  DEFB $00                ; column attribute boundary temp value
  DEFB $00                ; saved attribute byte under lift schematic cursor
  DEFB $00,$00            ; attribute address of flashing lift schematic cursor
                          ; (16-bit)
  DEFB $00                ; level number saved before entering lift schematic
  DEFB $00                ; remaining word count in sentence printer ($B265)
  DEFB $00,$00            ; current token pointer in sentence printer ($B265)
  DEFB $00,$00            ; current score (3-byte packed BCD, 6 digits)
  DEFB $00                ; current score least-significant BCD byte
  DEFB $06                ; length byte (6) of unpacked HUD score string
  DEFB $00,$00,$00,$00,$00,$00 ; 6-digit unpacked HUD score characters
                               ; ($B054-$B059)
  DEFB $00,$00            ; pending bonus points waiting to tick into score
                          ; (16-bit)
  DEFB $00,$00            ; KLP 2 Disruptor flash active flag (1 = damage all
                          ; unshielded enemies on screen)
  DEFB $00                ; KLP 2 mode-switch / fire debounce counter
  DEFB $00                ; HUD mode-toggle key debounce flag
  DEFB $00                ; requested sound effect ID (1-17, played by IM2
                          ; $BD2D)
  DEFB $00                ; KLP 2 weapon recharge / firing cooldown timer
                          ; (ticked down by Power unit at $E33E)
  DEFB $02                ; length byte (2) of HUD target enemy droid code
                          ; string
  DEFB $25                ; HUD target enemy droid code character 1
  DEFB $25                ; HUD target enemy droid code character 2
  DEFB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; currently playing sound
                                                   ; effect ID (0 = silent)

; Advance screen address down one character row
;
; Advances a ZX Spectrum display file address in HL down by one 8-pixel
; character row (32 bytes), crossing screen thirds cleanly. Returns with carry
; clear if the new address reaches or exceeds attribute RAM (5800).
;
;   HL Display file address
; O:HL Next character row address
  LD A,L                  ; Add 32 to L to advance one 8-pixel character row
  ADD A,$20
  LD L,A
  RET NC                  ; Return if still within the same screen third
  LD A,H
  ADD A,$08               ; Advance H by $08 to enter the next screen third
  CP $58                  ; Check whether address reached attribute RAM ($5800)
  RET NC
  LD H,A
  RET

; Plot strip-encoded sprite into offscreen buffer
;
; Core high-speed sprite and isometric tile blitter used for both the 46
; architectural tiles (9603) and all 85 entity/droid/weapon/explosion sprites
; (A403). Plots a strip-encoded sprite into a 4-byte-wide (32-pixel) linear
; offscreen work buffer at (AF12) with height (AF17), performing full 2D
; clipping and arbitrary horizontal pixel shifting via self-modifying code.
;
; SPRITE BINARY FORMAT: Byte 0 = strip_count (1..20 vertical strips). Followed
; by strip_count variable-length strips, each formatted as: [0] signed 8-bit
; X_offset (pixels from AF0E); [1] signed 8-bit Y_offset (pixels from AF10);
; [2] mode_and_height byte — bit 7 (80) = AND-mask mode (CPL + AND (HL), clears
; 1-bits to bright paper), bit 6 (40) = COPY overwrite (NOP + NOP), bits 7&6
; clear = OR draw mode (NOP + OR (HL), sets 1-bits to black ink), bits 0-5 (&
; 3F) = strip height H (1..63 rows, 0 returns immediately); [3..3+H-1] H raw
; 1-byte bitmap rows (MSB = leftmost pixel).
;
; HORIZONTAL +7 BIAS & 4-WAY SELF-MODIFYING DISPATCH: Adding +7 to (base_X +
; X_offset) maps every strip that touches the 32-pixel buffer (X = -7..+31)
; into the unsigned range 0..38 (00-26); anything outside is clipped in one
; check (B178). The low 3 bits (X_biased & 7) are written directly into three
; JR displacements (B154 B192 B1B6) ahead of 7x ADD HL,HL chains so each bitmap
; byte is shifted left (7 - shift) bits in one unrolled jump, while the upper
; bits (X_biased >> 3, AF1B = 0..4) dispatch to one of four unrolled
; 4-byte-stride loops: exact byte-aligned fast path when shift == 7 (B1D2),
; left-edge clipped when col == 0 (B1AE), right-edge clipped when col == 4
; (B18A), or general 2-byte shifted loop when col == 1..3 (B14C).
;
; HL Pointer to strip-encoded sprite data (from 9603 or A403)
; $AF0E Signed 16-bit base X pixel coordinate inside 32-pixel buffer
; $AF10 Base Y pixel coordinate
; $AF12 Target 4-byte-wide linear offscreen buffer address (e.g. $8080)
; $AF16 Vertical clip limit (buffer height - 1)
; $AF17 Buffer height in pixel rows
;
; Read strip_count (byte 0 of sprite) into $AF04, then begin the per-strip
; decoding loop: sign-extend X_offset, add base X ($AF0E) + 7 bias, reject
; horizontally off-screen strips (< 0 or > $26), and self-modify the bit-shift
; JR offsets.
  LD A,(HL)               ; Byte 0 of sprite: read total number of vertical
                          ; strips
  INC HL
  LD ($AF04),A            ; Store remaining strip counter in $AF04 (strip loop
                          ; re-enters here)
  LD C,(HL)               ; Strip byte 0: read signed 8-bit X offset into C
  INC HL
  EX DE,HL
  LD HL,($AF0E)           ; Load HL from sprite blitter base X pixel offset
                          ; (16-bit)
  LD A,C                  ; Sign-extend C into 16-bit BC (B = $00 if positive,
                          ; $FF if negative)
  RLA
  SBC A,A
  LD B,A
  ADD HL,BC               ; HL = base_X ($AF0E) + signed X_offset
  LD BC,$0007             ; Add +7 bias so visible X range (-7..+31) maps to
                          ; unsigned 0..38 ($00..$26)
  ADD HL,BC
  EX DE,HL
  LD A,D                  ; If high byte D != 0, strip is off the left or far
                          ; right -> skip strip ($B178)
  AND A
  JP NZ,$B178
  LD A,$26                ; Compare biased X (E) against $26 (38): if E > 38,
                          ; strip is off-right -> skip ($B178)
  CP E
  JP C,$B178
  LD A,E                  ; Extract shift = X_biased & 7 (0..6 = shift count; 7
                          ; = exact byte alignment)
  AND $07
  LD ($B154),A            ; Patch JR displacement in General loop ($B154),
                          ; Right-clip ($B192) & Left-clip ($B1B6)
  LD ($B192),A            ; Self-modify sprite blitter instruction at B192
  LD ($B1B6),A            ; Self-modify sprite blitter instruction at B1B6
; Decode strip Y_offset (byte 1) and mode_and_height (byte 2): select the
; 2-byte opcode pair (B, A) for AND-mask ($2F/$A6 = CPL; AND (HL)), COPY
; ($00/$00), or OR ($00/$B6 = NOP; OR (HL)), and patch all five write sites
; across the four inner loops.
  LD A,($AF10)            ; Strip byte 1: add signed Y_offset to base Y ($AF10)
                          ; -> D
  ADD A,(HL)
  LD D,A
  INC HL
  LD A,(HL)               ; Strip byte 2: read mode_and_height byte into A and
                          ; C (HL now points to bitmap data)
  INC HL
  LD C,A
  AND $80                 ; Bit 7 set -> AND-mask mode: A = $A6 (AND (HL)), B =
                          ; $2F (CPL)
  JR Z,$B0BD
  LD A,$A6
  LD B,$2F
  JP $B0C9
  LD A,C
  AND $40                 ; Bit 6 set -> COPY mode: A = $00 (NOP); else OR
                          ; mode: B = $00 (NOP), A = $B6 (OR (HL))
  JR Z,$B0C6
  XOR A
  JP $B0C9
  LD B,A
  LD A,$B6
  LD ($B15F),A            ; Patch opcode 2 (AND/OR/NOP) at all 5 write sites:
                          ; $B15F, $B164, $B1DA, $B1C2, $B19D
  LD ($B164),A            ; Self-modify sprite blitter instruction at B164
  LD ($B1DA),A            ; Self-modify sprite blitter instruction at B1DA
  LD ($B1C2),A            ; Self-modify sprite blitter instruction at B1C2
  LD ($B19D),A            ; Self-modify sprite blitter instruction at B19D
  LD A,B                  ; Patch opcode 1 (CPL/NOP) at all 5 write sites:
                          ; $B15E, $B163, $B19C, $B1C1, $B1D9
  LD ($B15E),A            ; Self-modify sprite blitter instruction at B15E
  LD ($B163),A            ; Self-modify sprite blitter instruction at B163
  LD ($B19C),A            ; Self-modify sprite blitter instruction at B19C
  LD ($B1C1),A            ; Self-modify sprite blitter instruction at B1C1
  LD ($B1D9),A            ; Self-modify sprite blitter instruction at B1D9
  LD A,C                  ; Mask bits 0-5 of mode_and_height to get strip
                          ; height H (0..63) in C
  AND $3F
  LD C,A
  RET Z                   ; Safety guard: return immediately if strip height ==
                          ; 0
; Vertical clipping: if Y wrapped negative (D > $AF16), skip clipped top rows
; and clamp D = 0 (or skip strip completely at $B17E if entirely above top).
; Then clip against buffer bottom ($AF17), saving unplotted tail row count in
; $AF05.
  LD A,($AF16)            ; Compare D against vertical clip limit ($AF16): if D
                          ; <= $AF16, top is in-bounds ($B108)
  CP D
  JP NC,$B108
  LD A,D                  ; Top-clipped (D wrapped negative): compute visible
                          ; height = D + C
  ADD A,C
  JP NC,$B17E             ; If no carry or sum == 0, entire strip lies above
                          ; row 0 -> skip C bytes at $B17E
  JP Z,$B17E
  LD C,A                  ; Store remaining visible strip height in C and
                          ; advance bitmap pointer HL by (-D) rows
  LD A,D
  NEG
  ADD A,L
  LD L,A
  LD A,$00
  ADC A,H
  LD H,A
  LD D,$00                ; Clamp starting Y row D = 0
  LD A,($AF17)            ; Bottom clip: B = available buffer rows from D to
                          ; bottom (($AF17) - D)
  SUB D
  LD B,A
  LD A,C                  ; Compare strip height C against available rows B
  SUB B
  JR NC,$B113
  LD B,C                  ; Strip fits vertically: draw all C rows, unplotted
                          ; tail ($AF05) = 0
  XOR A
  LD ($AF05),A            ; Save count of clipped bottom rows in $AF05 (skipped
                          ; later at $B171)
; Compute destination buffer address DE = ($AF12) + (Y * 4) + (X_biased >> 3),
; save byte column (0..4) in $AF1B, and dispatch to the matching unrolled loop.
  LD A,E                  ; Compute byte column = X_biased >> 3 (0..4) and save
                          ; in $AF1B
  RRA
  RRA
  RRA
  AND $07
  LD ($AF1B),A            ; Store A in blitter horizontal byte column (0-4)
  LD E,A
  LD A,D                  ; Compute buffer row offset DE = (Y * 4) +
                          ; byte_column (4 bytes per row)
  LD C,D
  LD D,$00
  ADD A,A
  RL D
  ADD A,A
  RL D
  ADD A,E
  LD E,A
  LD A,$00
  ADC A,D
  LD D,A
  LD A,B
  LD B,H
  LD C,L
  LD HL,($AF12)           ; Add offscreen buffer base ($AF12) -> DE =
                          ; destination byte address, BC = bitmap ptr, L = row
                          ; count
  ADD HL,DE
  EX DE,HL
  LD L,A
  LD A,($B154)            ; Check patched shift ($B154): if shift == 7 (exact
                          ; byte boundary), jump to fast path ($B1D2)
  CP $07
  JP Z,$B1D2
  DEC DE                  ; Back up DE by 1 byte because shifted strip spans
                          ; (col - 1) and (col)
  LD A,($AF1B)            ; Check byte column ($AF1B): 0 -> left-edge clip
                          ; ($B1AE), 4 -> right-edge clip ($B18A)
  AND A
  JR Z,$B1AE
  CP $04
  JR Z,$B18A
; Loop 1 — General 2-byte shifted strip (col 1..3, shift 0..6): shifts each
; bitmap byte left by (7 - shift) via the self-modified JR at $B153 into the 7x
; ADD HL,HL chain, then blends both high byte (D -> col-1) and low byte (E ->
; col) with 4-byte row stride.
  LD A,L
  EX AF,AF'
  LD A,(BC)               ; Load next 8-pixel bitmap byte from (BC) into HL =
                          ; (0, byte)
  INC BC
  LD L,A
  LD H,$00
  JR $B155                ; Self-modified JR skips into the 7x ADD HL,HL shift
                          ; chain (executes 7 - shift shifts)
  ADD HL,HL
  ADD HL,HL
  ADD HL,HL
  ADD HL,HL
  ADD HL,HL
  ADD HL,HL
  ADD HL,HL
  EX DE,HL
  LD A,D                  ; Blend left byte (D) into buffer (HL) via
                          ; self-modified opcodes ($B15E-$B15F)
  NOP
  NOP
  LD (HL),A
  INC HL                  ; Advance to right byte (HL+1) and blend right
                          ; spillover byte (E) via $B163-$B164
  LD A,E
  NOP
  NOP
  LD (HL),A
  INC HL                  ; Advance +3 more bytes (total +4 bytes/row stride in
                          ; 32-pixel buffer)
  INC HL
  INC HL
  EX DE,HL
  EX AF,AF'
  DEC A                   ; Decrement remaining row counter in A' and loop to
                          ; $B14D
  JP NZ,$B14D
  LD H,B
  LD L,C
  LD A,($AF05)            ; Restore bitmap pointer HL and skip any
                          ; bottom-clipped tail rows ($AF05)
  LD C,A
  JP $B17E
; Strip skip & loop tail: advance sprite pointer HL past skipped or
; bottom-clipped bitmap bytes ($AF05), decrement remaining strip count ($AF04),
; and loop back to $B07F until all strips are plotted.
  INC HL                  ; Horizontally clipped strip: skip Y_offset byte,
                          ; read height (& $3F), skip bitmap bytes
  LD A,(HL)
  AND $3F
  LD C,A
  INC HL
  LD D,$00
  LD E,C
  ADD HL,DE
  LD A,($AF04)            ; Decrement strip counter ($AF04); loop back to $B07F
                          ; for next strip or RET when done
  DEC A
  JP NZ,$B07F
  RET
; Loop 2 — Right-edge clipped shifted strip (col == 4, X = 25..31): shifts each
; bitmap byte via $B191 and writes ONLY the left/high byte (D) into column 3,
; discarding pixels past X = 31.
  LD A,L
  EX AF,AF'
  LD A,(BC)
  INC BC
  LD L,A
  LD H,$00
  JR $B193                ; Self-modified JR into 7x ADD HL,HL shift chain
                          ; (right-edge clipped loop)
  ADD HL,HL
  ADD HL,HL
  ADD HL,HL
  ADD HL,HL
  ADD HL,HL
  ADD HL,HL
  ADD HL,HL
  EX DE,HL
  LD A,D                  ; Blend only left/high byte (D) into column 3;
                          ; discard right spillover past X=31
  NOP
  NOP
  LD (HL),A
  INC HL                  ; Advance HL by +4 bytes to next row in 32-pixel
                          ; buffer
  INC HL
  INC HL
  INC HL
  EX DE,HL
  EX AF,AF'
  DEC A
  JP NZ,$B18B
  LD H,B
  LD L,C
  JP $B171
; Loop 3 — Left-edge clipped shifted strip (col == 0, X = -7..-1): shifts each
; bitmap byte via $B1B5 and writes ONLY the right/low spillover byte (E) into
; column 0, discarding pixels left of X = 0.
  LD A,L
  EX AF,AF'
  LD A,(BC)
  INC BC
  LD L,A
  LD H,$00
  JR $B1B7                ; Self-modified JR into 7x ADD HL,HL shift chain
                          ; (left-edge clipped loop)
  ADD HL,HL
  ADD HL,HL
  ADD HL,HL
  ADD HL,HL
  ADD HL,HL
  ADD HL,HL
  ADD HL,HL
  EX DE,HL
  INC HL                  ; Skip off-left column (-1) and blend only right/low
                          ; spillover byte (E) into column 0
  LD A,E
  NOP
  NOP
  LD (HL),A
  INC HL                  ; Advance HL by +3 bytes (total +4 bytes/row stride)
  INC HL
  INC HL
  EX DE,HL
  EX AF,AF'
  DEC A
  JP NZ,$B1AF
  LD H,B
  LD L,C
  JP $B171
; Loop 4 — Byte-aligned unshifted fast path (shift == 7, X = 0, 8, 16, 24):
; copies/blends 1 byte per row directly without any bit shifting, advancing HL
; by 4 bytes per row.
  LD A,L
  LD H,B
  LD B,A
  LD L,C
  EX DE,HL
  LD A,(DE)               ; Fast unshifted loop: load bitmap byte (DE), blend
                          ; via $B1D9-$B1DA, write to (HL)
  INC DE
  NOP
  NOP
  LD (HL),A
  INC HL                  ; Advance HL by +4 bytes to next row and loop with
                          ; DJNZ
  INC HL
  INC HL
  INC HL
  DJNZ $B1D7
  EX DE,HL
  JP $B171

; Look up length-prefixed entry in UI tile or word dictionary table
;
; Traverses a chain of length-prefixed entries to locate the A-th entry
; (1-based). Entry point B1E6 selects the UI tile string table (69C5 via 61AE);
; B1ED selects the 226-word dictionary (77C0); B1F0 walks any table already in
; HL.
;
;   A 1-based entry index
; O:HL Address of length byte of the requested entry
  LD HL,($61AE)           ; Load UI tile string table base ($69C5) via 61AE
  AND $7F                 ; Clear bit 7 (UI-table selector flag)
  JR $B1F0
; This entry point is used by the routines at B265, B297, B9D0, CFB8, DE70 and
; E2E6.
  LD HL,$77C0             ; Point HL at 226-word custom-encoded dictionary
                          ; (77C0)
; This entry point is used by the routine at B265.
  LD B,$00
  JR $B1F7
  LD C,(HL)               ; Skip past current length-prefixed entry (length
                          ; byte + payload)
  INC HL
  ADD HL,BC
  DEC A
  JR NZ,$B1F4
  RET

; Print custom-encoded string at screen address
;
; Plots a length-prefixed string of custom glyph indices at HL onto the
; Spectrum display file at DE using the 184-glyph custom font at 6DF9. Byte FF
; triggers a double-row newline from B263.
;
; HL Address of length-prefixed custom-encoded string
; DE Screen display file address ($4000-$57FF)
  LD ($B263),DE           ; Store DE in saved line-start screen address for $FF
                          ; newlines
; This entry point is used by the routine at B265.
  LD A,(HL)
  AND A
  RET Z
  LD C,A
  LD ($B00E),DE           ; Store DE in current display file address in text
                          ; printer (16-bit)
  INC HL
  LD ($B010),HL           ; Store HL in current string byte pointer in text
                          ; printer (16-bit)
  LD A,(HL)
  CP $FF                  ; Check for $FF newline control code
  JR NZ,$B220
  EX DE,HL
  LD HL,($B263)           ; Load HL from saved line-start screen address for
                          ; $FF newlines
  CALL $B070              ; Call B070 to advance screen address HL down one
                          ; character row
  CALL $B070              ; Call B070 to advance screen address HL down one
                          ; character row
  LD ($B263),HL           ; Store HL in saved line-start screen address for $FF
                          ; newlines
  EX DE,HL
  JR $B25C
  LD L,A
  LD H,$00
  ADD HL,HL               ; Multiply glyph index by 8 bytes per character
  ADD HL,HL
  ADD HL,HL
  LD DE,($61BC)           ; Add custom 184-glyph font base ($6DF9 via 61BC)
  ADD HL,DE
  LD DE,($B00E)           ; Load DE from current display file address in text
                          ; printer (16-bit)
  LD A,D
  CP $58
  RET NC
  LD B,$08                ; Copy all 8 pixel rows of the glyph into Spectrum
                          ; display RAM
  LD A,(HL)
  LD (DE),A
  INC HL
  LD A,D
  AND $07
  INC A
  CP $08
  JR NZ,$B24E
  LD A,D
  AND $F8
  LD D,A
  LD A,E
  ADD A,$20
  LD E,A
  JR NC,$B24F
  LD A,D
  ADD A,$08
  LD D,A
  INC D
  DJNZ $B235
  LD DE,($B00E)           ; Load DE from current display file address in text
                          ; printer (16-bit)
  INC E
  JR NZ,$B25C
  LD A,D
  ADD A,$08
  LD D,A
  LD HL,($B010)           ; Load HL from current string byte pointer in text
                          ; printer (16-bit)
  DEC C
  JR NZ,$B203
  RET

; Saved line-start screen address for text printer
;
; 2-byte local variable holding the display file address of the start of the
; current text line for B1FB and B265.
  DEFB $00,$00

; Print word-indexed sentence from encyclopedia table
;
; Prints the A-th compressed sentence from 73B9 (via 61BE) at screen address
; DE, looking up each word in 77C0 via B1ED and inserting spaces automatically
; (except after newline token 45).
;
; A 1-based sentence index into 73B9
; DE Screen display file address
  LD ($B263),DE           ; Store DE in saved line-start screen address for $FF
                          ; newlines
  LD HL,($61BE)           ; Load HL from master pointer to 159 encyclopedia
                          ; sentences ($73B9)
  CALL $B1F0              ; Call B1F0 to traverse length-prefixed table at HL
                          ; to entry A
  LD A,(HL)
  AND A
  RET Z
  INC HL
  LD ($B04D),A            ; Store A in remaining word count in sentence printer
                          ; ($B265)
  LD A,(HL)
  LD ($B296),A            ; Store A in last word token printed by $B265
  INC HL
  LD ($B04E),HL           ; Store HL in current token pointer in sentence
                          ; printer ($B265)
  CALL $B1ED              ; Call B1ED to look up word in $77C0 dictionary
  CALL $B1FF              ; Call B1FF to print custom-encoded string at DE
  LD A,($B296)            ; Load A from last word token printed by $B265
  CP $45                  ; Check for newline token ($45) — skip trailing space
                          ; if matched
  JR Z,$B28C
  INC DE
  LD HL,($B04E)           ; Load HL from current token pointer in sentence
                          ; printer ($B265)
  LD A,($B04D)            ; Load A from remaining word count in sentence
                          ; printer ($B265)
  DEC A
  JR NZ,$B273
  RET

; Current word token scratch byte
;
; 1-byte local scratch storing the last word token printed by B265.
  DEFB $00

; Batch-print list of positioned strings and sentences
;
; Processes a FF-terminated list of 3-byte records at HL: (ID, screen_LO,
; screen_HI), dispatching to B265 (sentences), B1E6 (UI tile strings), or B1ED
; (dictionary words).
;
; HL Pointer to batch print list terminated by $FF
  LD A,(HL)
  LD B,A
  CP $FF                  ; Stop when reaching $FF end-of-list terminator
  RET Z
  INC HL
  LD E,(HL)
  INC HL
  LD A,(HL)
  AND $7F
  LD D,A
  LD A,(HL)
  INC HL
  LD ($B2C7),HL           ; Store HL in saved batch-print list pointer
  AND $80                 ; Bit 7 of screen HI selects word-indexed sentence
                          ; (B265)
  LD A,B
  JR Z,$B2B2
  CALL $B265              ; Call B265 to print word-indexed sentence from $73B9
                          ; at DE
  JR $B2C1
  CP $80                  ; Bit 7 of ID selects UI tile table (B1E6) vs word
                          ; dictionary (B1ED)
  JR NC,$B2BB
  CALL $B1ED              ; Call B1ED to look up word in $77C0 dictionary
  JR $B2BE
  CALL $B1E6              ; Call B1E6 to look up UI tile string in $69C5 table
  CALL $B1FB              ; Call B1FB to print custom-encoded string at DE
                          ; (saving line start)
  LD HL,($B2C7)           ; Load HL from saved batch-print list pointer
  JP $B297

; Saved batch-print list pointer
;
; 2-byte local pointer preserved across calls in B297.
  DEFB $00,$00

; Fill viewport pixel bitmap (top 19 rows)
;
; Fills the upper 19 character rows of the Spectrum display file (4000-4FFF and
; 5000-575F leaving the bottom 5-row HUD panel untouched) with byte A.
;
; A Fill byte ($00 to clear, $FF to fill solid)
  LD HL,$4000             ; Point HL at top of Spectrum display file ($4000)
  LD DE,$4001
  LD BC,$0FFF             ; Fill first two screen thirds ($4000-$4FFF, 4096
                          ; bytes)
  LD (HL),A
  LDIR
  LD HL,$5000             ; Fill character rows 16-18 of bottom third
                          ; ($5000-$575F), preserving bottom HUD
  LD D,$08
  LD B,$60
  LD (HL),A
  INC L
  DJNZ $B2DC
  LD L,$00
  INC H
  DEC D
  JR NZ,$B2DA
  RET

; Fill viewport attribute area (top 19 rows)
;
; Fills the upper 19 character rows of the attribute file (5800-5A5F 608 bytes)
; with attribute byte A.
;
; A Attribute byte
  LD HL,$5800             ; Fill top 19 attribute rows ($5800-$5A5F, 608
                          ; bytes), preserving bottom HUD
  LD (HL),A
  LD DE,$5801
  LD BC,$025F
  LDIR
  RET

; Hidden developer hex memory monitor (disabled)
;
; Steve Turner's built-in live hex memory monitor/editor, still called on every
; input poll by B61F but disabled immediately before release by an
; unconditional RET at B303. When re-enabled (POKE 45827,200 + press '1', or
; POKE 46115,1), it displays and edits RAM live across the top row of the
; screen and jumps to F70F on key '0'. See Trivia and Pokes.
;
; Entry check: if the hidden monitor is inactive, poll key '1' and hit the
; unconditional RET at $B303 that Steve Turner placed before retail release.
  LD A,($B423)            ; Load A from hidden hex monitor active flag
                          ; (0=disabled, 1=active)
  AND A
  JR NZ,$B309
  LD BC,$F7FE             ; Select I/O port $F7FE (keys 1, 2, 3, 4, 5)
  IN A,(C)                ; Read keys 1, 2, 3, 4, 5
  OR $FE
  CP $FF
  RET                     ; Unconditional RET disables the hidden hex monitor
                          ; in retail release (was RET Z!)
  LD A,$01                ; Unreachable stub that sets $B423 = 1 to latch hex
                          ; monitor active
  LD ($B423),A            ; Store A in hidden hex monitor active flag
                          ; (0=disabled, 1=active)
; Format the watched address ($B402), current/edited byte ($B404), and
; read/write mode ($B405) into hex digits, and highlight the active cursor
; nibble at the top of the screen.
  LD DE,$B407
  LD HL,($B402)           ; Load HL from hidden hex monitor watched 16-bit
                          ; memory address
  LD A,($B405)            ; Load A from hidden hex monitor mode byte ($00=read,
                          ; $20=write)
  AND A
  JR Z,$B31B
  CP $20                  ; If mode ($B405) == $20, poke edited byte ($B404)
                          ; into watched address (HL)
  JR Z,$B321
  JR $B325
  LD A,(HL)
  LD ($B404),A            ; Store A in hidden hex monitor edited byte value
  JR $B325
  LD A,($B404)            ; Load A from hidden hex monitor edited byte value
  LD (HL),A
  LD HL,$B402             ; Point HL at hidden hex monitor watched 16-bit
                          ; memory address
  INC HL
  CALL $B3F5              ; Call B3F5 to convert byte (HL) into two hex digit
                          ; glyphs at (DE)
  DEC HL
  CALL $B3F5              ; Call B3F5 to convert byte (HL) into two hex digit
                          ; glyphs at (DE)
  INC DE
  INC HL
  INC HL
  CALL $B3F5              ; Call B3F5 to convert byte (HL) into two hex digit
                          ; glyphs at (DE)
  INC DE
  INC HL
  CALL $B3F5              ; Call B3F5 to convert byte (HL) into two hex digit
                          ; glyphs at (DE)
  LD A,($B401)            ; Load A from hidden hex monitor cursor nibble index
                          ; (0-6)
  LD HL,$5800             ; Point HL at top of Spectrum attribute file ($5800)
  LD B,$20
  LD (HL),$0F
  INC HL
  DJNZ $B343
  LD HL,$5800             ; Point HL at top of Spectrum attribute file ($5800)
  CP $04
  JR C,$B355
  INC HL
  CP $06
  JR C,$B355
  INC HL
  LD D,$00
  LD E,A
  ADD HL,DE
  LD (HL),$30
; Poll keys 5-0: key '0' exits to Steve Turner's external debugger at $F70F;
; keys 5-8 move the nibble cursor or increment/decrement the selected hex
; nibble.
  LD BC,$EFFE             ; Select I/O port $EFFE (keys 0, 9, 8, 7, 6)
  IN A,(C)                ; Read keys 0, 9, 8, 7, 6
  OR $E2
  LD L,A
  LD BC,$F7FE             ; Select I/O port $F7FE (keys 1, 2, 3, 4, 5)
  IN A,(C)                ; Read keys 1, 2, 3, 4, 5
  RLA
  OR $DF
  AND L
  CP $FE                  ; Check if key '0' is pressed to exit monitor back to
                          ; external debugger
  JR NZ,$B376
  IM 1                    ; Restore standard Interrupt Mode 1
  EI
  JP $F70F                ; Jump to $F70F (Steve Turner's external PDS/Devpac
                          ; debugger — crashes retail 48K!)
  CP $FF
  JR Z,$B3D3
  RRA
  RRA
  LD C,$00
  RRA
  JR NC,$B384
  INC C
  JR $B37E
  LD A,C
  LD HL,$B401             ; Point HL at hidden hex monitor cursor nibble index
                          ; (0-6)
  LD DE,$B402             ; Point DE at hidden hex monitor watched 16-bit
                          ; memory address
  CP $03
  JR Z,$B3A0
  CP $02
  JR Z,$B3A9
  CP $01
  JR Z,$B3AD
  LD A,(HL)
  INC A
  CP $07
  JR NC,$B3D3
  LD (HL),A
  JR $B3D3
  LD A,(HL)
  CP $00
  JR Z,$B3D3
  DEC A
  LD (HL),A
  JR $B3D3
  LD C,$FF
  JR $B3AF
  LD C,$01
  LD A,(HL)
  CP $02
  JR NC,$B3B8
  INC A
  INC A
  JR $B3BE
  CP $04
  JR NC,$B3BE
  DEC A
  DEC A
  LD H,$00
  LD B,A
  SRA A
  LD L,A
  ADD HL,DE
  LD A,B
  AND $01
  LD A,C
  JR NZ,$B3D1
  RLA
  RLA
  RLA
  RLA
  AND $F0
  ADD A,(HL)
  LD (HL),A
; Format 8 live memory bytes starting at ($B402) and print the 28-character hex
; monitor line across the top row of the screen ($4000).
  LD HL,($B402)           ; Load HL from hidden hex monitor watched 16-bit
                          ; memory address
  LD DE,$B411
  INC DE
  LD B,$04
  CALL $B3F5              ; Call B3F5 to convert byte (HL) into two hex digit
                          ; glyphs at (DE)
  INC HL
  DJNZ $B3DC
  LD B,$04
  INC DE
  CALL $B3F5              ; Call B3F5 to convert byte (HL) into two hex digit
                          ; glyphs at (DE)
  INC HL
  DJNZ $B3E5
  LD DE,$4000             ; Point DE at top of Spectrum display file ($4000)
  LD HL,$B406             ; Point HL at hidden hex monitor 28-char display
                          ; string buffer
  CALL $B1FB              ; Call B1FB to print custom-encoded string at DE
                          ; (saving line start)
  RET

; Convert byte at (HL) to two hex digit glyphs
;
; Uses Z80 RLD instructions to unpack the high and low nibbles of (HL) into two
; custom font digit bytes (0-15) written to (DE) and (DE+1).
;
; HL Address of byte to format
; DE Output buffer address
  XOR A                   ; Use RLD to unpack high and low nibbles of (HL) into
                          ; two font digit bytes at (DE)
  RLD
  LD (DE),A
  INC DE
  RLD
  LD (DE),A
  INC DE
  RLD
  RET

; Hidden hex monitor state and display string buffer
;
; 35 bytes of local state for B2F4: cursor nibble index (B401), watched address
; (B402), edit byte (B404), mode (B405), display string (B406), and active flag
; (B423).
  DEFB $00,$00,$00,$00,$00,$1C,$00,$00
  DEFB $00,$00,$24,$00,$00,$24,$00,$24
  DEFB $24,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$24,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00

; Blit clipped 4-column dirty rectangle to screen
;
; Copies a 4-character-wide offscreen buffer rectangle directly onto the
; Spectrum display file (4000-52FF), clipping cleanly against the 32x152
; viewport boundaries using self-modified unrolled loops.
;
; Clip the dirty rectangle vertically against the 152-pixel viewport height
; ($98).
  LD A,($AF17)            ; Load A from sprite/buffer height in pixel rows
  LD B,A
  LD A,($AF15)            ; Load A from blitter destination pixel Y (0-151)
  LD C,A
  CP $98
  JR C,$B446
  ADD A,B
  JP NC,$B4F0
  JP Z,$B4F0
  LD ($AF06),A            ; Store A in general loop / height counter
  LD A,C
  NEG
  LD ($AF0A),A            ; Store A in vertical clip skip offset in dirty-rect
                          ; blitter
  XOR A
  LD ($AF15),A            ; Store A in blitter destination pixel Y (0-151)
  JR $B459
  XOR A
  LD ($AF0A),A            ; Store A in vertical clip skip offset in dirty-rect
                          ; blitter
  LD A,B
  LD ($AF06),A            ; Store A in general loop / height counter
  ADD A,C
  SUB $98
  JR C,$B459
  NEG
  ADD A,B
  LD ($AF06),A            ; Store A in general loop / height counter
; Clip the dirty rectangle horizontally against the 32-column screen width.
  LD A,($AF14)            ; Load A from blitter destination screen column
                          ; (0-31)
  CP $20
  JR C,$B474
  ADD A,$04
  JP NC,$B4F0
  JP Z,$B4F0
  LD C,A
  NEG
  ADD A,$04
  LD B,A
  XOR A
  LD ($AF14),A            ; Store A in blitter destination screen column (0-31)
  JR $B483
  LD B,$00
  LD C,$04
  ADD A,$04
  SUB $20
  JR C,$B483
  NEG
  ADD A,$04
  LD C,A
; Calculate the source offscreen buffer pointer, patch the unrolled copy width
; at $B4C1/$B4D3, convert destination (column, pixel Y) to a Spectrum display
; file address, and copy rows.
  LD HL,($AF12)           ; Load HL from offscreen target buffer address
                          ; (16-bit)
  LD D,$00
  LD E,B
  ADD HL,DE
  LD A,($AF0A)            ; Load A from vertical clip skip offset in dirty-rect
                          ; blitter
  LD E,A
  EX DE,HL
  ADD HL,HL
  ADD HL,HL
  ADD HL,DE
  LD A,C
  LD ($B4D3),A            ; Self-modify dirty-rect blitter loop at B4D3
  ADD A,A
  ADD A,A
  NEG
  ADD A,$10
  LD ($B4C1),A            ; Self-modify dirty-rect blitter loop at B4C1
  LD A,($AF15)            ; Load A from blitter destination pixel Y (0-151)
  LD C,A
  ADD A,A
  ADD A,A
  AND $E0
  LD E,A
  LD A,($AF14)            ; Load A from blitter destination screen column
                          ; (0-31)
  ADD A,E
  LD E,A
  LD A,C
  AND $07
  LD D,A
  LD A,C
  RRA
  RRA
  RRA
  AND $18
  ADD A,$40
  ADD A,D
  LD D,A
  LD A,($AF06)            ; Load A from general loop / height counter
  LD B,A
  LD C,E
  JR $B4C2
  LD A,(HL)
  INC HL
  LD (DE),A
  INC E
  LD A,(HL)
  INC HL
  LD (DE),A
  INC E
  LD A,(HL)
  INC HL
  LD (DE),A
  INC E
  LD A,(HL)
  INC HL
  LD (DE),A
  INC E
  JR $B4D4
  INC HL
  INC HL
  INC HL
  INC HL
  LD E,C
  LD A,D
  INC A
  AND $07
  JR NZ,$B4ED
  LD A,E
  ADD A,$20
  LD E,A
  JR NC,$B4E7
  JR $B4ED
  LD A,D
  AND $F8
  LD D,A
  JR $B4EE
  INC D
  DJNZ $B4BF
  RET

; Look up sprite pointer and decode dimensions
;
; Indexes the 1-based sprite number A into the active sprite table (AFC2 —
; either 9603 or A403) and prepares sprite metadata / frame pointer.
;
;   A 1-based sprite table index
; O:HL Pointer to sprite entry
  LD B,A
  LD HL,($AFC2)           ; Load HL from active sprite pointer table ($9603
                          ; tiles or $A403 sprites)
  DEC A
  LD D,$00
  RLA
  RL D
  AND $FE
  LD E,A
  ADD HL,DE
  LD ($B00B),HL           ; Store HL in sprite table entry lookup scratch
                          ; pointer (16-bit)
  LD A,($AF7D)            ; Load A from active entity animation timer (hi) /
                          ; frame index (lo)
  DEC A
  RLA
  AND $1E
  LD E,A
  LD D,$00
  ADD HL,DE
  LD ($AF7F),HL           ; Store HL in active entity sprite table pointer
                          ; (16-bit)
  LD HL,($B00B)           ; Load HL from sprite table entry lookup scratch
                          ; pointer (16-bit)
  LD E,(HL)
  INC HL
  LD D,(HL)
  DEC HL
  DEC DE
  LD A,(DE)
  AND $0F
  DEC A
  LD ($AF81),A            ; Store A in active entity animation frame count
  LD A,(DE)
  INC DE
  LD C,A
  AND $20
  AND A
  JR Z,$B59F
  LD A,C
  AND $0F
  LD ($AF03),A            ; Store A in sprite decode loop counter
  INC HL
  INC HL
  INC HL
  INC HL
  DEC A
  JR NZ,$B52D
  LD ($B00B),HL           ; Store HL in sprite table entry lookup scratch
                          ; pointer (16-bit)
  LD HL,$A180             ; Point HL at sprite scratchpad buffer ($A180)
  LD A,(HL)
  INC HL
  CP $FF
  JR Z,$B545
  CP B
  JR Z,$B59F
  JR $B53A
  LD (HL),$FF
  DEC HL
  LD (HL),B
  EX DE,HL
  LD DE,($B009)           ; Load DE from sprite save-buffer allocation pointer
                          ; (16-bit)
  LD B,H
  LD C,L
  LD HL,($B00B)           ; Load HL from sprite table entry lookup scratch
                          ; pointer (16-bit)
  DEC HL
  LD (HL),D
  DEC HL
  LD (HL),E
  LD ($B00B),HL           ; Store HL in sprite table entry lookup scratch
                          ; pointer (16-bit)
  LD H,B
  LD L,C
  LD A,(HL)
  LD (DE),A
  INC DE
  INC HL
  AND $1F
  LD ($AF04),A            ; Store A in remaining vertical strip count in sprite
                          ; blitter
  LD A,(HL)
  ADD A,$08
  NEG
  LD (DE),A
  INC HL
  INC DE
  LD A,(HL)
  LD (DE),A
  INC HL
  INC DE
  LD A,(HL)
  LD (DE),A
  INC HL
  INC DE
  AND $3F
  LD ($AF05),A            ; Store A in clipped remaining strip rows in sprite
                          ; blitter
  LD A,(HL)
  INC HL
  LD B,$08
  RLA
  RR C
  DJNZ $B57E
  LD A,C
  LD (DE),A
  INC DE
  LD A,($AF05)            ; Load A from clipped remaining strip rows in sprite
                          ; blitter
  DEC A
  JR NZ,$B577
  LD A,($AF04)            ; Load A from remaining vertical strip count in
                          ; sprite blitter
  DEC A
  JR NZ,$B560
  LD A,($AF03)            ; Load A from sprite decode loop counter
  DEC A
  LD ($AF03),A            ; Store A in sprite decode loop counter
  JR NZ,$B54E
  LD ($B009),DE           ; Store DE in sprite save-buffer allocation pointer
                          ; (16-bit)
  LD HL,($AF7F)           ; Load HL from active entity sprite table pointer
                          ; (16-bit)
  RET

; Pseudo-random number generator (ROM-seeded)
;
; Generates a pseudo-random byte in A by walking an incrementing pointer (B5BA)
; across the ZX Spectrum ROM (00-3FFF).
;
; O:A Pseudo-random byte (0-255)
  LD ($B5B8),HL           ; Store HL in PRNG saved HL register
  LD HL,($B5BA)           ; Increment ROM entropy pointer ($B5BA) and wrap
                          ; inside $0000-$3FFF
  INC HL
  LD A,H
  AND $03
  LD H,A
  LD ($B5BA),HL           ; Store HL in PRNG incrementing ROM read pointer
                          ; ($0000-$3FFF)
  LD A,R
  XOR (HL)
  LD HL,($B5B8)           ; Load HL from PRNG saved HL register
  RET

; PRNG saved HL and ROM pointer variables
;
; 4 bytes of local storage for B5A3 (B5B8 saved HL, B5BA ROM index).
  DEFB $00,$00,$00,$00

; Paint attribute rectangles from descriptor list
;
; Reads a FF-terminated list of 5-byte records at HL: (width, height, attr_LO,
; attr_HI, attr_byte) and fills each attribute rectangle.
;
; HL Pointer to attribute rectangle descriptor list
  LD A,(HL)
  CP $FF
  RET Z
  LD B,A
  LD ($B5EB),A
  INC HL
  LD C,(HL)
  INC HL
  LD E,(HL)
  INC HL
  LD D,(HL)
  INC HL
  LD A,(HL)
  INC HL
  LD ($B5EC),HL
  EX DE,HL
  LD D,A
  LD A,$20
  SUB B
  LD E,A
  LD A,($B5EB)
  LD B,A
  LD A,D
  LD D,$00
  LD (HL),A
  INC HL
  DJNZ $B5DD
  ADD HL,DE
  LD D,A
  DEC C
  JR NZ,$B5D6
  LD HL,($B5EC)
  JR $B5BC

; Attribute painter scratch bytes
;
; 3 local scratch bytes for B5BC.
  DEFB $00,$00,$00

; Display status text in bottom-left HUD bar
;
; Displays dictionary word A inside the left yellow status box of the bottom
; HUD panel (50A2), switching to flashing red/white (9F) for 'DAMAGED' (22).
;
; A Dictionary word index (1-based)
  LD ($B60C),A
  CP $22                  ; Use flashing red/white ($9F) for DAMAGED ($22),
                          ; else bright yellow ($70)
  LD A,$70
  JR NZ,$B5F9
  LD A,$9F
  LD HL,$B610
  LD ($B614),A
  CALL $B5BC              ; Call B5BC to paint attribute rectangles from list
                          ; at HL
  LD HL,$B609
  CALL $B297              ; Call B297 to batch-print list of positioned
                          ; strings/sentences at HL
  RET

; HUD status bar print and attribute templates
;
; 13-byte batch print and attribute rectangle data used by B5EE.
  DEFB $1D,$A2,$50,$00,$A2,$50,$FF,$09
  DEFB $01,$A2,$5A,$00,$FF

; Refresh current HUD control mode label
;
; Displays 'MOBILE', 'WEAPON', or 'GRAPPLE' in the HUD bar based on AF0D (0-2).
  LD A,($AF0D)            ; Load A from active HUD control mode (0=MOBILE,
                          ; 1=WEAPON, 2=GRAPPLE)
  ADD A,$07
  CALL $B5EE              ; Call B5EE to display status word A in bottom-left
                          ; HUD bar
  RET

; Read active keyboard or joystick controls
;
; Polls the selected control method (AFC4: 1=Keyboard, 2=Cursor/AGF,
; 3=Sinclair, 4=Kempston port 1F), computes signed directional deltas
; (AFCD/AFCE) and edge-triggered fire (AFCA), and calls the disabled hex
; monitor B2F4.
;
; Poll either the 5 keyboard/joystick port entries (modes 1-3) or Kempston port
; $1F (mode 4), storing raw 0/1 flags in $AFC6-$AFCA.
  LD HL,($AFCB)           ; Load HL from pointer to active input device scan
                          ; table (16-bit)
  LD DE,$AFC6             ; Point DE at raw input state:
                          ; Up/Left/Right/Down/Fire ($AFC6-$AFCA)
  LD A,($AFC4)            ; Load A from selected input device (1=Keys,
                          ; 2=Cursor, 3=Sinclair, 4=Kempston)
  CP $04                  ; If control device == 4, branch to Kempston port $1F
                          ; reader at $B645
  JR Z,$B645
  LD C,(HL)
  INC HL
  LD B,(HL)
  INC HL
  IN A,(C)                ; Read keyboard/joystick port in BC
  OR (HL)
  CP $FF
  JR Z,$B63B
  LD A,$01
  JR $B63C
  XOR A
  LD (DE),A
  INC DE
  INC HL
  XOR A
  CP (HL)
  JR NZ,$B62C
  JR $B65A
  LD BC,$001F             ; Select I/O port $001F (Kempston joystick (port
                          ; $1F))
  IN A,(C)                ; Read Kempston joystick (port $1F)
  LD B,A
  LD A,(HL)
  AND B
  LD A,$00
  JR Z,$B653
  LD A,$01
  LD (DE),A
  INC DE
  INC HL
  LD A,(HL)
  AND A
  JR NZ,$B64C
; Convert raw directional flags into signed deltas ($AFCD horizontal, $AFCE
; vertical) and edge-detect the Fire button so held fire triggers only once in
; $AFCA.
  LD A,($AFC8)            ; Load A from raw input state: Left
  LD C,A
  LD A,($AFC9)            ; Load A from raw input state: Right
  SUB C
  LD ($AFCD),A            ; Store A in signed horizontal input delta (-1, 0,
                          ; +1)
  LD A,($AFC6)            ; Load A from raw input state:
                          ; Up/Left/Right/Down/Fire ($AFC6-$AFCA)
  LD C,A
  LD A,($AFC7)            ; Load A from raw input state: Down
  SUB C
  LD ($AFCE),A            ; Store A in signed vertical input delta (-1, 0, +1)
  LD A,($AFC5)            ; Edge-detect Fire so holding Fire only triggers
                          ; $AFCA on the first frame
  LD B,A
  LD A,($AFCA)            ; Load A from edge-triggered Fire button flag (1 =
                          ; pressed this frame)
  LD ($AFC5),A            ; Store A in previous-frame fire button state (for
                          ; edge detection)
  AND A
  JR Z,$B687
  LD A,B
  AND A
  JR Z,$B687
  XOR A
  LD ($AFCA),A            ; Store A in edge-triggered Fire button flag (1 =
                          ; pressed this frame)
  JR $B687
  CALL $B2F4              ; Call B2F4 to run hidden developer hex memory
                          ; monitor (disabled by RET at $B303)
  RET

; Wait for controls and fire button release
;
; Polls B61F until all directional inputs and the fire button have been
; released.
  XOR A
  LD ($AFA7),A            ; Store A in fire-held / grapple-engaged flag
  LD A,($AFC5)            ; Load A from previous-frame fire button state (for
                          ; edge detection)
  LD B,A
  LD A,($AFCD)            ; Load A from signed horizontal input delta (-1, 0,
                          ; +1)
  OR B
  LD B,A
  LD A,($AFCE)            ; Load A from signed vertical input delta (-1, 0, +1)
  OR B
  JR Z,$B6A5
  CALL $B61F              ; Call B61F to read active keyboard or joystick
                          ; controls
  JR $B68F
  LD B,$FF
  NOP
  NOP
  DJNZ $B6A5
  RET

; Poll controls and handle Pause ('H') key
;
; Calls B61F and checks key 'H' to toggle in-game pause ('PAUSED').
  CALL $B61F              ; Call B61F to read active keyboard or joystick
                          ; controls
  LD A,($B6E8)            ; Load A from Pause ('H') key debounce flag
  LD D,A
  LD BC,$DFFE             ; Select I/O port $DFFE (keys P, O, I, U, Y)
  IN A,(C)                ; Read keys P, O, I, U, Y
  LD C,A
  OR $FE
  CPL
  OR D
  JR Z,$B6E7
  LD A,($AFCA)            ; Load A from edge-triggered Fire button flag (1 =
                          ; pressed this frame)
  AND A
  JR NZ,$B6DD
  LD HL,$B6E8             ; Point HL at Pause ('H') key debounce flag
  LD A,$01
  CP (HL)
  JR Z,$B6D1
  LD (HL),A
  LD A,$2B
  CALL $B5EE              ; Call B5EE to display status word A in bottom-left
                          ; HUD bar ("PAUSED")
  LD HL,$4000             ; Point HL at top of Spectrum display file ($4000)
  DEC L
  JR NZ,$B6D4
  DEC H
  JR NZ,$B6D4
  JP $B6AA
  CALL $B68B              ; Call B68B to wait for all directional and fire
                          ; controls to be released
  CALL $B616              ; Call B616 to refresh active HUD control mode label
                          ; (MOBILE/WEAPON/GRAPPLE)
  XOR A
  LD ($B6E8),A            ; Store A in Pause ('H') key debounce flag
  RET

; Pause key debounce flag
;
; 1-byte debounce flag for the Pause ('H') key in B6AA.
  DEFB $00

; Play beeper music or jingle (with Fire-button skip)
;
; Steve Turner's detuned dual-oscillator beeper music player. Looks up tune
; index A (0-6) in the 7-entry pointer table at B742 (tune #6 points to the
; 656-note Title Screen theme at EC00) and synthesises each period byte for
; 5,168 inner-loop ticks (~0.13 s/note) by running two slightly detuned
; counters (period B and B-1) into a 1-bit toggle flip-flop in register A.
; Pressing Fire (AFCA) aborts playback early.
;
; A Tune index (0=Grapple/New city, 1=Deadlock/Game Over, 2=Failed/Burnt out,
;   3=Complete, 4=Chime, 5=Silent, 6=Title theme at $EC00)
;
; Silence IM2 sound effects ($B060/$B065 = 0), disable interrupts for
; cycle-accurate speaker timing, and look up tune A (0-6) in the 7-entry
; pointer table at $B742 (tune #6 points to the 656-note title theme at $EC00).
  DI                      ; Disable interrupts for cycle-accurate beeper
                          ; synthesis
  LD E,A
  XOR A
  LD ($B060),A            ; Clear pending SFX request (B060 = 0)
  LD ($B065),A            ; Store A in currently playing sound effect ID (0 =
                          ; silent)
  LD D,A
  LD HL,$B742             ; Point HL at 7-entry 16-bit tune pointer table
                          ; ($B742-$B74F)
  ADD HL,DE
  ADD HL,DE
  LD E,(HL)
  INC HL
  LD D,(HL)
  EX DE,HL
  LD ($B740),HL           ; Save tune data start pointer in current note cursor
                          ; ($B740)
; Per-note loop: poll controls ($B61F) so pressing Fire ($AFCA) skips the tune,
; fetch the next period byte from ($B740) until $FF, set Oscillator 1 period B
; = note and Oscillator 2 period C = B - 1 (slight detune for a shimmering
; chorus), and run 5,168 ticks (~0.13 s/note).
  CALL $B61F              ; Call B61F to read active keyboard or joystick
                          ; controls
  LD HL,($B740)
  LD A,($AFCA)            ; Load A from edge-triggered Fire button flag (1 =
                          ; pressed this frame)
  AND A
  JR NZ,$B73E             ; Abort music early if Fire button was pressed
  LD A,(HL)               ; Read next note period byte from tune sequence
  CP $FF                  ; $FF marks end of tune -> re-enable interrupts and
                          ; return ($B73E)
  JR Z,$B73E
  LD B,A                  ; B = Oscillator 1 reload period (0 wraps to 256 ->
                          ; ~155 Hz bass)
  DEC A
  LD C,A                  ; C = Oscillator 2 reload period (B - 1 -> slight
                          ; detune chorus)
  INC HL
  LD ($B740),HL
  LD H,B                  ; Initialise Osc 1 counter H = B; Osc 2 counter L =
                          ; (cursor_lo * 4) for phase offset
  LD A,L
  ADD A,A
  ADD A,A
  LD L,A
  LD DE,$1530             ; Note duration = 48 ($30) + 20 * 256 = 5,168 ticks
                          ; (~0.13 s per note)
  XOR A
; Inner dual-oscillator toggle-flip-flop loop (~88 T-states/tick, ~39.8 kHz):
; every underflow of H (period B) or L (period B-1) ORs $10 into A. Because A
; stays at $01 (LOW) or $09 (HIGH), ADD A,$08; AND $10; OR $02; OUT ($FE),A;
; SRL A acts as a 1-bit speaker toggle flip-flop while holding border red
; ($02).
  DEC H                   ; Tick Oscillator 1; on underflow trigger flip-flop
                          ; ($10) and reload H = B
  JR NZ,$B726
  OR $10
  LD H,B
  DEC L                   ; Tick Oscillator 2; on underflow trigger flip-flop
                          ; ($10) and reload L = C
  JR NZ,$B72C
  OR $10
  LD L,C
  ADD A,$08               ; Toggle flip-flop: $01+$08->$00 (LOW), $11+$08->$10
                          ; (HIGH), $09+$08->$10 (HOLD), $19+$08->$00 (TOGGLE
                          ; LOW)
  AND $10
  OR $02                  ; OR $02 to keep ULA border colour RED while driving
                          ; beeper bit 4
  OUT ($FE),A             ; Write border colour / beeper bit to ULA port $FE
  SRL A                   ; Shift speaker bit 4 -> bit 3 ($09 HIGH / $01 LOW)
                          ; to latch flip-flop state for next tick
  DEC E
  JR NZ,$B720
  DEC D
  JR NZ,$B720
  JR $B6FF
  EI                      ; Re-enable IM 2 interrupts and return
  RET

; Beeper music cursor and 7-entry tune pointer table
;
; Current note pointer (B740) followed by seven 16-bit pointers (B742-B74F) for
; tunes 0-6 played by B6E9. Entry #6 (B74E) points to the 656-note Title Screen
; theme at EC00.
  DEFW $0000              ; Current note pointer scratch variable for B6E9
  DEFW $B750              ; Tune #0 pointer -> B750 (Grapple start /
                          ; Transporting to city, 10 notes)
  DEFW $B76D              ; Tune #1 pointer -> B76D (Grapple Deadlock / Game
                          ; Over, 12 notes)
  DEFW $B764              ; Tune #2 pointer -> B764 (Grapple Failed / Parts
                          ; burnt out, 8-note descending sweep)
  DEFW $B75B              ; Tune #3 pointer -> B75B (Grapple Complete victory
                          ; jingle, 8 notes)
  DEFW $B77A              ; Tune #4 pointer -> B77A (Single confirmation chime,
                          ; 1 note)
  DEFW $B77C              ; Tune #5 pointer -> B77C (Empty / silent, 0 notes)
  DEFW $EC00              ; Tune #6 pointer -> EC00 (Title screen theme tune,
                          ; 656 notes)

; Short in-game beeper jingles (tunes 0-5)
;
; Six FF-terminated note-period sequences for B6E9: tune #0 (B750 10 notes:
; Grapple start / New city), tune #3 (B75B 8 notes: Grapple complete), tune #2
; (B764 8-note descending sweep: Failed / Parts burnt out), tune #1 (B76D 12
; notes: Deadlock / Game Over), tune #4 (B77A 1-note chime), and tune #5 (B77C
; silent).
  DEFB $46,$32,$46,$32,$46,$32,$46,$32,$46,$32,$FF ; Tune #0: Grapple start /
                                                   ; New city ($46/$32 x 5,
                                                   ; $FF-terminated)
  DEFB $80,$73,$66,$73,$80,$73,$66,$73,$FF ; Tune #3: Grapple Complete victory
                                           ; jingle ($80/$73/$66/$73 x 2,
                                           ; $FF-terminated)
  DEFB $AC,$B7,$C2,$CD,$D8,$E7,$F2,$00,$FF ; Tune #2: Grapple Failed / Parts
                                           ; burnt out (descending sweep
                                           ; $AC..$00, $FF-terminated)
  DEFB $50,$61,$50,$62,$50,$61,$50,$62,$50,$61,$50,$62,$FF ; Tune #1: Grapple
                                                           ; Deadlock / Game
                                                           ; Over
                                                           ; ($50/$61/$50/$62 x
                                                           ; 3, $FF-terminated)
  DEFB $50,$FF            ; Tune #4: Short confirmation chime ($50, $FF)
  DEFB $FF                ; Tune #5: Silent ($FF)

; Tick pending bonus points into BCD score
;
; Decrements pending bonus points (B05A), adds 1 to the 3-byte packed BCD score
; (B050) using DAA, and falls through to B795.
  LD HL,($B05A)           ; Load HL from pending bonus points waiting to tick
                          ; into score (16-bit)
  LD A,L
  OR H
  RET Z
  DEC HL
  LD ($B05A),HL           ; Store HL in pending bonus points waiting to tick
                          ; into score (16-bit)
  LD HL,$B052             ; Add 1 to 3-byte packed BCD score ($B050-$B052)
                          ; using carry + DAA
  LD B,$03
  SCF
  LD A,(HL)
  ADC A,$00
  DAA                     ; Decimal-adjust A for packed BCD score arithmetic
  LD (HL),A
  DEC HL
  DJNZ $B78D

; Unpack BCD score and draw on HUD panel
;
; Unpacks the 3-byte BCD score (B050) into 6 font digits at B054 and prints
; them at 50B8.
  LD B,$03                ; Unpack 3 BCD score bytes into 6 font digits at
                          ; $B054-$B059 via RLD
  LD HL,$B050             ; Point HL at current score (3-byte packed BCD, 6
                          ; digits)
  LD DE,$B054             ; Point DE at 6-digit unpacked HUD score characters
                          ; ($B054-$B059)
  XOR A
  RLD
  LD (DE),A
  INC DE
  RLD
  LD (DE),A
  RLD
  INC HL
  INC DE
  DJNZ $B79D
  LD HL,$B053             ; Point HL at length byte (6) of unpacked HUD score
                          ; string
  LD DE,$50B8             ; Point DE at HUD 6-digit score display ($50B8)
  CALL $B1FB              ; Call B1FB to print custom-encoded string at DE
                          ; (saving line start)
  LD A,$FF
  AND A
  RET

; Draw outer blue circuit-board border
;
; Paints the blue circuit-board border attributes and graphic tiles around
; framed UI screens.
  LD HL,$B7C5
  CALL $B5BC              ; Call B5BC to paint attribute rectangles from list
                          ; at HL
  LD HL,$B7EE
  CALL $B297              ; Call B297 to batch-print list of positioned
                          ; strings/sentences at HL
  RET

; Outer circuit-board border attribute and tile lists
;
; 90 bytes defining attribute rectangles (B7C5) and tile strings (B7EE) for
; B7B8.
  DEFB $20,$01,$00,$58,$08,$1E,$01,$21
  DEFB $58,$0F,$01,$11,$20,$58,$08,$01
  DEFB $10,$41,$58,$0F,$01,$11,$3F,$58
  DEFB $08,$01,$10,$5E,$58,$0F,$1E,$01
  DEFB $21,$5A,$0F,$20,$01,$40,$5A,$08
  DEFB $FF,$8C,$00,$40,$8D,$5E,$40,$92
  DEFB $7E,$40,$8D,$9E,$40,$93,$BE,$40
  DEFB $94,$DE,$40,$8D,$FE,$40,$95,$1E
  DEFB $48,$96,$3E,$48,$97,$5E,$48,$8D
  DEFB $7E,$48,$8D,$9E,$48,$8D,$BE,$48
  DEFB $94,$DE,$48,$8D,$FE,$48,$98,$1E
  DEFB $50,$FF

; Static noise transition effect
;
; Animated static/dissolve transition before entering the terminal or game-over
; screen.
;
; A Effect duration / intensity
  LD ($AF06),A            ; Store A in general loop / height counter
  LD A,$07
  CALL $B2E7              ; Call B2E7 to fill top 19 viewport attribute rows
                          ; with A
  CALL $B7B8              ; Call B7B8 to draw outer blue circuit-board border
  LD A,($AF06)            ; Load A from general loop / height counter
  LD ($AF06),A            ; Store A in general loop / height counter
  CALL $B77D              ; Call B77D to tick pending bonus points ($B05A) into
                          ; 6-digit BCD score
  LD DE,$4042
  CALL $B5A3              ; Call B5A3 to generate pseudo-random byte in A
                          ; (ROM-seeded)
  LD C,A
  AND $10
  OR $02
  OUT ($FE),A             ; Write border colour / beeper bit to ULA port $FE
  LD A,C
  AND $03
  ADD A,$97
  LD HL,$B871
  LD (HL),A
  DEC HL
  CALL $B1FB              ; Call B1FB to print custom-encoded string at DE
                          ; (saving line start)
  LD A,E
  AND $1F
  CP $1E
  JR NZ,$B85E
  LD A,E
  ADD A,$04
  LD E,A
  JR NC,$B85E
  LD A,D
  ADD A,$08
  LD D,A
  LD A,D
  CP $50
  JR NZ,$B836
  LD A,E
  CP $20
  JR C,$B836
  LD A,($AF06)            ; Load A from general loop / height counter
  DEC A
  JP NZ,$B82D
  RET

; Transition effect scratch variables
;
; 2 bytes of local state for B81F.
  DEFB $01,$00

; Print target enemy droid code in HUD box
;
; Displays the 2-character enemy droid designation (B062) at 50B5.
  LD DE,$50B5             ; Point DE at HUD target droid code display ($50B5)
  LD HL,$B062             ; Point HL at length byte (2) of HUD target enemy
                          ; droid code string
  CALL $B1FB              ; Call B1FB to print custom-encoded string at DE
                          ; (saving line start)
  RET

; Initialise red HUD control panel and zero score
;
; Sets border red, paints the bottom 5-row HUD panel (69D3), zeroes score, and
; refreshes the HUD.
  LD A,$02
  OUT ($FE),A             ; Set border colour to red (port $FE = $02)
  LD HL,$B8AF
  CALL $B5BC              ; Call B5BC to paint attribute rectangles from list
                          ; at HL
  LD HL,$B8AB
  CALL $B297              ; Call B297 to batch-print list of positioned
                          ; strings/sentences at HL
  LD HL,$0000
  LD ($B05A),HL           ; Store HL in pending bonus points waiting to tick
                          ; into score (16-bit)
  LD B,$03
  LD HL,$B050             ; Point HL at current score (3-byte packed BCD, 6
                          ; digits)
  LD (HL),$00
  INC HL
  DJNZ $B897
  CALL $B795              ; Call B795 to unpack BCD score ($B050) and print on
                          ; HUD panel
  LD A,$25
  LD ($B064),A            ; Store A in HUD target enemy droid code character 2
  LD ($B063),A            ; Store A in HUD target enemy droid code character 1
  CALL $B872              ; Call B872 to print target enemy droid 2-char code
                          ; on HUD panel
  RET

; Bottom HUD panel tile and attribute layout data
;
; 80 bytes defining the HUD tile call and 15 attribute rectangles for B87C.
  DEFB $85,$60,$50,$FF,$20,$05,$60,$5A
  DEFB $17,$20,$01,$E0,$5A,$10,$0B,$01
  DEFB $81,$5A,$10,$0C,$01,$94,$5A,$10
  DEFB $01,$01,$A1,$5A,$10,$09,$01,$A2
  DEFB $5A,$70,$01,$01,$AF,$5A,$10,$03
  DEFB $01,$B2,$5A,$10,$02,$01,$B5,$5A
  DEFB $38,$01,$01,$B7,$5A,$10,$06,$01
  DEFB $B8,$5A,$68,$01,$03,$BF,$5A,$10
  DEFB $06,$01,$CD,$5A,$10,$01,$01,$AE
  DEFB $5A,$18,$01,$01,$B1,$5A,$20,$FF

; Draw blank framed screen with QUAZATRON logo
;
; Clears top 19 rows, draws the blue circuit border (B7B8), and plots the
; metallic QUAZATRON logo (6BA0/6BAF).
  XOR A
  CALL $B2C9              ; Call B2C9 to fill top 19 viewport bitmap rows with
                          ; A
  LD A,$05
  CALL $B2E7              ; Call B2E7 to fill top 19 viewport attribute rows
                          ; with A
  LD HL,$B914
  CALL $B297              ; Call B297 to batch-print list of positioned
                          ; strings/sentences at HL
  LD HL,$B91B
  CALL $B5BC              ; Call B5BC to paint attribute rectangles from list
                          ; at HL
  CALL $B7B8              ; Call B7B8 to draw outer blue circuit-board border
  RET

; QUAZATRON title logo batch-print and attribute list
;
; 18 bytes plotting UI tile strings A0 and A1 at 4089/40A9 with white/yellow
; attributes.
  DEFB $A0,$89,$40,$A1,$A9,$40,$FF,$0E
  DEFB $01,$89,$58,$07,$0E,$01,$A9,$58
  DEFB $06,$FF

; Control Selection menu screen
;
; Draws the blue Control Selection menu (options 1-4) and enters the
; interactive loop at B95D.
  XOR A
  CALL $B2C9              ; Call B2C9 to fill top 19 viewport bitmap rows with
                          ; A
  LD A,$01
  OUT ($FE),A             ; Set border colour to blue (port $FE = $01)
  LD A,$0F
  CALL $B2E7              ; Call B2E7 to fill top 19 viewport attribute rows
                          ; with A
  CALL $B7B8              ; Call B7B8 to draw outer blue circuit-board border
  LD HL,$B944
  CALL $B5BC              ; Call B5BC to paint attribute rectangles from list
                          ; at HL
  LD HL,$B94A
  CALL $B297              ; Call B297 to batch-print list of positioned
                          ; strings/sentences at HL
  JR $B95D                ; Jump to B95D (run Control Selection key 1-4 / ENTER
                          ; loop)

; Control Selection screen text and attribute lists
;
; 25 bytes of attribute and batch-print records for B926.
  DEFB $20,$05,$60,$5A,$09,$FF,$01,$65
  DEFB $40,$02,$A3,$40,$03,$E3,$40,$04
  DEFB $23,$48,$05,$63,$48,$06,$A7,$48
  DEFB $FF

; Control Selection menu input loop
;
; Highlights the active control option (1-4), updates AFC4/AFCB on keys 1-4,
; and starts on ENTER.
  LD HL,$58A3
  LD DE,$0040
  LD B,$01
  LD C,$0F
  LD A,($AFC4)            ; Load A from selected input device (1=Keys,
                          ; 2=Cursor, 3=Sinclair, 4=Kempston)
  CP B
  JR NZ,$B96F
  LD C,$30
  LD (HL),C
  ADD HL,DE
  INC B
  LD A,B
  CP $05
  JR NZ,$B965
  LD BC,$BFFE             ; Select I/O port $BFFE (keys ENTER, L, K, J, H)
  IN A,(C)                ; Read keys ENTER, L, K, J, H
  OR $FE
  CP $FF
  JR NZ,$B9A0
  LD BC,$F7FE             ; Select I/O port $F7FE (keys 1, 2, 3, 4, 5)
  IN A,(C)                ; Read keys 1, 2, 3, 4, 5
  OR $F0
  CP $FF
  JR Z,$B977
  LD B,$04
  LD C,$01
  RRA
  JR NC,$B99A
  INC C
  DJNZ $B991
  JP $B977
  LD A,C
  LD ($AFC4),A            ; Store A in selected input device (1=Keys, 2=Cursor,
                          ; 3=Sinclair, 4=Kempston)
  JR $B95D
  LD A,($AFC4)            ; Load A from selected input device (1=Keys,
                          ; 2=Cursor, 3=Sinclair, 4=Kempston)
  DEC A
  LD E,A
  LD D,$00
  LD HL,$B9BD
  ADD HL,DE
  ADD HL,DE
  LD E,(HL)
  INC HL
  LD D,(HL)
  LD ($AFCB),DE           ; Store DE in pointer to active input device scan
                          ; table (16-bit)
  CALL $B61F              ; Call B61F to read active keyboard or joystick
                          ; controls
  CALL $B68B              ; Call B68B to wait for all directional and fire
                          ; controls to be released
  CALL $B87C              ; Call B87C to initialise red bottom HUD panel and
                          ; reset score to 000000
  RET

; Control device scan-table pointer list and scratch
;
; 19 bytes containing pointers to AFD5, AFE5, AFF5, and AFCF plus local
; scratch.
  DEFB $D5,$AF,$E5,$AF,$F5,$AF,$CF,$AF
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00

; Print full droid designation and class name
;
; Prints 'UNIT..' followed by 'MEKNOTECH KLP 2' (7F) or the 2-char droid code
; and class name decoded from 6BBE, including Easter-egg classes 'ST'
; (PROGRAMMER) and 'AB' (ANDREWOID).
;
; DE Screen display file address
;
; Print 'UNIT..' followed by 'MEKNOTECH KLP 2' for the player ($7F), or decode
; the enemy droid's 2-char code and class name from $6BBE.
  LD A,$0A
  CALL $B1ED              ; Call B1ED to look up word in $77C0 dictionary
                          ; ("UNIT..")
  CALL $B1FB              ; Call B1FB to print custom-encoded string at DE
                          ; (saving line start)
  INC DE
  LD ($B00E),DE           ; Store DE in current display file address in text
                          ; printer (16-bit)
  LD A,($AF76)            ; Load A from active entity type ID ($7F=KLP 2,
                          ; 1-32=enemy droid, >=$30=projectile)
  CP $7F                  ; Check if entity is KLP 2 ($7F -> print 'MEKNOTECH
                          ; KLP 2')
  JR NZ,$B9E8
  LD A,$34
  JR $BA4D
  ADD A,A
  LD C,A
  LD B,$00
  LD HL,($61B0)           ; Load HL from master pointer to 33 droid
                          ; designations ($6BBE)
  ADD HL,BC
  LD ($BA82),HL
  EX DE,HL
  CALL $BA54              ; Call BA54 to translate mini-font droid code byte to
                          ; standard font glyph
  LD ($BA6B),A
  INC DE
  CALL $BA54              ; Call BA54 to translate mini-font droid code byte to
                          ; standard font glyph
  LD ($BA6C),A
  LD DE,($B00E)           ; Load DE from current display file address in text
                          ; printer (16-bit)
  INC DE
  LD HL,$BA6A
  CALL $B1FB              ; Call B1FB to print custom-encoded string at DE
                          ; (saving line start)
  INC DE
; Decode the full droid class name, with special Easter-egg branches for 'ST'
; (PROGRAMMER) and 'AB' (ANDREWOID) and boss class 'A1' (AUTOMATON).
  LD HL,($BA82)
  LD A,(HL)
  ADD A,$8B
  CP $11
  JR Z,$BA1B
  CP $13
  JR NZ,$BA2F
  LD C,A
  INC HL
  LD A,(HL)
  CP $7A                  ; Check Easter-egg second byte: $7A = PROGRAMMER
                          ; (ST), $7B = ANDREWOID (AB)
  JR Z,$BA2B
  CP $7B
  LD A,C
  JR NZ,$BA2F
  LD A,$43
  JR $BA4D
  LD A,$42
  JR $BA4D
  CP $11                  ; Check boss class: $11 = AUTOMATON (A1)
  JR NZ,$BA37
  LD A,$0B
  JR $BA4D
  CALL $B1ED              ; Call B1ED to look up word in $77C0 dictionary
  CALL $B1FB              ; Call B1FB to print custom-encoded string at DE
                          ; (saving line start)
  INC DE
  LD HL,($BA82)
  INC HL
  LD A,(HL)
  SUB $7C
  LD HL,$BA60
  LD C,A
  LD B,$00
  ADD HL,BC
  LD A,(HL)
  CALL $B1ED              ; Call B1ED to look up word in $77C0 dictionary
  CALL $B1FB              ; Call B1FB to print custom-encoded string at DE
                          ; (saving line start)
  RET

; Convert mini-font droid code byte to standard font glyph
;
; Translates a compact droid glyph code (7A-8F) via BA6D.
;
;   DE Pointer to mini-font code byte
; O:A Standard font glyph code
  LD A,(DE)
  SUB $7A
  LD B,$00
  LD C,A
  LD HL,$BA6D
  ADD HL,BC
  LD A,(HL)
  RET

; Droid class suffix word-index and mini-font translation tables
;
; 36 bytes: suffix word indices (BA60), 2-char buffer (BA6A), mini-font
; translation table (BA6D), and saved pointer (BA82).
  DEFB $0D,$0C,$0C,$0D,$0D,$0E,$0E,$0F
  DEFB $0F,$10,$02,$00,$00,$1D,$0B,$00
  DEFB $01,$02,$03,$04,$05,$06,$07,$08
  DEFB $09,$0A,$0C,$1C,$0B,$15,$18,$1B
  DEFB $1E,$21,$00,$00

; Recalculate KLP 2 speed and power drain from installed components
;
; Sums thrust/weight and power deltas across KLP 2's 5 component slots
; (AF87-AF8A) from 6D59 and clamps speed (AFA6) and power drain (AFAA).
;
; Sum thrust/weight (D) and power (E) across KLP 2's Drive, Power, Weapon,
; Chassis, and Device slots using $6D59. Overdrive (Device tier 2, $02) adds +4
; thrust / -8 power; Power Boost (Device tier 3, $03) adds +0 thrust / +8
; power; Shields & Ram Thruster cost -1 thrust and -8 or -16 power.
  LD DE,$0000
  LD A,($AF87)            ; Extract Drive tier (bits 4-6 of $AF87) and add
                          ; thrust/power stats from $6D59
  RRA
  RRA
  AND $1C
  CALL $BAEC              ; Call BAEC to accumulate component thrust/power
                          ; deltas from $6D59 table
  LD A,($AF89)            ; Extract Power tier (bits 4-6 of $AF89) and add
                          ; thrust/power stats from $6D79
  RRA
  RRA
  AND $1C
  ADD A,$20
  CALL $BAEC              ; Call BAEC to accumulate component thrust/power
                          ; deltas from $6D59 table
  LD A,($AF88)            ; Extract Weapon tier (bits 0-2 of $AF88) and add
                          ; thrust/power stats from $6DB9
  AND $07
  ADD A,A
  ADD A,A
  ADD A,$60
  CALL $BAEC              ; Call BAEC to accumulate component thrust/power
                          ; deltas from $6D59 table
  LD A,($AF88)            ; Extract Chassis tier (bits 4-6 of $AF88) and add
                          ; thrust/power stats from $6D99
  RRA
  RRA
  AND $1C
  ADD A,$40
  CALL $BAEC              ; Call BAEC to accumulate component thrust/power
                          ; deltas from $6D59 table
  LD A,($AF8A)            ; Extract Device tier (bits 0-2 of $AF8A) and add
                          ; stats from $6DD9 (Overdrive +4 thrust/-8 pwr; Power
                          ; Boost +8 pwr; Shields/Ram -1 thrust/-8..-16 pwr)
  AND $07
  ADD A,A
  ADD A,A
  ADD A,$80
  CALL $BAEC              ; Call BAEC to accumulate component thrust/power
                          ; deltas from $6D59 table
; Clamp net power drain into 1-6 ($AFAA — Power Boost keeps this at 1, while
; heavy gear/Overdrive/Shields raise burnout rate) and net movement speed into
; 3-6 ($AFA6 — Overdrive boosts speed toward max 6).
  LD A,E                  ; Convert net power surplus/deficit E into passive
                          ; burnout rate $AFAA (clamped 1..6; Power Boost keeps
                          ; at 1)
  NEG
  CP $80
  JR NC,$BAD0
  CP $08
  JR C,$BAD2
  LD A,$06
  JR $BAD2
  LD A,$01
  LD ($AFAA),A            ; Store A in KLP 2 passive energy drain rate (1-6,
                          ; calculated by $BA84)
  LD A,D                  ; Clamp net thrust D into KLP 2 max movement speed
                          ; $AFA6 (3..6; Overdrive boosts toward 6)
  CP $80
  JR NC,$BAE6
  CP $03
  JR C,$BAE6
  CP $07
  JR C,$BAE8
  LD A,$06
  JR $BAE8
  LD A,$03
  LD ($AFA6),A            ; Store A in KLP 2 movement speed (3-6, calculated by
                          ; $BA84)
  RET

; Add single component stats from $6D59 table
;
; Adds thrust/weight (D) and power (E) for component offset A in 6D59.
;
; A Byte offset into $6D59
; DE Running (thrust, power) totals
  LD C,A
  LD B,$00
  LD HL,($61BA)           ; Load HL from master pointer to 40 droid component
                          ; stat records ($6D59)
  ADD HL,BC
  LD A,(HL)
  ADD A,D
  LD D,A
  INC HL
  LD A,(HL)
  ADD A,E
  LD E,A
  RET

; Display droid component specification screen
;
; Lists all five installed component names (DRIVE, POWER, WEAPON, CHASSIS,
; DEVICES) for AF82-AF85.
  XOR A
  CALL $B2C9              ; Call B2C9 to fill top 19 viewport bitmap rows with
                          ; A
  CALL $B7B8              ; Call B7B8 to draw outer blue circuit-board border
  LD HL,$BB75
  CALL $B5BC              ; Call B5BC to paint attribute rectangles from list
                          ; at HL
  LD DE,$4363
  CALL $B9D0              ; Call B9D0 to print full droid designation and class
                          ; name at DE
  LD A,($AF84)            ; Load A from inspected/defeated droid Power
                          ; component byte
  LD C,A
  AND $07
  ADD A,$3B
  LD ($BB89),A
  LD A,($AF82)            ; Load A from inspected/defeated droid Drive
                          ; component byte
  CALL $BB6E              ; Call BB6E to shift high nibble of A into low nibble
  CALL $BB5F              ; Call BB5F to look up component encyclopedia
                          ; sentence ID in $6D59
  LD ($BB8F),A
  LD A,C
  CALL $BB6E              ; Call BB6E to shift high nibble of A into low nibble
  ADD A,$08
  CALL $BB5F              ; Call BB5F to look up component encyclopedia
                          ; sentence ID in $6D59
  LD ($BB95),A
  LD A,($AF83)            ; Load A from inspected/defeated droid Chassis/Weapon
                          ; byte
  LD C,A
  AND $07
  ADD A,$18
  CALL $BB5F              ; Call BB5F to look up component encyclopedia
                          ; sentence ID in $6D59
  LD ($BB9B),A
  LD A,C
  CALL $BB6E              ; Call BB6E to shift high nibble of A into low nibble
  ADD A,$10
  CALL $BB5F              ; Call BB5F to look up component encyclopedia
                          ; sentence ID in $6D59
  LD ($BBA1),A
  LD A,($AF85)            ; Load A from active/inspected enemy droid Device
                          ; byte (bits 0-2=tier; bit 4=Ram, bit 5=Laser Shield,
                          ; bit 6=Disruptor Shield, bit 7=Detector)
  AND $07
  ADD A,$20
  CALL $BB5F              ; Call BB5F to look up component encyclopedia
                          ; sentence ID in $6D59
  LD ($BBA7),A
  LD HL,$BB80
  CALL $B297              ; Call B297 to batch-print list of positioned
                          ; strings/sentences at HL
  RET

; Look up component encyclopedia sentence index
;
; Reads byte 3 of the matching record in 6D59 to obtain its sentence ID in
; 73B9.
  LD DE,($61BA)           ; Load DE from master pointer to 40 droid component
                          ; stat records ($6D59)
  LD L,A
  LD H,$00
  ADD HL,HL
  ADD HL,HL
  ADD HL,DE
  INC HL
  INC HL
  INC HL
  LD A,(HL)
  RET

; Shift high nibble into low nibble (RRA x 4; AND $0F)
;
; Utility subroutine shifting bits 4-7 of A into bits 0-3.
  RRA
  RRA
  RRA
  RRA
  AND $07
  RET

; Component specification screen layout and print templates
;
; 54 bytes of attribute and batch-print records for BAFB.
  DEFB $1C,$05,$42,$58,$28,$1C,$0A,$E2
  DEFB $58,$44,$FF,$04,$47,$C0,$13,$83
  DEFB $46,$1C,$8C,$46,$00,$92,$46,$21
  DEFB $02,$48,$00,$0A,$C8,$22,$42,$48
  DEFB $00,$4A,$C8,$23,$82,$48,$00,$8A
  DEFB $C8,$24,$C2,$48,$00,$CA,$C8,$25
  DEFB $02,$50,$00,$0A,$D0,$FF

; Interactive post-grapple part selection ('SELECT REQUIRED PARTS')
;
; Lets the player select which parts from a defeated droid to scavenge and
; interface onto KLP 2, replenishing full energy when taking a Power unit.
  LD HL,$58C2
  LD ($BD29),HL
  LD HL,$5902
  LD ($BD24),HL
  LD HL,$BD13
  CALL $B5BC              ; Call B5BC to paint attribute rectangles from list
                          ; at HL
  LD HL,$BD09
  CALL $B297              ; Call B297 to batch-print list of positioned
                          ; strings/sentences at HL
  LD B,$05
  LD HL,$BCFC
  LD A,($AFAD)            ; Load A from grapple / part-selection state flag
  LD C,A
  CALL $B5A3              ; Call B5A3 to generate pseudo-random byte in A
                          ; (ROM-seeded)
  AND $07
  CP C
  LD A,$01
  JR C,$BBD7
  XOR A
  LD (HL),A
  INC HL
  DJNZ $BBCC
  LD A,$01
  LD ($BCFB),A
  CALL $B6AA              ; Call B6AA to poll controls and check Pause ('H')
                          ; key
  LD A,($AFCA)            ; Load A from edge-triggered Fire button flag (1 =
                          ; pressed this frame)
  AND A
  JR NZ,$BC23
  LD A,($AFCD)            ; Load A from signed horizontal input delta (-1, 0,
                          ; +1)
  LD C,A
  LD A,($AFCE)            ; Load A from signed vertical input delta (-1, 0, +1)
  SUB C
  JR Z,$BBE0
  LD C,A
  LD A,($BCFB)
  LD B,A
  ADD A,C
  CP $06
  JR NC,$BBE0
  LD ($BCFB),A
  LD HL,($BD24)
  LD ($BD29),HL
  LD L,A
  LD H,$00
  ADD HL,HL
  ADD HL,HL
  ADD HL,HL
  ADD HL,HL
  ADD HL,HL
  ADD HL,HL
  LD DE,$58C2
  ADD HL,DE
  LD ($BD24),HL
  LD HL,$BD22
  CALL $B5BC              ; Call B5BC to paint attribute rectangles from list
                          ; at HL
  LD A,$04
  CALL $B6E9              ; Call B6E9 to play beeper music / jingle A
                          ; (0-5=jingles, 6=title theme at $EC00; Fire skips)
                          ; [tune #4: Confirmation chime ($B77A)]
  JR $BBE0
  LD A,($BCFB)
  LD B,A
  AND A
  JP Z,$BCD9
  DEC A
  LD E,A
  LD D,$00
  LD HL,$BCFC
  ADD HL,DE
  LD A,(HL)
  LD C,A
  CP $FF
  JR Z,$BBE0
  LD (HL),$FF
  ADD A,$26
  LD ($BD05),A
  LD A,C
  AND A
  JR Z,$BC63
  LD A,($BCFB)
  CP $01
  JR Z,$BC7D
  CP $02
  JR Z,$BC85
  CP $03
  JR Z,$BC95
  CP $04
  JR Z,$BCA9
  LD A,($AF85)            ; Load A from active/inspected enemy droid Device
                          ; byte (bits 0-2=tier; bit 4=Ram, bit 5=Laser Shield,
                          ; bit 6=Disruptor Shield, bit 7=Detector)
  AND A
  JP Z,$BBE0
  LD ($AF8A),A            ; Store A in KLP 2 installed Device byte (bits 0-2 =
                          ; tier; bit 4=Ram, bit 5=Laser Shield, bit
                          ; 6=Disruptor Shield, bit 7=Detector)
  JR $BCB8
  LD A,($BCFB)
  CP $03
  JR Z,$BC73
  CP $05
  JR NZ,$BCB8
  LD A,($AF85)            ; Load A from active/inspected enemy droid Device
                          ; byte (bits 0-2=tier; bit 4=Ram, bit 5=Laser Shield,
                          ; bit 6=Disruptor Shield, bit 7=Detector)
  JR $BC76
  LD A,($AF83)            ; Load A from inspected/defeated droid Chassis/Weapon
                          ; byte
  AND $07
  JP Z,$BBE0
  JR $BCB8
  LD A,($AF82)            ; Load A from inspected/defeated droid Drive
                          ; component byte
  LD ($AF87),A            ; Store A in KLP 2 installed Drive byte (hi nibble =
                          ; tier 0-7)
  JR $BCB8
  LD A,($AF84)            ; Load A from inspected/defeated droid Power
                          ; component byte
  LD ($AF89),A            ; Store A in KLP 2 installed Power byte (hi nibble =
                          ; tier 0-7)
  LD A,$3F                ; New Power unit installed: restore full energy ($3F)
                          ; and max capacity ($AFA9)
  LD ($AFA9),A            ; Store A in KLP 2 maximum energy capacity (decays if
                          ; overloaded)
  LD ($AF93),A            ; Store A in KLP 2 current energy level (0-$3F)
  JR $BCB8
  LD A,($AF83)            ; Load A from inspected/defeated droid Chassis/Weapon
                          ; byte
  AND $07
  JP Z,$BBE0
  LD C,A
  LD A,($AF88)            ; Load A from KLP 2 installed Chassis (hi) & Weapon
                          ; (lo) byte
  AND $F0
  OR C
  LD ($AF88),A            ; Store A in KLP 2 installed Chassis (hi) & Weapon
                          ; (lo) byte
  JR $BCB8
  LD A,($AF83)            ; Load A from inspected/defeated droid Chassis/Weapon
                          ; byte
  AND $F0
  LD C,A
  LD A,($AF88)            ; Load A from KLP 2 installed Chassis (hi) & Weapon
                          ; (lo) byte
  AND $0F
  OR C
  LD ($AF88),A            ; Store A in KLP 2 installed Chassis (hi) & Weapon
                          ; (lo) byte
  LD HL,$40CA
  LD A,($BCFB)
  ADD A,A
  LD B,A
  CALL $B070              ; Call B070 to advance screen address HL down one
                          ; character row
  DJNZ $BCC0
  LD ($BD03),HL
  LD ($BD06),HL
  LD HL,$BD02
  CALL $B297              ; Call B297 to batch-print list of positioned
                          ; strings/sentences at HL
  LD A,$04
  CALL $B6E9              ; Call B6E9 to play beeper music / jingle A
                          ; (0-5=jingles, 6=title theme at $EC00; Fire skips)
                          ; [tune #4: Confirmation chime ($B77A)]
  JP $BBE0
  LD A,($AF89)            ; Load A from KLP 2 installed Power byte (hi nibble =
                          ; tier 0-7)
  AND $F0
  LD B,A
  LD A,($AF84)            ; Load A from inspected/defeated droid Power
                          ; component byte
  AND $0F
  OR B
  LD ($AF89),A            ; Store A in KLP 2 installed Power byte (hi nibble =
                          ; tier 0-7)
  CALL $BA84              ; Call BA84 to recalculate KLP 2 speed ($AFA6) and
                          ; power drain ($AFAA) from components
  LD A,($BA6B)
  LD ($B063),A            ; Store A in HUD target enemy droid code character 1
  LD A,($BA6C)
  LD ($B064),A            ; Store A in HUD target enemy droid code character 2
  CALL $B872              ; Call B872 to print target enemy droid 2-char code
                          ; on HUD panel
  RET

; Part selection UI local state and layout data
;
; 50 bytes of cursor state, selection flags, and print templates for BBAB.
  DEFB $00,$00,$00,$00,$00,$00,$00,$31
  DEFB $00,$00,$00,$00,$00,$FF,$30,$42
  DEFB $40,$03,$45,$C0,$2F,$C2,$40,$FF
  DEFB $1C,$01,$42,$58,$47,$1C,$04,$62
  DEFB $58,$46,$08,$0B,$C2,$58,$45,$08
  DEFB $01,$00,$00,$38,$08,$01,$00,$00
  DEFB $45,$FF

; IM2 interrupt handler and beeper sound effects engine
;
; 50 Hz IM 2 handler driving 16 tonal/sweep SFX from 772C plus procedural
; white-noise explosion SFX 17 (BD63) on port FE.
;
; Save alternate registers and check $B060 for a newly requested sound effect
; (1-16 tonal, 17 procedural white-noise explosion).
  DI
  EXX
  EX AF,AF'
  PUSH AF
  LD A,($B060)            ; Load A from requested sound effect ID (1-17, played
                          ; by IM2 $BD2D)
  AND A
  JR Z,$BD56
  LD ($B065),A            ; Store A in currently playing sound effect ID (0 =
                          ; silent)
  CP $11                  ; Check for SFX $11 (17): procedural white-noise
                          ; explosion
  JR Z,$BD63
  LD HL,($61C0)           ; Load HL from master pointer to 16 beeper sound
                          ; effects ($772C)
  DEC A
  ADD A,A
  ADD A,A
  ADD A,A
  LD E,A
  XOR A
  LD ($B060),A            ; Clear pending SFX request (B060 = 0)
  LD D,A
  ADD HL,DE
  LD BC,$0008
  LD DE,$BDFD             ; Copy 8-byte SFX descriptor from $772C + (A-1)*8
                          ; into active channel $BDFD
  LDIR
  JR $BD8A
  LD A,($B065)            ; Load A from currently playing sound effect ID (0 =
                          ; silent)
  AND A
  JP Z,$BDF8
  CP $11
  JR NZ,$BD8A
  JR $BD6C
; Procedural SFX $11 (17): play 16 frames of PRNG-driven white-noise explosion
; toggles on port $FE.
  LD A,$10
  LD ($BE00),A            ; Store A in active SFX frame counter / explosion
                          ; timer
  XOR A
  LD ($B060),A            ; Clear pending SFX request (B060 = 0)
  LD B,$30                ; Toggle beeper 48 times using random bits from PRNG
                          ; ($B5A3) for white noise
  CALL $B5A3              ; Call B5A3 to generate pseudo-random byte in A
                          ; (ROM-seeded)
  AND $10
  OR $02
  OUT ($FE),A             ; Write border colour / beeper bit to ULA port $FE
  LD C,$02
  DEC C
  JR NZ,$BD79
  DJNZ $BD6E
  LD HL,$BE00             ; Point HL at active SFX frame counter / explosion
                          ; timer
  DEC (HL)
  JR NZ,$BDF8
  XOR A
  LD ($B065),A            ; Store A in currently playing sound effect ID (0 =
                          ; silent)
  JR $BDF8
; Play one frame of the active tonal/pitch-sweep sound effect from the 8-byte
; buffer at $BDFD.
  LD A,($BDFD)            ; Load A from active SFX channel 8-byte parameter
                          ; buffer
  LD H,A
  LD A,$12
  LD D,$FF
  LD E,H
  OUT ($FE),A             ; Write border colour / beeper bit to ULA port $FE
  XOR $10
  DEC D
  JR Z,$BD9F
  DEC E
  JR NZ,$BD97
  JR $BD92
  LD A,($BDFE)            ; Load A from active SFX frequency / pitch byte
  ADD A,H
  LD ($BDFD),A            ; Store A in active SFX channel 8-byte parameter
                          ; buffer
  LD HL,$BDFF             ; Point HL at active SFX duration / repeat byte
  DEC (HL)
  JP NZ,$BDF8
  LD HL,$BE00             ; Point HL at active SFX frame counter / explosion
                          ; timer
  DEC (HL)
  JR NZ,$BDC4
  XOR A
  LD ($B065),A            ; Store A in currently playing sound effect ID (0 =
                          ; silent)
  LD A,($BE04)
  AND A
  JP Z,$BDF8
  LD ($B060),A            ; Request sound effect ID in A via B060
  JP $BDF8
  LD A,($BE02)
  LD C,A
  LD A,($BE01)
  AND A
  JR Z,$BDEE
  DEC A
  JR Z,$BDE6
  DEC A
  JR Z,$BDDE
  LD A,($BDFE)            ; Load A from active SFX frequency / pitch byte
  NEG
  LD ($BDFE),A            ; Store A in active SFX frequency / pitch byte
  JR $BDF2
  INC C
  INC C
  LD A,C
  LD ($BE02),A
  JR $BDEE
  DEC C
  DEC C
  LD A,C
  LD ($BE02),A
  JR $BDEE
  LD A,C
  LD ($BDFD),A            ; Store A in active SFX channel 8-byte parameter
                          ; buffer
  LD A,($BE03)
  LD ($BDFF),A            ; Store A in active SFX duration / repeat byte
  POP AF
  EX AF,AF'
  EXX
  EI
  RET

; Active sound effect channel buffer
;
; 11 bytes holding active 8-byte SFX parameters (BDFD-BE04) plus 3 timing
; bytes.
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $03,$41,$44

; Plot architectural half-tile sprite at current column Y
;
; Clips Y (AF29), selects left/right half-tile sprite from 9603, and plots via
; B07D.
;
; A Base 1-based tile sprite index in $9603
  LD C,A
  LD HL,($AF29)           ; Load HL from current isometric column vertical Y
                          ; cursor (16-bit)
  LD A,L
  LD ($AF10),A            ; Store A in sprite blitter base Y pixel offset
  LD DE,$0010
  ADD HL,DE
  LD A,H
  AND A
  JR NZ,$BE31
  LD A,($AF2E)            ; Load A from viewport bottom Y pixel clip boundary
  CP L
  JR C,$BE32
  LD A,($AF6D)            ; Load A from current diagonal scan isometric Y
                          ; coordinate
  RRA
  AND $01
  XOR $01
  ADD A,C
  CALL $B4F1              ; Call B4F1 to look up sprite pointer A in active
                          ; table ($AFC2)
  LD A,(HL)
  INC HL
  LD H,(HL)
  LD L,A
  CALL $B07D              ; Call B07D to plot strip-encoded sprite into
                          ; offscreen buffer
  RET
  LD A,$FF
  LD ($AF69),A            ; Store A in column clipped below viewport flag ($FF
                          ; = stop column)
  RET

; Render full 3D isometric city viewport into offscreen buffer
;
; Renders the visible 16x16 isometric level map (AFB4) into 8080-95FF using
; diagonal half-tile columns, ramp geometry, stacked cliff walls (BFFF), and
; AND-mask tiles (9603).
;
; Select the architectural tile table ($9603), initialise viewport coordinates,
; and pre-fill the offscreen work buffer ($8080) with $FF (solid black ink).
  LD HL,$9603             ; Point HL at isometric architectural tile sprite
                          ; pointer table ($9603)
  LD ($AFC2),HL           ; Store HL in active sprite pointer table ($9603
                          ; tiles or $A403 sprites)
  XOR A
  LD ($AF0F),A            ; Store A in sprite blitter base X high byte
  LD HL,$8080             ; Point HL at isometric column work buffer ($8080)
  LD ($AF12),HL           ; Store HL in offscreen target buffer address
                          ; (16-bit)
  LD A,$01
  LD ($AF7D),A            ; Store A in active entity animation timer (hi) /
                          ; frame index (lo)
  LD A,($AF31)            ; Load A from viewport starting pixel Y
  LD ($AF15),A            ; Store A in blitter destination pixel Y (0-151)
  LD A,($AF2F)            ; Load A from viewport render height parameter
  LD ($AF17),A            ; Store A in sprite/buffer height in pixel rows
  DEC A
  LD ($AF16),A            ; Store A in sprite vertical clip limit (height - 1)
  LD A,($AF1C)            ; Load A from viewport camera origin X (half-tiles)
  LD C,A
  LD A,($AF32)            ; Load A from viewport column start X offset
  ADD A,C
  LD ($AF6C),A            ; Store A in current diagonal scan isometric X
                          ; coordinate
  LD ($AF6A),A            ; Store A in column base isometric X coordinate
  LD A,($AF1D)            ; Load A from viewport camera origin Y (half-tiles)
  LD C,A
  LD A,($AF33)            ; Load A from viewport column start Y offset
  ADD A,C
  LD ($AF6D),A            ; Store A in current diagonal scan isometric Y
                          ; coordinate
  LD ($AF6B),A            ; Store A in column base isometric Y coordinate
  LD A,($AF30)            ; Load A from viewport starting screen column
  LD ($AF14),A            ; Store A in blitter destination screen column (0-31)
  LD HL,($AF12)           ; Load HL from offscreen target buffer address
                          ; (16-bit)
  CALL $C044              ; Call C044 to pre-fill offscreen isometric buffer
                          ; with $FF (solid ink)
  LD A,$08
  LD ($AF0E),A            ; Store A in sprite blitter base X pixel offset
                          ; (16-bit)
  LD A,$FF
  LD ($AFAF),A            ; Store A in previous tile height along isometric
                          ; column ($FF=void)
  XOR A
  LD ($AF69),A            ; Store A in column clipped below viewport flag ($FF
                          ; = stop column)
  LD HL,$FFF0
  LD ($AF29),HL           ; Store HL in current isometric column vertical Y
                          ; cursor (16-bit)
; Main diagonal column scan: step down-left across the 16x16 map (gx -= 2, gy
; += 2) until reaching the front edge of the level.
  LD A,($AF6C)            ; Load A from current diagonal scan isometric X
                          ; coordinate
  LD E,A
  CP $40
  LD A,($AF6D)            ; Load A from current diagonal scan isometric Y
                          ; coordinate
  LD D,A
  JR NC,$BEA9
  CP $40
  JR C,$BEF1
  LD A,($AFAF)            ; Load A from previous tile height along isometric
                          ; column ($FF=void)
  CP $FF
  JR Z,$BECB
  CP $FE
  JR Z,$BEEB
  CALL $BFFF              ; Call BFFF to stack vertical isometric cliff wall
                          ; segments
  LD A,$01
  CALL $BE08              ; Call BE08 to plot isometric architectural half-tile
                          ; sprite at current column Y
  LD A,($AF69)            ; Load A from column clipped below viewport flag ($FF
                          ; = stop column)
  AND A
  JP NZ,$BFC5
  LD C,$02
  CALL $C12B              ; Call C12B to record terrain/void attribute
                          ; boundaries in $B024 column table
  JP $BFC5
  LD A,D
  ADD A,E
  CP $7F
  JR C,$BED9
  LD C,$00
  CALL $C12B              ; Call C12B to record terrain/void attribute
                          ; boundaries in $B024 column table
  JP $BFC5
  LD A,D
  CP $80
  JR NC,$BEE6
  SUB E
  CP $80
  JR NC,$BEE6
  JP $BFC5
  LD A,$FE
  LD ($AFAF),A            ; Store A in previous tile height along isometric
                          ; column ($FF=void)
  CALL $C19A              ; Call C19A to advance isometric column Y coordinate
                          ; ($AF29) by 8 pixels
  JP $BFB2
; Compute the 16x16 map byte offset ((gy >> 2) << 4) | (gx >> 2), extract tile
; elevation (bits 4-7) and feature type (bits 0-2), and adjust ramp heights
; (features 1 & 2).
  RRA                     ; Compute 16x16 map offset ((gy >> 2) << 4) | (gx >>
                          ; 2) into DE
  RRA
  RL E
  RL E
  RRA
  RR E
  RRA
  RR E
  RRA
  RR E
  RRA
  RR E
  AND $01
  LD D,A
  LD HL,($AFB4)           ; Load HL from pointer to active 256-byte level map
                          ; ($61C5 + lvl*256)
  ADD HL,DE
  XOR A
  LD ($C043),A            ; Store A in ramp extra-drop flag for lower ramp half
  LD A,(HL)               ; Extract tile elevation (bits 4-7) into $AFB0
                          ; (pixels) and $AFAE (units)
  RRA
  AND $78
  LD ($AFB0),A            ; Store A in current tile elevation * 8 (pixels)
  RRA
  RRA
  RRA
  AND $0F
  LD ($AFAE),A            ; Store A in current isometric tile effective height
  LD C,A
  LD A,(HL)               ; Extract tile feature type (0=floor, 1-2=ramps,
                          ; 3=lift, 4=terminal, 5=grating, 6=recharger)
  AND $07
  LD ($AFB1),A            ; Store A in current tile feature type (0-6)
  CP $02
  JR Z,$BF35
  CP $01
  JR NZ,$BF4D
  LD A,($AF6D)            ; Load A from current diagonal scan isometric Y
                          ; coordinate
  AND $02
  JR Z,$BF48
  JR $BF3C
  LD A,($AF6D)            ; Load A from current diagonal scan isometric Y
                          ; coordinate
  AND $02
  JR NZ,$BF48
  LD A,$01
  LD ($C043),A            ; Store A in ramp extra-drop flag for lower ramp half
  LD A,C
  DEC A
  LD ($AFAE),A            ; Store A in current isometric tile effective height
  JR $BF4D
  DEC C
  LD A,C
  LD ($AFAE),A            ; Store A in current isometric tile effective height
  LD A,($AFAF)            ; Load A from previous tile height along isometric
                          ; column ($FF=void)
  CP $FE
  JR C,$BF82
  LD A,($AFB0)            ; Load A from current tile elevation * 8 (pixels)
  LD E,A
  LD D,$00
  AND A
  LD HL,($AF29)           ; Load HL from current isometric column vertical Y
                          ; cursor (16-bit)
  SBC HL,DE
  LD A,($AFB1)            ; Load A from current tile feature type (0-6)
  CP $02
  JR Z,$BF6B
  CP $01
  JR NZ,$BF6F
  LD DE,$0008
  ADD HL,DE
  LD ($AF29),HL           ; Store HL in current isometric column vertical Y
                          ; cursor (16-bit)
  LD A,($AFAF)            ; Load A from previous tile height along isometric
                          ; column ($FF=void)
  LD C,$01
  CP $FE
  JR Z,$BF7D
  LD C,$03
  CALL $C12B              ; Call C12B to record terrain/void attribute
                          ; boundaries in $B024 column table
  JR $BF8F
; Stack vertical cliff walls via $BFFF whenever elevation drops, then carve out
; the bright floor or feature tile face using AND-mask sprites from $9603.
  SUB C
  CALL $BFFF              ; Call BFFF to stack vertical isometric cliff wall
                          ; segments
  LD A,($C043)            ; Load A from ramp extra-drop flag for lower ramp
                          ; half
  AND A
  JR Z,$BF8F
  CALL $C19A              ; Call C19A to advance isometric column Y coordinate
                          ; ($AF29) by 8 pixels
  LD A,($AFB1)            ; Select plain floor ($B008 + 7) or special feature
                          ; tile (feat * 2 + $21)
  AND A
  JR NZ,$BF9D
  LD C,$07
  LD A,($B008)            ; Load A from active level isometric wall texture
                          ; base (2, 10, 18 or 26)
  ADD A,C
  JR $BFA0
  ADD A,A
  ADD A,$21
  CALL $BE08              ; Call BE08 to plot isometric architectural half-tile
                          ; sprite at current column Y
  CALL $C19A              ; Call C19A to advance isometric column Y coordinate
                          ; ($AF29) by 8 pixels
  LD A,($AFAE)            ; Load A from current isometric tile effective height
  LD ($AFAF),A            ; Store A in previous tile height along isometric
                          ; column ($FF=void)
  LD A,($AF69)            ; Load A from column clipped below viewport flag ($FF
                          ; = stop column)
  AND A
  JR NZ,$BFC5
  LD A,($AF6D)            ; Step diagonally down-left along column: gy += 2, gx
                          ; -= 2
  ADD A,$02
  LD ($AF6D),A            ; Store A in current diagonal scan isometric Y
                          ; coordinate
  LD A,($AF6C)            ; Load A from current diagonal scan isometric X
                          ; coordinate
  SUB $02
  LD ($AF6C),A            ; Store A in current diagonal scan isometric X
                          ; coordinate
  JP $BE99
; Advance to the next 16-pixel vertical column across the viewport and flush
; completed strips into $8300.
  LD A,($AF6B)            ; Step to next 16-pixel vertical column: gx += 2, gy
                          ; += 2
  ADD A,$02
  LD ($AF6B),A            ; Store A in column base isometric Y coordinate
  LD ($AF6D),A            ; Store A in current diagonal scan isometric Y
                          ; coordinate
  LD A,($AF6A)            ; Load A from column base isometric X coordinate
  ADD A,$02
  LD ($AF6A),A            ; Store A in column base isometric X coordinate
  LD ($AF6C),A            ; Store A in current diagonal scan isometric X
                          ; coordinate
  LD A,($AF2D)            ; Load A from single-column vs full-viewport render
                          ; mode flag
  CP $01
  JR Z,$BFFB
  LD A,($AF0E)            ; Load A from sprite blitter base X pixel offset
                          ; (16-bit)
  ADD A,$10
  CP $20
  JP C,$BE87
  CALL $C1A5              ; Call C1A5 to copy rendered column strip into linear
                          ; viewport buffer ($8300)
  LD A,($AF14)            ; Load A from blitter destination screen column
                          ; (0-31)
  ADD A,$04
  CP $1D
  JP C,$BE7C
  JR $BFFE
  CALL $C1A5              ; Call C1A5 to copy rendered column strip into linear
                          ; viewport buffer ($8300)
  RET

; Stack vertical isometric cliff wall segments
;
; Draws A stacked wall segments (top, middle, base) in the active level wall
; style (B008).
;
; A Height difference in elevation units
  AND A
  JR Z,$C042
  LD ($AF07),A            ; Store A in vertical cliff wall stack counter
  LD C,$01
  LD A,($B008)            ; Load A from active level isometric wall texture
                          ; base (2, 10, 18 or 26)
  ADD A,C
  CALL $BE08              ; Call BE08 to plot isometric architectural half-tile
                          ; sprite at current column Y
  CALL $C19A              ; Call C19A to advance isometric column Y coordinate
                          ; ($AF29) by 8 pixels
  LD A,($AF07)            ; Load A from vertical cliff wall stack counter
  DEC A
  JR Z,$C042
  LD ($AF07),A            ; Store A in vertical cliff wall stack counter
  CP $01
  JR Z,$C036
  LD C,$03
  LD A,($B008)            ; Load A from active level isometric wall texture
                          ; base (2, 10, 18 or 26)
  ADD A,C
  CALL $BE08              ; Call BE08 to plot isometric architectural half-tile
                          ; sprite at current column Y
  CALL $C19A              ; Call C19A to advance isometric column Y coordinate
                          ; ($AF29) by 8 pixels
  LD A,($AF69)            ; Load A from column clipped below viewport flag ($FF
                          ; = stop column)
  CP $FF
  RET Z
  LD A,($AF07)            ; Load A from vertical cliff wall stack counter
  DEC A
  JR $C017
  LD C,$05
  LD A,($B008)            ; Load A from active level isometric wall texture
                          ; base (2, 10, 18 or 26)
  ADD A,C
  CALL $BE08              ; Call BE08 to plot isometric architectural half-tile
                          ; sprite at current column Y
  CALL $C19A              ; Call C19A to advance isometric column Y coordinate
                          ; ($AF29) by 8 pixels
  RET

; Ramp extra-drop flag
;
; 1-byte local flag set by BE38 when rendering the lower half of a sloped ramp.
  DEFB $00

; Pre-fill offscreen isometric buffer with $FF
;
; Fills the offscreen viewport work buffer at (AF12) with FF (solid black ink).
  LD A,($AF17)            ; Load A from sprite/buffer height in pixel rows
  LD L,A
  LD H,$00
  ADD HL,HL
  ADD HL,HL
  DEC HL
  LD B,H
  LD C,L
  LD HL,($AF12)           ; Load HL from offscreen target buffer address
                          ; (16-bit)
  LD D,H
  LD E,L
  INC DE
  LD (HL),$FF
  LDIR
  RET

; Blit offscreen isometric viewport ($8300) to screen ($4000)
;
; Copies the linear 19-row viewport backbuffer (8300-95FF) to Spectrum display
; RAM (4000-52FF) and paints playfield/void attributes from B024.
;
; Copy the 19-row linear offscreen viewport ($8300-$95FF) into the interleaved
; ZX Spectrum display file ($4000-$52FF).
  LD DE,$8300             ; Point DE at linear offscreen isometric viewport
                          ; backbuffer ($8300-$95FF)
  LD HL,$4000             ; Point HL at top of Spectrum display file ($4000)
  LD A,$08
  EX AF,AF'
  LD A,$08
  LD BC,$0020
  EX DE,HL
  LDIR
  EX DE,HL
  LD BC,$00E0
  ADD HL,BC
  DEC A
  JP NZ,$C065
  LD BC,$F820
  ADD HL,BC
  EX AF,AF'
  DEC A
  JP NZ,$C062
  LD DE,$8B00
  LD HL,$4800
  LD A,$08
  EX AF,AF'
  LD A,$08
  LD BC,$0020
  EX DE,HL
  LDIR
  EX DE,HL
  LD BC,$00E0
  ADD HL,BC
  DEC A
  JP NZ,$C088
  LD BC,$F820
  ADD HL,BC
  EX AF,AF'
  DEC A
  JP NZ,$C085
  LD DE,$9300
  LD HL,$5000
  LD A,$03
  EX AF,AF'
  LD A,$08
  LD BC,$0020
  EX DE,HL
  LDIR
  EX DE,HL
  LD BC,$00E0
  ADD HL,BC
  DEC A
  JP NZ,$C0AB
  LD BC,$F820
  ADD HL,BC
  EX AF,AF'
  DEC A
  JP NZ,$C0A8
; Paint playfield vs blue-void attributes across rows 0-18 ($5800-$5A5F) using
; the per-column boundary table at $B024.
  LD DE,$B024             ; Point DE at 32-column terrain/void vertical
                          ; attribute boundary buffer
  LD HL,$5800             ; Point HL at top of Spectrum attribute file ($5800)
  LD C,$10
  LD A,(DE)
  LD ($B046),DE           ; Store DE in screen attribute blit pointer scratch
                          ; (16-bit)
  LD DE,$001F
  AND A
  JR Z,$C0E4
  CP $FF
  JR Z,$C101
  LD B,A
  LD A,($B044)            ; Load A from active level void/border attribute byte
  LD (HL),A
  INC HL
  LD (HL),A
  ADD HL,DE
  DJNZ $C0DE
  LD DE,($B046)           ; Load DE from screen attribute blit pointer scratch
                          ; (16-bit)
  LD A,(DE)
  LD B,A
  INC DE
  LD A,(DE)
  CP $FF
  JR Z,$C106
  AND A
  JR Z,$C101
  SUB B
  LD B,A
  LD A,($B045)            ; Load A from active level playfield attribute byte
  LD DE,$001F
  LD (HL),A
  INC HL
  LD (HL),A
  ADD HL,DE
  DJNZ $C0FB
  LD A,($B044)            ; Load A from active level void/border attribute byte
  JR $C109
  LD A,($B045)            ; Load A from active level playfield attribute byte
  LD B,A
  LD DE,$001F
  LD (HL),B
  INC HL
  LD (HL),B
  ADD HL,DE
  LD A,H
  CP $5A
  JR NZ,$C10D
  LD A,L
  CP $60
  JR C,$C10D
  DEC C
  JR Z,$C12A
  LD DE,$FDA2
  ADD HL,DE
  LD DE,($B046)           ; Load DE from screen attribute blit pointer scratch
                          ; (16-bit)
  INC DE
  INC DE
  JR $C0CB
  RET

; Update void/playfield column attribute boundary table
;
; Records terrain top/bottom pixel boundaries per character column in B024.
  LD A,($AF0E)            ; Load A from sprite blitter base X pixel offset
                          ; (16-bit)
  RRA
  RRA
  RRA
  DEC A
  AND $1F
  LD B,A
  LD A,($AF14)            ; Load A from blitter destination screen column
                          ; (0-31)
  ADD A,B
  LD E,A
  LD D,$00
  LD HL,$B024             ; Point HL at 32-column terrain/void vertical
                          ; attribute boundary buffer
  ADD HL,DE
  LD A,C
  LD ($B048),A            ; Store A in column attribute boundary temp value
  EX DE,HL
  LD HL,($AF29)           ; Load HL from current isometric column vertical Y
                          ; cursor (16-bit)
  LD BC,$0008
  ADD HL,BC
  LD A,($AF15)            ; Load A from blitter destination pixel Y (0-151)
  LD C,A
  ADD HL,BC
  LD A,L
  RR H
  RR A
  RR H
  RR A
  RR H
  RR A
  EX DE,HL
  CP $80
  JR NC,$C177
  CP $13
  JR NC,$C185
  LD B,A
  LD A,($B048)            ; Load A from column attribute boundary temp value
  CP $01
  JR Z,$C175
  CP $02
  JR Z,$C174
  RET
  INC HL
  LD (HL),B
  RET
  LD A,($B048)            ; Load A from column attribute boundary temp value
  CP $03
  JR Z,$C190
  CP $01
  JR NZ,$C193
  LD (HL),$00
  RET
  LD A,($B048)            ; Load A from column attribute boundary temp value
  CP $01
  JR Z,$C193
  INC HL
  LD (HL),$FF
  RET
  LD (HL),$00
  RET
  LD (HL),$FF
  INC HL
  LD (HL),$FF
  RET

; Unused RET byte
;
; Single unused RET (C9) padding byte.
  DEFB $C9

; Advance isometric column Y coordinate by 8 pixels
;
; Adds 8 to AF29.
  LD HL,($AF29)           ; Load HL from current isometric column vertical Y
                          ; cursor (16-bit)
  LD DE,$0008
  ADD HL,DE
  LD ($AF29),HL           ; Store HL in current isometric column vertical Y
                          ; cursor (16-bit)
  RET

; Copy rendered column strip into linear viewport buffer
;
; Transfers a rendered 4-byte-wide column strip from 8080 into 8300-95FF.
  LD A,($AF14)            ; Load A from blitter destination screen column
                          ; (0-31)
  LD C,A
  LD A,($AF15)            ; Load A from blitter destination pixel Y (0-151)
  LD H,$00
  LD L,A
  ADD HL,HL
  ADD HL,HL
  ADD HL,HL
  ADD HL,HL
  ADD HL,HL
  LD B,$00
  ADD HL,BC
  LD DE,$8300             ; Point DE at linear offscreen isometric viewport
                          ; backbuffer ($8300-$95FF)
  ADD HL,DE
  LD DE,($AF12)           ; Load DE from offscreen target buffer address
                          ; (16-bit)
  LD A,($AF17)            ; Load A from sprite/buffer height in pixel rows
  LD ($AF06),A            ; Store A in general loop / height counter
  LD C,A
  LD A,($AF15)            ; Load A from blitter destination pixel Y (0-151)
  ADD A,C
  DEC A
  LD A,($AF2D)            ; Load A from single-column vs full-viewport render
                          ; mode flag
  CP $01
  JR NZ,$C1F0
  LD BC,$001F
  LD A,($AF2B)            ; Load A from active viewport scroll / burnout state
                          ; code
  CP $0A
  JR NZ,$C1DC
  LD A,(DE)
  LD (HL),A
  INC DE
  INC HL
  LD A,(DE)
  LD (HL),A
  INC DE
  INC DE
  INC DE
  ADD HL,BC
  LD A,($AF06)            ; Load A from general loop / height counter
  DEC A
  LD ($AF06),A            ; Store A in general loop / height counter
  JR NZ,$C1DC
  RET
  LD BC,$001D
  LD A,(DE)
  LD (HL),A
  INC DE
  INC HL
  LD A,(DE)
  LD (HL),A
  INC DE
  INC HL
  LD A,(DE)
  LD (HL),A
  INC DE
  INC HL
  LD A,(DE)
  LD (HL),A
  INC DE
  ADD HL,BC
  LD A,($AF06)            ; Load A from general loop / height counter
  DEC A
  LD ($AF06),A            ; Store A in general loop / height counter
  JR NZ,$C1F3
  RET

; Save background pixels behind entity sprite
;
; Saves background bytes from 8300 into an entity save buffer prior to sprite
; plotting.
  LD DE,($AF12)           ; Load DE from offscreen target buffer address
                          ; (16-bit)
  LD H,$00
  LD A,($AF14)            ; Load A from blitter destination screen column
                          ; (0-31)
  LD C,A
  ADD A,A
  SBC A,A
  LD B,A
  LD A,($AF15)            ; Load A from blitter destination pixel Y (0-151)
  LD L,A
  CP $C0
  JR C,$C238
  NEG
  LD L,A
  ADD HL,HL
  ADD HL,HL
  ADD HL,DE
  EX DE,HL
  LD A,($AF15)            ; Load A from blitter destination pixel Y (0-151)
  LD H,A
  LD A,($AF17)            ; Load A from sprite/buffer height in pixel rows
  ADD A,H
  RET Z
  RET NC
  LD HL,$0000
  JR $C240
  ADD HL,HL
  ADD HL,HL
  ADD HL,HL
  ADD HL,HL
  ADD HL,HL
  LD A,($AF17)            ; Load A from sprite/buffer height in pixel rows
  ADD HL,BC
  LD BC,$8300             ; Point BC at linear offscreen isometric viewport
                          ; backbuffer ($8300-$95FF)
  ADD HL,BC
  LD BC,$001D
  LD ($AF06),A            ; Store A in general loop / height counter
  LD A,(HL)
  LD (DE),A
  INC DE
  INC HL
  LD A,(HL)
  LD (DE),A
  INC DE
  INC HL
  LD A,(HL)
  LD (DE),A
  INC DE
  INC HL
  LD A,(HL)
  LD (DE),A
  INC DE
  ADD HL,BC
  LD A,($AF06)            ; Load A from general loop / height counter
  DEC A
  JR NZ,$C248
  RET

; Unused padding bytes
;
; 3 zero padding bytes.
  DEFB $00,$00,$00

; Insert entity into Z-sorted isometric sprite render list
;
; Inserts an 8-byte sprite record (AFB6) into the painter's-algorithm Z-sorted
; list at A320.
  LD HL,$A320             ; Scan $A320 Z-sorted render list to insert 8-byte
                          ; sprite record in ascending depth order
  LD DE,$0008
  LD A,($AFB6)            ; Load A from 8-byte Z-sorted sprite staging record
                          ; (depth key at $AFB6)
  LD C,A
  LD A,(HL)
  CP $FF
  JR NZ,$C282
  LD ($AFBE),HL           ; Store HL in Z-sort insertion scratch pointer
                          ; (16-bit)
  ADD HL,DE
  LD ($AFC0),HL           ; Store HL in current tail pointer of $A320 Z-sorted
                          ; render list (16-bit)
  LD (HL),$FF
  LD HL,($AFBE)           ; Load HL from Z-sort insertion scratch pointer
                          ; (16-bit)
  JR $C2A2
  CP C
  JR NC,$C288
  ADD HL,DE
  JR $C26F
  LD DE,($AFC0)           ; Load DE from current tail pointer of $A320 Z-sorted
                          ; render list (16-bit)
  INC DE
  AND A
  EX DE,HL
  SBC HL,DE
  LD B,H
  LD C,L
  LD HL,($AFC0)           ; Load HL from current tail pointer of $A320 Z-sorted
                          ; render list (16-bit)
  LD DE,$0008
  EX DE,HL
  ADD HL,DE
  LD ($AFC0),HL           ; Store HL in current tail pointer of $A320 Z-sorted
                          ; render list (16-bit)
  EX DE,HL
  LDDR                    ; Shift remaining Z-sorted records right with LDDR to
                          ; open an 8-byte slot
  INC HL
  EX DE,HL
  LD HL,$AFB6             ; Point HL at 8-byte Z-sorted sprite staging record
                          ; (depth key at $AFB6)
  LD BC,$0008
  LDIR
  RET

; Advance entity animation timer and select current frame pointer
;
; Ticks animation timer in AF7D and updates sprite pointer AFBB.
  LD A,($AF7D)            ; Load A from active entity animation timer (hi) /
                          ; frame index (lo)
  SUB $10
  LD ($AF7D),A            ; Store A in active entity animation timer (hi) /
                          ; frame index (lo)
  LD C,A
  LD A,($AF76)            ; Load A from active entity type ID ($7F=KLP 2,
                          ; 1-32=enemy droid, >=$30=projectile)
  CP $7F
  JR Z,$C2C2
  CP $21
  JR NC,$C2D8
  JR $C2C3
  XOR A
  LD ($AFBD),A            ; Store A in staged entity droid class ID
  LD A,C
  AND $F0
  JR NZ,$C2EB
  LD A,($AF7E)            ; Load A from active entity facing / animation speed
  ADD A,A
  AND $70
  LD B,A
  LD A,$80
  SUB B
  LD B,A
  OR C
  LD C,A
  LD A,($AF81)            ; Load A from active entity animation frame count
  LD B,A
  LD A,C
  AND $0F
  CP B
  LD A,C
  JR NC,$C2E6
  INC A
  JR $C2E8
  AND $F0
  LD ($AF7D),A            ; Store A in active entity animation timer (hi) /
                          ; frame index (lo)
  LD HL,($AF7F)           ; Load HL from active entity sprite table pointer
                          ; (16-bit)
  LD A,($AF7D)            ; Load A from active entity animation timer (hi) /
                          ; frame index (lo)
  AND $0F
  ADD A,A
  LD E,A
  LD D,$00
  ADD HL,DE
  LD A,(HL)
  INC HL
  LD H,(HL)
  LD L,A
  LD ($AFBB),HL           ; Store HL in staged entity sprite bitmap pointer
                          ; (16-bit)
  RET

; Update entity 3D movement, ramp height and wall collision
;
; 3D isometric physics engine handling velocity, map bounds, ramp slope
; elevation, and wall/cliff collisions.
;
; Apply velocity ($AF7B, $AF7C) to world coordinates ($AF78, $AF79), test 16x16
; map boundaries, and handle ramp height interpolation and cliff/wall
; collisions.
  XOR A
  LD ($AFB7),A            ; Store A in physics collision result flag
  LD A,($AF76)            ; Load A from active entity type ID ($7F=KLP 2,
                          ; 1-32=enemy droid, >=$30=projectile)
  CP $7F
  JR Z,$C30F
  CP $30
  JR NC,$C316
  LD A,($AF2B)            ; Load A from active viewport scroll / burnout state
                          ; code
  AND A
  JP NZ,$C646
  LD A,($AF7A)            ; Load A from active entity ramp/knockback state
  AND A
  JP NZ,$C451
  LD A,($AF7B)            ; Load A from active entity X velocity
  LD B,A
  LD A,($AF7C)            ; Load A from active entity Y velocity
  LD C,A
  LD D,B
  LD A,($AF78)            ; Load A from active entity world Y coordinate
  LD E,A
  LD A,C
  ADD A,A
  SBC A,A
  LD B,A
  LD H,$00
  LD L,E
  ADD HL,BC
  LD A,H
  AND A
  JR Z,$C34D
  LD A,($AF76)            ; Load A from active entity type ID ($7F=KLP 2,
                          ; 1-32=enemy droid, >=$30=projectile)
  CP $15
  JR C,$C345
  CP $50
  JP C,$C60B
  XOR A
  JR $C348
  LD A,C
  NEG
  LD ($AF7C),A            ; Store A in active entity Y velocity
  JR $C34E
  LD E,L
  LD C,D
  LD A,($AF77)            ; Load A from active entity world X coordinate
  LD D,A
  LD A,C
  ADD A,A
  SBC A,A
  LD B,A
  LD L,D
  ADD HL,BC
  LD A,H
  AND A
  JR Z,$C374
  LD A,($AF76)            ; Load A from active entity type ID ($7F=KLP 2,
                          ; 1-32=enemy droid, >=$30=projectile)
  CP $15
  JR C,$C36C
  CP $50
  JP C,$C60B
  XOR A
  JR $C36F
  LD A,C
  NEG
  LD ($AF7B),A            ; Store A in active entity X velocity
  JR $C375
  LD D,L
  LD A,($AF7B)            ; Load A from active entity X velocity
  LD B,A
  LD A,($AF7C)            ; Load A from active entity Y velocity
  LD C,A
  LD A,($AFB7)            ; Load A from physics collision result flag
  LD L,A
  LD A,C
  ADD A,B
  CP $80
  JR C,$C38B
  LD A,L
  OR $20
  LD L,A
  LD A,C
  SUB B
  CP $80
  JR C,$C395
  LD A,L
  OR $10
  LD L,A
  LD A,L
  LD ($AFB7),A            ; Store A in physics collision result flag
  CALL $C6B8              ; Call C6B8 to read level map tile byte at world
                          ; coordinates (D, E)
  LD B,A
  LD A,($AF76)            ; Load A from active entity type ID ($7F=KLP 2,
                          ; 1-32=enemy droid, >=$30=projectile)
  CP $7F
  JR Z,$C3B5
  CP $21
  JR C,$C3B9
  LD A,($AF79)            ; Load A from active entity elevation Z
  AND $7F
  ADD A,$04
  CP C
  JP C,$C612
  JR $C419
  LD A,(HL)
  LD ($AF96),A            ; Store A in map tile byte currently beneath KLP 2
  LD A,B
  CP $01
  JR Z,$C3C4
  CP $02
  JR Z,$C3E7
  JR $C405
  LD A,D
  RRA
  AND $07
  SUB $08
  ADD A,C
  LD C,A
  LD A,($AF76)            ; Load A from active entity type ID ($7F=KLP 2,
                          ; 1-32=enemy droid, >=$30=projectile)
  CP $7F
  JR NZ,$C405
  LD A,($AF7B)            ; Load A from active entity X velocity
  AND A
  JR Z,$C3DD
  CP $80
  JR C,$C3E1
  DEC A
  DEC A
  JR $C3E2
  XOR A
  LD ($AF7B),A            ; Store A in active entity X velocity
  JR $C405
  LD A,E
  RRA
  AND $07
  NEG
  ADD A,C
  LD C,A
  LD A,($AF76)            ; Load A from active entity type ID ($7F=KLP 2,
                          ; 1-32=enemy droid, >=$30=projectile)
  CP $7F
  JR NZ,$C405
  LD A,($AF7C)            ; Load A from active entity Y velocity
  CP $80
  JR C,$C400
  XOR A
  JR Z,$C402
  INC A
  INC A
  LD ($AF7C),A            ; Store A in active entity Y velocity
  LD A,($AF79)            ; Load A from active entity elevation Z
  LD B,A
  AND $7F
  ADD A,$04
  SUB C
  CP $09
  JR NC,$C424
  LD A,B
  AND $80
  OR C
  LD ($AF79),A            ; Store A in active entity elevation Z
  LD A,D
  LD ($AF77),A            ; Store A in active entity world X coordinate
  LD A,E
  LD ($AF78),A            ; Store A in active entity world Y coordinate
  JP $C4AA
  LD A,($AF79)            ; Load A from active entity elevation Z
  AND $7F
  SUB C
  JP C,$C5DF
  LD A,D
  LD ($AF77),A            ; Store A in active entity world X coordinate
  LD A,E
  LD ($AF78),A            ; Store A in active entity world Y coordinate
  LD A,($AF76)            ; Load A from active entity type ID ($7F=KLP 2,
                          ; 1-32=enemy droid, >=$30=projectile)
  CP $7F
  JR Z,$C446
  LD A,($AF79)            ; Load A from active entity elevation Z
  CP $80
  JP C,$C5DF
  JR $C450
  LD A,$05
  LD ($AFA5),A            ; Store A in KLP 2 movement/collision status flag
  LD A,$0F
  LD ($B060),A            ; Request SFX #15 (lift descending step tone) via
                          ; B060
  XOR A
  INC A
  CP $07
  JR NC,$C459
  LD ($AF7A),A            ; Store A in active entity ramp/knockback state
  LD A,($AF77)            ; Load A from active entity world X coordinate
  LD D,A
  LD A,($AF78)            ; Load A from active entity world Y coordinate
  LD E,A
  CALL $C6B8              ; Call C6B8 to read level map tile byte at world
                          ; coordinates (D, E)
  LD A,($AF7A)            ; Load A from active entity ramp/knockback state
  LD B,A
  LD A,($AFB0)            ; Load A from current tile elevation * 8 (pixels)
  LD C,A
  LD A,($AF79)            ; Load A from active entity elevation Z
  LD D,A
  AND $7F
  SUB B
  JR C,$C48F
  CP C
  JR C,$C48F
  LD E,A
  LD A,D
  AND $80
  OR E
  LD ($AF79),A            ; Store A in active entity elevation Z
  LD A,($AF7E)            ; Load A from active entity facing / animation speed
  SUB B
  JR Z,$C488
  JR NC,$C48A
  LD A,$01
  LD ($AF7E),A            ; Store A in active entity facing / animation speed
  JR $C4AA
  LD A,$0A
  LD ($B060),A            ; Request SFX #10 (disruptor weapon fire) via B060
  XOR A
  LD ($AF7A),A            ; Store A in active entity ramp/knockback state
  LD A,D
  AND $80
  OR C
  LD ($AF79),A            ; Store A in active entity elevation Z
  LD A,($AF7E)            ; Load A from active entity facing / animation speed
  CP $01
  JR NZ,$C4AA
  XOR A
  LD ($AF7E),A            ; Store A in active entity facing / animation speed
  LD A,($AF7B)            ; Load A from active entity X velocity
  LD B,A
  LD A,($AF7C)            ; Load A from active entity Y velocity
  LD C,A
  LD A,($AF76)            ; Load A from active entity type ID ($7F=KLP 2,
                          ; 1-32=enemy droid, >=$30=projectile)
  CP $21
  JR C,$C537              ; If carry, jump to C537 (handle enemy droid patrol,
                          ; wall turning and weapon firing)
  CP $7F
  JP NZ,$C63E
  LD A,($AFCD)            ; Load A from signed horizontal input delta (-1, 0,
                          ; +1)
  AND A
  JR NZ,$C4D0
  LD A,B
  CP $FF
  JR Z,$C4CD
  SRA A
  JR $C4E2
  XOR A
  JR $C4E2
  CP $80
  LD A,($AFA6)            ; Load KLP 2 max X speed $AFA6 (3-6, boosted by Drive
                          ; + Overdrive in $BA84) and blend velocity
  JR C,$C4DE
  NEG
  ADD A,B
  SRA A
  JR $C4E2
  INC A
  ADD A,B
  SRA A
  LD B,A
  LD A,($AFCE)            ; Load A from signed vertical input delta (-1, 0, +1)
  AND A
  JR NZ,$C4F5
  LD A,C
  CP $FF
  JR Z,$C4F2
  SRA A
  JR $C50A
  XOR A
  JR $C50A
  CP $80
  JR C,$C503
  LD A,($AFA6)            ; Load KLP 2 max Y speed $AFA6 (3-6, boosted by Drive
                          ; + Overdrive in $BA84) for upward acceleration
  NEG
  ADD A,C
  SRA A
  JR $C50A
  LD A,($AFA6)            ; Load KLP 2 max Y speed $AFA6 (3-6, boosted by Drive
                          ; + Overdrive in $BA84) for downward acceleration
  INC A
  ADD A,C
  SRA A
  LD C,A
  ADD A,B
  CP $80
  JR C,$C512
  NEG
  CP $08
  JR C,$C51C
  SRA C
  SRA B
  JR $C52C
  LD A,C
  SUB B
  CP $80
  JR C,$C524
  NEG
  CP $08
  JR C,$C52C
  SRA C
  SRA B
  JP $C63E

; 4-way isometric direction vector table
;
; 8 bytes storing four (dX, dY) unit movement pairs.
  DEFB $00,$01,$01,$00,$FF,$00,$00,$FF

; Enemy droid patrol, wall-turn and laser-spawn helper
;
; Handles enemy patrol turning, laser spawning, and isometric screen
; projection.
  LD A,B
  OR C
  JR NZ,$C540
  CALL $B5A3              ; Call B5A3 to generate pseudo-random byte in A
                          ; (ROM-seeded)
  JR $C557
  LD A,D
  AND $0F
  CP $08
  JP NZ,$C5CB
  LD A,E
  AND $0F
  CP $08
  JP NZ,$C5D5
  CALL $B5A3              ; Call B5A3 to generate pseudo-random byte in A
                          ; (ROM-seeded)
  CP $D0
  JR C,$C571
  AND $06
  LD C,A
  LD B,$00
  LD HL,$C52F
  ADD HL,BC
  LD B,(HL)
  INC HL
  LD C,(HL)
  LD A,($AF82)            ; Load A from inspected/defeated droid Drive
                          ; component byte
  AND $03
  JR Z,$C571
  SLA B
  SLA C
  DEC A
  JR NZ,$C56A
  LD A,B
  AND A
  JR NZ,$C580
  LD A,C
  LD E,$F0
  CP $80
  JR NC,$C588
  LD E,$10
  JR $C588
  LD E,$01
  CP $80
  JR C,$C588
  LD E,$FF
  LD A,E
  ADD A,A
  SBC A,A
  LD D,A
  LD HL,($AFB2)           ; Load HL from pointer to sampled map tile byte
                          ; (16-bit)
  ADD HL,DE
  LD A,($C6E0)
  CP (HL)
  JP Z,$C63E
  LD A,(HL)
  RRA
  AND $78
  LD D,A
  LD A,(HL)
  AND $07
  CP $01
  JR Z,$C5A9
  CP $02
  JR Z,$C5B2
  JR $C5BD
  LD C,$00
  LD A,E
  CP $01
  JR NZ,$C5BD
  JR $C5B9
  LD B,$00
  LD A,E
  CP $10
  JR Z,$C5BD
  LD A,D
  SUB $08
  LD D,A
  LD A,($AF79)            ; Load A from active entity elevation Z
  AND $7F
  ADD A,$07
  SUB D
  CP $0F
  JR NC,$C63B
  JR $C63E
  LD A,C
  AND A
  JR Z,$C63E
  LD B,$01
  LD C,$00
  JR $C63E
  LD A,B
  AND A
  JR Z,$C63E
  LD C,$FF
  LD B,$00
  JR $C63E
; This entry point is used by the routine at C300.
  LD A,($AF7C)            ; Load A from active entity Y velocity
  LD C,A
  LD A,($AF7B)            ; Load A from active entity X velocity
  LD B,A
  AND A
  JR Z,$C605
  LD A,C
  AND A
  JR Z,$C5FF
  CP $80
  JR C,$C5F5
  NEG
  LD C,A
  LD A,B
  CP $80
  JR NC,$C63E
  NEG
  LD B,A
  JR $C63E
  LD A,B
  NEG
  LD B,A
  JR $C63E
  LD A,C
  NEG
  LD C,A
  JR $C63E
; This entry point is used by the routine at C300.
  LD A,$10
  LD ($AF7D),A            ; Store A in active entity animation timer (hi) /
                          ; frame index (lo)
  JR $C63B
; This entry point is used by the routine at C300.
  LD A,($AF76)            ; Load A from active entity type ID ($7F=KLP 2,
                          ; 1-32=enemy droid, >=$30=projectile)
  CP $80
  JR NC,$C63B
  OR $80
  LD ($AF76),A            ; Store A in active entity type ID ($7F=KLP 2,
                          ; 1-32=enemy droid, >=$30=projectile)
  LD A,($AFB7)            ; Load A from physics collision result flag
  OR $04
  LD ($AFB7),A            ; Store A in physics collision result flag
  LD HL,$A45F             ; Point HL at teleport starburst sprite pointer
                          ; sub-table ($A45F)
  LD ($AF7F),HL           ; Store HL in active entity sprite table pointer
                          ; (16-bit)
  LD A,$02
  LD ($AF81),A            ; Store A in active entity animation frame count
  LD A,$40
  LD ($AF7D),A            ; Store A in active entity animation timer (hi) /
                          ; frame index (lo)
  LD A,$08
  LD ($AF7E),A            ; Store A in active entity facing / animation speed
  XOR A
  LD B,A
  LD C,A
; This entry point is used by the routine at C300.
  LD A,B
  LD ($AF7B),A            ; Store A in active entity X velocity
  LD A,C
  LD ($AF7C),A            ; Store A in active entity Y velocity
; This entry point is used by the routine at C300.
  LD A,($AF77)            ; Load A from active entity world X coordinate
  LD B,A
  LD L,A
  LD A,($AF78)            ; Load A from active entity world Y coordinate
  LD C,A
  LD E,A
  XOR A
  LD H,A
  LD D,A
  ADD HL,DE
  LD DE,($AF25)           ; Load DE from projected isometric screen X offset
                          ; (16-bit)
  AND A
  SBC HL,DE
  LD ($AFB8),HL           ; Store HL in projected sprite screen X (16-bit)
  LD DE,$0010
  ADD HL,DE
  LD A,H
  AND A
  JR Z,$C66F
  CP $01
  JR NZ,$C6AF
  LD A,L
  CP $20
  JR NC,$C6AF
  LD L,C
  LD E,B
  XOR A
  LD H,A
  LD D,A
  SBC HL,DE
  SRA H
  RR L
  LD A,($AF79)            ; Load A from active entity elevation Z
  AND $7F
  LD E,A
  LD D,$00
  AND A
  SBC HL,DE
  LD DE,($AF27)           ; Load DE from projected isometric screen Y offset
                          ; (16-bit)
  AND A
  SBC HL,DE
  LD A,L
  LD ($AFBA),A            ; Store A in projected sprite screen Y
  LD DE,$0008
  ADD HL,DE
  LD A,H
  AND A
  JR NZ,$C6AF
  LD A,L
  CP $C0
  JR NC,$C6AF
  LD A,($AF77)            ; Load A from active entity world X coordinate
  SRL A
  LD B,A
  LD A,($AF78)            ; Load A from active entity world Y coordinate
  SRL A
  SUB B
  ADD A,$80
  LD ($AFB6),A            ; Store A in 8-byte Z-sorted sprite staging record
                          ; (depth key at $AFB6)
  RET
  LD A,($AFB7)            ; Load A from physics collision result flag
  OR $01
  LD ($AFB7),A            ; Store A in physics collision result flag
  RET

; Read level map tile byte at world coordinates (D, E)
;
; Samples AFB4 at (D, E), splitting elevation into AFB0 and feature into AFB1.
;
; D World Y coordinate
; E World X coordinate
  LD A,D
  RRA
  RRA
  RRA
  RRA
  AND $0F
  LD C,A
  LD A,E
  AND $F0
  OR C
  LD C,A
  LD B,$00
  LD HL,($AFB4)           ; Load HL from pointer to active 256-byte level map
                          ; ($61C5 + lvl*256)
  ADD HL,BC
  LD ($AFB2),HL           ; Store HL in pointer to sampled map tile byte
                          ; (16-bit)
  LD A,(HL)
  LD ($C6E0),A
  RRA
  AND $78
  LD ($AFB0),A            ; Store A in current tile elevation * 8 (pixels)
  LD C,A
  LD A,(HL)
  AND $0F
  LD ($AFB1),A            ; Store A in current tile feature type (0-6)
  RET

; Collision scratch byte and unreferenced code fragment
;
; 1-byte local variable (C6E0) followed by 31 bytes of unreferenced code.
  DEFB $00,$B5,$23,$4E,$23,$5E,$23,$56
  DEFB $23,$7E,$23,$22,$EC,$B5,$EB,$57
  DEFB $3E,$20,$90,$5F,$3A,$EB,$B5,$47
  DEFB $7A,$16,$00,$77,$23,$10,$FC,$19

; Grapple circuit-board minigame
;
; Full Paradroid-style real-time circuit-board duel: announces the target
; droid, procedurally generates the 12-row dual-side circuit board in scratch
; RAM (E700-E7BF), renders the circuit layout, computes each side's pulse
; budget from their Power units, lets the player pick a side (Yellow/Left or
; Blue/Right), runs the timed pulse-placement duel against the enemy AI, and
; resolves victory (BBAB), deadlock (rematch), or defeat burnout (CB56).
;
; BOARD MEMORY LAYOUT & COLUMN DIRECTION (E700-E7BF 192 bytes): Two mirrored
; 12-row x 4-column grids of 2-byte cells (8 bytes/row): Left/Yellow side
; occupies E700-E75F (48 cells, stepping left-to-right CEBC = +1 from screen
; col 5) and Right/Blue side occupies E760-E7BF (48 cells, stepping
; right-to-left CEBC = -1 from screen col 26). On BOTH sides, columns are
; ordered INWARD from the outer edge toward the middle of the board: col 0 =
; outermost INPUT column (where players inject pulses via CB7E), col 1 = first
; interior gate column, col 2 = innermost interior gate column, and col 3 =
; central OUTPUT column feeding directly into the 12 central target nodes (58CF
; screen cols 15-16).
;
; CIRCUIT ELEMENT TYPES (2-byte cell = type, attr_flags): type 0 = blank / cut
; wire (25); 1 = 3-row vertical bridge top cap (75); 2 = vertical bridge middle
; bar (76 — acts as 1-to-2 Splitter fan-out when bit 7 is set, or 2-to-1
; AND-Merger when bit 7 is clear); 3 = vertical bridge bottom cap (77); 4 =
; Inverter node (9B flips an active pulse to the opponent's colour); 5 =
; Blocker (backward-pointing triangle 74/73 mirrored, bit 7 set — cuts the wire
; ahead and stops signals); 6 = plain horizontal wire (78 initial default); 7 =
; Amplifier (forward-pointing triangle 73/74 mirrored — latches permanently ON
; once energised by a pulse, ignoring later OFF states in CD05). Byte 1 stores
; the screen attribute colour in bits 0-6 (16 Yellow / 11 Blue / 10 off) and
; the wire-break / blocker flag in bit 7 (80).
;
; PROCEDURAL GENERATION ORDER (C73A-C87A — INPUTS TO OUTPUTS): After
; pre-filling all 96 cells with ($06, $10) plain wire, the generator scans Left
; (CEB7 = 2) then Right (CEB7 = 1), top-to-bottom across all 12 rows (CEB8 =
; 12..1), sweeping INWARD from the inputs toward the central outputs: C74B
; skips outer input col 0, the inner loop visits col 1 (CEB9 = 2, closer to
; inputs) then col 2 (CEB9 = 1, closer to outputs), and C86E skips output col
; 3. Columns 0 and 3 are never rolled directly — they are only modified as
; neighbours (col-1 / col+1) of bridges or gap propagation. For each plain wire
; cell (type 6), a 4-bit PRNG roll (B5A3 & $0F, 0-15) selects: 0 (1/16) = type
; 7 latching Amplifier; 1 (1/16, if >=3 rows left and col-1 is not a bridge) =
; 3-row 1-to-2 Splitter bridge (with Blockers at col-1 on rows r and r+2); 2
; (1/16, if >=3 rows left and col+1 is not a bridge) = 3-row 2-to-1 AND-Merger
; bridge (with a Blocker at col-1 on row r+1 and gaps at col+1 on rows r and
; r+2); 3 (1/16, innermost col 2 only) = type 4 opponent-coloured Inverter; 4
; (1/16, innermost col 2 only) = type 5 standalone Blocker; 5-15 (11/16) =
; plain horizontal wire. Existing gap cells (type 0) either propagate inward
; into col+1 or (1/16) sprout a Splitter bridge; existing Blocker cells (type
; 5) have a 1/16 chance to chain a Merger bridge.
;
; Announce target droid ('PREPARE TO ENGAGE SECURITY DEVICE'), clear the
; viewport, paint the red circuit-board background ($CF53), and draw the static
; frame plus 12 solid horizontal wire rows ($CF10).
  CALL $B8FB              ; Call B8FB to draw blank framed screen with
                          ; QUAZATRON title logo
  LD DE,$4823
  CALL $B9D0              ; Call B9D0 to print full droid designation and class
                          ; name at DE
  LD A,$01
  LD DE,$4867
  CALL $B265              ; Call B265 to print word-indexed sentence from $73B9
                          ; at DE
  XOR A
  CALL $CE9D              ; Call CE9D to display Grapple status word ($CEB3[A])
                          ; in HUD and play matching jingle ($B6E9)
  XOR A
  CALL $B2C9              ; Call B2C9 to fill top 19 viewport bitmap rows with
                          ; A
  LD A,$10
  CALL $B2E7              ; Call B2E7 to fill top 19 viewport attribute rows
                          ; with A
  LD HL,$CF53
  CALL $B5BC              ; Call B5BC to paint attribute rectangles from list
                          ; at HL
  LD HL,$CF10
  CALL $B297              ; Call B297 to batch-print list of positioned
                          ; strings/sentences at HL
; Board memory initialisation: pre-fill all 96 two-byte cells in $E700-$E7BF (2
; sides x 12 rows x 4 columns: col 0 = outer inputs .. col 3 = central outputs)
; with type $06 (plain horizontal wire) and attr $10 (unpowered).
  LD HL,$E700             ; Start of 192-byte Grapple board matrix
                          ; ($E700-$E7BF: 2 sides x 12 rows x 4 cols x 2 bytes)
  LD ($CEBA),HL           ; Store HL in Grapple circuit matrix cell pointer
                          ; ($E700-$E7BF)
  LD B,$60                ; Loop 96 times ($60 cells) to initialise every cell
                          ; to plain wire
  LD (HL),$06             ; Set cell byte 0 = $06 (plain horizontal wire)
  INC HL
  LD (HL),$10             ; Set cell byte 1 = $10 (unpowered black-on-red, bit
                          ; 7 clear = wire intact)
  INC HL
  DJNZ $C732
; Outer generation loop (inputs -> outputs): generate Left side ($CEB7=2,
; Yellow $16, $E700-$E75F) then Right side ($CEB7=1, Blue $11, $E760-$E7BF).
; Each row skips outer input col 0 ($C74B), rolls interior col 1 ($CEB9=2) then
; innermost col 2 ($CEB9=1) moving inward toward the central outputs, and skips
; col 3 ($C86E).
  LD A,$02                ; Start with Left/Yellow side ($CEB7 = 2); second
                          ; pass generates Right/Blue side ($CEB7 = 1)
  LD ($CEB7),A            ; Store A in Grapple active side selector
                          ; (2=Left/Yellow, 1=Right/Blue)
  CALL $CC20              ; Call CC20 to configure Left ($CEB7=2, Yellow) or
                          ; Right ($CEB7=1, Blue) Grapple side parameters
  LD A,($CECD)            ; Load side's primary colour attribute ($16 Yellow
                          ; left / $11 Blue right) into B
  LD B,A
  OR $80                  ; Set bit 7 ($80) in C = side colour +
                          ; wire-break/blocker flag
  LD C,A
  LD A,$0C                ; Process all 12 circuit rows top-to-bottom ($CEB8 =
                          ; $0C down to 1)
  INC HL                  ; Skip outer input col 0 (+2 bytes) so generation
                          ; sweeps inward starting at col 1
  INC HL
  LD ($CEB8),A            ; Store A in Grapple board row loop counter (12 down
                          ; to 1, mapping to rows 0..11)
  LD A,$02                ; Process 2 interior gate columns moving inward:
                          ; $CEB9 = 2 (col 1) -> 1 (col 2)
  LD ($CEB9),A            ; Store A in Grapple column loop counter (inward from
                          ; inputs toward centre)
; Cell dispatch (moving inward: col 1 then col 2): untouched plain wire (type
; 6) rolls a random element at $C791; an existing blank gap (type 0) branches
; to $C778; an existing blocker (type 5) has a 1/16 chance to chain into a
; 3-row merger bridge ($C81E).
  LD ($CEBA),HL           ; Store HL in Grapple circuit matrix cell pointer
                          ; ($E700-$E7BF)
  LD A,(HL)
  CP $06                  ; Type $06 (untouched plain wire) -> jump to PRNG
                          ; gate selector ($C791)
  JR Z,$C791
  AND A
  JR Z,$C778              ; Type $00 (blank gap created by earlier bridge) ->
                          ; handle at $C778
  CP $05                  ; Type $05 (blocker placed by earlier bridge) -> 1/16
                          ; chance to chain a 2-to-1 merger bridge
  JP NZ,$C85F
  CALL $B5A3              ; Call B5A3 to generate pseudo-random byte in A
                          ; (ROM-seeded)
  AND $0F                 ; Roll 1-in-16 chance (A & $0F == 0)
  JP NZ,$C85F
  LD A,($CEB8)            ; Load A from Grapple board row loop counter (12 down
                          ; to 1, mapping to rows 0..11)
  CP $03                  ; Ensure at least 3 rows remain ($CEB8 >= 3) so a
                          ; 3-row bridge fits
  JP NC,$C81E
  JP $C85F
; Existing blank gap (type 0): 1-in-16 chance (if >=3 rows remain) to graft a
; 3-row splitter bridge at $C7D3; otherwise propagate the blank gap ($00, $90)
; one column inward into col+1.
  CALL $B5A3              ; Call B5A3 to generate pseudo-random byte in A
                          ; (ROM-seeded)
  AND $0F                 ; Roll 1-in-16 chance to graft a 3-row splitter
                          ; bridge onto this blank gap
  JR NZ,$C787
  LD A,($CEB8)            ; Load A from Grapple board row loop counter (12 down
                          ; to 1, mapping to rows 0..11)
  CP $03
  JP NC,$C7D3
  INC HL
  INC HL
  LD (HL),$00             ; Propagate blank gap inward into col+1: type = $00
                          ; (blank), flags = $90 (blocked)
  INC HL
  LD (HL),$90
  JP $C85F
; Untouched horizontal wire (type 6): roll PRNG ($B5A3) & $0F (0..15): 0 ->
; type 7 latching Amplifier ($C7AD); 1 -> 3-row 1-to-2 Splitter bridge ($C7B4);
; 2 -> 3-row 2-to-1 AND-Merger bridge ($C800); 3 -> type 4 Inverter ($C844, col
; 2 only); 4 -> type 5 Blocker ($C854, col 2 only); 5..15 -> keep plain wire.
  CALL $B5A3              ; Call B5A3 to generate pseudo-random byte in A
                          ; (ROM-seeded)
  AND $0F                 ; Mask PRNG to 4 bits (0..15) to pick random circuit
                          ; element
  JR Z,$C7AD              ; Roll == 0 (1/16): place type $07 latching Amplifier
                          ; ($C7AD)
  CP $01                  ; Roll == 1 (1/16): attempt 3-row 1-to-2 Splitter
                          ; bridge ($C7B4)
  JR Z,$C7B4
  CP $02                  ; Roll == 2 (1/16): attempt 3-row 2-to-1 AND-Merger
                          ; bridge ($C800)
  JR Z,$C800
  CP $03                  ; Roll == 3 (1/16): attempt type $04
                          ; opponent-coloured Inverter ($C844, col 2 only)
  JP Z,$C844
  CP $04                  ; Roll == 4 (1/16): attempt type $05 wire-breaking
                          ; Blocker ($C854, col 2 only)
  JP Z,$C854
  JP $C85F                ; Rolls 5..15 (11/16): keep cell as plain horizontal
                          ; wire ($06)
  LD (HL),$07             ; Write type $07 (latching Amplifier, forward
                          ; triangle) with side colour B
  INC HL
  LD (HL),B
  JP $C85F
; 3-row forward 1-to-2 Splitter bridge (R == 1): requires >=3 rows remaining
; and col-1 not already a bridge (types 1/2/3). Places a Blocker (5,C) at col-1
; on rows r and r+2, top cap (1,B) at row r, middle splitter bar (2,C) + cut
; wire at row r+1, and bottom cap (3,B) at row r+2. A pulse entering row r+1
; fans out to BOTH rows r and r+2.
  LD A,($CEB8)            ; Load A from Grapple board row loop counter (12 down
                          ; to 1, mapping to rows 0..11)
  CP $03                  ; Abort splitter bridge if fewer than 3 rows remain
                          ; ($CEB8 < 3)
  JP C,$C85F
  DEC HL                  ; Step back to col-1 (toward inputs) and abort if
                          ; col-1 is already part of a bridge (types 1/2/3)
  DEC HL
  LD A,(HL)
  CP $01
  JP Z,$C85F
  CP $02
  JP Z,$C85F
  CP $03
  JP Z,$C85F
  LD (HL),$05             ; Write col-1 = type $05 (Blocker) with wire-break
                          ; colour C to terminate upper straight rail
  INC HL
  LD (HL),C
  INC HL
  LD (HL),$01             ; Row r, col: write type $01 (vertical bridge top
                          ; cap) with side colour B
  INC HL
  LD (HL),B
  LD DE,$0007             ; Advance +7 bytes (to row r+1, col: 1 row = 8 bytes
                          ; minus 1 byte already incremented)
  ADD HL,DE
  LD (HL),$02             ; Row r+1, col: write type $02 (1-to-2 Splitter
                          ; middle bar) with wire-break colour C
  INC HL
  LD (HL),C
  INC HL
  LD A,(HL)               ; If row r+1, col+1 is still plain wire ($06), cut it
                          ; into blank gap ($00, $90)
  CP $06
  JR NZ,$C7EC
  LD (HL),$00
  INC HL
  LD (HL),$90
  JR $C7ED
  INC HL
  INC HL
  INC HL
  INC HL
  LD A,(HL)               ; Row r+2, col-1: if plain wire ($06), convert to
                          ; Blocker ($05); always apply colour C
  CP $06
  JR NZ,$C7F7
  LD (HL),$05
  INC HL
  LD (HL),C
  INC HL
  LD (HL),$03             ; Row r+2, col: write type $03 (vertical bridge
                          ; bottom cap) with side colour B
  INC HL
  LD (HL),B
  JR $C85F
; 3-row 2-to-1 AND-Merger bridge (R == 2): requires >=3 rows remaining and
; col+1 not already a bridge (types 1/2/3). Cuts col+1 on rows r and r+2 to
; blank ($00,$90), places Blocker (5,C) at col-1 of row r+1, and writes
; vertical bar (1,C), (2,B), (3,C) across rows r..r+2. Both rows r and r+2 must
; be powered to drive row r+1 forward.
  LD A,($CEB8)            ; Load A from Grapple board row loop counter (12 down
                          ; to 1, mapping to rows 0..11)
  CP $03                  ; Abort merger bridge if fewer than 3 rows remain
                          ; ($CEB8 < 3)
  JR C,$C85F
  INC HL                  ; Inspect col+1 (toward outputs) and abort if it is
                          ; already part of a bridge (types 1/2/3)
  INC HL
  LD A,(HL)
  CP $01
  JR Z,$C85F
  CP $02
  JR Z,$C85F
  CP $03
  JR Z,$C85F
  LD (HL),$00             ; Cut row r, col+1 to blank gap ($00, $90) and step
                          ; back to row r, col
  INC HL
  LD (HL),$90
  DEC HL
  DEC HL
  DEC HL
  LD (HL),$01             ; Row r, col: write type $01 (merger top input cap)
                          ; with wire-break colour C
  INC HL
  LD (HL),C
  LD DE,$0005             ; Advance +5 bytes to row r+1, col-1
  ADD HL,DE
  LD A,(HL)               ; Row r+1, col-1: if plain wire ($06), convert to
                          ; Blocker ($05, C) so only rows r & r+2 feed merger
  CP $06
  JR NZ,$C82D
  LD (HL),$05
  INC HL
  LD (HL),C
  INC HL
  LD (HL),$02             ; Row r+1, col: write type $02 (2-to-1 AND-Merger
                          ; middle bar) with side colour B
  INC HL
  LD (HL),B
  LD DE,$0007             ; Advance +7 bytes to row r+2, col
  ADD HL,DE
  LD (HL),$03             ; Row r+2, col: write type $03 (merger bottom input
                          ; cap, C) and cut col+1 to blank gap ($00, $90)
  INC HL
  LD (HL),C
  INC HL
  LD (HL),$00
  INC HL
  LD (HL),$90
  JR $C85F
; Single-cell gates (R == 3 or R == 4, innermost gate column col 2 / $CEB9 == 1
; only): R=3 places a type 4 Inverter node in opponent's colour ($CECE); R=4
; places a type 5 wire-breaking Blocker.
  LD A,($CEB9)            ; Load A from Grapple column loop counter (inward
                          ; from inputs toward centre)
  CP $02                  ; Skip Inverter placement in outer interior col 1
                          ; ($CEB9 == 2); only place in innermost col 2 ($CEB9
                          ; == 1)
  JR Z,$C85F
  LD (HL),$04             ; Write type $04 (Inverter node) with opponent's
                          ; colour ($CECE)
  INC HL
  LD A,($CECE)
  LD (HL),A
  JR $C85F
  LD A,($CEB9)            ; Load A from Grapple column loop counter (inward
                          ; from inputs toward centre)
  CP $02                  ; Skip standalone Blocker in outer interior col 1
                          ; ($CEB9 == 2); only place in innermost col 2
  JR Z,$C85F
  LD (HL),$05             ; Write type $05 (wire-breaking Blocker, backward
                          ; triangle) with wire-break colour C
  INC HL
  LD (HL),C
; Advance inward across columns ($CEB9: 2->1 = col 1 -> col 2, +2 bytes/cell),
; then down rows ($CEB8: 12..1, skipping central output col 3 and next row's
; input col 0), and across sides ($CEB7: 2->1).
  LD HL,($CEBA)           ; Load HL from Grapple circuit matrix cell pointer
                          ; ($E700-$E7BF)
  INC HL                  ; Advance matrix pointer +2 bytes inward to next
                          ; column (col 1 -> col 2)
  INC HL
  LD A,($CEB9)            ; Load A from Grapple column loop counter (inward
                          ; from inputs toward centre)
  DEC A
  JP NZ,$C752
  LD A,($CEB8)            ; Load A from Grapple board row loop counter (12 down
                          ; to 1, mapping to rows 0..11)
  INC HL                  ; End of row: skip central output col 3 (+2 bytes)
                          ; and loop to next row ($C74B skips next col 0)
  INC HL
  DEC A
  JP NZ,$C74B
  LD A,($CEB7)            ; Load A from Grapple active side selector
                          ; (2=Left/Yellow, 1=Right/Blue)
  DEC A
  JP NZ,$C73C
; Circuit board rendering pass (inward col 0 -> col 1 -> col 2): walk both
; sides ($CEB7=2,1), all 12 rows ($CEB8=12..1), and the 3 visible gate columns
; ($CEB9=3..1, spaced 3 screen chars apart along $CEBC). Skip plain wire (type
; 6), mirror Amplifier ($07) and Blocker ($05) triangles via $CED4/$CED3, plot
; glyph via $CBD2, and paint its attribute.
  LD A,$02                ; Begin visual rendering pass: Left/Yellow side
                          ; ($CEB7 = 2) then Right/Blue side ($CEB7 = 1)
  LD ($CEB7),A            ; Store A in Grapple active side selector
                          ; (2=Left/Yellow, 1=Right/Blue)
  CALL $CC20              ; Call CC20 to configure Left ($CEB7=2, Yellow) or
                          ; Right ($CEB7=1, Blue) Grapple side parameters
  LD A,$0C                ; Render 12 rows ($CEB8 = $0C) x 3 visible gate
                          ; columns inward ($CEB9 = 3 -> cols 0, 1, 2)
  LD ($CEB8),A            ; Store A in Grapple board row loop counter (12 down
                          ; to 1, mapping to rows 0..11)
  LD A,$03
  LD ($CEB9),A            ; Store A in Grapple column loop counter (inward from
                          ; inputs toward centre)
  LD ($CEBA),HL           ; Store HL in Grapple circuit matrix cell pointer
                          ; ($E700-$E7BF)
  LD ($CEBE),DE
  LD A,(HL)
  CP $06                  ; Skip plotting plain wire ($06) — already drawn as
                          ; continuous rails by $CF10
  JR Z,$C8D3
  CP $07                  ; Mirror Amplifier ($07) glyph via $CED4 (forward
                          ; triangle: $07/$73 left, $05/$74 right)
  JR NZ,$C8A2
  LD A,($CED4)
  JR $C8A9
  CP $05                  ; Mirror Blocker ($05) glyph via $CED3 (backward
                          ; triangle: $05/$74 left, $07/$73 right)
  JR NZ,$C8A9
  LD A,($CED3)
  CALL $CBD2              ; Call CBD2 to look up Grapple element glyph in $CF07
                          ; and plot at screen address DE
  INC HL
  LD A,(HL)
  AND $7F                 ; Write cell colour attribute (bits 0-6) to screen
                          ; attribute byte (DE)
  LD (DE),A
  LD A,(HL)
  AND $80                 ; Test bit 7 ($80): if set, erase the 2 horizontal
                          ; wire cells immediately inward
  JR NZ,$C8B8
  JR $C8D3
; Wire-break erase pass: if bit 7 ($80) of cell byte 1 was set (Blocker, blank
; gap, or blocked bridge cap), overwrite the 2 horizontal wire cells
; immediately inward with spaces ($CEC2), then normalise byte 1 to $90
; (blocked) or $10 (open/unpowered) for live signal simulation ($CD05).
  LD DE,($CEBE)
  LD A,$02
  LD ($AF06),A            ; Store A in general loop / height counter
  LD HL,($CEBC)           ; Load HL from Grapple horizontal screen step (+1
                          ; Left->Right, -1 Right->Left)
  ADD HL,DE
  EX DE,HL
  LD HL,$CEC2             ; Print 1-space string ($CEC2) twice along inward
                          ; direction $CEBC (+1 left / -1 right)
  CALL $B1FB              ; Call B1FB to print custom-encoded string at DE
                          ; (saving line start)
  DEC DE
  LD A,($AF06)            ; Load A from general loop / height counter
  DEC A
  JR NZ,$C8BE
  LD HL,($CEBE)
  LD DE,($CEBC)           ; Load DE from Grapple horizontal screen step (+1
                          ; Left->Right, -1 Right->Left)
  ADD HL,DE               ; Advance screen cursor 3 columns inward (3 * $CEBC)
                          ; to next gate column
  ADD HL,DE
  ADD HL,DE
  EX DE,HL
  LD HL,($CEBA)           ; Load HL from Grapple circuit matrix cell pointer
                          ; ($E700-$E7BF)
  INC HL
  LD A,(HL)
  AND $80                 ; Normalise cell byte 1 for $CD05 simulation: $90 if
                          ; blocked (bit 7 set), else $10 (unpowered)
  JR Z,$C8EB
  LD (HL),$90
  JR $C8ED
  LD (HL),$10
  INC HL
  LD A,($CEB9)            ; Load A from Grapple column loop counter (inward
                          ; from inputs toward centre)
  DEC A
  JP NZ,$C88A
  INC HL
  INC HL
  LD ($CEBA),HL           ; Store HL in Grapple circuit matrix cell pointer
                          ; ($E700-$E7BF)
  LD HL,($CEBC)           ; Rewind 9 character columns (3 gates x 3 cols) and
                          ; step down 1 row via $B070
  LD C,L
  LD B,H
  ADD HL,HL
  ADD HL,HL
  ADD HL,HL
  ADD HL,BC
  EX DE,HL
  XOR A
  SBC HL,DE
  CALL $B070              ; Call B070 to advance screen address HL down one
                          ; character row
  EX DE,HL
  LD HL,($CEBA)           ; Load HL from Grapple circuit matrix cell pointer
                          ; ($E700-$E7BF)
  LD A,($CEB8)            ; Load A from Grapple board row loop counter (12 down
                          ; to 1, mapping to rows 0..11)
  DEC A
  JP NZ,$C885
  LD A,($CEB7)            ; Load A from Grapple active side selector
                          ; (2=Left/Yellow, 1=Right/Blue)
  DEC A
  JP NZ,$C87D
; Calculate pulse budgets from Power units ($AF84 enemy -> $CEC6 capped at 13;
; $AF89 KLP 2 -> $CEC4), reset player side choice ($CEC8 = 0 Yellow/Left), and
; load 99-tick BCD countdown timer ($CEDB = $99).
  LD A,($AF84)            ; Compute enemy droid pulse budget = min(13, ($AF84 &
                          ; 7) * 2 + 4) -> $CEC6
  AND $07
  ADD A,A
  ADD A,$04
  CP $0E
  JR C,$C92A
  LD A,$0D
  LD ($CEC6),A
  LD A,($AF89)            ; Compute KLP 2 pulse budget = ($AF89 & 7) * 2 + 3 ->
                          ; $CEC4
  AND $07
  ADD A,A
  ADD A,$03
  LD ($CEC4),A
  XOR A
  LD ($CEC8),A            ; Store A in Grapple player chosen side/colour
                          ; (0=Left/Yellow, 1=Right/Blue)
  LD A,$99                ; Initialise Grapple countdown timer ($CEDB) to $99
                          ; (99 BCD)
  LD ($CEDB),A            ; Store A in Grapple 2-digit BCD countdown timer ($99
                          ; down to $00)
  LD A,$02
  LD ($CEB7),A            ; Store A in Grapple active side selector
                          ; (2=Left/Yellow, 1=Right/Blue)
  CALL $CC20              ; Call CC20 to configure Left ($CEB7=2, Yellow) or
                          ; Right ($CEB7=1, Blue) Grapple side parameters
  CALL $CC96              ; Call CC96 to deduct 1 pulse from active side's
                          ; budget and reset or retire its cursor
  LD A,($CEB7)            ; Load A from Grapple active side selector
                          ; (2=Left/Yellow, 1=Right/Blue)
  DEC A
  JR NZ,$C943
  LD A,($CEC8)            ; Load A from Grapple player chosen side/colour
                          ; (0=Left/Yellow, 1=Right/Blue)
  AND A
  LD A,$30
  JR Z,$C95C
  LD A,$08
  LD ($CF05),A
  LD HL,$CF01
  CALL $B5BC              ; Call B5BC to paint attribute rectangles from list
                          ; at HL
  LD HL,$CEE8
  LD DE,$CEE3
  LD A,($CEC8)            ; Load A from Grapple player chosen side/colour
                          ; (0=Left/Yellow, 1=Right/Blue)
  AND A
  JR Z,$C972
  EX DE,HL
  LD A,$17
  LD (DE),A
  LD (HL),$10
  LD HL,$CEDF
  CALL $B5BC              ; Call B5BC to paint attribute rectangles from list
                          ; at HL
  LD B,$8E
  LD A,($CEC8)            ; Load A from Grapple player chosen side/colour
                          ; (0=Left/Yellow, 1=Right/Blue)
  ADD A,B
  LD DE,$4021
  CALL $B1E6              ; Call B1E6 to look up UI tile string in $69C5 table
  CALL $B1FB              ; Call B1FB to print custom-encoded string at DE
                          ; (saving line start)
  LD B,$90
  LD A,($CEC8)            ; Load A from Grapple player chosen side/colour
                          ; (0=Left/Yellow, 1=Right/Blue)
  ADD A,B
  LD DE,$4041
  CALL $B1E6              ; Call B1E6 to look up UI tile string in $69C5 table
  CALL $B1FB              ; Call B1FB to print custom-encoded string at DE
                          ; (saving line start)
  LD B,$8F
  LD A,($CEC8)            ; Load A from Grapple player chosen side/colour
                          ; (0=Left/Yellow, 1=Right/Blue)
  NEG
  ADD A,B
  LD DE,$403D
  CALL $B1E6              ; Call B1E6 to look up UI tile string in $69C5 table
  CALL $B1FB              ; Call B1FB to print custom-encoded string at DE
                          ; (saving line start)
  LD B,$91
  LD A,($CEC8)            ; Load A from Grapple player chosen side/colour
                          ; (0=Left/Yellow, 1=Right/Blue)
  NEG
  ADD A,B
  LD DE,$405D
  CALL $B1E6              ; Call B1E6 to look up UI tile string in $69C5 table
  CALL $B1FB              ; Call B1FB to print custom-encoded string at DE
                          ; (saving line start)
  CALL $CC78              ; Call CC78 to repaint Left/Right remaining-pulse bar
                          ; graphs ($CEEC)
  LD A,$1A
  CALL $B5EE              ; Call B5EE to display status word A in bottom-left
                          ; HUD bar ("COLOUR")
  CALL $CE79              ; Call CE79 to decrement 2-digit BCD Grapple
                          ; countdown timer ($CEDB) and print at $50A9
  AND A
  JR Z,$CA0A
  ADD A,$60
  LD HL,$0300
  LD B,A
  LD A,$12
  LD C,B
  XOR $10
  OUT ($FE),A             ; Write border colour / beeper bit to ULA port $FE
  DEC C
  JR Z,$C9D3
  DEC L
  JR NZ,$C9D8
  DEC H
  JR NZ,$C9D8
  LD HL,$4800
  DEC L
  JR NZ,$C9E4
  DEC H
  JR NZ,$C9E4
  CALL $B61F              ; Call B61F to read active keyboard or joystick
                          ; controls
  LD A,($AFCA)            ; Load A from edge-triggered Fire button flag (1 =
                          ; pressed this frame)
  AND A
  JR NZ,$CA0A
  LD A,($AFCD)            ; Load A from signed horizontal input delta (-1, 0,
                          ; +1)
  LD C,A
  LD A,($AFCE)            ; Load A from signed vertical input delta (-1, 0, +1)
  ADD A,C
  JR Z,$C9C5
  CP $80
  LD A,$01
  JR C,$CA04
  XOR A
  LD ($CEC8),A            ; Store A in Grapple player chosen side/colour
                          ; (0=Left/Yellow, 1=Right/Blue)
  JP $C952
  LD A,$99
  LD ($CEDB),A            ; Store A in Grapple 2-digit BCD countdown timer ($99
                          ; down to $00)
  LD A,$0E
  LD ($CEEA),A            ; Store A in Grapple majority/score scratch byte
  LD A,$1B
  CALL $B5EE              ; Call B5EE to display status word A in bottom-left
                          ; HUD bar ("TIME")
  LD HL,($61BC)           ; Load HL from master pointer to 184-glyph custom
                          ; font ($6DF9)
  LD DE,$038B
  ADD HL,DE
  LD A,(HL)
  RRC A
  LD (HL),A
  INC HL
  LD A,(HL)
  RRC A
  LD (HL),A
  LD DE,$0007
  ADD HL,DE
  LD A,(HL)
  RLC A
  LD (HL),A
  INC HL
  LD A,(HL)
  RLC A
  LD (HL),A
  LD HL,$CECC
  INC (HL)
  LD A,(HL)
  AND $01
  JR NZ,$CA67
  LD A,($CEDB)            ; Load A from Grapple 2-digit BCD countdown timer
                          ; ($99 down to $00)
  AND A
  JR Z,$CA60
  ADD A,$60
  LD C,A
  LD HL,$0301
  LD A,$02
  LD B,C
  OUT ($FE),A             ; Write border colour / beeper bit to ULA port $FE
  XOR $10
  DEC B
  JR Z,$CA4D
  DEC L
  JR NZ,$CA52
  DEC H
  JR NZ,$CA52
  CALL $CE79              ; Call CE79 to decrement 2-digit BCD Grapple
                          ; countdown timer ($CEDB) and print at $50A9
  JR $CA67
  LD HL,$CEEA             ; Point HL at Grapple majority/score scratch byte
  DEC (HL)
  JP Z,$CB21
  LD A,($CEC8)            ; Load A from Grapple player chosen side/colour
                          ; (0=Left/Yellow, 1=Right/Blue)
  CP $01
  JR Z,$CA70
  LD A,$02
  LD ($CEB7),A            ; Store A in Grapple active side selector
                          ; (2=Left/Yellow, 1=Right/Blue)
  CALL $CC20              ; Call CC20 to configure Left ($CEB7=2, Yellow) or
                          ; Right ($CEB7=1, Blue) Grapple side parameters
  CALL $B61F              ; Call B61F to read active keyboard or joystick
                          ; controls
  LD A,($CEDB)            ; Load A from Grapple 2-digit BCD countdown timer
                          ; ($99 down to $00)
  AND A
  JR Z,$CAB1
  LD A,($CEC5)
  CP $80
  JR Z,$CAB1
  LD B,A
  LD ($CED7),A            ; Store A in Grapple active pulse / cursor new row
                          ; (0-11)
  LD A,($AFCD)            ; Load A from signed horizontal input delta (-1, 0,
                          ; +1)
  LD C,A
  LD A,($AFCE)            ; Load A from signed vertical input delta (-1, 0, +1)
  SUB C
  JR Z,$CAA8
  ADD A,B
  CP $0C
  JR C,$CAA2
  CP $80
  JR C,$CAA1
  LD A,$0B
  JR $CAA2
  XOR A
  LD ($CEC5),A
  CALL $CCBE              ; Call CCBE to move edge pulse-launcher cursor from
                          ; old row B to new row A
  LD A,($AFCA)            ; Load A from edge-triggered Fire button flag (1 =
                          ; pressed this frame)
  AND A
  JR Z,$CAB1
  CALL $CB7E              ; Call CB7E to launch a new Grapple pulse into outer
                          ; input column (col 0) at row $CED7
  CALL $CD05              ; Call CD05 to simulate Grapple circuit propagation,
                          ; animate pulse rails, and tally central nodes
  LD A,($CEEA)            ; Load A from Grapple majority/score scratch byte
  CP $01
  JR NZ,$CAC3
  CALL $B5A3              ; Call B5A3 to generate pseudo-random byte in A
                          ; (ROM-seeded)
  AND $40
  JP Z,$CB21
  LD A,($CEC8)            ; Load A from Grapple player chosen side/colour
                          ; (0=Left/Yellow, 1=Right/Blue)
  INC A
  LD ($CEB7),A            ; Store A in Grapple active side selector
                          ; (2=Left/Yellow, 1=Right/Blue)
  CALL $CC20              ; Call CC20 to configure Left ($CEB7=2, Yellow) or
                          ; Right ($CEB7=1, Blue) Grapple side parameters
  LD A,($CECC)
  AND $01
  JR NZ,$CB1B
  LD A,($CEDB)            ; Load A from Grapple 2-digit BCD countdown timer
                          ; ($99 down to $00)
  AND A
  JR Z,$CB1B
  LD A,($CEC7)
  CP $80
  JR Z,$CB1B
  CP $FF
  JR NZ,$CAE8
  CALL $CB5D              ; Call CB5D to pick random AI target Grapple row
                          ; (0-11) and step direction ($CEEB)
  LD A,($CEC7)
  LD B,A
  LD ($CED7),A            ; Store A in Grapple active pulse / cursor new row
                          ; (0-11)
  LD A,($CEC9)
  CP B
  JR NZ,$CB04
  CALL $CB7E              ; Call CB7E to launch a new Grapple pulse into outer
                          ; input column (col 0) at row $CED7
  LD A,($CEC7)
  CP $FF
  JR Z,$CB1B
  CALL $CB5D              ; Call CB5D to pick random AI target Grapple row
                          ; (0-11) and step direction ($CEEB)
  JR $CB1B
  LD A,($CEEB)            ; Load A from Grapple AI cursor vertical step
                          ; direction (+1 down, $FF up)
  ADD A,B
  CP $0C
  JR C,$CB15
  CP $80
  JR C,$CB14
  LD A,$0B
  JR $CB15
  XOR A
  LD ($CEC7),A
  CALL $CCBE              ; Call CCBE to move edge pulse-launcher cursor from
                          ; old row B to new row A
  CALL $CD05              ; Call CD05 to simulate Grapple circuit propagation,
                          ; animate pulse rails, and tally central nodes
  JP $CA19
  LD A,($AFAD)            ; Load A from grapple / part-selection state flag
  AND A
  JR NZ,$CB37
  LD A,$02
  LD DE,$4048
  CALL $B265              ; Call B265 to print word-indexed sentence from $73B9
                          ; at DE
  LD A,$01
  CALL $CE9D              ; Call CE9D to display Grapple status word ($CEB3[A])
                          ; in HUD and play matching jingle ($B6E9)
  JP $C715
  CP $80
  JR NC,$CB50
  LD A,$9A
  LD DE,$4044
  CALL $B265              ; Call B265 to print word-indexed sentence from $73B9
                          ; at DE
  LD A,$03
  CALL $CE9D              ; Call CE9D to display Grapple status word ($CEB3[A])
                          ; in HUD and play matching jingle ($B6E9)
; Handle Grapple outcome: victory opens component specs ($BAFB) and part
; scavenging ($BBAB); defeat zeros KLP 2's energy ($AF93 = 0).
  CALL $BAFB              ; Call BAFB to display droid component specification
                          ; screen
  CALL $BBAB              ; Call BBAB to run post-grapple interactive part
                          ; selection ('SELECT REQUIRED PARTS')
  JR $CB59
  LD A,$02
  CALL $CE9D              ; Call CE9D to display Grapple status word ($CEB3[A])
                          ; in HUD and play matching jingle ($B6E9)
  XOR A                   ; Grapple defeated: zero KLP 2 energy ($AF93 = 0) to
                          ; trigger burnout
  LD ($AF93),A            ; Store A in KLP 2 current energy level (0-$3F)
  CALL $B68B              ; Call B68B to wait for all directional and fire
                          ; controls to be released
  RET

; Pick random AI target Grapple row and step direction
;
; Generates a random target row (0-11) in CEC9 different from the AI cursor's
; current row (CEC7) and sets vertical movement direction CEEB (+1 down / FF
; up).
  CALL $B5A3              ; Call B5A3 to generate pseudo-random byte in A
                          ; (ROM-seeded)
  AND $0F
  CP $0C
  JR C,$CB68
  SUB $06
  LD ($CEC9),A            ; Save new random AI target row (0-11) in $CEC9;
                          ; retry if equal to current AI row ($CEC7)
  INC A
  LD C,A
  LD A,($CEC7)
  INC A
  CP C
  JR Z,$CB5D
  LD A,$01                ; Set AI vertical step direction $CEEB = +1 (move
                          ; down) if target > current, else $FF (move up)
  JR C,$CB7A
  LD A,$FF
  LD ($CEEB),A            ; Store A in Grapple AI cursor vertical step
                          ; direction (+1 down, $FF up)
  RET

; Launch a new Grapple pulse into outer input column (col 0)
;
; Locates (row CED7 col 0) via CBEE. If it is an unoccupied plain wire (06),
; plays SFX #16, writes a 12-tick live pulse (C8 side colour CECD) into
; E700/E760 plots the forward launcher arrow (CED4), restores plain wire behind
; it, and deducts 1 pulse via CC96.
;
; Locate (row $CED7, outer input col 0) via $CBEE; if it is an unoccupied plain
; wire ($06), inject a live 12-tick pulse ($C8, side colour $CECD), play SFX
; #16, plot the launcher arrow ($CED4), erase the edge cursor behind it, and
; deduct 1 pulse via $CC96.
  LD A,($CED7)            ; Load A from Grapple active pulse / cursor new row
                          ; (0-11)
  LD B,A
  LD A,$0C                ; Convert row ($CED7) to inverted row counter $CEB8 =
                          ; 12 - row, and $CEB9 = 3 (outer input col 0)
  SUB B
  LD ($CEB8),A            ; Store A in Grapple board row loop counter (12 down
                          ; to 1, mapping to rows 0..11)
  LD A,$03
  LD ($CEB9),A            ; Store A in Grapple column loop counter (inward from
                          ; inputs toward centre)
  CALL $CBEE              ; Call CBEE to compute screen bitmap address DE
                          ; ($CEBE) for circuit cell ($CEB8, $CEB9)
  LD A,($CED7)            ; Compute matrix pointer HL = side_base ($CED5) + row
                          ; * 8 (col 0 of active row)
  LD L,A
  LD H,$00
  ADD HL,HL
  ADD HL,HL
  ADD HL,HL
  LD BC,($CED5)           ; Load BC from Grapple active side matrix base ($E700
                          ; Left, $E760 Right)
  ADD HL,BC
  LD A,(HL)
  CP $06                  ; Abort launch if col 0 is not an unoccupied plain
                          ; wire ($06)
  RET NZ
  LD A,$10
  LD ($B060),A            ; Request SFX #16 (city/level complete fanfare tick)
                          ; via B060
  LD A,$08                ; Write active pulse byte 0 = $C8 (high nibble $C0 =
                          ; 12 lifetime ticks) & byte 1 = side colour ($CECD)
  OR $C0
  LD (HL),A
  INC HL
  LD A,($CECD)
  LD (HL),A
  LD A,($CED4)            ; Plot forward launcher arrow ($CED4) in side colour
                          ; ($CECD) at col 0 on screen
  CALL $CBD2              ; Call CBD2 to look up Grapple element glyph in $CF07
                          ; and plot at screen address DE
  LD A,($CECD)
  LD (DE),A
  LD HL,($CEBE)           ; Step 1 cell outward (-$CEBC) behind col 0 and
                          ; restore plain wire ($78, $10) where cursor sat
  LD DE,($CEBC)           ; Load DE from Grapple horizontal screen step (+1
                          ; Left->Right, -1 Right->Left)
  XOR A
  SBC HL,DE
  EX DE,HL
  LD A,$78
  CALL $CBDE              ; Call CBDE to plot single Grapple tile glyph A at
                          ; screen address DE and convert DE to attr addr
  LD A,$10
  LD (DE),A
  CALL $CC96              ; Call CC96 to deduct 1 pulse from active side's
                          ; budget and reset or retire its cursor
  RET

; Look up and plot Grapple circuit element glyph
;
; Maps element index A through the 8-byte glyph table at CF07 (25 75 76 77 9B
; 74 78 73) and plots it at DE via CBDE.
;
; A Element index (0-7)
; DE Screen display file address
  LD HL,$CF07             ; Look up custom font glyph in 8-entry element table
                          ; $CF07[A] ($25,$75,$76,$77,$9B,$74,$78,$73)
  LD C,A
  LD B,$00
  ADD HL,BC
  LD A,(HL)
  CALL $CBDE              ; Call CBDE to plot single Grapple tile glyph A at
                          ; screen address DE and convert DE to attr addr
  RET

; Plot single Grapple glyph at DE and convert DE to attribute address
;
; Writes glyph A into the 1-character string buffer at CEC0 prints it at DE via
; B1FB, and converts DE to the matching Spectrum attribute address (5800-5AFF)
; via CE6F while restoring HL from CEBA.
;
; A Custom font glyph code
; DE Screen bitmap address (returned as attribute address)
  LD HL,$CEC1             ; Store glyph A into 1-char scratch string at $CEC0
                          ; ($01, A) and print at DE via $B1FB
  LD (HL),A
  DEC HL
  CALL $B1FB              ; Call B1FB to print custom-encoded string at DE
                          ; (saving line start)
  DEC DE
  CALL $CE6F              ; Convert screen bitmap address DE to attribute
                          ; address DE ($5800-$5AFF) via $CE6F
  LD HL,($CEBA)           ; Load HL from Grapple circuit matrix cell pointer
                          ; ($E700-$E7BF)
  RET

; Compute screen bitmap address for Grapple circuit cell
;
; Converts the inverted row/column loop counters (CEB8 = 12..1, CEB9 = 3..1)
; into the screen display file address for the active side (CECA = 40C5 Left or
; 40DA Right, stepping 3 cols per gate along CEBC). Saves result in CEBE and
; returns it in DE while preserving HL.
;
; O:DE Screen bitmap address of circuit cell (also stored in $CEBE)
  LD ($CED9),HL           ; Store HL in Grapple saved HL pointer across $CBEE
                          ; address lookup
  LD HL,($CEBC)           ; Compute DE = 3 * $CEBC (+3 left / -3 right) =
                          ; screen column pitch between gate columns
  LD D,H
  LD E,L
  ADD HL,HL
  ADD HL,DE
  EX DE,HL
  LD HL,($CECA)
  LD A,($CEB9)            ; Add (3 - $CEB9) * DE to side origin $CECA ($40C5
                          ; left / $40DA right) for column 0, 1, or 2
  LD B,A
  LD A,$03
  SUB B
  JR Z,$CC09
  LD B,A
  ADD HL,DE
  DJNZ $CC06
  LD A,($CEB8)            ; Step HL down (12 - $CEB8) character rows via $B070
                          ; for row 0..11
  LD B,A
  LD A,$0C
  SUB B
  JR Z,$CC18
  LD B,A
  CALL $B070              ; Call B070 to advance screen address HL down one
                          ; character row
  DJNZ $CC13
  LD ($CEBE),HL           ; Save computed screen bitmap address in $CEBE and
                          ; return it in DE (restoring HL from $CED9)
  EX DE,HL
  LD HL,($CED9)           ; Load HL from Grapple saved HL pointer across $CBEE
                          ; address lookup
  RET

; Configure Left or Right Grapple side parameters
;
; Sets side-specific pointers, colours, and mirrored glyph indices from CEB7:
; Left (CEB7=2) uses step +1, matrix E700 screen 40C5 Yellow 16 pulse 71
; Amplifier 07 / Blocker 05; Right (CEB7=1) uses step -1, matrix E760 screen
; 40DA Blue 11 pulse 72 Amplifier 05 / Blocker 07.
  LD A,($CEB7)            ; Load A from Grapple active side selector
                          ; (2=Left/Yellow, 1=Right/Blue)
  DEC A
  JR Z,$CC4A
  LD BC,$0001             ; Left side ($CEB7=2): step +1, matrix $E700, screen
                          ; $40C5, pulse $71, Yellow $16 / Blue $11, Amp $07 /
                          ; Blk $05
  LD HL,$E700             ; Point HL at Grapple circuit-board / terminal
                          ; scratch workspace ($E700)
  LD DE,$40C5
  LD A,$71
  LD ($CED1),A
  LD A,$16
  LD ($CECD),A
  LD A,$11
  LD ($CECE),A
  LD A,$07
  LD ($CED4),A
  LD A,$05
  LD ($CED3),A
  JR $CC6C
  LD BC,$FFFF             ; Right side ($CEB7=1): step -1, matrix $E760, screen
                          ; $40DA, pulse $72, Blue $11 / Yellow $16, Amp $05 /
                          ; Blk $07
  LD HL,$E760
  LD DE,$40DA
  LD A,$72
  LD ($CED1),A
  LD A,$11
  LD ($CECD),A
  LD A,$16
  LD ($CECE),A
  LD A,$05
  LD ($CED4),A
  LD A,$07
  LD ($CED3),A
  LD ($CEBC),BC           ; Store BC in Grapple horizontal screen step (+1
                          ; Left->Right, -1 Right->Left)
  LD ($CED5),HL           ; Store HL in Grapple active side matrix base ($E700
                          ; Left, $E760 Right)
  LD ($CECA),DE
  RET

; Repaint Left/Right remaining-pulse bar graphs
;
; Writes KLP 2's (CEC4 + 1) and the enemy droid's (CEC6 + 1) remaining pulse
; bar heights into the attribute-rectangle table at CEEC (swapping Left/Right
; slots according to CEC8) and repaints both bars via B5BC.
  LD HL,$CEF2
  LD DE,$CEFC
  LD A,($CEC8)            ; Load A from Grapple player chosen side/colour
                          ; (0=Left/Yellow, 1=Right/Blue)
  AND A
  JR Z,$CC85
  EX DE,HL
  LD A,($CEC4)            ; Write KLP 2 ($CEC4+1) and Enemy ($CEC6+1) bar
                          ; heights into $CEF2/$CEFC and repaint via $B5BC
  INC A
  LD (HL),A
  LD A,($CEC6)
  INC A
  LD (DE),A
  LD HL,$CEEC
  CALL $B5BC              ; Call B5BC to paint attribute rectangles from list
                          ; at HL
  RET

; Deduct 1 pulse from active side and reset or retire cursor
;
; Selects KLP 2's (CEC4) or the enemy's (CEC6) remaining pulse count. If
; already 0, marks that side's cursor retired (80); otherwise decrements the
; count, resets its cursor row to FF hides the outer edge arrow (CCBE), and
; refreshes the pulse bars (CC78).
  LD A,($CEB7)            ; Load A from Grapple active side selector
                          ; (2=Left/Yellow, 1=Right/Blue)
  DEC A
  LD B,A
  LD A,($CEC8)            ; Load A from Grapple player chosen side/colour
                          ; (0=Left/Yellow, 1=Right/Blue)
  XOR B                   ; Select active side's remaining-pulse counter ($CEC4
                          ; KLP 2 or $CEC6 Enemy)
  LD HL,$CEC4
  JR NZ,$CCA7
  LD HL,$CEC6
  LD A,(HL)
  AND A                   ; If 0 pulses remain, mark cursor byte = $80
                          ; (retired) and return
  JR NZ,$CCAF
  INC HL
  LD (HL),$80
  RET
  DEC (HL)                ; Decrement pulse budget, reset cursor row to $FF,
                          ; hide edge arrow ($CCBE), and update bar ($CC78)
  INC HL
  LD (HL),$FF
  LD A,$FF
  LD B,$FF
  CALL $CCBE              ; Call CCBE to move edge pulse-launcher cursor from
                          ; old row B to new row A
  CALL $CC78              ; Call CC78 to repaint Left/Right remaining-pulse bar
                          ; graphs ($CEEC)
  RET

; Move outer-edge Grapple pulse-launcher cursor
;
; Plots the forward launcher arrow (CED4 side colour CECD) at new row A on the
; side's outer cursor track (4084 Left / 409B Right) via CCF7, and erases the
; old cursor at row B back to plain wire (06 10) when A != B.
;
; A New cursor row (0-11, or $FF off-board)
; B Previous cursor row (0-11)
  LD ($CED7),A            ; Store A in Grapple active pulse / cursor new row
                          ; (0-11)
  LD A,B
  LD ($CED8),A            ; Store A in Grapple previous cursor row (0-11) to
                          ; erase
  LD A,($CEB7)            ; Load A from Grapple active side selector
                          ; (2=Left/Yellow, 1=Right/Blue)
  DEC A
  LD HL,$4084             ; Select outer cursor track screen base: $4084 (col
                          ; 4, Left) or $409B (col 27, Right)
  JR NZ,$CCD1
  LD HL,$409B
  LD A,($CED4)            ; Plot forward launcher arrow ($CED4) at new row A in
                          ; side colour ($CECD)
  LD E,A
  LD A,($CED7)            ; Load A from Grapple active pulse / cursor new row
                          ; (0-11)
  LD ($CEBE),HL
  CALL $CCF7              ; Call CCF7 to plot Grapple glyph E at character row
                          ; (A + 2) below screen base HL
  LD A,($CECD)
  LD (DE),A
  LD A,($CED7)            ; Load A from Grapple active pulse / cursor new row
                          ; (0-11)
  LD B,A
  LD A,($CED8)            ; Load A from Grapple previous cursor row (0-11) to
                          ; erase
  CP B                    ; If old row B != new row A, erase old cursor
                          ; position back to plain wire ($06, $10)
  RET Z
  LD E,$06
  LD HL,($CEBE)
  CALL $CCF7              ; Call CCF7 to plot Grapple glyph E at character row
                          ; (A + 2) below screen base HL
  LD A,$10
  LD (DE),A
  RET

; Plot Grapple glyph E at row (A + 2) below screen base HL
;
; Steps screen address HL down (A + 2) character rows via B070 and plots
; element glyph index E via CBD2.
;
; A Row offset (0-11)
; E Grapple element index (0-7)
; HL Base screen display address
  ADD A,$02               ; Step HL down (A + 2) character rows via $B070 and
                          ; plot glyph index E via $CBD2
  LD B,A
  CALL $B070              ; Call B070 to advance screen address HL down one
                          ; character row
  DJNZ $CCFA
  LD A,E
  EX DE,HL
  CALL $CBD2              ; Call CBD2 to look up Grapple element glyph in $CF07
                          ; and plot at screen address DE
  RET

; Simulate Grapple circuit propagation, animate pulse rails & tally central
; nodes
;
; Heart of the Grapple duel, called every tick for the active side (CED5 = E700
; Left or E760 Right). Sweeps INWARD column by column from outer inputs to
; central outputs (col 0 -> col 1 -> col 2, 12 rows each): (1) decays live
; launched pulses in col 0 (byte 0 >= 10 losing 10 every 8th frame while timer
; CEDB > 0, expiring back to plain wire at 0); (2) stops immediately on blocked
; cells (byte 1 bit 7 set: Blockers, gaps, blocked bridge caps); (3) evaluates
; 2-to-1 AND-Merger bridges (type 02 middle bar outputs ON only when BOTH rows
; r-1 and r+1 are powered); (4) draws animated pulse-wave (71/72) or plain-wire
; (78) rail cells; (5) propagates the signal into col+1 — fanning 1-to-2
; Splitters (type 02) to rows r-1 and r+1, flipping active pulses at Inverters
; (type 04) to opponent colour CECE and LATCHING Amplifiers (type 07)
; permanently ON by ignoring subsequent OFF (10) states; and (6) walks central
; output col 3 to colour the 12 central target nodes (58CF: Yellow 30 / Blue
; 08), tally KLP 2's net lead in AFAD, and update the 2x2 majority box (CF01 at
; 588F).
;
; Scan the active side ($CED5 = $E700 Left or $E760 Right) column by column
; moving INWARD from outer inputs to central outputs ($CEB9 = 3 -> col 0, 2 ->
; col 1, 1 -> col 2), visiting all 12 rows ($CEB8 = 12..1) per column.
  LD HL,($CED5)           ; Start at active side matrix base ($CED5 = $E700
                          ; Left or $E760 Right), outer input col 0 ($CEB9 = 3)
  LD A,$03
  LD ($CEB9),A            ; Store A in Grapple column loop counter (inward from
                          ; inputs toward centre)
  LD A,$0C
  LD ($CEBA),HL           ; Store HL in Grapple circuit matrix cell pointer
                          ; ($E700-$E7BF)
  LD ($CEB8),A            ; Store A in Grapple board row loop counter (12 down
                          ; to 1, mapping to rows 0..11)
  CALL $CBEE              ; Call CBEE to compute screen bitmap address DE
                          ; ($CEBE) for circuit cell ($CEB8, $CEB9)
; Check for a live launched pulse in col 0 (byte 0 >= $10): decay its
; high-nibble lifetime by -$10 every 8th frame while timer $CEDB > 0 (or every
; frame once $CEDB == 0). While non-zero, drive active pulse colour ($CECD); at
; zero, expire back to plain wire ($06, $10).
  LD A,(HL)               ; Read cell byte 0: values >= $10 are active launched
                          ; pulses (high nibble = remaining ticks)
  CP $10
  JR C,$CD41
  LD A,($CEDB)            ; Load A from Grapple 2-digit BCD countdown timer
                          ; ($99 down to $00)
  AND A
  JR Z,$CD2A              ; While countdown timer $CEDB > 0, decay active pulse
                          ; only every 8th frame ($CECC & 7 == 0)
  LD A,($CECC)
  AND $07
  JR NZ,$CD32
  LD A,(HL)
  SUB $10                 ; Decrement pulse lifetime high nibble by $10; if
                          ; non-zero, keep driving active side colour ($CECD)
  LD (HL),A
  AND $F0
  JR Z,$CD38
  INC HL
  LD A,($CECD)
  JR $CD71
  LD C,$06                ; Pulse lifetime reached 0 -> revert cell to plain
                          ; wire ($06, $10) and turn rail OFF
  LD (HL),C
  INC HL
  LD A,$10
  LD (HL),A
  JR $CD49
; Non-pulse cell (byte 0 < $10): read byte 1 state/flags. If bit 7 is set
; ($80-$FF = Blocker, blank gap, or blocked bridge cap), skip drawing &
; propagation ($CDED). Otherwise select plain wire ($78) if unpowered ($10) or
; active pulse glyph ($CED1) if powered.
  LD C,A                  ; Regular circuit element (byte 0 < $10): C = element
                          ; type, A = byte 1 (colour + bit 7 blocker flag)
  INC HL
  LD A,(HL)
  CP $80                  ; Bit 7 set ($80-$FF: Blocker, blank gap, or blocked
                          ; bridge cap) -> stop! Skip drawing & propagation
                          ; ($CDED)
  JP NC,$CDED
  LD ($CED0),A
  CP $10                  ; If unpowered ($10), pick plain wire glyph ($78); if
                          ; powered, pick active pulse wave glyph ($CED1)
  LD A,$78
  JR Z,$CD55
  LD A,($CED1)
  LD ($CECF),A
; 2-to-1 AND-Merger evaluation (type $02 middle bar): inspect both vertical
; neighbours — top cap (row r-1, HL-8) and bottom cap (row r+1, HL+16). Only if
; NEITHER is unpowered ($90) — i.e., BOTH inputs are simultaneously energised —
; strip bit 7 and drive this output rail ON!
  LD A,C
  CP $02                  ; Check if cell is type $02 (middle bar of a 3-row
                          ; 2-to-1 AND-Merger bridge)
  JR NZ,$CD7A
  LD BC,$FFF8             ; Step -8 bytes to row r-1 byte 1 (merger top input
                          ; cap); if $90 (unpowered), merger stays OFF
  ADD HL,BC
  LD A,(HL)
  CP $90
  JR Z,$CD7A
  LD BC,$0010             ; Step +16 bytes to row r+1 byte 1 (merger bottom
                          ; input cap); if $90 (unpowered), merger stays OFF
  ADD HL,BC
  LD A,(HL)
  CP $90
  JR Z,$CD7A
  AND $7F                 ; BOTH merger inputs (r-1 and r+1) are powered! Strip
                          ; bit 7 and drive output rail ON ($CD71)
  LD ($CED0),A
  LD A,($CED1)
  LD ($CECF),A
; Draw animated rail segment on screen: plain wire ($06) paints 3 character
; cells (gate + 2 rail cells); any other gate keeps its symbol intact by
; stepping 1 cell inward ($CEBC) and painting only the 2 rail cells immediately
; ahead.
  LD HL,($CEBA)           ; Load HL from Grapple circuit matrix cell pointer
                          ; ($E700-$E7BF)
  LD A,(HL)
  CP $06                  ; Plain wire ($06) draws 3 cells (self + 2 ahead);
                          ; gates keep their symbol by stepping +$CEBC &
                          ; drawing 2
  LD A,$03
  JR Z,$CD8A
  LD HL,($CEBC)           ; Load HL from Grapple horizontal screen step (+1
                          ; Left->Right, -1 Right->Left)
  ADD HL,DE
  EX DE,HL
  DEC A
  LD ($CEBE),DE
  LD ($CED2),A
  LD A,($CECF)            ; Plot glyph ($CECF: $78 wire or $71/$72 pulse) and
                          ; paint colour ($CED0) for each rail cell
  CALL $CBDE              ; Call CBDE to plot single Grapple tile glyph A at
                          ; screen address DE and convert DE to attr addr
  LD A,($CED0)
  LD (DE),A
  LD DE,($CEBE)
  LD HL,($CEBC)           ; Load HL from Grapple horizontal screen step (+1
                          ; Left->Right, -1 Right->Left)
  ADD HL,DE
  EX DE,HL
  LD A,($CED2)
  DEC A
  JR NZ,$CD8A
; Propagate current signal colour D ($CED0) one column inward into (col + 1):
; type $02 (Splitter bar) fans out to BOTH row r-1 and row r+1; type $04
; (Inverter) flips active pulses to opponent colour ($CECE); type $07
; (Amplifier) ignores OFF ($10) so it LATCHES permanently ON once powered; all
; other cells copy D while preserving bit 7.
  LD HL,($CEBA)           ; Load HL from Grapple circuit matrix cell pointer
                          ; ($E700-$E7BF)
  INC HL                  ; Advance HL +2 bytes inward to next column (col +
                          ; 1); D = current signal colour ($CED0)
  INC HL
  LD A,($CED0)
  LD D,A
  LD A,(HL)
  INC HL
  CP $02                  ; Next cell is type $02 (1-to-2 Splitter bar) -> fan
                          ; signal D out to rows r-1 & r+1 ($CDC8)
  JR Z,$CDC8
  CP $04                  ; Next cell is type $04 (Inverter) -> flip active
                          ; signal to opponent colour ($CDDC)
  JR Z,$CDDC
  CP $07                  ; Next cell is type $07 (Amplifier) -> latch
                          ; permanently ON once powered ($CDE7)
  JR Z,$CDE7
  LD A,(HL)               ; Standard propagation: write signal D into (col+1)
                          ; byte 1 while preserving bit 7 blocker flag
  AND $80
  OR D
  LD (HL),A
  JR $CDED
  LD BC,$FFF8             ; 1-to-2 Splitter fan-out: write D into BOTH row r-1
                          ; (HL-8) and row r+1 (HL+16), preserving bit 7
  ADD HL,BC
  LD A,(HL)
  AND $80
  OR D
  LD (HL),A
  LD BC,$0010
  ADD HL,BC
  LD A,(HL)
  AND $80
  OR D
  LD (HL),A
  JR $CDED
  LD A,D                  ; Inverter: pass $10 (OFF) through, or flip any
                          ; active signal to opponent's colour ($CECE)
  CP $10
  JR Z,$CDE4
  LD A,($CECE)
  LD (HL),A
  JR $CDED
  LD A,D                  ; Amplifier latch: ignore $10 (OFF) so cell stays
                          ; permanently powered once triggered by a pulse!
  CP $10
  JR Z,$CDED
  LD (HL),A
; Advance +8 bytes to next row; after 12 rows rewind -94 bytes ($FFA2 = -96 +
; 2) to row 0 of the next column inward (col + 1). After finishing col 0, 1, 2,
; HL points to row 0 of central output column col 3.
  LD HL,($CEBA)           ; Load HL from Grapple circuit matrix cell pointer
                          ; ($E700-$E7BF)
  LD DE,$0008             ; Step +8 bytes down to next row; loop across all 12
                          ; rows ($CEB8 = 12..1)
  ADD HL,DE
  LD A,($CEB8)            ; Load A from Grapple board row loop counter (12 down
                          ; to 1, mapping to rows 0..11)
  DEC A
  JP NZ,$CD0F
  LD DE,$FFA2             ; Rewind -94 bytes ($FFA2 = -12*8 + 2) to row 0 of
                          ; next column inward (col + 1); loop col 0, 1, 2
  ADD HL,DE
  LD A,($CEB9)            ; Load A from Grapple column loop counter (inward
                          ; from inputs toward centre)
  DEC A
  JP NZ,$CD0A
; Central output column (col 3) & majority tally: walk all 12 rows alongside
; the 2-cell central target column at $58CF (+32 bytes/row), painting Yellow
; ($30) or Blue ($08) for powered outputs, accumulating KLP 2's net lead in
; $AFAD (+1 own / -1 opponent), and colouring the 2x2 majority box ($CF01 at
; $588F).
  LD ($AFAD),A            ; HL now points to row 0, central output col 3; clear
                          ; net balance $AFAD and point DE at central nodes
                          ; $58CF
  LD A,$0C
  INC HL
  LD DE,$58CF
  LD ($CEB8),A            ; Store A in Grapple board row loop counter (12 down
                          ; to 1, mapping to rows 0..11)
  EX DE,HL
  LD A,(DE)
  AND $7F
  CP $10                  ; If col 3 output is powered ($16 Yellow -> $30, $11
                          ; Blue -> $08), paint both central node cells at
                          ; (HL),(HL+1)
  JR Z,$CE26
  CP $16
  LD A,$30
  JR Z,$CE22
  LD A,$08
  LD (HL),A
  INC HL
  LD (HL),A
  DEC HL
  LD B,$01                ; Score central node: B = +1 if Yellow ($30) else -1
                          ; ($FF), negated if player chose Blue ($CEC8=1)
  LD A,(HL)
  CP $30
  JR Z,$CE2F
  LD B,$FF
  LD A,($CEC8)            ; Load A from Grapple player chosen side/colour
                          ; (0=Left/Yellow, 1=Right/Blue)
  AND A
  JR Z,$CE39
  LD A,B
  NEG
  LD B,A
  LD A,($AFAD)            ; Accumulate player's net central-node lead into
                          ; $AFAD (>0 winning, 0 tie, <0 losing)
  ADD A,B
  LD ($AFAD),A            ; Store A in grapple / part-selection state flag
  LD BC,$0020
  ADD HL,BC
  EX DE,HL
  LD BC,$0008
  ADD HL,BC
  LD A,($CEB8)            ; Load A from Grapple board row loop counter (12 down
                          ; to 1, mapping to rows 0..11)
  DEC A
  JR NZ,$CE0F
  LD A,($CEC8)            ; Set 2x2 majority box colour ($CF05 at $588F):
                          ; Yellow ($30) if Yellow leads, Blue ($08) if Blue
                          ; leads, Black ($00) if tied
  AND A
  LD A,($AFAD)            ; Load A from grapple / part-selection state flag
  JR Z,$CE5A
  NEG
  AND A
  JR Z,$CE65
  CP $80
  LD A,$30
  JR C,$CE65
  LD A,$08
  LD ($CF05),A
  LD HL,$CF01
  CALL $B5BC              ; Call B5BC to paint attribute rectangles from list
                          ; at HL
  RET

; Convert Spectrum screen bitmap address DE to attribute address
;
; Transforms display file high byte D (40-57) into the corresponding attribute
; RAM high byte (58-5A) using <code>D = ((D >> 3) & $0F) | $50</code>, leaving
; column/row bits in E unchanged.
;
;   DE Screen bitmap address ($4000-$57FF)
; O:DE Attribute RAM address ($5800-$5AFF)
  LD A,D                  ; Convert Spectrum display address D ($40-$57) to
                          ; attribute high byte ($58-$5A): ((D >> 3) & $0F) |
                          ; $50
  RRA
  RRA
  RRA
  AND $0F
  OR $50
  LD D,A
  RET

; Decrement 2-digit BCD Grapple countdown timer and print at $50A9
;
; Subtracts 1 from CEDB using DAA, unpacks both BCD digits via RLD into
; CEDD-CEDE prints the 2-digit timer on the bottom HUD at 50A9 and returns the
; remaining BCD count in A.
;
; O:A Remaining BCD countdown value ($00-$99)
  LD HL,$CEDB             ; Point HL at Grapple 2-digit BCD countdown timer
                          ; ($99 down to $00)
  LD A,(HL)
  AND A
  RET Z
  SUB $01                 ; Decrement BCD countdown timer ($CEDB) by 1 using
                          ; DAA and unpack both digits via RLD to $50A9
  DAA                     ; Decimal-adjust A for packed BCD score arithmetic
  LD (HL),A
  LD DE,$CEDD
  XOR A
  RLD
  LD (DE),A
  INC DE
  RLD
  LD (DE),A
  RLD
  LD HL,$CEDC
  LD DE,$50A9
  CALL $B1FB              ; Call B1FB to print custom-encoded string at DE
                          ; (saving line start)
  LD A,($CEDB)            ; Load A from Grapple 2-digit BCD countdown timer
                          ; ($99 down to $00)
  RET

; Display Grapple status word in HUD and play matching jingle
;
; Looks up status word index A in CEB3 (0=GRAPPLE, 1=DEADLOCK, 2=FAILED,
; 3=COMPLETE), displays it in the bottom-left HUD via B5EE, and plays tune A
; via B6E9.
;
; A Status/jingle index (0=GRAPPLE, 1=DEADLOCK, 2=FAILED, 3=COMPLETE)
  LD E,A
  LD ($CEB2),A            ; Store A in Grapple status banner / jingle index
                          ; (0=GRAPPLE, 1=DEADLOCK, 2=FAILED, 3=COMPLETE)
  LD D,$00
  LD HL,$CEB3             ; Look up HUD status word in $CEB3[A] ($09 GRAPPLE,
                          ; $1E DEADLOCK, $1F FAILED, $20 COMPLETE) & play
                          ; jingle A
  ADD HL,DE
  LD A,(HL)
  CALL $B5EE              ; Call B5EE to display status word A in bottom-left
                          ; HUD bar
  LD A,($CEB2)            ; Load A from Grapple status banner / jingle index
                          ; (0=GRAPPLE, 1=DEADLOCK, 2=FAILED, 3=COMPLETE)
  CALL $B6E9              ; Call B6E9 to play beeper music / jingle A
                          ; (0-5=jingles, 6=title theme at $EC00; Fire skips)
  RET

; Grapple minigame state variables, board templates and layouts
;
; 262 bytes of local state, pulse arrays, colour tables, and screen/attribute
; layouts for C700.
  DEFB $00,$09,$1E,$1F,$20,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$01,$00
  DEFB $01,$25,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$02,$00,$00,$02,$02,$21
  DEFB $58,$00,$02,$02,$3D,$58,$00,$FF
  DEFB $00,$01,$01,$0D,$C0,$58,$12,$01
  DEFB $00,$A0,$58,$16,$01,$0E,$BF,$58
  DEFB $12,$01,$00,$BF,$58,$11,$FF,$02
  DEFB $02,$8F,$58,$00,$FF,$25,$75,$76
  DEFB $77,$9B,$74,$78,$73,$73,$81,$6F
  DEFB $40,$82,$82,$40,$83,$8E,$40,$82
  DEFB $9D,$40,$84,$A2,$40,$99,$AE,$40
  DEFB $9A,$BB,$40,$9B,$C0,$40,$9B,$E0
  DEFB $40,$9B,$00,$48,$9B,$20,$48,$9B
  DEFB $40,$48,$9B,$60,$48,$9B,$80,$48
  DEFB $9B,$A0,$48,$9B,$C0,$48,$9B,$E0
  DEFB $48,$9B,$00,$50,$9B,$20,$50,$9C
  DEFB $42,$50,$9D,$4F,$50,$9C,$5D,$50
  DEFB $FF,$01,$0D,$A2,$58,$06,$1C,$01
  DEFB $42,$58,$17,$02,$0E,$8F,$58,$30
  DEFB $01,$0D,$BD,$58,$01,$02,$01,$CF
  DEFB $58,$08,$02,$01,$0F,$59,$08,$02
  DEFB $01,$4F,$59,$08,$02,$01,$8F,$59
  DEFB $08,$02,$01,$CF,$59,$08,$02,$01
  DEFB $0F,$5A,$08,$FF,$C1,$18,$0D,$91
  DEFB $CD,$FF,$BF,$3A,$43,$C0,$A7,$28
  DEFB $03,$CD,$9A,$C1,$3A,$B1,$AF,$A7
  DEFB $20,$08,$0E,$07,$3A,$08,$B0,$81
  DEFB $18,$03,$87,$C6,$21,$CD,$08,$BE
  DEFB $CD,$9A,$C1,$3A,$AE,$AF,$32,$AF
  DEFB $AF,$3A,$69,$AF,$A7,$20

; Computer Terminal & Droid Data Display encyclopedia
;
; Displays 'ACCESS GRANTED' and launches the interactive Droid Data Display
; encyclopedia and map viewer (D021).
;
; Run the static-noise transition, display KLP 2's unit header and 'ACCESS
; GRANTED', and enter the terminal menu.
  CALL $B68B              ; Call B68B to wait for all directional and fire
                          ; controls to be released
  LD A,$01
  CALL $B81F              ; Call B81F to run static-noise screen transition
                          ; effect
; This entry point is used by the routine at D021.
  CALL $B8FB              ; Call B8FB to draw blank framed screen with
                          ; QUAZATRON title logo
  LD HL,$D01B
  CALL $B5BC              ; Call B5BC to paint attribute rectangles from list
                          ; at HL
  LD DE,$4883
  CALL $B9D0              ; Call B9D0 to print full droid designation and class
                          ; name at DE
  LD DE,$48C8
  LD A,$32
  CALL $B1ED              ; Call B1ED to look up word in $77C0 dictionary
                          ; ("ACCESS GRANTED")
  CALL $B1FB              ; Call B1FB to print custom-encoded string at DE
                          ; (saving line start)
  LD A,$01
  LD ($AF7D),A            ; Store A in active entity animation timer (hi) /
                          ; frame index (lo)
  XOR A
  LD ($AF0F),A            ; Store A in sprite blitter base X high byte
  LD A,$08
  LD ($AF0E),A            ; Store A in sprite blitter base X pixel offset
                          ; (16-bit)
  LD ($AF10),A            ; Store A in sprite blitter base Y pixel offset
  LD A,$10
  LD ($AF17),A            ; Store A in sprite/buffer height in pixel rows
  DEC A
  LD ($AF16),A            ; Store A in sprite vertical clip limit (height - 1)
  LD HL,$E700             ; Point HL at Grapple circuit-board / terminal
                          ; scratch workspace ($E700)
  LD ($AF12),HL           ; Store HL in offscreen target buffer address
                          ; (16-bit)
  LD HL,$A403             ; Point HL at entity/droid/weapon/explosion sprite
                          ; pointer table ($A403)
  LD ($AFC2),HL           ; Store HL in active sprite pointer table ($9603
                          ; tiles or $A403 sprites)
  JR $D021                ; Jump to D021 (run Computer Terminal interactive
                          ; menu and encyclopedia browser)

; Terminal menu icon coordinates and attribute template
;
; 31 bytes defining terminal icon positions (D002) and attribute box (D01B).
  DEFB $06,$48,$27,$26,$59,$06,$0C,$48
  DEFB $28,$2C,$59,$04,$12,$48,$29,$32
  DEFB $59,$03,$18,$48,$2A,$38,$59,$02
  DEFB $FF,$1C,$02,$22,$59,$00,$FF

; Terminal main interactive menu and encyclopedia browser
;
; Renders terminal menu icons, component specs, and multi-line encyclopedia
; descriptions from 73B9.
;
; Draw the terminal menu icons and run the interactive Droid Data Display
; encyclopedia browser.
  LD HL,$D002
  LD ($AF01),HL           ; Store HL in general scratch pointer (terminal/map
                          ; tables)
  LD A,($AFAB)            ; Load A from terminal selected menu option
  LD ($AFAC),A            ; Store A in terminal/map loop index
  CALL $C044              ; Call C044 to pre-fill offscreen isometric buffer
                          ; with $FF (solid ink)
  LD HL,($AF01)           ; Load HL from general scratch pointer (terminal/map
                          ; tables)
  LD A,(HL)
  CP $FF
  JR Z,$D07B
  LD ($AF14),A            ; Store A in blitter destination screen column (0-31)
  INC HL
  LD A,(HL)
  LD ($AF15),A            ; Store A in blitter destination pixel Y (0-151)
  INC HL
  LD A,(HL)
  INC HL
  LD ($AF01),HL           ; Store HL in general scratch pointer (terminal/map
                          ; tables)
  CALL $B4F1              ; Call B4F1 to look up sprite pointer A in active
                          ; table ($AFC2)
  LD E,(HL)
  INC HL
  LD D,(HL)
  EX DE,HL
  CALL $B07D              ; Call B07D to plot strip-encoded sprite into
                          ; offscreen buffer
  CALL $B424              ; Call B424 to blit clipped 4-column dirty rectangle
                          ; to screen RAM
  LD HL,($AF01)           ; Load HL from general scratch pointer (terminal/map
                          ; tables)
  LD E,(HL)
  INC HL
  LD D,(HL)
  INC HL
  LD C,(HL)
  INC HL
  LD ($AF01),HL           ; Store HL in general scratch pointer (terminal/map
                          ; tables)
  LD A,($AFAC)            ; Load A from terminal/map loop index
  DEC A
  LD ($AFAC),A            ; Store A in terminal/map loop index
  CP $FF
  JR NZ,$D06C
  LD C,$78
  LD A,C
  LD B,$02
  LD HL,$001F
  EX DE,HL
  LD (HL),A
  INC L
  LD (HL),A
  ADD HL,DE
  DJNZ $D073
  JR $D02D
  CALL $B68B              ; Call B68B to wait for all directional and fire
                          ; controls to be released
  CALL $B6AA              ; Call B6AA to poll controls and check Pause ('H')
                          ; key
  LD A,($AFCE)            ; Load A from signed vertical input delta (-1, 0, +1)
  LD C,A
  LD A,($AFCD)            ; Load A from signed horizontal input delta (-1, 0,
                          ; +1)
  ADD A,C
  JR NZ,$D0A9
  LD A,($AFCA)            ; Load A from edge-triggered Fire button flag (1 =
                          ; pressed this frame)
  AND A
  JR Z,$D07E
  LD A,($AFAB)            ; Load A from terminal selected menu option
  AND A
  JR Z,$D0A2
  CP $01
  JR Z,$D0C5
  CP $02
  JR Z,$D0B6
  JP $D1FA
  CALL $C05A              ; Call C05A to blit offscreen isometric viewport
                          ; ($8300) to screen ($4000) and update attributes
  CALL $B68B              ; Call B68B to wait for all directional and fire
                          ; controls to be released
  RET
  LD C,A
  LD A,($AFAB)            ; Load A from terminal selected menu option
  ADD A,C
  AND $03
  LD ($AFAB),A            ; Store A in terminal selected menu option
  JP $D021
  CALL $D452              ; Call D452 to draw 8-level city map and lift shaft
                          ; schematic
  CALL $B6AA              ; Call B6AA to poll controls and check Pause ('H')
                          ; key
  LD A,($AFCA)            ; Load A from edge-triggered Fire button flag (1 =
                          ; pressed this frame)
  AND A
  JR Z,$D0B9
  JP $CFC0
  LD A,$FF
  CALL $B2C9              ; Call B2C9 to fill top 19 viewport bitmap rows with
                          ; A
  LD A,$20
  CALL $B2E7              ; Call B2E7 to fill top 19 viewport attribute rows
                          ; with A
  LD HL,$A403             ; Point HL at entity/droid/weapon/explosion sprite
                          ; pointer table ($A403)
  LD ($AFC2),HL           ; Store HL in active sprite pointer table ($9603
                          ; tiles or $A403 sprites)
  XOR A
  LD ($AF0F),A            ; Store A in sprite blitter base X high byte
  LD HL,$E700             ; Point HL at Grapple circuit-board / terminal
                          ; scratch workspace ($E700)
  LD ($AF12),HL           ; Store HL in offscreen target buffer address
                          ; (16-bit)
  LD A,$01
  LD ($AF7D),A            ; Store A in active entity animation timer (hi) /
                          ; frame index (lo)
  XOR A
  LD ($AF15),A            ; Store A in blitter destination pixel Y (0-151)
  LD A,$98
  LD ($AF17),A            ; Store A in sprite/buffer height in pixel rows
  DEC A
  LD ($AF16),A            ; Store A in sprite vertical clip limit (height - 1)
  ADD A,$20
  LD ($AF2E),A            ; Store A in viewport bottom Y pixel clip boundary
  LD A,$23
  LD ($AF6C),A            ; Store A in current diagonal scan isometric X
                          ; coordinate
  LD ($AF6A),A            ; Store A in column base isometric X coordinate
  LD A,$DF
  LD ($AF6D),A            ; Store A in current diagonal scan isometric Y
                          ; coordinate
  LD ($AF6B),A            ; Store A in column base isometric Y coordinate
  XOR A
  LD ($AF14),A            ; Store A in blitter destination screen column (0-31)
  LD HL,($AF12)           ; Load HL from offscreen target buffer address
                          ; (16-bit)
  CALL $C044              ; Call C044 to pre-fill offscreen isometric buffer
                          ; with $FF (solid ink)
  XOR A
  LD ($AF0E),A            ; Store A in sprite blitter base X pixel offset
                          ; (16-bit)
  LD A,$FF
  LD ($AFAF),A            ; Store A in previous tile height along isometric
                          ; column ($FF=void)
  LD HL,$0018
  LD ($AF29),HL           ; Store HL in current isometric column vertical Y
                          ; cursor (16-bit)
  LD A,($AF6C)            ; Load A from current diagonal scan isometric X
                          ; coordinate
  LD E,A
  CP $40
  LD A,($AF6D)            ; Load A from current diagonal scan isometric Y
                          ; coordinate
  LD D,A
  JR NC,$D12F
  CP $40
  JR C,$D143
  LD A,($AFAF)            ; Load A from previous tile height along isometric
                          ; column ($FF=void)
  CP $FF
  JR Z,$D13D
  INC A
  CALL $D501              ; Call D501 to plot vertical column of mini-tiles in
                          ; terminal/map preview
  JP $D1CA
  CALL $D51B              ; Call D51B to advance mini-tile Y coordinate ($AF29)
                          ; by 4 pixels
  JP $D1B7
  RRA
  RRA
  RL E
  RL E
  RRA
  RR E
  RRA
  RR E
  RRA
  RR E
  RRA
  RR E
  AND $01
  LD D,A
  LD HL,($AFB4)           ; Load HL from pointer to active 256-byte level map
                          ; ($61C5 + lvl*256)
  ADD HL,DE
  LD A,(HL)
  RRA
  RRA
  RRA
  RRA
  AND $0F
  LD ($AFAE),A            ; Store A in current isometric tile effective height
  LD C,A
  LD A,(HL)
  AND $0F
  LD ($AFB1),A            ; Store A in current tile feature type (0-6)
  CP $02
  JR Z,$D175
  CP $01
  JR NZ,$D17A
  DEC C
  LD A,C
  LD ($AFAE),A            ; Store A in current isometric tile effective height
  LD A,($AFAF)            ; Load A from previous tile height along isometric
                          ; column ($FF=void)
  CP $FF
  JR NZ,$D193
  LD A,($AFAE)            ; Load A from current isometric tile effective height
  ADD A,A
  LD E,A
  LD D,$00
  AND A
  LD HL,($AF29)           ; Load HL from current isometric column vertical Y
                          ; cursor (16-bit)
  SBC HL,DE
  LD ($AF29),HL           ; Store HL in current isometric column vertical Y
                          ; cursor (16-bit)
  JR $D197
  SUB C
  CALL $D501              ; Call D501 to plot vertical column of mini-tiles in
                          ; terminal/map preview
  LD A,($AFB1)            ; Load A from current tile feature type (0-6)
  ADD A,A
  ADD A,$1B
  CP $27
  JR Z,$D1A9
  CP $25
  JR NZ,$D1AB
  LD A,$1B
  JR $D1AB
  LD A,$25
  CALL $BE08              ; Call BE08 to plot isometric architectural half-tile
                          ; sprite at current column Y
  CALL $D51B              ; Call D51B to advance mini-tile Y coordinate ($AF29)
                          ; by 4 pixels
  LD A,($AFAE)            ; Load A from current isometric tile effective height
  LD ($AFAF),A            ; Store A in previous tile height along isometric
                          ; column ($FF=void)
  LD A,($AF6D)            ; Load A from current diagonal scan isometric Y
                          ; coordinate
  ADD A,$02
  LD ($AF6D),A            ; Store A in current diagonal scan isometric Y
                          ; coordinate
  LD A,($AF6C)            ; Load A from current diagonal scan isometric X
                          ; coordinate
  SUB $02
  LD ($AF6C),A            ; Store A in current diagonal scan isometric X
                          ; coordinate
  JP $D11F
  CALL $B424              ; Call B424 to blit clipped 4-column dirty rectangle
                          ; to screen RAM
  LD A,($AF6B)            ; Load A from column base isometric Y coordinate
  ADD A,$02
  LD ($AF6B),A            ; Store A in column base isometric Y coordinate
  LD ($AF6D),A            ; Store A in current diagonal scan isometric Y
                          ; coordinate
  LD A,($AF6A)            ; Load A from column base isometric X coordinate
  ADD A,$02
  LD ($AF6A),A            ; Store A in column base isometric X coordinate
  LD ($AF6C),A            ; Store A in current diagonal scan isometric X
                          ; coordinate
  LD A,($AF0E)            ; Load A from sprite blitter base X pixel offset
                          ; (16-bit)
  ADD A,$08
  CP $20
  JP C,$D111
  LD A,($AF14)            ; Load A from blitter destination screen column
                          ; (0-31)
  ADD A,$04
  CP $1D
  JP C,$D107
  JP $D0B9
  LD HL,$AF87             ; Point HL at KLP 2 installed Drive byte (hi nibble =
                          ; tier 0-7)
  LD DE,$AF82             ; Point DE at inspected/defeated droid Drive
                          ; component byte
  LD BC,$0004
  LDIR
  CALL $BAFB              ; Call BAFB to display droid component specification
                          ; screen
  LD HL,($61B2)           ; Load HL from master pointer to 34 droid component
                          ; loadouts ($6C00)
  LD DE,$0004
  ADD HL,DE
  LD ($AF01),HL           ; Store HL in general scratch pointer (terminal/map
                          ; tables)
  XOR A
  LD ($AF76),A            ; Store A in active entity type ID ($7F=KLP 2,
                          ; 1-32=enemy droid, >=$30=projectile)
  CALL $B6AA              ; Call B6AA to poll controls and check Pause ('H')
                          ; key
  LD A,($AFCA)            ; Load A from edge-triggered Fire button flag (1 =
                          ; pressed this frame)
  AND A
  JP NZ,$D258
  LD A,($AFCD)            ; Load A from signed horizontal input delta (-1, 0,
                          ; +1)
  LD B,A
  LD A,($AFCE)            ; Load A from signed vertical input delta (-1, 0, +1)
  OR B
  JR Z,$D216
  LD HL,($AF01)           ; Load HL from general scratch pointer (terminal/map
                          ; tables)
  LD BC,$0004
  LD DE,$AF82             ; Point DE at inspected/defeated droid Drive
                          ; component byte
  LDIR
  LD ($AF01),HL           ; Store HL in general scratch pointer (terminal/map
                          ; tables)
  LD A,($AF84)            ; Load A from inspected/defeated droid Power
                          ; component byte
  AND $0F
  LD B,A
  LD A,($AF89)            ; Load A from KLP 2 installed Power byte (hi nibble =
                          ; tier 0-7)
  AND $0F
  CP B
  JR C,$D258
  LD HL,$AF76             ; Point HL at active entity type ID ($7F=KLP 2,
                          ; 1-32=enemy droid, >=$30=projectile)
  INC (HL)
  LD A,(HL)
  CP $21
  JR NC,$D258
  CALL $BAFB              ; Call BAFB to display droid component specification
                          ; screen
  CALL $B68B              ; Call B68B to wait for all directional and fire
                          ; controls to be released
  JP $D216
  LD HL,$D337
  CALL $B5BC              ; Call B5BC to paint attribute rectangles from list
                          ; at HL
  LD HL,($61BA)           ; Load HL from master pointer to 40 droid component
                          ; stat records ($6D59)
  INC HL
  INC HL
  LD A,(HL)
  CP $FF
  JP Z,$D321
  LD B,A
  LD A,($AF89)            ; Load A from KLP 2 installed Power byte (hi nibble =
                          ; tier 0-7)
  AND $07
  CP B
  JR NC,$D276
  INC HL
  INC HL
  JR $D261
  INC HL
  LD ($AF01),HL           ; Store HL in general scratch pointer (terminal/map
                          ; tables)
  LD HL,$D337
  CALL $B5BC              ; Call B5BC to paint attribute rectangles from list
                          ; at HL
  XOR A
  CALL $B2C9              ; Call B2C9 to fill top 19 viewport bitmap rows with
                          ; A
  CALL $B7B8              ; Call B7B8 to draw outer blue circuit-board border
  LD HL,$D34C
  CALL $B297              ; Call B297 to batch-print list of positioned
                          ; strings/sentences at HL
  LD DE,$40F2
  LD ($B00E),DE           ; Store DE in current display file address in text
                          ; printer (16-bit)
  LD HL,($AF01)           ; Load HL from general scratch pointer (terminal/map
                          ; tables)
  LD A,L
  ADD A,A
  ADD A,A
  LD E,A
  LD D,$04
  LD A,$04
  LD ($AF06),A            ; Store A in general loop / height counter
  LD HL,$D32C
  LD B,$0B
  LD A,(DE)
  INC DE
  AND $3F
  ADD A,$29
  LD (HL),A
  INC HL
  DJNZ $D2A7
  LD ($D329),DE
  LD HL,$D32B
  LD DE,($B00E)           ; Load DE from current display file address in text
                          ; printer (16-bit)
  CALL $B1FB              ; Call B1FB to print custom-encoded string at DE
                          ; (saving line start)
  LD A,$15
  ADD A,E
  LD E,A
  JR NC,$D2C9
  LD A,D
  ADD A,$08
  LD D,A
  LD ($B00E),DE           ; Store DE in current display file address in text
                          ; printer (16-bit)
  LD DE,($D329)
  LD A,($AF06)            ; Load A from general loop / height counter
  DEC A
  JR NZ,$D29F
  LD HL,($AF01)           ; Load HL from general scratch pointer (terminal/map
                          ; tables)
  LD A,(HL)
  LD ($AF06),A            ; Store A in general loop / height counter
  LD DE,$4067
  CALL $B265              ; Call B265 to print word-indexed sentence from $73B9
                          ; at DE
  LD A,($AF06)            ; Load A from general loop / height counter
  INC A
  LD DE,$40A2
  CALL $B265              ; Call B265 to print word-indexed sentence from $73B9
                          ; at DE
  LD A,($AF06)            ; Load A from general loop / height counter
  ADD A,$02
  LD DE,$40E2
  CALL $B265              ; Call B265 to print word-indexed sentence from $73B9
                          ; at DE
  LD A,($AF06)            ; Load A from general loop / height counter
  ADD A,$03
  LD DE,$4882
  CALL $B265              ; Call B265 to print word-indexed sentence from $73B9
                          ; at DE
  CALL $B68B              ; Call B68B to wait for all directional and fire
                          ; controls to be released
  CALL $B6AA              ; Call B6AA to poll controls and check Pause ('H')
                          ; key
  LD A,($AFCA)            ; Load A from edge-triggered Fire button flag (1 =
                          ; pressed this frame)
  AND A
  JR NZ,$D321
  LD A,($AFCD)            ; Load A from signed horizontal input delta (-1, 0,
                          ; +1)
  LD B,A
  LD A,($AFCE)            ; Load A from signed vertical input delta (-1, 0, +1)
  OR B
  JR Z,$D307
  LD HL,($AF01)           ; Load HL from general scratch pointer (terminal/map
                          ; tables)
  INC HL
  JP $D261
  LD A,$7F
  LD ($AF76),A            ; Store A in active entity type ID ($7F=KLP 2,
                          ; 1-32=enemy droid, >=$30=projectile)
  JP $CFC0

; Terminal browser local state and layout tables
;
; 45 bytes of local pointers, menu labels, and coordinate tables for D021.
  DEFB $00,$00,$0B,$43,$4F,$4C,$29,$00
  DEFB $90,$70,$00,$02,$4C,$44,$1C,$0F
  DEFB $42,$58,$05,$1C,$01,$62,$58,$07
  DEFB $12,$03,$A2,$58,$06,$0B,$04,$F2
  DEFB $58,$0F,$FF,$2A,$62,$40,$2C,$42
  DEFB $48,$2D,$B5,$40,$FF

; Inter-level Lift controller and level transfer
;
; Displays the city schematic (D452), matches KLP 2's tile against the 21-entry
; lift table (6C88), animates lift travel with SFX 0E/0F and transfers KLP 2 to
; the chosen level.
;
; Draw the 8-level city schematic and locate KLP 2's current (level, tile X,
; tile Y) in the 21-entry lift table ($6C88).
  CALL $B68B              ; Call B68B to wait for all directional and fire
                          ; controls to be released
  LD A,($AF0B)            ; Load A from current city level (0-7)
  LD ($B04C),A            ; Store A in level number saved before entering lift
                          ; schematic
  CALL $D452              ; Call D452 to draw 8-level city map and lift shaft
                          ; schematic
  LD HL,($61B4)           ; Load HL from master pointer to 21 inter-level lifts
                          ; ($6C88)
  LD A,($AF8C)            ; Load A from KLP 2 world X coordinate
  AND $F0
  LD D,A
  LD A,($AF8D)            ; Load A from KLP 2 world Y coordinate
  AND $F0
  LD E,A
  LD A,($AF0B)            ; Load A from current city level (0-7)
  LD B,A
  LD A,(HL)
  INC HL
  CP $FF
  RET Z
  CP B
  JR NZ,$D388
  LD A,(HL)
  CP D
  JR NZ,$D388
  INC HL
  LD A,(HL)
  CP E
  JR Z,$D38F
  JR $D389
  INC HL
  INC HL
  INC HL
  INC HL
  INC HL
  JR $D375
  INC HL
  LD A,(HL)
  LD ($AF22),A            ; Store A in active lift shaft index (0-7)
  LD ($AF23),HL           ; Store HL in pointer to active lift entry in $6C88
                          ; (16-bit)
  LD HL,($61B8)           ; Load HL from master pointer to 8 lift shaft
                          ; schematic entries ($6D30)
  LD E,A
  LD D,$00
  ADD A,A
  ADD A,A
  ADD A,E
  LD E,A
  ADD HL,DE
  LD A,(HL)
  AND $1F
  LD B,A
  LD HL,($61B6)           ; Load HL from master pointer to 8 level map
                          ; schematic entries ($6D07)
  LD A,($AF0B)            ; Load A from current city level (0-7)
  LD E,A
  ADD A,A
  ADD A,A
  ADD A,E
  ADD A,$03
  LD E,A
  ADD HL,DE
  LD A,(HL)
  INC HL
  LD H,(HL)
  AND $E0
  OR B
  LD L,A
  LD ($B04A),HL           ; Store HL in attribute address of flashing lift
                          ; schematic cursor (16-bit)
  LD A,(HL)
  LD ($B049),A            ; Store A in saved attribute byte under lift
                          ; schematic cursor
  LD (HL),$47
; Interactive lift shaft loop: wait for Up/Down to ride to an adjacent level
; (animating the flashing white cursor with SFX $0E/$0F) or Fire to exit onto
; the selected level.
  LD A,($AFCA)            ; Load A from edge-triggered Fire button flag (1 =
                          ; pressed this frame)
  AND A
  JP NZ,$D451
  LD A,($AFCD)            ; Load A from signed horizontal input delta (-1, 0,
                          ; +1)
  LD C,A
  LD A,($AFCE)            ; Load A from signed vertical input delta (-1, 0, +1)
  SUB C
  JR NZ,$D3DA
  CALL $B6AA              ; Call B6AA to poll controls and check Pause ('H')
                          ; key
  JR $D3C4
  LD HL,($AF23)           ; Load HL from pointer to active lift entry in $6C88
                          ; (16-bit)
  INC HL
  LD DE,$FFE0
  CP $80
  LD C,$0E                ; Play ascending ($0E) or descending ($0F) lift step
                          ; tone
  JR NC,$D3ED
  LD C,$0F
  LD DE,$0020
  INC HL
  LD A,(HL)
  AND A
  JR Z,$D44B
  LD B,A
  LD A,C
  LD ($B060),A            ; Request sound effect ID in A via B060
  LD HL,($B04A)           ; Load HL from attribute address of flashing lift
                          ; schematic cursor (16-bit)
  LD A,($B049)            ; Load A from saved attribute byte under lift
                          ; schematic cursor
  LD (HL),A
  ADD HL,DE
  LD A,(HL)
  LD ($B049),A            ; Store A in saved attribute byte under lift
                          ; schematic cursor
  LD (HL),$47
  LD ($B04A),HL           ; Store HL in attribute address of flashing lift
                          ; schematic cursor (16-bit)
  LD HL,$8000
  DEC L
  JR NZ,$D40A
  DEC H
  JR NZ,$D40A
  DJNZ $D3F6
  LD A,D
  LD DE,$0006
  AND A
  JR Z,$D41C
  LD DE,$FFFA
  LD HL,($AF23)           ; Load HL from pointer to active lift entry in $6C88
                          ; (16-bit)
  ADD HL,DE
  LD ($AF23),HL           ; Store HL in pointer to active lift entry in $6C88
                          ; (16-bit)
  DEC HL
  DEC HL
  DEC HL
  LD A,(HL)               ; Update active level ($AF0B) and landing coordinates
                          ; ($AF1E-$AF21)
  LD ($AF0B),A            ; Store A in current city level (0-7)
  INC HL
  LD A,(HL)
  ADD A,$08
  LD ($AF20),A            ; Store A in KLP 2 level spawn world X
  RRA
  RRA
  AND $3C
  LD ($AF1E),A            ; Store A in KLP 2 level spawn camera X
  INC HL
  LD A,(HL)
  ADD A,$08
  LD ($AF21),A            ; Store A in KLP 2 level spawn world Y
  RRA
  RRA
  AND $3C
  SUB $1C
  LD ($AF1F),A            ; Store A in KLP 2 level spawn camera Y
  CALL $D45F              ; Call D45F to draw 8 level bars on schematic
                          ; (intended to highlight active levels red with
                          ; Detector; bugged at $D498)
  CALL $B68B              ; Call B68B to wait for all directional and fire
                          ; controls to be released
  JP $D3C4
  RET

; Draw 8-level city map and lift shaft schematic
;
; Draws the 8 horizontal level bars (6D07) and 8 vertical cyan lift shafts
; (6D30). Each 8-cell level bar is coloured white (07) for KLP 2's current
; level (AF0B), yellow (06) when cleared or without a Detector, and is intended
; to be coloured bright red (42) for active levels when a Detector (AF8A bit 7)
; is fitted. However, a bug at D498 loads <code>HL = $60EE</code> (unused
; zeroed RAM between the BASIC loader and the Z80 stack) instead of 8078 (the
; actual 8-byte remaining-droids-per-level array updated by DF6C, D971, and
; E3DA), so active levels are never highlighted in red in the retail release.
;
; Clear top 19 viewport rows to magenta-on-black ink ($03) and solid bitmap
; ($FF), then draw the blue circuit-board border ($B7B8).
  LD A,$03                ; Attribute $03 = magenta ink on black paper (initial
                          ; viewport fill)
  CALL $B2E7              ; Call B2E7 to fill top 19 viewport attribute rows
                          ; with A
  LD A,$FF                ; Bitmap $FF = solid filled pixels before drawing
                          ; schematic cutouts
  CALL $B2C9              ; Call B2C9 to fill top 19 viewport bitmap rows with
                          ; A
  CALL $B7B8              ; Call B7B8 to draw outer blue circuit-board border
; This entry point is used by the routine at D356.
  LD HL,($61B6)           ; Load HL from master pointer to 8 level map
                          ; schematic entries ($6D07)
  XOR A
  LD ($AFAC),A            ; Store A in terminal/map loop index
; Loop over the 8 horizontal level bars in $6D07 (each 5-byte entry = UI string
; ID, screen bitmap addr, attribute addr; terminated by $FF).
  LD A,(HL)
  CP $FF                  ; End of $6D07 level-bar table ($FF terminator) ->
                          ; draw lift shafts ($D4B7)
  JR Z,$D4B7
  INC HL
  LD E,(HL)               ; DE = screen bitmap destination for this level bar
  INC HL
  LD D,(HL)
  INC HL
  LD ($AF01),HL           ; Store HL in general scratch pointer (terminal/map
                          ; tables)
  CALL $B1E6              ; Call B1E6 to look up UI tile string in $69C5 table
  CALL $B1FB              ; Call B1FB to print custom-encoded string at DE
                          ; (saving line start)
  LD HL,($AF01)           ; Load HL from general scratch pointer (terminal/map
                          ; tables)
  LD E,(HL)               ; DE = screen attribute address for this level bar's
                          ; 8 character cells
  INC HL
  LD D,(HL)
  INC HL
  LD ($AF01),HL           ; Store HL in general scratch pointer (terminal/map
                          ; tables)
; Choose the 8-cell attribute colour for level C (0-7): white ($07) for KLP 2's
; current level ($AF0B), bright red ($42) for active levels when a Detector is
; fitted ($AF8A bit 7), or yellow ($06) otherwise.
  LD A,($AFAC)            ; Load A from terminal/map loop index
  LD C,A                  ; C = current level index (0..7); increment $AFAC for
                          ; next iteration
  INC A
  LD ($AFAC),A            ; Store A in terminal/map loop index
  LD A,($AF0B)            ; Load A from current city level (0-7)
  CP C                    ; Is this level C equal to KLP 2's current level
                          ; ($AF0B)?
  JR Z,$D4AA              ; Yes -> highlight current level bar in white ($07 at
                          ; $D4AA)
; BUG (Detector map highlight broken): When bit 7 of $AF8A (Detector, Device
; byte $81) is set, $D498 loads HL = $60EE instead of $8078 (the real 8-byte
; remaining-droids-per-level array initialised at $DF6C, decremented at $D971,
; and summed at $E3DA). Addresses $60EE-$60F5 lie in the unused zero-filled RAM
; gap ($5D33-$6170) between the BASIC loader/variables and the Z80 stack below
; RAMTOP ($61A8, CLEAR 25000). Nothing in Quazatron ever writes to $60EE-$60F5,
; so (HL) is always 0 and active levels are never highlighted in red unless
; patched with POKE 54425,120 : POKE 54426,128.
  LD A,($AF8A)            ; Load A from KLP 2 installed Device byte (bits 0-2 =
                          ; tier; bit 4=Ram, bit 5=Laser Shield, bit
                          ; 6=Disruptor Shield, bit 7=Detector)
  AND $80                 ; Test bit 7 ($80) of KLP 2's Device byte = Detector
                          ; installed (Device $81)
  JR Z,$D4A6              ; No Detector installed -> paint level bar yellow
                          ; ($06 at $D4A6)
  LD HL,$60EE             ; BUG: loads $60EE (unused zeroed RAM!) instead of
                          ; $8078 (remaining droids per level)
  LD B,$00
  ADD HL,BC               ; HL = $60EE + level C ($60EE-$60F5; always $00 on a
                          ; 48K Spectrum!)
  LD A,(HL)               ; Read supposed remaining-droid count for level C
                          ; (always 0 due to $60EE bug)
  AND A                   ; Test whether any active droids remain on level C
  JR Z,$D4A6              ; Zero (always taken unless $60EE+C is non-zero) ->
                          ; paint bar yellow ($06)
  LD A,$42                ; Non-zero -> attribute $42 = BRIGHT red ink on black
                          ; paper (active level)
  JR $D4AC
  LD A,$06                ; Attribute $06 = yellow ink on black paper (cleared
                          ; level or no Detector)
  JR $D4AC
  LD A,$07                ; Attribute $07 = white ink on black paper (KLP 2's
                          ; current level)
  LD B,$08                ; Paint all 8 horizontal attribute cells of the level
                          ; bar with A
  LD (DE),A
  INC DE
  DJNZ $D4AE
  LD HL,($AF01)           ; Load HL from general scratch pointer (terminal/map
                          ; tables)
  JR $D466
; Draw the 8 vertical lift shafts from $6D30 (each 5-byte entry = screen bitmap
; addr, height in char rows, attribute addr): paint cyan ($05) down the shaft
; attributes and stamp the 1-cell shaft glyph ($D4FE) down each row.
  LD HL,($61B8)           ; Load HL from master pointer to 8 lift shaft
                          ; schematic entries ($6D30)
  LD A,(HL)
  CP $FF                  ; End of $6D30 lift-shaft table ($FF terminator) ->
                          ; return ($D500)
  JR Z,$D500
  LD E,(HL)               ; DE = top screen bitmap address of this vertical
                          ; lift shaft
  INC HL
  LD D,(HL)
  INC HL
  LD A,(HL)               ; Save shaft height (in character rows) into $AF06
  LD ($AF06),A            ; Store A in general loop / height counter
  INC HL
  LD C,(HL)               ; BC = top screen attribute address of this vertical
                          ; lift shaft
  INC HL
  LD B,(HL)
  INC HL
  LD ($AF01),HL           ; Store HL in general scratch pointer (terminal/map
                          ; tables)
  LD A,($AF06)            ; Load A from general loop / height counter
  LD H,B
  LD L,C
  LD B,A
  LD A,$05                ; Attribute $05 = cyan ink on black paper for each
                          ; vertical shaft cell
  LD (HL),A
  LD A,B
  LD BC,$0020             ; Step attribute pointer HL down 1 character row (+32
                          ; bytes)
  ADD HL,BC
  LD B,A
  DJNZ $D4D5
  LD HL,$D4FE             ; HL = 1-glyph lift shaft template ($D4FE: len 1,
                          ; tile $27)
  CALL $B1FB              ; Call B1FB to print custom-encoded string at DE
                          ; (saving line start)
  LD A,E                  ; Advance bitmap pointer DE down 1 character row (+31
                          ; after $B1FB's +1)
  ADD A,$1F
  LD E,A
  JR NC,$D4F0
  LD A,D
  ADD A,$08
  LD D,A
  LD A,($AF06)            ; Load A from general loop / height counter
  DEC A
  LD ($AF06),A            ; Store A in general loop / height counter
  JR NZ,$D4E0
  LD HL,($AF01)           ; Load HL from general scratch pointer (terminal/map
                          ; tables)
  JR $D4BA

; Schematic lift-shaft glyph template
;
; 2-byte glyph template ($01, $27) for D452.
  DEFB $01,$27,$C9

; Plot schematic/terminal mini-tile column
;
; Plots A vertically stacked mini-tiles.
  AND A
  JR Z,$D51A
  LD ($AF07),A            ; Store A in vertical cliff wall stack counter
  LD A,$19
  CALL $BE08              ; Call BE08 to plot isometric architectural half-tile
                          ; sprite at current column Y
  LD HL,($AF29)           ; Load HL from current isometric column vertical Y
                          ; cursor (16-bit)
  INC HL
  INC HL
  LD ($AF29),HL           ; Store HL in current isometric column vertical Y
                          ; cursor (16-bit)
  LD A,($AF07)            ; Load A from vertical cliff wall stack counter
  DEC A
  JR NZ,$D504
  RET

; Advance mini-tile Y coordinate by 4 pixels
;
; Adds 4 to AF29.
  LD HL,($AF29)           ; Load HL from current isometric column vertical Y
                          ; cursor (16-bit)
  LD DE,$0004
  ADD HL,DE
  LD ($AF29),HL           ; Store HL in current isometric column vertical Y
                          ; cursor (16-bit)
  RET

; Spawn projectile or explosion effect entity
;
; Appends a new projectile or explosion into A000 at (B012) and triggers
; weapon/explosion SFX.
  LD HL,($B012)           ; Load HL from current tail pointer of active entity
                          ; table $A000 (16-bit)
  LD (HL),A
  LD ($AF06),A            ; Store A in general loop / height counter
  AND $07
  INC A
  LD ($B060),A            ; Request sound effect ID in A via B060
  INC HL
  LD DE,$AF77             ; Point DE at active entity world X coordinate
  LD A,(DE)
  LD (HL),A
  INC HL
  INC DE
  LD A,(DE)
  LD (HL),A
  INC HL
  INC DE
  LD A,(DE)
  OR $80
  ADD A,$04
  LD (HL),A
  INC HL
  LD (HL),$00
  INC HL
  LD (HL),C
  INC HL
  LD (HL),B
  INC HL
  LD (HL),$D0
  LD A,($AF06)            ; Load A from general loop / height counter
  CP $40
  JR NC,$D558
  LD (HL),$F0
  INC HL
  AND $07
  LD D,A
  ADD A,A
  ADD A,A
  ADD A,A
  LD (HL),A
  INC HL
  LD A,D
  DEC A
  CP $02
  JR NC,$D57B
  ADD A,A
  ADD A,A
  LD E,A
  LD A,B
  AND A
  JR Z,$D578
  INC E
  LD A,C
  AND A
  JR Z,$D578
  INC E
  CP B
  JR NZ,$D578
  INC E
  LD C,E
  JR $D57E
  ADD A,$06
  LD C,A
  LD B,$00
  EX DE,HL
  LD HL,$D598
  ADD HL,BC
  ADD HL,BC
  ADD HL,BC
  LD BC,$0003
  LDIR
  LD A,$FF
  LD (DE),A
  LD ($B012),DE           ; Store DE in current tail pointer of active entity
                          ; table $A000 (16-bit)
  LD HL,$AF09             ; Point HL at active dirty-rectangle / entity counter
  INC (HL)
  RET

; Weapon projectile sprite & velocity lookup table
;
; 35 bytes mapping weapon tiers and firing angles to sprite pointers in A403.
  DEFB $67,$A4,$01,$6B,$A4,$01,$6F,$A4
  DEFB $01,$73,$A4,$01,$77,$A4,$01,$7B
  DEFB $A4,$01,$7F,$A4,$01,$83,$A4,$01
  DEFB $87,$A4,$02,$8D,$A4,$02,$00,$95
  DEFB $00,$00,$00

; Main active entity update loop (KLP 2, enemy droids, AI & combat)
;
; Walks A000 handling player input, weapon firing, enemy AI, combat damage
; (DE42), droid explosions (10-50 pts + SFX 11), and Grapple initiation (C700).
;
; Poll controls & Pause ('H'), reset the Z-sorted render list ($A320), and
; iterate through all active entities in $A000 (KLP 2, enemy droids,
; projectiles, explosions).
  CALL $B6AA              ; Call B6AA to poll controls and check Pause ('H')
                          ; key
  LD HL,$A320             ; Point HL at Z-sorted isometric sprite render list
                          ; ($A320)
  LD ($AFC0),HL           ; Store HL in current tail pointer of $A320 Z-sorted
                          ; render list (16-bit)
  LD (HL),$FF
  LD HL,$A000             ; Point HL at active droid and projectile entity
                          ; table ($A000)
; This entry point is used by the routine at E2E6.
  LD ($AF6F),HL           ; Store HL in current entity record pointer in $A000
                          ; (16-bit)
  LD ($AF71),HL           ; Store HL in saved entity record pointer in $A000
                          ; (16-bit)
  XOR A
  LD A,(HL)
  CP $FF
  JP Z,$D9D1
  LD BC,$000C
  AND A
  JR NZ,$D5E6
  LD A,($AF09)            ; Load A from active dirty-rectangle / entity counter
  DEC A
  LD ($AF09),A            ; Store A in active dirty-rectangle / entity counter
  ADD HL,BC
  JR $D5D0
  LD DE,$AF76             ; Point DE at active entity type ID ($7F=KLP 2,
                          ; 1-32=enemy droid, >=$30=projectile)
  LD A,(HL)
  LD (HL),$FF
  LDIR
  LD ($AF6F),HL           ; Store HL in current entity record pointer in $A000
                          ; (16-bit)
  LD ($AF76),A            ; Store A in active entity type ID ($7F=KLP 2,
                          ; 1-32=enemy droid, >=$30=projectile)
  CP $21
  JR NC,$D609
  ADD A,A
  ADD A,A
  LD E,A
  LD D,$00
  LD HL,($61B2)           ; Load HL from master pointer to 34 droid component
                          ; loadouts ($6C00)
  ADD HL,DE
  LD BC,$0004
  LD DE,$AF82             ; Point DE at inspected/defeated droid Drive
                          ; component byte
  LDIR
  XOR A
  LD ($AFBD),A            ; Store A in staged entity droid class ID
  CALL $C300              ; Call C300 to update entity 3D movement, ramp
                          ; elevation and wall collision
  LD HL,$AF09             ; Point HL at active dirty-rectangle / entity counter
  LD A,($AF79)            ; Load A from active entity elevation Z
  LD C,A
  LD A,($AFB7)            ; Load A from physics collision result flag
  AND $01
  JR Z,$D636
  LD A,C
  AND $80
  JP Z,$D9BB
  DEC (HL)
  LD A,C
  AND $7F
  LD ($AF79),A            ; Store A in active entity elevation Z
  LD A,($AF76)            ; Load A from active entity type ID ($7F=KLP 2,
                          ; 1-32=enemy droid, >=$30=projectile)
  CP $21
  JP NC,$D92D
  JP $D9BB
  LD A,C
  AND $80
  JR NZ,$D64D
  LD A,($AFA8)            ; Load A from active weapon/disruptor timer
  LD B,A
  LD A,(HL)
  SUB B
  CP $07
  JP NC,$D92D
  INC (HL)
  LD A,C
  OR $80
  LD ($AF79),A            ; Store A in active entity elevation Z
  CALL $C2AC              ; Call C2AC to tick entity animation timer and select
                          ; current sprite frame pointer
  LD A,($AF76)            ; Load A from active entity type ID ($7F=KLP 2,
                          ; 1-32=enemy droid, >=$30=projectile)
  CP $21
  JR C,$D65F
  LD A,($AF7D)            ; Load A from active entity animation timer (hi) /
                          ; frame index (lo)
  AND $F0
  JP Z,$D92D
  LD A,($AF7E)            ; Load A from active entity facing / animation speed
  AND A
  JP Z,$D8F2
  LD A,($AF2B)            ; Load A from active viewport scroll / burnout state
                          ; code
  AND A
  JP NZ,$D9B8
; KLP 2 Disruptor blast check ($B05C): if KLP 2 fired a Disruptor this frame,
; damage every visible enemy droid by (40 - class_id) * 2 UNLESS the enemy has
; Disruptor Shields (bit 6 = $40 of $AF85, Device byte $45).
  LD A,($AF76)            ; Load A from active entity type ID ($7F=KLP 2,
                          ; 1-32=enemy droid, >=$30=projectile)
  CP $21
  JR NC,$D692
  LD C,A
  LD A,($B05C)            ; Check if KLP 2 fired a Disruptor flash this frame
                          ; ($B05C != 0)
  AND A
  JR Z,$D69E
  LD A,($AF85)            ; Check enemy droid's Device byte ($AF85) bit 6 ($40)
                          ; = Disruptor Shields
  AND $40                 ; Bit 6 set (Device $45 = Disruptor Shields) -> enemy
                          ; is completely immune to KLP 2's Disruptor!
  JR NZ,$D69E
  LD HL,$AF7E             ; Point HL at active entity facing / animation speed
  LD A,$28                ; Unshielded enemy takes Disruptor damage = (40 -
                          ; enemy_class_id) * 2 (stronger droids resist more)
  SUB C
  ADD A,A
  LD C,A
  CALL $DE42              ; Call DE42 to saturating subtract C from (HL),
                          ; clamping at 0 [combat damage]
  JP Z,$D8F2
  JR $D69E
  CP $80
  JR NC,$D69E
  LD A,($AF7D)            ; Load A from active entity animation timer (hi) /
                          ; frame index (lo)
  CP $E0
  JP NC,$D9B8
  CALL $DDDF              ; Call DDDF to check 3D bounding-box collision
                          ; against active entities in $A000
  AND A
  JR NZ,$D6AE
  LD A,($AF76)            ; Load A from active entity type ID ($7F=KLP 2,
                          ; 1-32=enemy droid, >=$30=projectile)
  CP $21
  JR C,$D6C4
  JP $D9B8
  LD A,($AF76)            ; Load A from active entity type ID ($7F=KLP 2,
                          ; 1-32=enemy droid, >=$30=projectile)
  CP $30
  JP NC,$D883
  LD A,(HL)
  CP $7F
  JP Z,$D765
  CP $21
  JP NC,$D870
  JP $D823
; Enemy AI firing logic: roll firing probability scaled by city ($AF0C) and
; enemy Power tier ($AF84). Weapon tier 5 (Disruptor) triggers a full-screen
; enemy Disruptor flash ($AF00 = 1); weapon tiers 1-4 fire aligned projectiles
; ($D526).
  LD A,($AF09)            ; Load A from active dirty-rectangle / entity counter
  CP $07
  JP NC,$D9B8
  LD A,($AF08)            ; Load A from global frame / animation counter
  AND $07
  JP NZ,$D755
  CALL $B5A3              ; Call B5A3 to generate pseudo-random byte in A
                          ; (ROM-seeded)
  AND $7F
  LD D,A
  LD A,($AF0C)            ; Load A from current city index (0=Quazatron ..
                          ; 7=IBMOS)
  ADD A,A
  ADD A,A
  ADD A,A
  LD C,A
  LD A,($AF84)            ; Load A from inspected/defeated droid Power
                          ; component byte
  AND $07
  ADD A,$03
  ADD A,A
  ADD A,C
  ADD A,A
  CP D
  JP C,$D9B8
  LD A,($AF83)            ; Load A from inspected/defeated droid Chassis/Weapon
                          ; byte
  AND $07
  JP Z,$D9B8
  CP $05                  ; Check if enemy weapon tier == 5 (Disruptor): if so,
                          ; trigger full-screen enemy Disruptor flash ($AF00 =
                          ; 1)
  JR NZ,$D703
  LD A,$01
  LD ($AF00),A            ; Store A in enemy Disruptor flash state (0=none,
                          ; 1=flash pending, 2=apply damage)
  JP $D9B8
  LD A,($AF86)            ; Load A from KLP 2 weapon firing cooldown counter
  CP $03
  JP NC,$D9B8
  LD B,$00
  LD C,B
  LD A,($DE40)
  CP $11
  JR C,$D71F
  LD A,($DE41)
  CP $11
  JR C,$D72F
  JP $D9B8
  LD B,$08
  LD A,($AF8D)            ; Load A from KLP 2 world Y coordinate
  LD H,A
  LD A,($AF78)            ; Load A from active entity world Y coordinate
  CP H
  JR C,$D73D
  LD B,$F8
  JR $D73D
  LD C,$08
  LD A,($AF8C)            ; Load A from KLP 2 world X coordinate
  LD H,A
  LD A,($AF77)            ; Load A from active entity world X coordinate
  CP H
  JR C,$D73D
  LD C,$F8
  LD A,($AF83)            ; Load A from inspected/defeated droid Chassis/Weapon
                          ; byte
  AND $07
  OR $30
  CALL $D526              ; Call D526 to spawn projectile or explosion entity
                          ; into active entity table ($B012)
  LD HL,$AF86             ; Point HL at KLP 2 weapon firing cooldown counter
  INC (HL)
  XOR A
  LD ($AF7B),A            ; Store A in active entity X velocity
  LD ($AF7C),A            ; Store A in active entity Y velocity
  JP $D9B8
  AND $1F
  LD A,($AF7E)            ; Load A from active entity facing / animation speed
  INC A
  CP $40
  JR NC,$D762
  LD ($AF7E),A            ; Store A in active entity facing / animation speed
  JP $D9B8
; Droid-to-KLP 2 contact: if KLP 2 is in GRAPPLE mode ($AF68 != 0), enter the
; Grapple circuit-board duel ($C700). Otherwise resolve ramming collision
; combat using Chassis armour + Ram Thruster ($AF8A/$AF85 bit 4 = $10).
  LD A,($AF68)            ; Load A from grapple / mode-switch latch flag
  AND A
  JR Z,$D77E
  CALL $C700              ; Call C700 to run Grapple circuit-board minigame
  CALL $C05A              ; Call C05A to blit offscreen isometric viewport
                          ; ($8300) to screen ($4000) and update attributes
  CALL $DE49              ; Call DE49 to clear fire/grapple latch ($AF68) and
                          ; refresh HUD control mode
  LD A,($AF93)            ; Load A from KLP 2 current energy level (0-$3F)
  AND A
  JP NZ,$D92D
  JP $D971
  LD A,$07
  LD ($B060),A            ; Request SFX #7 (menu click) via B060
  LD A,$7F
  LD ($B061),A            ; Store A in KLP 2 weapon recharge / firing cooldown
                          ; timer (ticked down by Power unit at $E33E)
; Ram Thruster collision combat: compare KLP 2's ram rating C = chassis_tier*2
; + ($10 if KLP 2 has Ram Thruster $AF8A bit 4) against enemy's rating B =
; enemy_chassis_tier*2 + ($10 if enemy has Ram Thruster $AF85 bit 4). Higher
; rating wins, damaging and knocking back the loser!
  LD A,($AF88)            ; Compute KLP 2 base ram rating C = KLP 2
                          ; chassis_tier * 2 (0..14)
  RRA
  RRA
  RRA
  AND $1E
  LD C,A
  LD A,($AF8A)            ; Check KLP 2 Device byte ($AF8A) bit 4 ($10) = Ram
                          ; Thruster (Device $16)
  AND $10                 ; If KLP 2 has Ram Thruster ($10), add +16 to KLP 2's
                          ; ram rating C (16..30, beating any non-Ram droid!)
  ADD A,C
  LD C,A
  LD A,($AF83)            ; Compute enemy droid base ram rating B = enemy
                          ; chassis_tier * 2 (0..14)
  RRA
  RRA
  RRA
  AND $1E
  LD B,A
  LD A,($AF85)            ; Check enemy droid Device byte ($AF85) bit 4 ($10) =
                          ; Ram Thruster (Device $16)
  AND $10                 ; If enemy has Ram Thruster ($10), add +16 to enemy's
                          ; ram rating B (16..30)
  ADD A,B
  LD B,A
  SUB C                   ; Compare enemy rating B vs KLP 2 rating C: if C > B
                          ; (carry set), KLP 2 wins collision ($D7E8)!
  LD C,A
  JR C,$D7E8
; Enemy won collision (B >= C): deal (B - C) >> 2 damage to KLP 2's energy
; ($AF93) via $DE42 and impart knockback velocity.
  SRA C                   ; Enemy won collision: KLP 2 takes (B - C) >> 2
                          ; energy damage via $DE42
  SRA C
  LD HL,$AF93             ; Point HL at KLP 2 current energy level (0-$3F)
  CALL $DE42              ; Call DE42 to saturating subtract C from (HL),
                          ; clamping at 0 [combat damage]
  LD HL,$AF7B             ; Point HL at active entity X velocity
  LD DE,$AF90             ; Point DE at KLP 2 Y velocity
  LD B,$02
  LD A,(HL)
  SRA A
  JR Z,$D7C4
  LD (HL),A
  LD A,(HL)
  AND A
  JR NZ,$D7C9
  LD A,(DE)
  CP $80
  JR C,$D7CF
  NEG
  LD C,A
  LD A,($DE40)
  CP $08
  LD A,C
  JR NC,$D7DA
  NEG
  LD (DE),A
  INC HL
  INC DE
  LD A,($DE40)
  LD ($DE41),A
  DJNZ $D7BE
  JP $D9B8
; KLP 2 won collision (C > B, e.g. with Ram Thruster): deal full (C - B) hull
; damage to the enemy droid ($AF7E) via $DE42 and knock the enemy back!
  LD HL,$AF7E             ; KLP 2 won collision (e.g. Ram Thruster advantage):
                          ; enemy takes full (C - B) hull damage via $DE42
  NEG
  LD C,A
  CALL $DE42              ; Call DE42 to saturating subtract C from (HL),
                          ; clamping at 0 [combat damage]
  LD DE,$AF7B             ; Point DE at active entity X velocity
  LD HL,$AF90             ; Point HL at KLP 2 Y velocity
  LD B,$02
  LD A,(HL)
  SRA A
  JR Z,$D7FF
  LD (HL),A
  LD A,(HL)
  AND A
  JR NZ,$D804
  LD A,(DE)
  CP $80
  JR C,$D80A
  NEG
  LD C,A
  LD A,($DE40)
  CP $08
  LD A,C
  JR NC,$D815
  NEG
  LD (DE),A
  INC HL
  INC DE
  LD A,($DE40)
  LD ($DE41),A
  DJNZ $D7F9
  JP $D9B8
  LD A,($AF7B)            ; Load A from active entity X velocity
  CP $80
  JR C,$D82C
  NEG
  LD E,A
  LD A,($DE40)
  CP $08
  LD A,E
  JR C,$D837
  NEG
  LD ($AF7B),A            ; Store A in active entity X velocity
  LD B,A
  LD A,($AF7C)            ; Load A from active entity Y velocity
  CP $80
  JR C,$D844
  NEG
  LD E,A
  LD A,($DE41)
  CP $08
  LD A,E
  JR C,$D84F
  NEG
  LD ($AF7C),A            ; Store A in active entity Y velocity
  LD C,A
  LD A,(HL)
  INC HL
  INC HL
  INC HL
  INC HL
  INC HL
  LD A,(HL)
  XOR B
  AND $80
  JR NZ,$D863
  LD A,(HL)
  NEG
  LD (HL),A
  INC HL
  XOR C
  AND $80
  JR NZ,$D86D
  LD A,(HL)
  NEG
  LD (HL),A
  JP $D9B8
; BUG (chain-explosion splash damage): enemy colliding with an explosion loads
; B = $28 (40) then executes SUB A ($D878), zeroing A instead of computing 40 -
; enemy_class — so splash damage subtracts 0!
  LD HL,$AF7E             ; Point HL at active entity facing / animation speed
  LD A,($AF76)            ; Load A from active entity type ID ($7F=KLP 2,
                          ; 1-32=enemy droid, >=$30=projectile)
  LD B,$28                ; BUG: loads B = $28 (40) then executes SUB A
                          ; ($D878), zeroing A instead of computing 40 -
                          ; enemy_class!
  SUB A
  JP C,$D9B8
  LD C,A
  CALL $DE42              ; Call DE42 to saturating subtract C from (HL),
                          ; clamping at 0 [combat damage]
  JP $D9B8
; Projectile & explosion hit resolution: enemy shots ($30-$3F) hitting KLP 2
; check Chassis + Laser Shields ($AF8A bit 5 = $20, BUGGED at $D8AF due to
; missing LD A,B!); shots hitting enemies deal (power - enemy_class)*4 + 48
; damage ($D8B5); explosions ($80+) hitting enemies repeat the SUB A ($D8DF)
; zero-damage bug.
  CP $80
  JR NC,$D8CE
  LD A,($AF7E)            ; Load projectile damage ($AF7E = weapon_tier * 8:
                          ; 8/16/24/32) into B
  LD B,A
  LD A,(HL)
  CP $7F                  ; Check whether projectile hit KLP 2 ($7F -> $D896),
                          ; another projectile (>= $21 -> $D8EA), or an enemy
                          ; ($D8B5)
  JR Z,$D896
  CP $21
  JR NC,$D8EA
  JR $D8B5
  LD A,($AF76)            ; Load A from active entity type ID ($7F=KLP 2,
                          ; 1-32=enemy droid, >=$30=projectile)
  CP $40                  ; Ignore KLP 2's own projectiles ($40-$4F) so KLP 2
                          ; cannot shoot itself
  JP NC,$D9B8
  LD A,($AF88)            ; Compute KLP 2 armour C = chassis_tier * 4 (bits 4-6
                          ; of $AF88 >> 2, masked $1E -> 0..28)
  RRA
  RRA
  AND $1E
  LD C,A
  LD A,($AF8A)            ; Check KLP 2 Device byte ($AF8A) bit 5 ($20) = Laser
                          ; Shields (Device $24)
  AND $20                 ; A becomes $20 if Laser Shields fitted, or $00 if
                          ; NOT fitted!
  JR Z,$D8AF
  SRA B                   ; Laser Shields fitted: halve projectile damage B
                          ; (SRA B) — BUG: missing 'LD A,B' before SUB C at
                          ; $D8AF!
  SUB C                   ; BUG: subtracts C from A ($00 or $20) instead of B!
                          ; Without Laser Shields -> 0 dmg; WITH Laser Shields
                          ; -> (32 - C) dmg!
  JP C,$D92D
  JR $D8BF
  LD C,A                  ; Projectile hit enemy droid: damage = (B -
                          ; enemy_class) * 4 + 48 (if B >= enemy_class)
  LD A,B
  SUB C
  JP C,$D92D
  ADD A,A
  ADD A,A
  ADD A,$30
  LD DE,$0008
  ADD HL,DE
  LD C,A
  CALL $DE42              ; Call DE42 to saturating subtract C from (HL),
                          ; clamping at 0 [combat damage]
  LD A,$0A
  LD ($B060),A            ; Request SFX #10 (disruptor weapon fire) via B060
  JR $D92D
  LD A,(HL)
  CP $7F
  JP Z,$D9B8
  CP $80
  JP NC,$D9B8
  LD DE,$0008
  ADD HL,DE
  LD B,$28                ; BUG: explosion splash loads B = $28 then executes
                          ; SUB A ($D8DF), zeroing A so blast deals 0 damage!
  SUB A
  JP C,$D9B8
  LD C,A
  CALL $DE42              ; Call DE42 to saturating subtract C from (HL),
                          ; clamping at 0 [combat damage]
  JP $D9B8
  LD DE,$0008
  ADD HL,DE
  LD (HL),$00
  JR $D92D
; Destroy enemy droid ($AF7E == 0): transform entity into a 7-frame explosion
; ($A493, SFX #17), award Power-scaled score (10-80 pts), decrement remaining
; level droids at $8078, and award 500 bonus pts if level cleared.
  LD A,($AF79)            ; Load A from active entity elevation Z
  CP $80
  JR C,$D92D
  LD A,($AF76)            ; Load A from active entity type ID ($7F=KLP 2,
                          ; 1-32=enemy droid, >=$30=projectile)
  CP $80
  JP NC,$D9B8
  OR $80
  LD ($AF76),A            ; Store A in active entity type ID ($7F=KLP 2,
                          ; 1-32=enemy droid, >=$30=projectile)
  XOR A
  LD ($AF7B),A            ; Store A in active entity X velocity
  LD ($AF7C),A            ; Store A in active entity Y velocity
  LD ($AFBD),A            ; Store A in staged entity droid class ID
  LD A,$80
  LD ($AF7D),A            ; Store A in active entity animation timer (hi) /
                          ; frame index (lo)
  LD A,$20
  LD ($AF7E),A            ; Store A in active entity facing / animation speed
  LD A,$06
  LD ($AF81),A            ; Store A in active entity animation frame count
  LD HL,$A493             ; Point HL at 7-frame droid explosion sprite pointer
                          ; sub-table ($A493)
  LD ($AF7F),HL           ; Store HL in active entity sprite table pointer
                          ; (16-bit)
  LD A,$11
  LD ($B060),A            ; Request SFX #17 (procedural white-noise explosion)
                          ; via B060
  JP $D9B8
  LD A,($AF76)            ; Load A from active entity type ID ($7F=KLP 2,
                          ; 1-32=enemy droid, >=$30=projectile)
  AND $7F
  JR Z,$D9A3
  CP $21
  JR C,$D942
  CP $40
  JR C,$D99F
  LD HL,$AFA8             ; Point HL at active weapon/disruptor timer
  DEC (HL)
  JR $D9A3
  LD C,A
  XOR A
  LD ($AFBD),A            ; Store A in staged entity droid class ID
  LD A,($AF79)            ; Load A from active entity elevation Z
  CP $80
  JR C,$D971
  LD A,($B005)            ; Load A from active weapon/device HUD indicator
                          ; selector
  ADD A,C
  JR NC,$D956
  LD A,$FF
  LD ($B005),A            ; Store A in active weapon/device HUD indicator
                          ; selector
  LD A,($AF84)            ; Load A from inspected/defeated droid Power
                          ; component byte
  AND $07
  INC A
  ADD A,A
  LD C,A
  ADD A,A
  ADD A,A
  ADD A,C
  LD E,A
  LD D,$00
  LD HL,($B05A)           ; Load HL from pending bonus points waiting to tick
                          ; into score (16-bit)
  ADD HL,DE
  LD ($B05A),HL           ; Store HL in pending bonus points waiting to tick
                          ; into score (16-bit)
  CALL $DE57              ; Call DE57 to map weapon/device selector ($B005) to
                          ; HUD indicator byte
  LD HL,$8078             ; Point HL at remaining active droid counts per level
                          ; (8 bytes, levels 0-7)
  LD A,($AF0B)            ; Load A from current city level (0-7)
  LD D,$00
  LD E,A
  ADD HL,DE
  DEC (HL)
  JR NZ,$D9A3
  LD DE,$01F4
  LD HL,($B05A)           ; Load HL from pending bonus points waiting to tick
                          ; into score (16-bit)
  ADD HL,DE
  LD ($B05A),HL           ; Store HL in pending bonus points waiting to tick
                          ; into score (16-bit)
  LD A,$08
  LD ($B045),A            ; Store A in active level playfield attribute byte
  LD ($B044),A            ; Store A in active level void/border attribute byte
  LD A,$0C
  LD ($B060),A            ; Request SFX #12 (collision thud) via B060
  CALL $B77D              ; Call B77D to tick pending bonus points ($B05A) into
                          ; 6-digit BCD score
  JR NZ,$D995
  CALL $C05A              ; Call C05A to blit offscreen isometric viewport
                          ; ($8300) to screen ($4000) and update attributes
  JR $D9A3
  LD HL,$AF86             ; Point HL at KLP 2 weapon firing cooldown counter
  DEC (HL)
  LD A,($AF79)            ; Load A from active entity elevation Z
  CP $80
  JR C,$D9CB
  XOR A
  LD ($AF76),A            ; Store A in active entity type ID ($7F=KLP 2,
                          ; 1-32=enemy droid, >=$30=projectile)
  LD HL,($A42B)           ; Load HL from blank 1-byte dummy sprite pointer
                          ; ($A42B)
  LD ($AFBB),HL           ; Store HL in staged entity sprite bitmap pointer
                          ; (16-bit)
  XOR A
  LD ($AFBD),A            ; Store A in staged entity droid class ID
  CALL $C265              ; Call C265 to insert 8-byte sprite record ($AFB6)
                          ; into Z-sorted render list ($A320)
  LD DE,($AF71)           ; Load DE from saved entity record pointer in $A000
                          ; (16-bit)
  LD HL,$AF76             ; Point HL at active entity type ID ($7F=KLP 2,
                          ; 1-32=enemy droid, >=$30=projectile)
  LD BC,$000C
  LDIR
  LD ($AF71),DE           ; Store DE in saved entity record pointer in $A000
                          ; (16-bit)
  LD HL,($AF6F)           ; Load HL from current entity record pointer in $A000
                          ; (16-bit)
  JP $D5D0
  LD HL,($AF71)           ; Load HL from saved entity record pointer in $A000
                          ; (16-bit)
  LD (HL),$FF
  LD ($B012),HL           ; Store HL in current tail pointer of active entity
                          ; table $A000 (16-bit)
  LD A,($AF2B)            ; Load A from active viewport scroll / burnout state
                          ; code
  CP $05
  JP Z,$DBFC
  LD HL,$AF8B             ; Point HL at KLP 2 entity type marker ($7F)
  LD DE,$AF76             ; Point DE at active entity type ID ($7F=KLP 2,
                          ; 1-32=enemy droid, >=$30=projectile)
  LD BC,$0009
  LDIR
  LD HL,$AF87             ; Point HL at KLP 2 installed Drive byte (hi nibble =
                          ; tier 0-7)
  LD DE,$AF82             ; Point DE at inspected/defeated droid Drive
                          ; component byte
  LD BC,$0004
  LDIR
  CALL $C300              ; Call C300 to update entity 3D movement, ramp
                          ; elevation and wall collision
  LD A,($AF7A)            ; Load A from active entity ramp/knockback state
  AND A
  JR NZ,$DA3A
  LD A,($AFCD)            ; Load A from signed horizontal input delta (-1, 0,
                          ; +1)
  LD C,A
  LD A,($AFCE)            ; Load A from signed vertical input delta (-1, 0, +1)
  AND A
  JR Z,$DA22
  CP $80
  JR C,$DA32
  LD A,C
  AND A
  JR Z,$DA1A
  CP $80
  JR C,$DA1E
  LD A,$06
  JR $DA53
  LD A,$05
  JR $DA53
  LD A,$04
  JR $DA53
  LD A,C
  AND A
  JR Z,$DA41
  CP $80
  JR C,$DA2E
  LD A,$07
  JR $DA53
  LD A,$03
  JR $DA53
  LD A,C
  AND A
  JR Z,$DA3D
  CP $80
  JR C,$DA51
  XOR A
  JR $DA53
  LD A,$01
  JR $DA53
  LD A,$08
  LD ($B05E),A            ; Store A in KLP 2 mode-switch / fire debounce
                          ; counter
  LD A,($AFA7)            ; Load A from fire-held / grapple-engaged flag
  CP $0A
  JR C,$DA5E
  LD B,$00
  JR $DA62
  LD A,$02
  LD ($B05E),A            ; Store A in KLP 2 mode-switch / fire debounce
                          ; counter
  LD B,A
  LD A,($AF08)            ; Load A from global frame / animation counter
  AND $03
  JR NZ,$DA62
  LD A,($AFA2)            ; Load A from KLP 2 current facing direction (0-7)
  LD B,A
  LD A,($AFA2)            ; Load A from KLP 2 current facing direction (0-7)
  LD ($AFA3),A            ; Store A in KLP 2 target facing direction (0-7)
  LD C,A
  LD A,B
  SUB C
  JR Z,$DA7D
  AND $07
  CP $04
  JR NC,$DA76
  INC C
  JR $DA77
  DEC C
  LD A,C
  AND $07
  LD ($AFA2),A            ; Store A in KLP 2 current facing direction (0-7)
  LD A,($AFA2)            ; Load A from KLP 2 current facing direction (0-7)
  LD E,A
  LD D,$00
  LD HL,$DA92
  ADD HL,DE
  LD E,(HL)
  LD HL,$A403             ; Point HL at entity/droid/weapon/explosion sprite
                          ; pointer table ($A403)
  ADD HL,DE
  ADD HL,DE
  LD ($AFA0),HL           ; Store HL in KLP 2 auxiliary sprite pointer (16-bit)
  JR $DA9A                ; Jump to DA9A (update KLP 2 turret orientation and
                          ; weapon sprite)

; Facing angle remapping table
;
; 8-byte direction-to-sprite-angle lookup table.
  DEFB $00,$01,$02,$03,$07,$04,$05,$06

; Update KLP 2 turret orientation and weapon animation
;
; Selects KLP 2's chassis/turret sprite from A413/A42B based on installed
; weapon and facing.
  LD A,($AFA2)            ; Load A from KLP 2 current facing direction (0-7)
  AND A
  JR NZ,$DABA
  LD HL,$A413             ; Point HL at KLP 2 eyes/face expression sprite
                          ; sub-table ($A413, 5 frames)
  LD A,($AFA5)            ; Load A from KLP 2 movement/collision status flag
  AND A
  JR Z,$DAC7
  LD B,A
  DEC A
  JR Z,$DACA
  LD ($AFA5),A            ; Store A in KLP 2 movement/collision status flag
  LD A,$05
  SUB B
  ADD A,A
  LD D,$00
  LD E,A
  ADD HL,DE
  JR $DAC7
  LD HL,$A42B             ; Point HL at blank 1-byte dummy sprite pointer
                          ; ($A42B)
  LD A,($AF8F)            ; Load A from KLP 2 X velocity
  AND A
  JR NZ,$DAC7
  XOR A
  LD ($AFA5),A            ; Store A in KLP 2 movement/collision status flag
  LD ($AF9C),HL           ; Store HL in KLP 2 turret overlay sprite pointer
                          ; (16-bit)
  LD A,($AF96)            ; Load A from map tile byte currently beneath KLP 2
  AND $0F
  CP $06
  JR Z,$DADD
  LD A,($AFCD)            ; Load A from signed horizontal input delta (-1, 0,
                          ; +1)
  LD C,A
  LD A,($AFCE)            ; Load A from signed vertical input delta (-1, 0, +1)
  OR C
  JR Z,$DAF4
  LD A,($AFA4)            ; Load A from KLP 2 visual turn/angle counter
  AND A
  JR Z,$DB01
  DEC A
  JR NZ,$DAFC
  LD A,$01
  LD ($AF99),A            ; Store A in KLP 2 turret sprite index
  XOR A
  LD ($AF98),A            ; Store A in KLP 2 weapon recoil / turret state
  LD ($AF97),A            ; Store A in KLP 2 turret animation flag
  JR $DAFC
  LD A,($AFA4)            ; Load A from KLP 2 visual turn/angle counter
  CP $04
  JR Z,$DB28
  INC A
  LD ($AFA4),A            ; Store A in KLP 2 visual turn/angle counter
  JR $DB28
  LD A,($AF98)            ; Load A from KLP 2 weapon recoil / turret state
  AND A
  JR NZ,$DB32
  LD A,($AFA3)            ; Load A from KLP 2 target facing direction (0-7)
  LD C,A
  LD A,($AFA2)            ; Load A from KLP 2 current facing direction (0-7)
  CP C
  JR NZ,$DB8C             ; If non-zero, jump to DB8C (draw Z-sorted sprites
                          ; ($A320), shadows and stamped droid designations)
  CALL $B5A3              ; Call B5A3 to generate pseudo-random byte in A
                          ; (ROM-seeded)
  LD C,A
  LD A,($AF97)            ; Load A from KLP 2 turret animation flag
  AND A
  JR Z,$DB55              ; If zero, jump to DB55 (select random turret spark /
                          ; thruster animation frame)
  LD A,C
  CP $10
  JR C,$DB2D
  CP $20
  JR NC,$DB32
  LD A,$FF
  JR $DB2F
  LD HL,$A42B             ; Point HL at blank 1-byte dummy sprite pointer
                          ; ($A42B)
  JR $DB9A
  LD A,$01
  LD ($AF98),A            ; Store A in KLP 2 weapon recoil / turret state
  LD A,($AF98)            ; Load A from KLP 2 weapon recoil / turret state
  LD C,A
  LD A,($AF97)            ; Load A from KLP 2 turret animation flag
  ADD A,C
  AND $07
  LD ($AF97),A            ; Store A in KLP 2 turret animation flag
  LD E,A
  JR NZ,$DB48
  LD ($AF98),A            ; Store A in KLP 2 weapon recoil / turret state
  LD ($AF99),A            ; Store A in KLP 2 turret sprite index
  LD HL,$DB4D
  JR $DB90

; Turret / antenna sprite index table
;
; 8 bytes mapping facing angles to turret overlay sprites.
  DEFB $12,$13,$14,$15,$15,$15,$10,$11

; Select random turret spark / thruster frame
;
; Picks a thruster/spark animation index from DB73.
  LD A,($AF99)            ; Load A from KLP 2 turret sprite index
  LD B,A
  AND A
  JR NZ,$DB63
  CALL $B5A3              ; Call B5A3 to generate pseudo-random byte in A
                          ; (ROM-seeded)
  CP $02
  JR NC,$DB9D
  LD A,B
  INC A
  LD ($AF99),A            ; Store A in KLP 2 turret sprite index
  CP $06
  JR Z,$DB79              ; If zero, jump to DB79 (select hover/pulse animation
                          ; frame from frame counter ($AF08))
  DEC A
  LD E,A
  LD HL,$DB73
  JR $DB90

; Thruster animation index table
;
; 6 bytes of sprite indices for DB55.
  DEFB $16,$16,$15,$15,$16,$16

; Select pulse / hover animation frame
;
; Picks a hover/pulse frame index from DB88 using AF08.
  LD A,($AF08)            ; Load A from global frame / animation counter
  AND $03
  LD E,A
  XOR A
  LD ($AF99),A            ; Store A in KLP 2 turret sprite index
  LD HL,$DB88
  JR $DB90

; Hover animation index table
;
; 4 bytes of sprite indices for DB79.
  DEFB $17,$18,$12,$12

; Render all Z-sorted sprites, droid designations and hover shadows
;
; Walks A320 saves backgrounds (C20D), queues dirty rects (A2D1), plots shadows
; and sprites (B07D), and stamps 2-char enemy droid designations (6BBE + 6DF9).
  LD E,A
  LD HL,$DB4D
; This entry point is used by the routines at DA9A, DB55 and DB79.
  LD D,$00
  ADD HL,DE
  LD E,(HL)
  LD HL,$A403             ; Point HL at entity/droid/weapon/explosion sprite
                          ; pointer table ($A403)
  DEC E
  ADD HL,DE
  ADD HL,DE
; This entry point is used by the routine at DA9A.
  LD ($AF9A),HL           ; Store HL in KLP 2 chassis sprite pointer (16-bit)
; This entry point is used by the routine at DB55.
  LD HL,$A4A9             ; Point HL at KLP 2 spinning hat / radar dome sprite
                          ; sub-table ($A4A9, 2 stored + 2 mirrored frames)
  LD ($AF7F),HL           ; Store HL in active entity sprite table pointer
                          ; (16-bit)
  LD A,$03
  LD ($AF81),A            ; Store A in active entity animation frame count
  CALL $C2AC              ; Call C2AC to tick entity animation timer and select
                          ; current sprite frame pointer
  LD HL,($AFBB)           ; Load HL from staged entity sprite bitmap pointer
                          ; (16-bit)
  LD ($AF9E),HL           ; Store HL in KLP 2 thruster/antenna sprite pointer
                          ; (16-bit)
  LD A,($AFA2)            ; Load A from KLP 2 current facing direction (0-7)
  AND A
  JR NZ,$DBBD
  LD A,($AFA5)            ; Load A from KLP 2 movement/collision status flag
  AND A
  JR Z,$DBC2
  LD HL,$A42B             ; Point HL at blank 1-byte dummy sprite pointer
                          ; ($A42B)
  JR $DBD5
  LD A,($AF7E)            ; Load A from active entity facing / animation speed
  RRA
  RRA
  RRA
  LD B,A
  LD A,$07
  SUB B
  AND $06
  LD E,A
  LD D,$00
  LD HL,$A4A1             ; Point HL at KLP 2 power-indicating smile/mouth
                          ; sprite sub-table ($A4A1, 4 frames)
  ADD HL,DE
  LD ($DDAE),HL
  LD HL,$AF76             ; Point HL at active entity type ID ($7F=KLP 2,
                          ; 1-32=enemy droid, >=$30=projectile)
  LD DE,$AF8B             ; Point DE at KLP 2 entity type marker ($7F)
  LD BC,$0009
  LDIR
  LD A,($AFB8)            ; Load A from projected sprite screen X (16-bit)
  LD ($AF94),A            ; Store A in KLP 2 screen X coordinate
  LD A,($AFBA)            ; Load A from projected sprite screen Y
  LD ($AF95),A            ; Store A in KLP 2 screen Y coordinate
  LD A,($AFB7)            ; Load A from physics collision result flag
  AND $FE
  OR $80
  LD ($AFB7),A            ; Store A in physics collision result flag
  CALL $C265              ; Call C265 to insert 8-byte sprite record ($AFB6)
                          ; into Z-sorted render list ($A320)
; This entry point is used by the routine at D5BB.
  LD HL,$AF08             ; Point HL at global frame / animation counter
  INC (HL)
  LD A,(HL)
  AND $0F
  JR NZ,$DC24
  LD HL,$B005             ; Point HL at active weapon/device HUD indicator
                          ; selector
  LD A,(HL)
  SUB $01
  JR C,$DC24
  LD (HL),A
  RLA
  RLA
  RLA
  AND $03
  LD C,A
  ADD A,A
  ADD A,A
  ADD A,C
  LD E,A
  LD D,$00
  LD HL,($B05A)           ; Load HL from pending bonus points waiting to tick
                          ; into score (16-bit)
  ADD HL,DE
  LD ($B05A),HL           ; Store HL in pending bonus points waiting to tick
                          ; into score (16-bit)
  CALL $DE57              ; Call DE57 to map weapon/device selector ($B005) to
                          ; HUD indicator byte
  LD HL,$E700             ; Point HL at Grapple circuit-board / terminal
                          ; scratch workspace ($E700)
  LD ($AF18),HL           ; Store HL in current pointer into $A2D1 dirty-rect
                          ; queue (16-bit)
  LD HL,$A320             ; Point HL at Z-sorted isometric sprite render list
                          ; ($A320)
  LD A,($AF09)            ; Load A from active dirty-rectangle / entity counter
  AND A
  JP Z,$DD79
  LD ($AF1A),A            ; Store A in remaining dirty rectangles to blit
  LD DE,$AFB6             ; Point DE at 8-byte Z-sorted sprite staging record
                          ; (depth key at $AFB6)
  LD BC,$0008
  LDIR
  LD ($AF6F),HL           ; Store HL in current entity record pointer in $A000
                          ; (16-bit)
  LD HL,($AF18)           ; Load HL from current pointer into $A2D1 dirty-rect
                          ; queue (16-bit)
  LD ($AF12),HL           ; Store HL in offscreen target buffer address
                          ; (16-bit)
  LD A,($AFB7)            ; Load A from physics collision result flag
  AND $80
  JR Z,$DC58
  LD DE,$00C1
  LD C,$27
  LD A,$30
  JR $DC5F
  LD DE,$0081
  LD C,$1F
  LD A,$20
  ADD HL,DE
  LD ($AF18),HL           ; Store HL in current pointer into $A2D1 dirty-rect
                          ; queue (16-bit)
  LD ($AF17),A            ; Store A in sprite/buffer height in pixel rows
  DEC A
  LD ($AF16),A            ; Store A in sprite vertical clip limit (height - 1)
  LD A,($AFB7)            ; Load A from physics collision result flag
  AND $10
  JR Z,$DC75
  LD A,C
  SUB $08
  LD C,A
  LD A,($AFBA)            ; Load A from projected sprite screen Y
  SUB C
  LD ($AF15),A            ; Store A in blitter destination pixel Y (0-151)
  LD HL,($AFB8)           ; Load HL from projected sprite screen X (16-bit)
  LD A,L
  RR H
  RRA
  RR H
  RRA
  RR H
  RRA
  DEC A
  DEC A
  LD C,A
  LD A,($AFB7)            ; Load A from physics collision result flag
  AND $20
  JR Z,$DC94
  INC C
  LD A,C
  LD ($AF14),A            ; Store A in blitter destination screen column (0-31)
  LD A,($AF1A)            ; Load A from remaining dirty rectangles to blit
  DEC A
  LD HL,$A2D1             ; Point HL at dirty-rectangle screen blit queue
                          ; ($A2D1)
  ADD A,A
  LD C,A
  ADD A,A
  ADD A,C
  LD C,A
  LD B,$00
  ADD HL,BC
  EX DE,HL
  LD HL,$AF12             ; Point HL at offscreen target buffer address
                          ; (16-bit)
  LD BC,$0006
  LDIR
  CALL $C20D              ; Call C20D to save background pixels behind entity
                          ; sprite before drawing
  LD HL,$A320             ; Point HL at Z-sorted isometric sprite render list
                          ; ($A320)
  LD A,($AF09)            ; Load A from active dirty-rectangle / entity counter
  LD ($DDDD),A
  INC HL
  LD A,(HL)
  LD ($AF75),A            ; Store A in entity render flag / droid class scratch
  INC HL
  LD E,(HL)
  INC HL
  LD D,(HL)
  INC HL
  LD A,($AF15)            ; Load A from blitter destination pixel Y (0-151)
  LD C,A
  LD A,(HL)
  SUB C
  LD ($AF10),A            ; Store A in sprite blitter base Y pixel offset
  INC HL
  LD C,(HL)
  INC HL
  LD B,(HL)
  INC HL
  LD ($AFBE),HL           ; Store HL in Z-sort insertion scratch pointer
                          ; (16-bit)
  LD A,($AF14)            ; Load A from blitter destination screen column
                          ; (0-31)
  LD L,A
  ADD A,A
  SBC A,A
  LD H,A
  ADD HL,HL
  ADD HL,HL
  ADD HL,HL
  EX DE,HL
  AND A
  SBC HL,DE
  LD ($AF0E),HL           ; Store HL in sprite blitter base X pixel offset
                          ; (16-bit)
  LD A,($AF75)            ; Load A from entity render flag / droid class
                          ; scratch
  AND $80
  JR Z,$DD2F
  LD HL,($AFA0)           ; Load HL from KLP 2 auxiliary sprite pointer
                          ; (16-bit)
  LD A,(HL)
  INC HL
  LD H,(HL)
  LD L,A
  CALL $B07D              ; Call B07D to plot strip-encoded sprite into
                          ; offscreen buffer
  LD HL,($DDAE)
  LD A,(HL)
  INC HL
  LD H,(HL)
  LD L,A
  CALL $B07D              ; Call B07D to plot strip-encoded sprite into
                          ; offscreen buffer
  LD HL,($AF9A)           ; Load HL from KLP 2 chassis sprite pointer (16-bit)
  LD A,(HL)
  INC HL
  LD H,(HL)
  LD L,A
  CALL $B07D              ; Call B07D to plot strip-encoded sprite into
                          ; offscreen buffer
  LD HL,($AF9E)           ; Load HL from KLP 2 thruster/antenna sprite pointer
                          ; (16-bit)
  LD A,($AF10)            ; Load A from sprite blitter base Y pixel offset
  LD D,A
  LD A,($AFA4)            ; Load A from KLP 2 visual turn/angle counter
  ADD A,D
  LD ($AF10),A            ; Store A in sprite blitter base Y pixel offset
  CALL $B07D              ; Call B07D to plot strip-encoded sprite into
                          ; offscreen buffer
  LD HL,($AF9C)           ; Load HL from KLP 2 turret overlay sprite pointer
                          ; (16-bit)
  LD C,(HL)
  INC HL
  LD B,(HL)
  LD A,($AFA4)            ; Load A from KLP 2 visual turn/angle counter
  LD D,A
  LD A,($AF10)            ; Load A from sprite blitter base Y pixel offset
  SUB D
  LD ($AF10),A            ; Store A in sprite blitter base Y pixel offset
  LD L,C
  LD H,B
  CALL $B07D              ; Call B07D to plot strip-encoded sprite into
                          ; offscreen buffer
  LD HL,($AFBE)           ; Load HL from Z-sort insertion scratch pointer
                          ; (16-bit)
  LD A,(HL)
  INC HL
  LD ($AFBE),HL           ; Store HL in Z-sort insertion scratch pointer
                          ; (16-bit)
  AND A
  JP Z,$DD68
  ADD A,A
  LD HL,($61B0)           ; Load HL from master pointer to 33 droid
                          ; designations ($6BBE)
  LD E,A
  LD D,$00
  ADD HL,DE
  LD C,(HL)
  INC HL
  LD A,(HL)
  LD ($DDDE),A
  LD L,C
  LD DE,$DDCA
  CALL $DD9E              ; Call DD9E to compute font bitmap address ($6DF9 + L
                          ; * 8)
  LD DE,$DDD5
  LD A,($DDDE)
  LD L,A
  CALL $DD9E              ; Call DD9E to compute font bitmap address ($6DF9 + L
                          ; * 8)
  LD HL,$DDB0
  CALL $B07D              ; Call B07D to plot strip-encoded sprite into
                          ; offscreen buffer
  LD HL,($AFBE)           ; Load HL from Z-sort insertion scratch pointer
                          ; (16-bit)
  LD A,($DDDD)
  DEC A
  JP NZ,$DCB9
  LD HL,($AF6F)           ; Load HL from current entity record pointer in $A000
                          ; (16-bit)
  LD A,($AF1A)            ; Load A from remaining dirty rectangles to blit
  DEC A
  JP NZ,$DC34
  CALL $B77D              ; Call B77D to tick pending bonus points ($B05A) into
                          ; 6-digit BCD score
  LD A,($AF09)            ; Load A from active dirty-rectangle / entity counter
  LD B,A
  LD A,$06
  SUB B
  JR Z,$DD93
  JR C,$DD93
  ADD A,A
  ADD A,A
  ADD A,A
  LD H,A
  LD L,$00
  DEC L
  JR NZ,$DD8D
  DEC H
  JR NZ,$DD8D
  LD A,($AF2B)            ; Load A from active viewport scroll / burnout state
                          ; code
  CP $07
  JR C,$DD9D
  CALL $C05A              ; Call C05A to blit offscreen isometric viewport
                          ; ($8300) to screen ($4000) and update attributes
  RET

; Multiply glyph code L by 8 and add font base ($6DF9)
;
; Computes bitmap address in 6DF9 for a mini-font glyph stamped onto an enemy
; droid.
  LD H,$00
  ADD HL,HL
  ADD HL,HL
  ADD HL,HL
  LD BC,($61BC)           ; Load BC from master pointer to 184-glyph custom
                          ; font ($6DF9)
  ADD HL,BC
  LD BC,$0008
  LDIR
  RET

; Sprite renderer local scratch and mask tables
;
; 49 bytes of local variables and bitmask tables for DB8C.
  DEFB $00,$00,$04,$F8,$F0,$88,$FF,$FF
  DEFB $FF,$FF,$FF,$FF,$FF,$FF,$00,$F0
  DEFB $88,$FF,$FF,$FF,$FF,$FF,$FF,$FF
  DEFB $FF,$F8,$F0,$08,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$F0,$08,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00

; Check entity-to-entity bounding-box collision
;
; Tests active entity (AF77-AF79) against every other entity in A000 for 3D
; proximity collision.
  LD HL,$A000             ; Point HL at active droid and projectile entity
                          ; table ($A000)
  LD C,$08
  LD A,($AF77)            ; Load A from active entity world X coordinate
  SUB C
  LD E,A
  LD A,($AF78)            ; Load A from active entity world Y coordinate
  SUB C
  LD D,A
  LD A,($AF79)            ; Load A from active entity elevation Z
  AND $7F
  SUB $07
  LD B,A
  LD A,$01
  LD ($AF06),A            ; Store A in general loop / height counter
  LD A,(HL)
  CP $FF
  JR NZ,$DE0F
  LD A,$80
  LD ($DE40),A
  LD ($DE41),A
  XOR A
  LD ($AF06),A            ; Store A in general loop / height counter
  LD HL,$AF8B             ; Point HL at KLP 2 entity type marker ($7F)
  INC HL
  LD A,(HL)
  INC HL
  SUB E
  CP $11
  JR NC,$DE32
  LD ($DE40),A
  LD A,(HL)
  SUB D
  CP $11
  JR NC,$DE32
  LD ($DE41),A
  INC HL
  LD A,(HL)
  AND $7F
  DEC HL
  SUB B
  CP $0F
  JR NC,$DE32
  LD A,$01
  DEC HL
  DEC HL
  RET
  LD A,B
  LD BC,$000A
  ADD HL,BC
  LD B,A
  LD A,($AF06)            ; Load A from general loop / height counter
  AND A
  JR NZ,$DDFB
  XOR A
  RET

; Collision result flags
;
; 2 bytes storing collision hit flags between DDDF and D5BB.
  DEFB $00,$00

; Saturating subtract C from (HL) [copy 1]
;
; Subtracts C from (HL), clamping at 0. Used for combat/collision damage;
; identical to E6BE.
;
; HL Pointer to byte variable
; C Amount to subtract
  LD A,(HL)
  SUB C
  JR NC,$DE47
  XOR A
  LD (HL),A
  RET

; Reset fire/grapple latch and refresh HUD mode
;
; Clears AF68 and refreshes the HUD control mode bar via B616.
  XOR A
  LD ($AF68),A            ; Store A in grapple / mode-switch latch flag
  CALL $B616              ; Call B616 to refresh active HUD control mode label
                          ; (MOBILE/WEAPON/GRAPPLE)
  LD A,$18
  LD HL,$5AAE
  LD (HL),A
  RET

; Map weapon/device selector into HUD icon index
;
; Translates B005 via the 4-byte table at DE6C.
  LD A,($B005)            ; Load A from active weapon/device HUD indicator
                          ; selector
  RLA
  RLA
  RLA
  AND $03
  LD E,A
  LD D,$00
  LD HL,$DE6C
  ADD HL,DE
  LD A,(HL)
  LD HL,$5AB1
  LD (HL),A
  RET

; HUD indicator lookup table
;
; 4 bytes ($20, $30, $18, $97) used by DE57.
  DEFB $20,$30,$18,$97

; Main game entry point, IM2 setup, city/level init & main game loop
;
; Primary entry point (PC = DE70). Installs IM 2 (BD2D), runs Control Selection
; (B926) and Title screen, spawns 8x12 procedural droids in A1B0 renders the
; isometric level (BE38), and executes the main gameplay and smooth-scrolling
; loop.
;
; Install the IM 2 interrupt handler (writing 'JP $BD2D' at $E6E6 and filling
; $9C00-$9D00 with $E6), then display the Control Selection menu and
; Title/High-Score screen.
  LD HL,$E6E6             ; Point HL at IM2 vector jump target ($E6E6)
  LD (HL),$C3             ; Write opcode $C3 (JP) at $E6E6 (overwriting
                          ; orphaned dead code!)
  INC HL
  LD DE,$BD2D             ; Load IM2 sound/interrupt handler address (BD2D)
                          ; into DE
  LD (HL),E
  INC HL
  LD (HL),D
  DI
  LD A,$9C
  LD I,A                  ; Set interrupt vector page register I = $9C
  IM 2                    ; Switch Z80 to Interrupt Mode 2 (vectors via I=$9C
                          ; -> $E6E6 -> BD2D)
  LD HL,$9C00             ; Fill 257-byte IM2 vector table ($9C00-$9D00) with
                          ; $E6 -> vectors to $E6E6
  LD (HL),$E6
  LD BC,$0100
  LD DE,$9C01
  LDIR
  EI
  CALL $B926              ; Call B926 to display and run Control Selection menu
; This entry point is used by the routine at E2E6.
  CALL $B8FB              ; Call B8FB to draw blank framed screen with
                          ; QUAZATRON title logo
  LD HL,$E639
  CALL $B5BC              ; Call B5BC to paint attribute rectangles from list
                          ; at HL
  LD HL,$E63F
  CALL $B297              ; Call B297 to batch-print list of positioned
                          ; strings/sentences at HL
  LD DE,$40F0
  LD HL,$E632
  CALL $B1FB              ; Call B1FB to print custom-encoded string at DE
                          ; (saving line start)
  INC E
  LD HL,$E628             ; Point HL at high score initials string ('SRT   ')
  CALL $B1FB              ; Call B1FB to print custom-encoded string at DE
                          ; (saving line start)
  LD A,$06
  CALL $B6E9              ; Call B6E9 to play beeper music / jingle A
                          ; (0-5=jingles, 6=title theme at $EC00; Fire skips)
                          ; [tune #6: Title screen theme ($EC00)]
  CALL $B87C              ; Call B87C to initialise red bottom HUD panel and
                          ; reset score to 000000
; Initialise a new game: reset KLP 2 to starting components ($E67C), set City 0
; (QUAZATRON), and display the transport banner.
  CALL $E67C              ; Call E67C to reset KLP 2 to starting components
                          ; ($6C00) and full energy capacity
  XOR A                   ; Start new game at City 0 (QUAZATRON)
; This entry point is used by the routine at E2E6.
  LD ($AF0C),A            ; Store A in current city index (0=Quazatron ..
                          ; 7=IBMOS)
  CALL $B8FB              ; Call B8FB to draw blank framed screen with
                          ; QUAZATRON title logo
  LD DE,$4824
  LD A,$99
  CALL $B265              ; Call B265 to print word-indexed sentence from $73B9
                          ; at DE ("PREPARE TO TRANSPORT TO / THE CITY OF")
  LD A,($AF0C)            ; Load A from current city index (0=Quazatron ..
                          ; 7=IBMOS)
  ADD A,$CC
  CALL $B1ED              ; Call B1ED to look up word in $77C0 dictionary
  CALL $B1FB              ; Call B1FB to print custom-encoded string at DE
                          ; (saving line start)
  XOR A
  CALL $B6E9              ; Call B6E9 to play beeper music / jingle A
                          ; (0-5=jingles, 6=title theme at $EC00; Fire skips)
                          ; [tune #0: Grapple start / New city ($B750)]
  LD HL,$A180             ; Point HL at sprite scratchpad buffer ($A180)
  LD (HL),$FF
  LD HL,$9D02
  LD ($B009),HL           ; Store HL in sprite save-buffer allocation pointer
                          ; (16-bit)
  LD A,$3F
  LD ($AF93),A            ; Store A in KLP 2 current energy level (0-$3F)
  LD A,$10
  LD ($AF1E),A            ; Store A in KLP 2 level spawn camera X
  LD ($AF1F),A            ; Store A in KLP 2 level spawn camera Y
  LD A,$F8
  LD ($AF21),A            ; Store A in KLP 2 level spawn world Y
  LD A,$08
  LD ($AF20),A            ; Store A in KLP 2 level spawn world X
  CALL $B5A3              ; Call B5A3 to generate pseudo-random byte in A
                          ; (ROM-seeded)
  AND $03
  LD ($AF0B),A            ; Store A in current city level (0-7)
  LD HL,$A42B             ; Point HL at blank 1-byte dummy sprite pointer
                          ; ($A42B)
  LD ($AF9A),HL           ; Store HL in KLP 2 chassis sprite pointer (16-bit)
  LD HL,$A403             ; Point HL at entity/droid/weapon/explosion sprite
                          ; pointer table ($A403)
  LD ($AFC2),HL           ; Store HL in active sprite pointer table ($9603
                          ; tiles or $A403 sprites)
  LD A,$01
  LD ($AF7D),A            ; Store A in active entity animation timer (hi) /
                          ; frame index (lo)
  LD A,$02
  CALL $B4F1              ; Call B4F1 to look up sprite pointer A in active
                          ; table ($AFC2) (sprite #2)
  LD A,$33
  CALL $B4F1              ; Call B4F1 to look up sprite pointer A in active
                          ; table ($AFC2) (sprite #51)
  LD A,$3B
  CALL $B4F1              ; Call B4F1 to look up sprite pointer A in active
                          ; table ($AFC2) (sprite #59)
  LD A,$54
  CALL $B4F1              ; Call B4F1 to look up sprite pointer A in active
                          ; table ($AFC2) (sprite #84)
; Procedurally populate all 8 levels in the $A1B0 droid roster (12 enemy droids
; per level, scaling class difficulty by level and city).
  LD A,($AF0C)            ; Scale max enemy droid class by current city ($AF0C
                          ; * 4 + 6)
  ADD A,A
  ADD A,A
  ADD A,$06
  LD L,A
  LD DE,$A1B0             ; Point DE at 8-level droid roster ($A1B0, 36
                          ; bytes/level)
  LD H,$08
  LD B,$06
  LD A,$08
  SUB H
  ADD A,A
  ADD A,A
  INC A
  LD C,A
  CALL $B5A3              ; Call B5A3 to generate pseudo-random byte in A
                          ; (ROM-seeded)
  AND $03
  ADD A,C
  LD (DE),A
  INC DE
  CALL $E6C5              ; Call E6C5 to generate random grid-aligned spawn
                          ; coordinates for a level droid
  LD A,L
  ADD A,C
  CP $20
  JR C,$DF54
  LD A,$1F
  LD C,A
  CALL $B5A3              ; Call B5A3 to generate pseudo-random byte in A
                          ; (ROM-seeded)
  AND $1F
  CP C
  JR C,$DF61
  SRA A
  JR $DF5A
  INC A
  LD (DE),A
  INC DE
  CALL $E6C5              ; Call E6C5 to generate random grid-aligned spawn
                          ; coordinates for a level droid
  DJNZ $DF3A
  DEC H
  JR NZ,$DF38
  LD HL,$8078             ; Initialise all 8 levels to 12 remaining droids
                          ; ($0C) at $8078-$807F
  LD B,$08
  LD (HL),$0C
  INC HL
  DJNZ $DF71
; Enter the active level ($AF0B): calculate wall texture style ($B008), level
; map pointer ($AFB4), colour palette ($B044-$B045), spawn KLP 2 and level
; droids, and render the initial isometric viewport ($BE38).
  LD A,($AF0B)            ; Compute per-level wall texture style ((city +
                          ; level) & 3) * 8 + 2
  LD B,A
  LD A,($AF0C)            ; Load A from current city index (0=Quazatron ..
                          ; 7=IBMOS)
  ADD A,B
  AND $03
  ADD A,A
  ADD A,A
  ADD A,A
  INC A
  INC A
  LD ($B008),A            ; Store A in active level isometric wall texture base
                          ; (2, 10, 18 or 26)
  LD HL,($61AC)           ; Load HL from master pointer to 8 city level maps
                          ; ($61C5)
  LD C,$00
  ADD HL,BC
  LD ($AFB4),HL           ; Store HL in pointer to active 256-byte level map
                          ; ($61C5 + lvl*256)
  LD B,$00
  LD A,($AF21)            ; Load A from KLP 2 level spawn world Y
  LD ($AF8D),A            ; Store A in KLP 2 world Y coordinate
  AND $F0
  LD C,A
  LD A,($AF20)            ; Load A from KLP 2 level spawn world X
  LD ($AF8C),A            ; Store A in KLP 2 world X coordinate
  RRA
  RRA
  RRA
  RRA
  AND $0F
  OR C
  LD C,A
  ADD HL,BC
  LD A,(HL)
  RRA
  AND $78
  LD ($AF8E),A            ; Store A in KLP 2 world elevation Z
  SRA A
  SRA A
  LD D,A
  LD A,($AF1E)            ; Load A from KLP 2 level spawn camera X
  ADD A,D
  LD C,A
  LD ($AF1C),A            ; Store A in viewport camera origin X (half-tiles)
  LD A,($AF1F)            ; Load A from KLP 2 level spawn camera Y
  SUB D
  LD B,A
  LD ($AF1D),A            ; Store A in viewport camera origin Y (half-tiles)
  CALL $E69F              ; Call E69F to project isometric map offsets (B, C)
                          ; to screen pixel offsets ($AF25, $AF27)
  LD A,$04
  LD ($AFA4),A            ; Store A in KLP 2 visual turn/angle counter
  XOR A
  LD ($B05C),A            ; Store A in KLP 2 Disruptor flash active flag (1 =
                          ; damage all unshielded enemies on screen)
  LD ($B061),A            ; Store A in KLP 2 weapon recharge / firing cooldown
                          ; timer (ticked down by Power unit at $E33E)
  LD ($AF00),A            ; Store A in enemy Disruptor flash state (0=none,
                          ; 1=flash pending, 2=apply damage)
  LD ($B005),A            ; Store A in active weapon/device HUD indicator
                          ; selector
  LD ($AFA5),A            ; Store A in KLP 2 movement/collision status flag
  LD ($AF8F),A            ; Store A in KLP 2 X velocity
  LD ($AF90),A            ; Store A in KLP 2 Y velocity
  LD ($AF91),A            ; Store A in KLP 2 facing / movement state
  LD ($AFA7),A            ; Store A in fire-held / grapple-engaged flag
  LD ($AF97),A            ; Store A in KLP 2 turret animation flag
  LD ($AF98),A            ; Store A in KLP 2 weapon recoil / turret state
  LD ($AFA2),A            ; Store A in KLP 2 current facing direction (0-7)
  LD ($AFA3),A            ; Store A in KLP 2 target facing direction (0-7)
  LD ($AF86),A            ; Store A in KLP 2 weapon firing cooldown counter
  LD ($AFA8),A            ; Store A in active weapon/disruptor timer
  LD ($AF09),A            ; Store A in active dirty-rectangle / entity counter
  LD ($AF2B),A            ; Store A in active viewport scroll / burnout state
                          ; code
  CALL $DE49              ; Call DE49 to clear fire/grapple latch ($AF68) and
                          ; refresh HUD control mode
  LD HL,$B024             ; Point HL at 32-column terrain/void vertical
                          ; attribute boundary buffer
  LD B,$10
  LD (HL),$00
  INC HL
  LD (HL),$FF
  INC HL
  DJNZ $E00B
  LD HL,$AF36             ; Point HL at full/scroll viewport parameter template
                          ; table ($AF36-$AF67)
  LD DE,$AF2C             ; Point DE at remaining isometric scroll steps
  LD BC,$000A
  LDIR
  LD HL,$B024             ; Point HL at 32-column terrain/void vertical
                          ; attribute boundary buffer
  LD B,$20
  LD (HL),$FF
  INC HL
  DJNZ $E023
  LD A,($AF0C)            ; Select level colour palette pair from $B014 indexed
                          ; by (level - city) & 7
  LD B,A
  LD A,($AF0B)            ; Load A from current city level (0-7)
  SUB B
  AND $07
  ADD A,A
  LD E,A
  LD D,$00
  LD HL,$B014             ; Point HL at 8 level colour attribute pairs (void
                          ; attr, playfield attr)
  ADD HL,DE
  LD A,(HL)
  LD ($B044),A            ; Store A in active level void/border attribute byte
  INC HL
  LD A,(HL)
  LD ($B045),A            ; Store A in active level playfield attribute byte
  CALL $BE38              ; Call BE38 to render full 3D isometric city viewport
                          ; into offscreen buffer ($8080)
  LD HL,$A403             ; Point HL at entity/droid/weapon/explosion sprite
                          ; pointer table ($A403)
  LD ($AFC2),HL           ; Store HL in active sprite pointer table ($9603
                          ; tiles or $A403 sprites)
  LD A,$2B
  CALL $B4F1              ; Call B4F1 to look up sprite pointer A in active
                          ; table ($AFC2) (sprite #43)
  LD ($AF7F),HL           ; Store HL in active entity sprite table pointer
                          ; (16-bit)
  LD A,($AF0B)            ; Load A from current city level (0-7)
  CALL $E690              ; Call E690 to compute level droid roster pointer
                          ; ($A1B0 + A * 36)
  LD A,$0C
  LD DE,$A000             ; Point DE at active droid and projectile entity
                          ; table ($A000)
  LD ($AF06),A            ; Store A in general loop / height counter
  LD A,(HL)
  CP $FF
  JR Z,$E0B9
  LD ($AF76),A            ; Store A in active entity type ID ($7F=KLP 2,
                          ; 1-32=enemy droid, >=$30=projectile)
  LD (DE),A
  INC DE
  INC HL
  LD A,(HL)
  ADD A,$08
  LD (DE),A
  LD A,(HL)
  RRA
  RRA
  RRA
  RRA
  AND $0F
  LD C,A
  INC HL
  INC DE
  LD A,(HL)
  LD B,A
  ADD A,$08
  LD (DE),A
  INC DE
  INC HL
  LD ($AF71),HL           ; Store HL in saved entity record pointer in $A000
                          ; (16-bit)
  LD A,B
  OR C
  LD C,A
  LD B,$00
  LD HL,($AFB4)           ; Load HL from pointer to active 256-byte level map
                          ; ($61C5 + lvl*256)
  ADD HL,BC
  LD A,(HL)
  LD C,A
  RRA
  AND $78
  LD (DE),A
  INC DE
  XOR A
  LD B,$04
  LD (DE),A
  INC DE
  DJNZ $E098
  LD A,$3F
  LD (DE),A
  INC DE
  LD HL,($AF7F)           ; Load HL from active entity sprite table pointer
                          ; (16-bit)
  EX DE,HL
  LD (HL),E
  INC HL
  LD (HL),D
  INC HL
  LD (HL),$03
  INC HL
  EX DE,HL
  LD HL,$AF09             ; Point HL at active dirty-rectangle / entity counter
  INC (HL)
  LD HL,($AF71)           ; Load HL from saved entity record pointer in $A000
                          ; (16-bit)
  LD A,($AF06)            ; Load A from general loop / height counter
  DEC A
  JR NZ,$E05F
  LD A,$FF
  LD (DE),A
  LD ($B012),DE           ; Store DE in current tail pointer of active entity
                          ; table $A000 (16-bit)
  LD A,($AF09)            ; Load A from active dirty-rectangle / entity counter
  AND A
  JR NZ,$E0CE
  LD A,$08
  LD ($B045),A            ; Store A in active level playfield attribute byte
  LD ($B044),A            ; Store A in active level void/border attribute byte
  CALL $C05A              ; Call C05A to blit offscreen isometric viewport
                          ; ($8300) to screen ($4000) and update attributes
  LD HL,$A403             ; Point HL at entity/droid/weapon/explosion sprite
                          ; pointer table ($A403)
  LD ($AFC2),HL           ; Store HL in active sprite pointer table ($9603
                          ; tiles or $A403 sprites)
  LD A,$01
  LD ($AF09),A            ; Store A in active dirty-rectangle / entity counter
; Main per-frame gameplay loop: update all entities ($D5BB), flush dirty
; rectangles ($E656), trigger ambient hum SFX, and perform smooth 4-way
; isometric viewport scrolling when KLP 2 nears an edge.
  CALL $D5BB              ; Call D5BB to update all active entities (KLP 2,
                          ; enemy droids, AI, weapons & combat)
  CALL $E656              ; Call E656 to flush dirty-rectangle blit queue
                          ; ($A2D1) to screen RAM
  LD A,($AF08)            ; Load A from global frame / animation counter
  AND $1F
  JR NZ,$E0F4
  LD A,($B065)            ; Load A from currently playing sound effect ID (0 =
                          ; silent)
  AND A
  JR NZ,$E0F4
  LD A,$01
  LD ($B060),A            ; Request SFX #1 (ambient hum tick) via B060
  LD A,($AF2C)            ; Check remaining scroll steps ($AF2C); scroll linear
                          ; backbuffer $8300-$95FF if active
  AND A
  JP Z,$E1AF
  DEC A
  LD ($AF2C),A            ; Store A in remaining isometric scroll steps
  LD A,($AF2B)            ; Load A from active viewport scroll / burnout state
                          ; code
  CP $0A
  JR Z,$E12C
  CP $14
  JR Z,$E146
  CP $1E
  JR Z,$E11D
  LD HL,$94FF
  LD DE,$95FF
  LD BC,$1200
  LDDR
  LD C,$01
  JR $E164
  LD HL,$8400
  LD DE,$8300             ; Point DE at linear offscreen isometric viewport
                          ; backbuffer ($8300-$95FF)
  LD BC,$1200
  LDIR
  LD C,$FF
  JR $E164
  LD HL,$8302
  LD DE,$8300             ; Point DE at linear offscreen isometric viewport
                          ; backbuffer ($8300-$95FF)
  LD BC,$12FE
  LDIR
  LD HL,$B026
  LD DE,$B024             ; Point DE at 32-column terrain/void vertical
                          ; attribute boundary buffer
  LD BC,$001E
  LDIR
  DEC HL
  DEC HL
  JR $E15D
  LD HL,$95FD
  LD DE,$95FF
  LD BC,$12FE
  LDDR
  LD HL,$B041
  LD DE,$B043
  LD BC,$001E
  LDDR
  INC HL
  LD (HL),$FF
  INC HL
  LD (HL),$FF
  JR $E18E
  LD HL,$B024             ; Point HL at 32-column terrain/void vertical
                          ; attribute boundary buffer
  LD B,$10
  LD A,(HL)
  AND A
  JR Z,$E179
  CP $FF
  JR Z,$E179
  ADD A,C
  CP $13
  JR C,$E178
  LD A,$FF
  LD (HL),A
  INC HL
  LD A,(HL)
  CP $FF
  JR Z,$E18B
  ADD A,C
  CP $FF
  JR Z,$E18B
  CP $13
  JR C,$E18A
  LD A,$FF
  LD (HL),A
  INC HL
  DJNZ $E169
  LD A,($AF34)            ; Load A from scroll step camera delta X
  LD C,A
  LD A,($AF1C)            ; Load A from viewport camera origin X (half-tiles)
  ADD A,C
  LD ($AF1C),A            ; Store A in viewport camera origin X (half-tiles)
  LD C,A
  LD A,($AF35)            ; Load A from scroll step camera delta Y
  LD B,A
  LD A,($AF1D)            ; Load A from viewport camera origin Y (half-tiles)
  ADD A,B
  LD ($AF1D),A            ; Store A in viewport camera origin Y (half-tiles)
  LD B,A
  CALL $E69F              ; Call E69F to project isometric map offsets (B, C)
                          ; to screen pixel offsets ($AF25, $AF27)
  CALL $BE38              ; Call BE38 to render full 3D isometric city viewport
                          ; into offscreen buffer ($8080)
  JP $E0DC
  XOR A
  LD ($AF2B),A            ; Store A in active viewport scroll / burnout state
                          ; code
  LD A,($AF94)            ; Load A from KLP 2 screen X coordinate
  CP $09
  JR NC,$E1BE
  LD E,$14
  JR $E1D7
  CP $F7
  JR C,$E1C6
  LD E,$0A
  JR $E1D7
  LD A,($AF95)            ; Load A from KLP 2 screen Y coordinate
  CP $18
  JR NC,$E1D1
  LD E,$28
  JR $E1D7
  CP $97
  JR C,$E1EC
  LD E,$1E
  LD D,$00
  LD A,E
  LD ($AF2B),A            ; Store A in active viewport scroll / burnout state
                          ; code
  LD HL,$AF36             ; Point HL at full/scroll viewport parameter template
                          ; table ($AF36-$AF67)
  ADD HL,DE
  LD DE,$AF2C             ; Point DE at remaining isometric scroll steps
  LD BC,$000A
  LDIR
  JP $E0DC
  LD A,($B05C)            ; Load A from KLP 2 Disruptor flash active flag (1 =
                          ; damage all unshielded enemies on screen)
  AND A
  JR Z,$E1F9
  CALL $C05A              ; Call C05A to blit offscreen isometric viewport
                          ; ($8300) to screen ($4000) and update attributes
  XOR A
  LD ($B05C),A            ; Store A in KLP 2 Disruptor flash active flag (1 =
                          ; damage all unshielded enemies on screen)
  LD A,($AF68)            ; Load A from grapple / mode-switch latch flag
  AND A
  JP Z,$E21D
  XOR A
  LD ($AFA7),A            ; Store A in fire-held / grapple-engaged flag
  LD A,($AF08)            ; Load A from global frame / animation counter
  AND $0F
  JR NZ,$E210
  LD A,$08
  LD ($B060),A            ; Request SFX #8 (interface/component beep) via B060
  LD A,($AFCA)            ; Load A from edge-triggered Fire button flag (1 =
                          ; pressed this frame)
  AND A
  JP Z,$E311
  CALL $DE49              ; Call DE49 to clear fire/grapple latch ($AF68) and
                          ; refresh HUD control mode
  JP $E311
  LD BC,$FBFE             ; Select I/O port $FBFE (keys Q, W, E, R, T)
  IN A,(C)                ; Read keys Q, W, E, R, T
  AND $02
  LD B,A
  LD A,($B05F)            ; Load A from HUD mode-toggle key debounce flag
  AND A
  LD A,B
  JR Z,$E232
  AND A
  JR Z,$E245
  XOR A
  JR $E242
  AND A
  JR NZ,$E245
  LD A,($AF0D)            ; Load A from active HUD control mode (0=MOBILE,
                          ; 1=WEAPON, 2=GRAPPLE)
  XOR $01
  LD ($AF0D),A            ; Store A in active HUD control mode (0=MOBILE,
                          ; 1=WEAPON, 2=GRAPPLE)
  CALL $B616              ; Call B616 to refresh active HUD control mode label
                          ; (MOBILE/WEAPON/GRAPPLE)
  LD A,$01
  LD ($B05F),A            ; Store A in HUD mode-toggle key debounce flag
  LD A,($B05E)            ; Load A from KLP 2 mode-switch / fire debounce
                          ; counter
  CP $08
  JR NZ,$E256
  LD A,($AFA7)            ; Load A from fire-held / grapple-engaged flag
  INC A
  CP $20
  JR NC,$E25A
  JR $E257
  XOR A
  LD ($AFA7),A            ; Store A in fire-held / grapple-engaged flag
  LD C,A
  LD A,($AFC5)            ; Load A from previous-frame fire button state (for
                          ; edge detection)
  AND A
  JR NZ,$E26A
  LD A,($AF0D)            ; Load A from active HUD control mode (0=MOBILE,
                          ; 1=WEAPON, 2=GRAPPLE)
  AND A
  JR NZ,$E280
  JP $E311
  LD A,C
  CP $08
  JR C,$E280
  LD A,($AF96)            ; Load A from map tile byte currently beneath KLP 2
  AND $07
  CP $03
  JR Z,$E2E6              ; If zero, jump to E2E6 (handle tile interactions
                          ; (lifts, terminals, rechargers), energy drain & game
                          ; over)
  CP $04
  JP Z,$E30C
  JP $E2FA
  LD A,($B05E)            ; Load A from KLP 2 mode-switch / fire debounce
                          ; counter
  CP $08
  JP Z,$E311
  ADD A,A
  LD E,A
  LD A,($B061)            ; Load A from KLP 2 weapon recharge / firing cooldown
                          ; timer (ticked down by Power unit at $E33E)
  AND A
  JP NZ,$E311
  LD A,($AF88)            ; Load A from KLP 2 installed Chassis (hi) & Weapon
                          ; (lo) byte
  AND $0F
  CP $05                  ; Weapon tier 5 (Disruptor): set KLP 2 Disruptor
                          ; blast flag ($B05C = 1), flash screen white ($0F),
                          ; cooldown $80
  JR NZ,$E2B0
  LD A,$01
  LD ($B05C),A            ; Store A in KLP 2 Disruptor flash active flag (1 =
                          ; damage all unshielded enemies on screen)
  LD A,$80
  LD ($B061),A            ; Store A in KLP 2 weapon recharge / firing cooldown
                          ; timer (ticked down by Power unit at $E33E)
  LD A,$0F
  CALL $B2E7              ; Call B2E7 to fill top 19 viewport attribute rows
                          ; with A
  LD A,$06
  LD ($B060),A            ; Request SFX #6 (grapple node capture / flash) via
                          ; B060
  JR $E311
  LD A,($AFA8)            ; Load A from active weapon/disruptor timer
  AND A
  JP NZ,$E311
  INC A
  LD ($AFA8),A            ; Store A in active weapon/disruptor timer
  LD A,$60
  LD ($B061),A            ; Store A in KLP 2 weapon recharge / firing cooldown
                          ; timer (ticked down by Power unit at $E33E)
  LD D,$00
  LD HL,$E2D6
  ADD HL,DE
  LD C,(HL)
  INC HL
  LD B,(HL)
  LD A,($AF88)            ; Load A from KLP 2 installed Chassis (hi) & Weapon
                          ; (lo) byte
  AND $0F
  OR $40
  CALL $D526              ; Call D526 to spawn projectile or explosion entity
                          ; into active entity table ($B012)
  JP $E311

; 8-direction isometric scroll/firing offset table
;
; 16 bytes storing eight signed (dX, dY) pairs.
  DEFB $FC,$04,$00,$08,$04,$04,$08,$00
  DEFB $04,$FC,$00,$F8,$FC,$FC,$F8,$00

; In-game tile interaction, energy management, level/city clear & Game Over
;
; Handles Lift (D356), Terminal (CFB8), and Energy Recharger (feature 6) tiles,
; passive power drain and overload burnout (E6BE), HUD energy bar, level droid
; saving, 2,000-pt City Completion, and Game Over / High Score initials entry.
;
; Check tile beneath KLP 2 for Lift pad ($D356), Computer Terminal ($CFB8), or
; Energy Recharger pad (feature 6, restoring $AF93 up to $AFA9).
  CALL $D356              ; Call D356 to run Inter-level Lift controller and
                          ; level transfer
  LD A,($B04C)            ; Load A from level number saved before entering lift
                          ; schematic
  LD C,A
  LD A,($AF0B)            ; Load A from current city level (0-7)
  CP C
  JP NZ,$E4CB
  CALL $C05A              ; Call C05A to blit offscreen isometric viewport
                          ; ($8300) to screen ($4000) and update attributes
  JP $E33E
; This entry point is used by the routine at DE70.
  LD A,$01
  LD ($AF68),A            ; Store A in grapple / mode-switch latch flag
  LD A,$D7
  LD HL,$5AAE
  LD (HL),A
  LD A,$09
  CALL $B5EE              ; Call B5EE to display status word A in bottom-left
                          ; HUD bar ("GRAPPLE")
  JR $E33E
; This entry point is used by the routine at DE70.
  CALL $CFB8              ; Call CFB8 to enter Computer Terminal & Droid Data
                          ; Display encyclopedia
  JR $E33E
; This entry point is used by the routine at DE70.
  LD A,($AF96)            ; Load A from map tile byte currently beneath KLP 2
  LD C,A
  AND $0F
  CP $06                  ; Check if standing on an Energy Recharger pad
                          ; (feature 6)
  JR NZ,$E33E
  LD A,C
  RRA
  AND $78
  LD C,A
  LD A,($AF8E)            ; Load A from KLP 2 world elevation Z
  AND $78
  CP C
  JR NZ,$E33E
  LD A,($AFA9)            ; Load A from KLP 2 maximum energy capacity (decays
                          ; if overloaded)
  LD C,A
  LD A,($AF93)            ; Load A from KLP 2 current energy level (0-$3F)
  AND A
  JR Z,$E33E
  INC A                   ; Increment KLP 2 energy ($AF93) up to max capacity
                          ; ($AFA9)
  CP C
  JR NC,$E33E
  LD ($AF93),A            ; Store A in KLP 2 current energy level (0-$3F)
  LD A,$0B
  LD ($B060),A            ; Request SFX #11 (energy recharger tick) via B060
; Tick KLP 2 weapon recharge ($B061) faster with higher Power units, process
; enemy Disruptor flash damage ($AF00, blocked by Disruptor Shields $AF8A bit 6
; = $40), apply 64-frame overload burnout decay ($AFAA, lowered by Power Boost
; / raised by Overdrive & Shields), and redraw the yellow HUD energy bar
; ($5AA2).
  LD HL,$B061             ; Point HL at KLP 2 weapon recharge / firing cooldown
                          ; timer (ticked down by Power unit at $E33E)
  LD A,($AF89)            ; Tick weapon recharge timer $B061 down by (10 +
                          ; power_tier * 4) — stronger Power units recharge
                          ; faster
  RRA
  RRA
  AND $3C
  ADD A,$0A
  LD C,A
  CALL $E6BE              ; Call E6BE to saturating subtract C from (HL),
                          ; clamping at 0 [energy drain]
  LD A,($AF00)            ; Load A from enemy Disruptor flash state (0=none,
                          ; 1=flash pending, 2=apply damage)
  CP $02
  JR Z,$E366
  AND A
  JR Z,$E38A
  LD A,$06
  LD ($B060),A            ; Request SFX #6 (grapple node capture / flash) via
                          ; B060
  LD A,$0F
  CALL $B2E7              ; Call B2E7 to fill top 19 viewport attribute rows
                          ; with A
  LD A,$02
  JR $E387
  CALL $C05A              ; Call C05A to blit offscreen isometric viewport
                          ; ($8300) to screen ($4000) and update attributes
  LD A,($AF8A)            ; Enemy Disruptor hit: check KLP 2 Device byte
                          ; ($AF8A) bit 6 ($40) = Disruptor Shields (Device
                          ; $45)
  AND $40                 ; Bit 6 set (Disruptor Shields fitted) -> KLP 2 is
                          ; completely immune to enemy Disruptor flashes
                          ; ($E386)!
  JR NZ,$E386
  LD A,($AF88)            ; Unshielded KLP 2 takes enemy Disruptor damage = (24
                          ; + city) - KLP 2 chassis_tier * 2
  RRA
  RRA
  RRA
  AND $0E
  LD C,A
  LD A,($AF0C)            ; Load A from current city index (0=Quazatron ..
                          ; 7=IBMOS)
  ADD A,$18
  SUB C
  LD C,A
  LD HL,$AF93             ; Point HL at KLP 2 current energy level (0-$3F)
  CALL $E6BE              ; Call E6BE to saturating subtract C from (HL),
                          ; clamping at 0 [energy drain]
  XOR A
  LD ($AF00),A            ; Store A in enemy Disruptor flash state (0=none,
                          ; 1=flash pending, 2=apply damage)
  LD A,($AF08)            ; Load A from global frame / animation counter
  AND $3F
  JR NZ,$E3AB
  LD A,($AFAA)            ; Every 64 frames, decay KLP 2 max capacity $AFA9 by
                          ; ($AFAA >> 1) + 1 (Power Boost minimises $AFAA to 1;
                          ; Overdrive/Shields/Ram raise it)
  SRA A
  INC A
  LD C,A
  LD HL,$AFA9             ; Point HL at KLP 2 maximum energy capacity (decays
                          ; if overloaded)
  CALL $E6BE              ; Call E6BE to saturating subtract C from (HL),
                          ; clamping at 0 [energy drain]
  LD A,($AF93)            ; Load A from KLP 2 current energy level (0-$3F)
  LD C,A
  LD A,($AFA9)            ; Load A from KLP 2 maximum energy capacity (decays
                          ; if overloaded)
  CP C
  JR NC,$E3AB
  LD ($AF93),A            ; Store A in KLP 2 current energy level (0-$3F)
  LD A,($AF93)            ; Load A from KLP 2 current energy level (0-$3F)
  AND A
  JR Z,$E3EB
  LD HL,$5AA2             ; Point HL at yellow HUD energy bar attributes
                          ; ($5AA2)
  CP $08
  JR NC,$E3D2
  LD A,($AF08)            ; Load A from global frame / animation counter
  ADD A,$0F
  AND $0F
  JR NZ,$E3C6
  LD A,$0D
  LD ($B060),A            ; Request SFX #13 (terminal/level access chime) via
                          ; B060
  LD A,(HL)
  CP $80
  JR NC,$E3DA
  LD A,$22
  CALL $B5EE              ; Call B5EE to display status word A in bottom-left
                          ; HUD bar ("POWER")
  JR $E3DA
  LD A,(HL)
  CP $80
  JR C,$E3DA
  CALL $B616              ; Call B616 to refresh active HUD control mode label
                          ; (MOBILE/WEAPON/GRAPPLE)
  LD HL,$8078             ; Point HL at remaining active droid counts per level
                          ; (8 bytes, levels 0-7)
  LD B,$08
  XOR A
  ADD A,(HL)
  INC HL
  DJNZ $E3E0
  AND A
  JP Z,$E513
  JP $E0DC
; KLP 2 energy depleted (burnout): animate explosion, reset to base KLP 2
; chassis if spare components burnt out, or transition to Game Over.
  LD HL,($B012)           ; Load HL from current tail pointer of active entity
                          ; table $A000 (16-bit)
  INC HL
  LD ($E6BC),HL           ; Store HL in saved entity table tail pointer during
                          ; burnout
  LD A,$80
  LD ($AF93),A            ; Store A in KLP 2 current energy level (0-$3F)
  LD A,$04
  LD ($AF06),A            ; Store A in general loop / height counter
  LD (HL),$80
  INC HL
  CALL $B5A3              ; Call B5A3 to generate pseudo-random byte in A
                          ; (ROM-seeded)
  AND $0F
  SUB $08
  LD C,A
  LD A,($AF8C)            ; Load A from KLP 2 world X coordinate
  ADD A,C
  LD (HL),A
  INC HL
  CALL $B5A3              ; Call B5A3 to generate pseudo-random byte in A
                          ; (ROM-seeded)
  AND $0F
  SUB $08
  LD C,A
  LD A,($AF8D)            ; Load A from KLP 2 world Y coordinate
  ADD A,C
  LD (HL),A
  INC HL
  LD DE,$AF8E             ; Point DE at KLP 2 world elevation Z
  LD A,(DE)
  AND $7F
  LD (HL),A
  INC HL
  INC DE
  LD A,(DE)
  LD (HL),A
  INC HL
  XOR A
  LD (HL),A
  INC HL
  LD (HL),A
  INC HL
  LD A,C
  AND $03
  OR $D0
  LD (HL),A
  INC HL
  LD (HL),$30
  INC HL
  LD DE,$A493             ; Point DE at 7-frame droid explosion sprite pointer
                          ; sub-table ($A493)
  LD (HL),E
  INC HL
  LD (HL),D
  INC HL
  LD (HL),$06
  INC HL
  LD A,($AF06)            ; Load A from general loop / height counter
  DEC A
  JR NZ,$E3F9
  LD ($B012),HL           ; Store HL in current tail pointer of active entity
                          ; table $A000 (16-bit)
  LD (HL),$FF
  LD A,($AF09)            ; Load A from active dirty-rectangle / entity counter
  LD ($E6BB),A            ; Store A in saved entity count during KLP 2 burnout
                          ; animation
  LD C,$44
  LD A,($AF89)            ; Load A from KLP 2 installed Power byte (hi nibble =
                          ; tier 0-7)
  AND $0F
  LD A,$05
  JR Z,$E45F
  INC A
  LD C,$26
  LD ($AF2B),A            ; Store A in active viewport scroll / burnout state
                          ; code
  SUB $05
  LD ($AF09),A            ; Store A in active dirty-rectangle / entity counter
  LD A,C
  CALL $B5EE              ; Call B5EE to display status word A in bottom-left
                          ; HUD bar
  LD A,$F0
  LD ($AF08),A            ; Store A in global frame / animation counter
  LD HL,$A320             ; Point HL at Z-sorted isometric sprite render list
                          ; ($A320)
  LD ($AFC0),HL           ; Store HL in current tail pointer of $A320 Z-sorted
                          ; render list (16-bit)
  LD (HL),$FF
  LD A,$11
  LD ($B060),A            ; Request SFX #17 (procedural white-noise explosion)
                          ; via B060
  LD HL,($E6BC)           ; Load HL from saved entity table tail pointer during
                          ; burnout
  CALL $D5C9              ; Call D5C9 to process active entities starting from
                          ; pointer HL
  CALL $E656              ; Call E656 to flush dirty-rectangle blit queue
                          ; ($A2D1) to screen RAM
  LD A,($AF08)            ; Load A from global frame / animation counter
  CP $80
  JR NC,$E470
  LD HL,($E6BC)           ; Load HL from saved entity table tail pointer during
                          ; burnout
  DEC HL
  LD ($B012),HL           ; Store HL in current tail pointer of active entity
                          ; table $A000 (16-bit)
  LD A,($E6BB)            ; Load A from saved entity count during KLP 2 burnout
                          ; animation
  LD ($AF09),A            ; Store A in active dirty-rectangle / entity counter
  LD A,($AF2B)            ; Load A from active viewport scroll / burnout state
                          ; code
  CP $05
  JP Z,$E560
  CALL $E67C              ; Call E67C to reset KLP 2 to starting components
                          ; ($6C00) and full energy capacity
  LD A,$07
  LD ($AF93),A            ; Store A in KLP 2 current energy level (0-$3F)
  LD A,$25
  LD ($B063),A            ; Store A in HUD target enemy droid code character 1
  LD ($B064),A            ; Store A in HUD target enemy droid code character 2
  CALL $B872              ; Call B872 to print target enemy droid 2-char code
                          ; on HUD panel
  CALL $B8FB              ; Call B8FB to draw blank framed screen with
                          ; QUAZATRON title logo
  LD DE,$4823
  LD A,$9B
  CALL $B265              ; Call B265 to print word-indexed sentence from $73B9
                          ; at DE ("INTERFACED PARTS BURNT OUT")
  LD A,$02
  CALL $B6E9              ; Call B6E9 to play beeper music / jingle A
                          ; (0-5=jingles, 6=title theme at $EC00; Fire skips)
                          ; [tune #2: Grapple Failed / Parts burnt out ($B764)]
  CALL $C05A              ; Call C05A to blit offscreen isometric viewport
                          ; ($8300) to screen ($4000) and update attributes
  JP $E0DC
; Save surviving enemy droids from the active entity table ($A000) back into
; the level roster ($A1B0) before transferring levels.
  LD A,($B04C)            ; Load A from level number saved before entering lift
                          ; schematic
  CALL $E690              ; Call E690 to compute level droid roster pointer
                          ; ($A1B0 + A * 36)
  EX DE,HL
  LD HL,$A000             ; Point HL at active droid and projectile entity
                          ; table ($A000)
  LD A,$0C
  LD ($AF06),A            ; Store A in general loop / height counter
  LD A,(HL)
  CP $FF
  JR Z,$E507
  AND $7F
  CP $21
  JR NC,$E501
  AND A
  JR Z,$E501
  LD (DE),A
  INC DE
  INC HL
  LD A,(HL)
  AND $F0
  LD (DE),A
  INC DE
  INC HL
  LD A,(HL)
  AND $F0
  LD (DE),A
  INC DE
  LD A,(HL)
  LD BC,$000A
  ADD HL,BC
  LD A,($AF06)            ; Load A from general loop / height counter
  DEC A
  JR $E4D7
  LD BC,$000C
  ADD HL,BC
  JR $E4DA
  LD A,($AF06)            ; Load A from general loop / height counter
  AND A
  JR Z,$E510
  LD A,$FF
  LD (DE),A
  JP $DF76
; City completed: display congratulatory banner, award 2,000 bonus points
; ($07D0), and advance to the next of the 8 cities.
  CALL $B8FB              ; Call B8FB to draw blank framed screen with
                          ; QUAZATRON title logo
  LD A,$CA
  CALL $B1ED              ; Call B1ED to look up word in $77C0 dictionary
                          ; ("WELL DONE KLP 2")
  LD DE,$4829
  CALL $B1FB              ; Call B1FB to print custom-encoded string at DE
                          ; (saving line start)
  LD A,$C9
  CALL $B1ED              ; Call B1ED to look up word in $77C0 dictionary ("THE
                          ; CITY OF")
  LD DE,$4868
  CALL $B1FB              ; Call B1FB to print custom-encoded string at DE
                          ; (saving line start)
  INC DE
  LD A,($AF0C)            ; Load A from current city index (0=Quazatron ..
                          ; 7=IBMOS)
  ADD A,$CC
  CALL $B1ED              ; Call B1ED to look up word in $77C0 dictionary
  CALL $B1FB              ; Call B1FB to print custom-encoded string at DE
                          ; (saving line start)
  LD A,$D4
  CALL $B1ED              ; Call B1ED to look up word in $77C0 dictionary
                          ; ("COMPLETED")
  LD DE,$48AC
  CALL $B1FB              ; Call B1FB to print custom-encoded string at DE
                          ; (saving line start)
  LD DE,$07D0             ; Add 2,000 bonus points ($07D0) to pending score
                          ; ($B05A) for completing city
  LD HL,($B05A)           ; Load HL from pending bonus points waiting to tick
                          ; into score (16-bit)
  ADD HL,DE
  LD ($B05A),HL           ; Store HL in pending bonus points waiting to tick
                          ; into score (16-bit)
  CALL $B77D              ; Call B77D to tick pending bonus points ($B05A) into
                          ; 6-digit BCD score
  LD A,$0E
  LD ($B060),A            ; Request SFX #14 (lift ascending step tone) via B060
  JR NZ,$E54D
  LD A,($AF0C)            ; Load A from current city index (0=Quazatron ..
                          ; 7=IBMOS)
  INC A                   ; Advance to next city (wrapping 0..7 across all 8
                          ; computer-themed cities)
  AND $07
  JP $DEBF
; Game Over: flush remaining score, compare against high score ($E633), and if
; beaten prompt the player to enter 3 initials ('INPUT YOUR INITIALS').
  LD A,$0F
  CALL $B81F              ; Call B81F to run static-noise screen transition
                          ; effect
  CALL $B8FB              ; Call B8FB to draw blank framed screen with
                          ; QUAZATRON title logo
  LD DE,$482A
  LD A,$33
  CALL $B1ED              ; Call B1ED to look up word in $77C0 dictionary
                          ; ("TRANSMISSION /  /  TERMINATED")
  CALL $B1FB              ; Call B1FB to print custom-encoded string at DE
                          ; (saving line start)
  CALL $B77D              ; Call B77D to tick pending bonus points ($B05A) into
                          ; 6-digit BCD score
  JR NZ,$E573
  LD A,$01
  CALL $B6E9              ; Call B6E9 to play beeper music / jingle A
                          ; (0-5=jingles, 6=title theme at $EC00; Fire skips)
                          ; [tune #1: Grapple Deadlock / Game Over ($B76D)]
  LD HL,$E633             ; Compare final 6-digit score ($B054) against current
                          ; high score ($E633)
  LD DE,$B054             ; Point DE at 6-digit unpacked HUD score characters
                          ; ($B054-$B059)
  LD B,$06
  LD A,(DE)
  CP (HL)
  JR C,$E58F
  JR NZ,$E592
  INC DE
  INC HL
  DJNZ $E585
  JP $E625
  LD A,(DE)
  LD (HL),A
  INC HL
  INC DE
  DJNZ $E592
  CALL $B8FB              ; Call B8FB to draw blank framed screen with
                          ; QUAZATRON title logo
  LD HL,$E646
  CALL $B5BC              ; Call B5BC to paint attribute rectangles from list
                          ; at HL
  LD HL,$E64C
  CALL $B297              ; Call B297 to batch-print list of positioned
                          ; strings/sentences at HL
  LD HL,$E62E
  LD B,$06
  LD (HL),$25
  DEC HL
  DJNZ $E5AC
  INC HL
  LD A,$03
  LD ($AF06),A            ; Store A in general loop / height counter
  LD ($E630),HL
  LD A,$0A
  JR $E5F9
  LD ($E62F),A
  LD DE,$500D
  LD HL,$E628             ; Point HL at high score initials string ('SRT   ')
  CALL $B1FB              ; Call B1FB to print custom-encoded string at DE
                          ; (saving line start)
  LD A,$04
  CALL $B6E9              ; Call B6E9 to play beeper music / jingle A
                          ; (0-5=jingles, 6=title theme at $EC00; Fire skips)
                          ; [tune #4: Confirmation chime ($B77A)]
  CALL $B61F              ; Call B61F to read active keyboard or joystick
                          ; controls
  LD A,($AFCA)            ; Load A from edge-triggered Fire button flag (1 =
                          ; pressed this frame)
  AND A
  JR NZ,$E612
  LD A,($AFCE)            ; Load A from signed vertical input delta (-1, 0, +1)
  LD C,A
  LD A,($AFCD)            ; Load A from signed horizontal input delta (-1, 0,
                          ; +1)
  SUB C
  JR Z,$E5CF
  ADD A,A
  SBC A,A
  OR $01
  LD C,A
  LD A,($E62F)
  ADD A,C
  CP $0A
  JR C,$E5F7
  CP $26
  JR C,$E5F9
  LD A,$0A
  JR $E5F9
  LD A,$25
  LD HL,($E630)
  LD (HL),A
  INC HL
  CP $16
  JR Z,$E60A
  CP $20
  JR NZ,$E60E
  LD (HL),$28
  JR $E5BE
  LD (HL),$26
  JR $E5BE
  LD (HL),$25
  JR $E5BE
  CALL $B68B              ; Call B68B to wait for all directional and fire
                          ; controls to be released
  LD HL,($E630)
  INC HL
  LD A,(HL)
  CP $25
  JR Z,$E61F
  INC HL
  LD A,($AF06)            ; Load A from general loop / height counter
  DEC A
  JR NZ,$E5B4
  JP $DE94

; High score record (default 003000 SRT) and title screen print data
;
; 46 bytes containing high score initials ('SRT   '), 6-digit high score
; ('003000'), and title-screen layout tables.
  DEFB $06,$1C,$1B,$1D,$25,$25,$25,$0A
  DEFB $00,$00,$06,$00,$00,$03,$00,$00
  DEFB $00,$1C,$01,$E2,$58,$07,$FF,$9C
  DEFB $E4,$C0,$9E,$24,$C8,$FF,$06,$01
  DEFB $0D,$5A,$47,$FF,$9D,$E8,$C0,$9C
  DEFB $2B,$C8,$9F,$66,$C8,$FF

; Flush dirty-rectangle blit queue ($A2D1) to screen
;
; Blits all AF09 queued dirty rectangles from A2D1 to screen RAM via B424.
  LD HL,$A2D1             ; Point HL at dirty-rectangle screen blit queue
                          ; ($A2D1)
  LD ($AF18),HL           ; Store HL in current pointer into $A2D1 dirty-rect
                          ; queue (16-bit)
  LD A,($AF09)            ; Load A from active dirty-rectangle / entity counter
  AND A
  RET Z
  LD ($AF1A),A            ; Store A in remaining dirty rectangles to blit
  LD BC,$0006
  LD DE,$AF12             ; Point DE at offscreen target buffer address
                          ; (16-bit)
  LDIR
  LD ($AF18),HL           ; Store HL in current pointer into $A2D1 dirty-rect
                          ; queue (16-bit)
  CALL $B424              ; Call B424 to blit clipped 4-column dirty rectangle
                          ; to screen RAM
  LD HL,($AF18)           ; Load HL from current pointer into $A2D1 dirty-rect
                          ; queue (16-bit)
  LD A,($AF1A)            ; Load A from remaining dirty rectangles to blit
  DEC A
  JR NZ,$E661
  RET

; Reset KLP 2 to default starting components and full energy
;
; Copies KLP 2's starting 4-byte loadout from 6C00 to AF87, recalculates stats
; via BA84, and sets max energy AFA9 = 3F.
  LD HL,($61B2)           ; Load HL from master pointer to 34 droid component
                          ; loadouts ($6C00)
  LD DE,$AF87             ; Point DE at KLP 2 installed Drive byte (hi nibble =
                          ; tier 0-7)
  LD BC,$0004
  LDIR
  CALL $BA84              ; Call BA84 to recalculate KLP 2 speed ($AFA6) and
                          ; power drain ($AFAA) from components
  LD A,$3F
  LD ($AFA9),A            ; Store A in KLP 2 maximum energy capacity (decays if
                          ; overloaded)
  RET

; Compute level droid roster address ($A1B0 + A * 36)
;
; Returns HL = A1B0 + A * 36 (12 droids x 3 bytes for level A).
;
;   A Level number (0-7)
; O:HL Pointer into $A1B0 level droid roster
  LD HL,$A1B0             ; Point HL at 8-level droid roster ($A1B0, 36
                          ; bytes/level)
  ADD A,A
  ADD A,A
  LD E,A
  ADD A,A
  ADD A,E
  LD E,A
  LD D,$00
  ADD HL,DE
  ADD HL,DE
  ADD HL,DE
  RET

; Project isometric map coordinates (B, C) to screen offsets
;
; Computes AF25 = (B + C) * 4 and AF27 = (B - C) * 2.
;
; B Isometric Y offset
; C Isometric X offset
  LD A,C
  ADD A,B
  LD L,A
  ADD A,A
  SBC A,A
  LD H,A
  ADD HL,HL
  ADD HL,HL
  LD ($AF25),HL           ; Store HL in projected isometric screen X offset
                          ; (16-bit)
  LD A,B
  LD L,A
  ADD A,A
  SBC A,A
  LD H,A
  LD A,C
  ADD A,A
  SBC A,A
  LD B,A
  XOR A
  SBC HL,BC
  ADD HL,HL
  LD ($AF27),HL           ; Store HL in projected isometric screen Y offset
                          ; (16-bit)
  RET

; Saved entity count and pointer during burnout animation
;
; 3 bytes (E6BB saved AF09, E6BC saved B012) used by E2E6.
  DEFB $00,$00,$00

; Saturating subtract C from (HL) [copy 2]
;
; Subtracts C from (HL), clamping at 0. Used for energy/weapon drain and
; burnout decay; identical to DE42.
;
; HL Pointer to byte variable
; C Amount to subtract
  LD A,(HL)
  SUB C
  JR NC,$E6C3
  XOR A
  LD (HL),A
  RET

; Generate random spawn coordinates for a level droid
;
; Writes a grid-aligned X and random Y coordinate to (DE) and (DE+1) during
; droid population in DE70.
  LD A,B
  ADD A,A
  ADD A,$02
  ADD A,A
  ADD A,A
  ADD A,A
  ADD A,A
  LD (DE),A
  INC DE
  CALL $B5A3              ; Call B5A3 to generate pseudo-random byte in A
                          ; (ROM-seeded)
  AND $F0
  LD (DE),A
  INC DE
  RET



  ORG $EC00

; Title screen theme tune (beeper note sequence)
;
; 656 note period bytes terminated by FF at EE90 (657 bytes total), played by
; B6E9 (tune #6 via B740 / B74E) when DE70 displays the Title Screen (DEB5).
; Each byte sets Oscillator 1's period B (Oscillator 2 runs detuned at C = B -
; 1) for 5,168 inner-loop ticks (~0.13 s per note, ~85 seconds total; 00 =
; period 256, ~155 Hz bass). Pressing Fire skips playback.
  DEFB $00,$80,$56,$80,$00,$80,$56,$80,$00,$80,$50,$80,$00,$80,$50,$80
  DEFB $00,$80,$56,$80,$00,$80,$56,$80,$00,$80,$50,$80,$00,$80,$50,$80
  DEFB $00,$61,$80,$50,$00,$61,$80,$50,$F2,$61,$79,$48,$F2,$61,$79,$48
  DEFB $00,$6C,$56,$6C,$00,$6C,$56,$6C,$F2,$61,$50,$61,$00,$61,$50,$61
  DEFB $F2,$79,$F2,$80,$F2,$90,$F2,$A1,$F2,$AC,$F2,$C2,$F2,$AC,$F2,$A1
  DEFB $00,$A1,$00,$AC,$00,$C2,$00,$AC,$00,$A1,$00,$90,$00,$80,$00,$79
  DEFB $F2,$79,$F2,$80,$F2,$90,$F2,$A1,$F2,$AC,$F2,$C2,$F2,$AC,$F2,$A1
  DEFB $00,$A1,$00,$AC,$00,$C2,$00,$AC,$00,$A1,$00,$90,$00,$80,$00,$79
  DEFB $E7,$AC,$E7,$A1,$E7,$90,$E7,$80,$E7,$73,$E7,$61,$E7,$6C,$E7,$73
  DEFB $00,$6C,$00,$73,$00,$80,$00,$73,$00,$6C,$00,$73,$00,$80,$00,$73
  DEFB $00,$6C,$00,$61,$00,$6C,$00,$73,$00,$80,$56,$80,$00,$80,$56,$80
  DEFB $00,$80,$50,$80,$00,$80,$50,$80,$00,$80,$56,$80,$00,$80,$56,$80
  DEFB $00,$80,$50,$80,$00,$80,$50,$80,$00,$61,$80,$50,$00,$61,$80,$50
  DEFB $F2,$61,$79,$48,$F2,$61,$79,$48,$00,$6C,$56,$6C,$00,$6C,$56,$6C
  DEFB $F2,$61,$50,$61,$00,$61,$50,$61,$F2,$79,$F2,$80,$F2,$90,$F2,$A1
  DEFB $F2,$AC,$F2,$C2,$F2,$AC,$F2,$A1,$00,$A1,$00,$AC,$00,$C2,$00,$AC
  DEFB $00,$A1,$00,$90,$00,$80,$00,$79,$F2,$79,$F2,$80,$F2,$90,$F2,$A1
  DEFB $F2,$AC,$F2,$C2,$F2,$AC,$F2,$A1,$00,$A1,$00,$AC,$00,$C2,$00,$AC
  DEFB $00,$A1,$00,$90,$00,$80,$00,$79,$E7,$AC,$E7,$A1,$E7,$90,$E7,$80
  DEFB $E7,$73,$E7,$61,$E7,$6C,$E7,$73,$00,$6C,$00,$73,$00,$80,$00,$73
  DEFB $00,$6C,$00,$73,$00,$80,$00,$73,$00,$6C,$00,$61,$00,$6C,$00,$73
  DEFB $00,$61,$50,$61,$80,$61,$50,$61,$00,$56,$48,$56,$80,$56,$48,$56
  DEFB $00,$50,$40,$50,$80,$50,$40,$50,$00,$56,$48,$56,$80,$56,$48,$56
  DEFB $00,$61,$50,$61,$80,$61,$50,$61,$00,$56,$48,$56,$80,$56,$48,$56
  DEFB $00,$50,$40,$50,$80,$50,$40,$50,$00,$56,$48,$56,$80,$56,$48,$56
  DEFB $79,$90,$AC,$90,$79,$90,$AC,$90,$73,$90,$AC,$90,$73,$90,$AC,$90
  DEFB $6C,$90,$AC,$90,$6C,$90,$AC,$90,$66,$90,$AC,$90,$66,$90,$AC,$90
  DEFB $48,$56,$79,$56,$48,$56,$79,$56,$56,$90,$AC,$90,$79,$80,$79,$80
  DEFB $79,$80,$90,$A1,$AC,$C2,$CD,$C2,$CD,$C2,$F2,$00,$F2,$00,$CD,$00
  DEFB $AC,$00,$00,$80,$56,$80,$00,$80,$56,$80,$00,$80,$50,$80,$00,$80
  DEFB $50,$80,$00,$80,$56,$80,$00,$80,$56,$80,$00,$80,$50,$80,$00,$80
  DEFB $50,$80,$00,$61,$80,$50,$00,$61,$80,$50,$F2,$61,$79,$48,$F2,$61
  DEFB $79,$48,$00,$6C,$56,$6C,$00,$6C,$56,$6C,$F2,$61,$50,$61,$00,$61
  DEFB $50,$61,$F2,$79,$F2,$80,$F2,$90,$F2,$A1,$F2,$AC,$F2,$C2,$F2,$AC
  DEFB $F2,$A1,$00,$A1,$00,$AC,$00,$C2,$00,$AC,$00,$A1,$00,$90,$00,$80
  DEFB $00,$79,$F2,$79,$F2,$80,$F2,$90,$F2,$A1,$F2,$AC,$F2,$C2,$F2,$AC
  DEFB $F2,$A1,$00,$A1,$00,$AC,$00,$C2,$00,$AC,$00,$A1,$00,$90,$00,$80
  DEFB $00,$79,$E7,$AC,$E7,$A1,$E7,$90,$E7,$80,$E7,$73,$E7,$61,$E7,$6C
  DEFB $E7,$73,$00,$6C,$00,$73,$00,$80,$00,$73,$00,$6C,$00,$73,$00,$80
  DEFB $00,$73,$00,$6C,$00,$61,$00,$6C,$00,$73,$6C,$6C,$73,$73,$80,$90
  DEFB $A1,$AC,$C2,$D8,$E7,$88,$AC,$88,$80,$80,$AC,$AC,$00,$00,$00,$00
  DEFB $FF                ; End-of-tune terminator ($FF)

