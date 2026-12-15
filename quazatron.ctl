; SkoolKit control file for Quazatron (Hewson Consultants, 1986)
; Written by Steve Turner (Graftgold)
;
; Disassembly generated from Quazatron.1986.Hewson.tzx -> quazatron.z80

i $4000
@ $61AC start
@ $61AC org

; ============================================================================
; MASTER DATA DIRECTORY ($61AC-$61C1)
; ============================================================================
w $61AC Master data pointer directory
D $61AC Eleven 16-bit pointers used throughout the game code to locate all major data tables: city level maps, UI tile strings, droid designations, droid component loadouts, lift tables, map schematic coordinates, component stats, custom font bitmaps, compressed encyclopedia sentences, and sound effects.
W $61AC,2,2 Pointer to #R$61C5 (8 isometric city level maps, 2048 bytes)
W $61AE,2,2 Pointer to #R$69C5 (HUD, border, and logo tile strings)
W $61B0,2,2 Pointer to #R$6BBE (33 droid class 2-character designations)
W $61B2,2,2 Pointer to #R$6C00 (34 droid component loadout definitions)
W $61B4,2,2 Pointer to #R$6C88 (21 inter-level lift connections)
W $61B6,2,2 Pointer to #R$6D07 (8 level map schematic entries)
W $61B8,2,2 Pointer to #R$6D30 (8 lift shaft schematic entries)
W $61BA,2,2 Pointer to #R$6D59 (40 droid component stat records)
W $61BC,2,2 Pointer to #R$6DF9 (184 8x8 custom font & UI tile bitmaps)
W $61BE,2,2 Pointer to #R$73B9 (159 word-indexed encyclopedia & game messages)
W $61C0,2,2 Pointer to #R$772C (16 beeper sound effect definitions)

i $61C2
@ $61C5 org

; ============================================================================
; ISOMETRIC CITY LEVEL MAPS ($61C5-$69C4)
; ============================================================================
b $61C5 Level 0 isometric map data (16x16 tiles)
D $61C5 256-byte grid (16x16 tiles) defining Level 0 of the city. Each byte packs the tile elevation in the high nibble (bits 4-7, height 0-15) and the tile feature type in the low nibble (bits 0-2): 0 = plain floor, 1 = NE/SW ramp, 2 = NW/SE ramp, 3 = lift pad, 4 = computer terminal, 5 = floor grating, 6 = energy recharger pad. See the #LINK(Maps)(Maps page) for full details.
D $61C5 #UDGTABLE { #CALL(level_map_iso(0,level_0_iso)) } { Level 0 3D isometric view } TABLE#
B $61C5,256,16

b $62C5 Level 1 isometric map data (16x16 tiles)
D $62C5 256-byte grid (16x16 tiles) defining Level 1 of the city. Each byte packs the tile elevation in the high nibble (bits 4-7, height 0-15) and the tile feature type in the low nibble (bits 0-2): 0 = plain floor, 1 = NE/SW ramp, 2 = NW/SE ramp, 3 = lift pad, 4 = computer terminal, 5 = floor grating, 6 = energy recharger pad. See the #LINK(Maps)(Maps page) for full details.
D $62C5 #UDGTABLE { #CALL(level_map_iso(1,level_1_iso)) } { Level 1 3D isometric view } TABLE#
B $62C5,256,16

b $63C5 Level 2 isometric map data (16x16 tiles)
D $63C5 256-byte grid (16x16 tiles) defining Level 2 of the city. Each byte packs the tile elevation in the high nibble (bits 4-7, height 0-15) and the tile feature type in the low nibble (bits 0-2): 0 = plain floor, 1 = NE/SW ramp, 2 = NW/SE ramp, 3 = lift pad, 4 = computer terminal, 5 = floor grating, 6 = energy recharger pad. See the #LINK(Maps)(Maps page) for full details.
D $63C5 #UDGTABLE { #CALL(level_map_iso(2,level_2_iso)) } { Level 2 3D isometric view } TABLE#
B $63C5,256,16

b $64C5 Level 3 isometric map data (16x16 tiles)
D $64C5 256-byte grid (16x16 tiles) defining Level 3 of the city. Each byte packs the tile elevation in the high nibble (bits 4-7, height 0-15) and the tile feature type in the low nibble (bits 0-2): 0 = plain floor, 1 = NE/SW ramp, 2 = NW/SE ramp, 3 = lift pad, 4 = computer terminal, 5 = floor grating, 6 = energy recharger pad. See the #LINK(Maps)(Maps page) for full details.
D $64C5 #UDGTABLE { #CALL(level_map_iso(3,level_3_iso)) } { Level 3 3D isometric view } TABLE#
B $64C5,256,16

b $65C5 Level 4 isometric map data (16x16 tiles)
D $65C5 256-byte grid (16x16 tiles) defining Level 4 of the city. Each byte packs the tile elevation in the high nibble (bits 4-7, height 0-15) and the tile feature type in the low nibble (bits 0-2): 0 = plain floor, 1 = NE/SW ramp, 2 = NW/SE ramp, 3 = lift pad, 4 = computer terminal, 5 = floor grating, 6 = energy recharger pad. See the #LINK(Maps)(Maps page) for full details.
D $65C5 #UDGTABLE { #CALL(level_map_iso(4,level_4_iso)) } { Level 4 3D isometric view } TABLE#
B $65C5,256,16

b $66C5 Level 5 isometric map data (16x16 tiles)
D $66C5 256-byte grid (16x16 tiles) defining Level 5 of the city. Each byte packs the tile elevation in the high nibble (bits 4-7, height 0-15) and the tile feature type in the low nibble (bits 0-2): 0 = plain floor, 1 = NE/SW ramp, 2 = NW/SE ramp, 3 = lift pad, 4 = computer terminal, 5 = floor grating, 6 = energy recharger pad. See the #LINK(Maps)(Maps page) for full details.
D $66C5 #UDGTABLE { #CALL(level_map_iso(5,level_5_iso)) } { Level 5 3D isometric view } TABLE#
B $66C5,256,16

b $67C5 Level 6 isometric map data (16x16 tiles)
D $67C5 256-byte grid (16x16 tiles) defining Level 6 of the city. Each byte packs the tile elevation in the high nibble (bits 4-7, height 0-15) and the tile feature type in the low nibble (bits 0-2): 0 = plain floor, 1 = NE/SW ramp, 2 = NW/SE ramp, 3 = lift pad, 4 = computer terminal, 5 = floor grating, 6 = energy recharger pad. See the #LINK(Maps)(Maps page) for full details.
D $67C5 #UDGTABLE { #CALL(level_map_iso(6,level_6_iso)) } { Level 6 3D isometric view } TABLE#
B $67C5,256,16

b $68C5 Level 7 isometric map data (16x16 tiles)
D $68C5 256-byte grid (16x16 tiles) defining Level 7 of the city. Each byte packs the tile elevation in the high nibble (bits 4-7, height 0-15) and the tile feature type in the low nibble (bits 0-2): 0 = plain floor, 1 = NE/SW ramp, 2 = NW/SE ramp, 3 = lift pad, 4 = computer terminal, 5 = floor grating, 6 = energy recharger pad. See the #LINK(Maps)(Maps page) for full details.
D $68C5 #UDGTABLE { #CALL(level_map_iso(7,level_7_iso)) } { Level 7 3D isometric view } TABLE#
B $68C5,256,16

; ============================================================================
; UI TILE STRINGS, DROID TABLES, LIFTS & COMPONENT STATS ($69C5-$6DF8)
; ============================================================================
b $69C5 UI panel, border, grapple board, and Quazatron logo tile strings
D $69C5 Length-prefixed sequences of tile indices into the custom 8x8 tile set at #R$6DF9, looked up via #R$B1E6 (pointer at #R$61AE). Includes the 5-row bottom red HUD status panel (#N$69D3, 160 bytes), the Grapple circuit-board frame, and the 2x14-tile metallic Quazatron title logo (#N$6BA0 and #N$6BAF).
D $69C5 #UDGTABLE { #CALL(hud_panel()) } { Bottom HUD status panel defined at $69D3 } TABLE#
B $69C5,3,16 Tile string entry $01 (length 2)
B $69C8,2,16 Tile string entry $02 (length 1)
B $69CA,5,16 Tile string entry $03 (length 4)
B $69CF,4,16 Tile string entry $04 (length 3)
B $69D3,161,16 Entry $05: Bottom HUD control panel (160 tiles = 5 rows x 32 cols)
B $6A74,9,16 Tile string entry $06 (length 8)
B $6A7D,9,16 Tile string entry $07 (length 8)
B $6A86,9,16 Tile string entry $08 (length 8)
B $6A8F,9,16 Tile string entry $09 (length 8)
B $6A98,9,16 Tile string entry $0A (length 8)
B $6AA1,9,16 Tile string entry $0B (length 8)
B $6AAA,67,16 Tile string entry $0C (length 66)
B $6AED,5,16 Tile string entry $0D (length 4)
B $6AF2,3,16 Tile string entry $0E (length 2)
B $6AF5,3,16 Tile string entry $0F (length 2)
B $6AF8,3,16 Tile string entry $10 (length 2)
B $6AFB,3,16 Tile string entry $11 (length 2)
B $6AFE,5,16 Tile string entry $12 (length 4)
B $6B03,5,16 Tile string entry $13 (length 4)
B $6B08,5,16 Tile string entry $14 (length 4)
B $6B0D,5,16 Tile string entry $15 (length 4)
B $6B12,5,16 Tile string entry $16 (length 4)
B $6B17,5,16 Tile string entry $17 (length 4)
B $6B1C,67,16 Tile string entry $18 (length 66)
B $6B5F,5,16 Tile string entry $19 (length 4)
B $6B64,4,16 Tile string entry $1A (length 3)
B $6B68,33,16 Tile string entry $1B (length 32)
B $6B89,2,16 Tile string entry $1C (length 1)
B $6B8B,3,16 Tile string entry $1D (length 2)
B $6B8E,9,16 Tile string entry $1E (length 8)
B $6B97,9,16 Tile string entry $1F (length 8)
B $6BA0,15,15 Entry $20: QUAZATRON logo top row (14 tiles $9C-$A9)
B $6BAF,15,15 Entry $21: QUAZATRON logo bottom row (14 tiles $AA-$B7)

b $6BBE Droid class 2-character designation table
D $6BBE 33 two-byte entries (referenced via #R$61B0) giving the mini-font glyph indices stamped onto each enemy droid's chassis by #R$DB8C and decoded to full class names by #R$B9D0. Includes two Graftgold Easter-egg classes: entry 27 (#N$6BF4, 'ST' = PROGRAMMER, Steve Turner) and entry 31 (#N$6BFC, 'AB' = ANDREWOID, Andrew Braybrook). See the #LINK(Droids)(Droids page).
B $6BBE,66,2

b $6C00 Droid component loadout specifications
D $6C00 34 four-byte records (referenced via #R$61B2) specifying the installed components for KLP 2 (entry 0 at #N$6C00, copied to #R$AF87 by #R$E67C) and all 33 enemy droid classes. Byte 0 high nibble = Drive tier; Byte 1 high nibble = Chassis tier, low nibble = Weapon tier; Byte 2 high nibble = Power tier; Byte 3 low nibble = Device tier.
B $6C00,136,4

b $6C88 Inter-level lift connection table
D $6C88 21 six-byte records terminated by #N$FF (referenced via #R$61B4 and searched by #R$D356). Each record contains: level (0-7), tile X (high nibble), tile Y (high nibble), lift shaft index (0-7), levels above, and levels below.
B $6C88,126,6
B $6D06,1,1 End-of-table terminator ($FF)

b $6D07 Level map schematic display table
D $6D07 8 five-byte entries terminated by #N$FF (referenced via #R$61B6 and drawn by #R$D45F) defining the glyph code, display bitmap address, and attribute address for each of the 8 city levels on the lift/map schematic screen.
B $6D07,40,5
B $6D2F,1,1 End-of-table terminator ($FF)

b $6D30 Lift shaft schematic display table
D $6D30 8 five-byte entries terminated by #N$FF (referenced via #R$61B8 and drawn by #R$D45F) defining the vertical shaft bitmap address, height in character rows, and attribute address on the lift/map schematic screen.
B $6D30,40,5
B $6D58,1,1 End-of-table terminator ($FF)

b $6D59 Droid component stats and encyclopedia table
D $6D59 40 four-byte records (5 categories x 8 tiers, referenced via #R$61BA): Drives (#N$6D59-#N$6D78), Power units (#N$6D79-#N$6D98), Chassis (#N$6D99-#N$6DB8), Weapons (#N$6DB9-#N$6DD8), and Devices (#N$6DD9-#N$6DF8). Byte 0 = signed thrust/weight delta; Byte 1 = signed power delta; Byte 2 = class/graphic flags; Byte 3 = starting sentence index in #R$73B9.
B $6D59,32,4 Drive units (tiers 0-7: Linear Mk 1 through Ultragrav)
B $6D79,32,4 Power units (tiers 0-7: Chemifax Mk 1 through Cybonic)
B $6D99,32,4 Chassis units (tiers 0-7: Duralite through Coralloy Mk 2)
B $6DB9,32,4 Weapon units (tiers 0-7: None through Disruptor)
B $6DD9,32,4 Device units (tiers 0-7: None through Ram Thruster)

; ============================================================================
; CUSTOM 8x8 FONT & UI TILE BITMAPS ($6DF9-$73B8)
; ============================================================================
b $6DF9 Custom 8x8 font and UI tile bitmaps (184 glyphs)
D $6DF9 1,472 bytes defining 184 8x8-pixel glyphs (referenced via #R$61BC and plotted by #R$B1FB). Quazatron does not use ASCII: digits '0'-'9' are #N$00-#N$09, letters 'A'-'Z' are #N$0A-#N$23, wide letters 'M' and 'W' span two 8x8 cells (#N$16+#N$26 and #N$20+#N$28), '.' is #N$24, space is #N$25, UI/HUD/Grapple tiles occupy #N$29-#N$79, the compact droid designation font occupies #N$7A-#N$8F, and the 28-tile metallic Quazatron logo occupies #N$9C-#N$B7. See the #LINK(TextEncoding)(Fonts & Text Encoding page).
D $6DF9 #UDGTABLE { #CALL(font_sheet()) } { Complete 184-glyph font and tile sheet ($6DF9-$73B8) } TABLE#
B $6DF9,80,8 Glyphs $00-$09: Digits 0-9
B $6E49,208,8 Glyphs $0A-$23: Uppercase letters A-Z (with left halves of wide M and W)
B $6F19,40,8 Glyphs $24-$28: Period (.), Space, right half of M ($26), Grapple node ($27), right half of W ($28)
B $6F41,648,8 Glyphs $29-$79: Circuit borders, HUD panel, Grapple rails and status icons
B $71C9,176,8 Glyphs $7A-$8F: Compact droid designation mini-font (T B 0-9 A C S B L D R U X)
B $7279,96,8 Glyphs $90-$9B: Auxiliary explosion/status icons
B $72D9,224,8 Glyphs $9C-$B7: Metallic QUAZATRON title logo tiles (2 rows x 14 cols)

; ============================================================================
; WORD-INDEXED ENCYCLOPEDIA & GAME MESSAGES ($73B9-$772B)
; ============================================================================
t $73B9 Compressed word-indexed encyclopedia and game messages
D $73B9 159 length-prefixed token strings (referenced via #R$61BE and printed by #R$B265). Each token byte indexes (1-based) into the 226-entry custom-encoded word dictionary at #R$77C0, while token #N$45 inserts a line break. See the #LINK(TextEncoding)(Fonts & Text Encoding page).
B $73B9,6,16 Msg $01: "PREPARE TO ENGAGE /  SECURITY DEVICE"
B $73BF,4,16 Msg $02: "LOCKED IN COMBAT"
B $73C3,4,16 Msg $03: "SELECT REQUIRED PARTS"
B $73C7,4,16 Msg $04: "DROID DATA DISPLAY"
B $73CB,3,16 Msg $05: "LINEAR MK 1"
B $73CE,4,16 Msg $06: "POWER REQ 10 K"
B $73D2,4,16 Msg $07: "THRUST... 60 E"
B $73D6,8,16 Msg $08: "STANDARD DRIVE UNIT / WEAK BUT RELIABLE"
B $73DE,3,16 Msg $09: "LINEAR MK 2"
B $73E1,4,16 Msg $0A: "POWER REQ 10 K"
B $73E5,4,16 Msg $0B: "THRUST... 70 E"
B $73E9,13,16 Msg $0C: "IMPROVED LOAD CAPACITY / ACHIEVED WITH NO INCREASE / IN POWER REQUIRED"
B $73F6,3,16 Msg $0D: "LINEAR MK 3"
B $73F9,4,16 Msg $0E: "POWER REQ 20 K"
B $73FD,4,16 Msg $0F: "THRUST... 80 E"
B $7401,15,16 Msg $10: "AN OVERDRIVEN MK 2 UNIT / IMPROVED LOAD AT EXPENSE OF / EXTRA POWER REQUIRED"
B $7410,3,16 Msg $11: "GRAVITRONIC MK 1"
B $7413,4,16 Msg $12: "POWER REQ 30 K"
B $7417,4,16 Msg $13: "THRUST... 90 E"
B $741B,17,16 Msg $14: "ONE OF THE FIRST ANTI GRAV / DRIVES MANY STILL IN USE / DUE TO RELIABILITY"
B $742C,3,16 Msg $15: "GRAVITRONIC MK 2"
B $742F,4,16 Msg $16: "POWER REQ 30 K"
B $7433,4,16 Msg $17: "THRUST... 100 E"
B $7437,16,16 Msg $18: "IMPROVED ANTI GRAV DRIVE / THE STANDARD LOW COST / DRIVE FITTED TO LOW DROIDS"
B $7447,3,16 Msg $19: "HEAVY DUTY"
B $744A,4,16 Msg $1A: "POWER REQ 80 K"
B $744E,4,16 Msg $1B: "THRUST... 120 E"
B $7452,15,16 Msg $1C: "A ROBUST DRIVE UNIT THE / STANDARD BATTLE DRIVE FITTED / TO BATTLE DROIDS"
B $7461,3,16 Msg $1D: "DUAL LINEAR"
B $7464,4,16 Msg $1E: "POWER REQ 160 K"
B $7468,4,16 Msg $1F: "THRUST... 130 E"
B $746C,15,16 Msg $20: "DESIGNED TO MEET DEMANDS / OF HEAVY CHASSIS DROIDS / WITH TWO LINEAR DRIVES"
B $747B,2,16 Msg $21: "ULTRAGRAV"
B $747D,4,16 Msg $22: "POWER REQ 180 K"
B $7481,4,16 Msg $23: "THRUST... 150 E"
B $7485,11,16 Msg $24: "FITTED TO SELECT DROIDS / A HIGH COST DRIVE UNIT"
B $7490,3,16 Msg $25: "CHEMIFAX MK 1"
B $7493,4,16 Msg $26: "MAX POWER 20 K"
B $7497,4,16 Msg $27: "WEIGHT... 10 E"
B $749B,13,16 Msg $28: "LOW COST RELIABLE POWER / UNIT FITTED TO SHORT LIFE / DROIDS"
B $74A8,3,16 Msg $29: "CHEMIFAX MK 2"
B $74AB,4,16 Msg $2A: "MAX POWER 40 K"
B $74AF,4,16 Msg $2B: "WEIGHT... 10 E"
B $74B3,10,16 Msg $2C: "IMPROVED POWER UNIT WITH / INCREASE IN POWER CAPACITY"
B $74BD,3,16 Msg $2D: "ROBOTRONIC MK 1"
B $74C0,4,16 Msg $2E: "MAX POWER 60 K"
B $74C4,4,16 Msg $2F: "WEIGHT... 10 E"
B $74C8,7,16 Msg $30: "FIRST STANDARD DROID POWER / UNIT"
B $74CF,3,16 Msg $31: "ROBOTRONIC MK 2"
B $74D2,4,16 Msg $32: "MAX POWER 100 K"
B $74D6,4,16 Msg $33: "WEIGHT... 10 E"
B $74DA,13,16 Msg $34: "IMPROVED POWER UNIT / FITTED TO DROIDS WITH HIGH / POWER DEMANDS"
B $74E7,3,16 Msg $35: "ROBOTRONIC MK 3"
B $74EA,4,16 Msg $36: "MAX POWER 160 K"
B $74EE,4,16 Msg $37: "WEIGHT... 10 E"
B $74F2,14,16 Msg $38: "A NEW POWER UNIT STILL / BEING TESTED / LIGHT FOR FAST DROIDS"
B $7500,2,16 Msg $39: "TRIOBATIC"
B $7502,4,16 Msg $3A: "MAX POWER 240 K"
B $7506,4,16 Msg $3B: "WEIGHT... 20 E"
B $750A,9,16 Msg $3C: "HEAVY DUTY POWER UNIT FOR / BATTLE USE"
B $7513,3,16 Msg $3D: "CYBONIC MK 1"
B $7516,4,16 Msg $3E: "MAX POWER 320 K"
B $751A,4,16 Msg $3F: "WEIGHT... 30 E"
B $751E,12,16 Msg $40: "HIGH CLASS POWER UNIT / DESIGNED FOR HEAVY POWER / DEMANDS"
B $752A,3,16 Msg $41: "CYBONIC MK 2"
B $752D,4,16 Msg $42: "MAX POWER 400 K"
B $7531,4,16 Msg $43: "WEIGHT... 40 E"
B $7535,14,16 Msg $44: "ROBUST HIGH COST HEAVY / DUTY POWER UNIT FITTED TO / SELECT DROIDS"
B $7543,2,16 Msg $45: "DURALITE"
B $7545,3,16 Msg $46: "POWER REQ NONE"
B $7548,4,16 Msg $47: "WEIGHT... 10 E"
B $754C,8,16 Msg $48: "LOW COST CHASSIS / REPLACED WHEN DAMAGED"
B $7554,3,16 Msg $49: "TRIALIUM MK 1"
B $7557,3,16 Msg $4A: "POWER REQ NONE"
B $755A,4,16 Msg $4B: "WEIGHT... 10 E"
B $755E,16,16 Msg $4C: "LOW CLASS CHASSIS FITTED / TO LOW CLASS DROIDS BEING / REPLACED WITH MK 2 UNIT"
B $756E,3,16 Msg $4D: "TRIALIUM MK 2"
B $7571,4,16 Msg $4E: "POWER REQ 10 K"
B $7575,4,16 Msg $4F: "WEIGHT... 10 E"
B $7579,9,16 Msg $50: "ROBUST LOW CLASS CHASSIS / WITH IMPROVED LIFE"
B $7582,2,16 Msg $51: "CHROMITE"
B $7584,4,16 Msg $52: "POWER REQ 20 K"
B $7588,4,16 Msg $53: "WEIGHT... 10 E"
B $758C,15,16 Msg $54: "HIGH COST CHASSIS NO / LONGER MADE STILL IN / USE WITH OLD DROIDS"
B $759B,2,16 Msg $55: "PLASTEEL"
B $759D,4,16 Msg $56: "POWER REQ 30 K"
B $75A1,4,16 Msg $57: "WEIGHT... 10 E"
B $75A5,16,16 Msg $58: "A NEW CHASSIS WITH RAM / SHIELDS FITTED TO PROTECT / MEMORY OF LOGIC DROIDS"
B $75B5,3,16 Msg $59: "STRESSED PLASTEEL"
B $75B8,4,16 Msg $5A: "POWER REQ 40 K"
B $75BC,4,16 Msg $5B: "WEIGHT... 20 E"
B $75C0,13,16 Msg $5C: "A HEAVY DUTY BATTLE / CHASSIS FITTED TO LOW / BATTLE DROIDS"
B $75CD,3,16 Msg $5D: "CORALLOY MK 1"
B $75D0,4,16 Msg $5E: "POWER REQ 50 K"
B $75D4,4,16 Msg $5F: "WEIGHT... 20 E"
B $75D8,6,16 Msg $60: "A ROBUST HIGH CLASS CHASSIS"
B $75DE,3,16 Msg $61: "CORALLOY MK 2"
B $75E1,4,16 Msg $62: "POWER REQ 80 K"
B $75E5,4,16 Msg $63: "WEIGHT... 20 E"
B $75E9,9,16 Msg $64: "LUXURY ROBUST CHASSIS / FITTED TO SELECT DROIDS"
B $75F2,2,16 Msg $65: "NONE"
B $75F4,2,16 Msg $66: "  "
B $75F6,2,16 Msg $67: "  "
B $75F8,2,16 Msg $68: "  "
B $75FA,3,16 Msg $69: "PULSE LASER"
B $75FD,4,16 Msg $6A: "POWER REQ 10 K"
B $7601,4,16 Msg $6B: "WEIGHT... 10 E"
B $7605,11,16 Msg $6C: "STANDARD LASER FOR / ANTI DROID AND INDUSTRIAL / USE"
B $7610,3,16 Msg $6D: "DUAL LASER"
B $7613,4,16 Msg $6E: "POWER REQ 20 K"
B $7617,4,16 Msg $6F: "WEIGHT... 20 E"
B $761B,16,16 Msg $70: "HEAVY DUTY WEAPON FOR / ANTI DROID USE FITTED TO / LOW CLASS BATTLE DROIDS"
B $762B,2,16 Msg $71: "DISINTEGRATOR"
B $762D,4,16 Msg $72: "POWER REQ 30 K"
B $7631,4,16 Msg $73: "WEIGHT... 30 E"
B $7635,12,16 Msg $74: "EXTRA HEAVY DUTY WEAPON / DEADLY WITH HIGH POWER / DEMANDS"
B $7641,2,16 Msg $75: "AUTOCANNON"
B $7643,4,16 Msg $76: "POWER REQ 50 K"
B $7647,4,16 Msg $77: "WEIGHT... 80 E"
B $764B,15,16 Msg $78: "THE GILLEN AUTOCANNON / DESIGNED FOR SHIP TO SHIP / COMBAT HEAVY BUT DEADLY"
B $765A,2,16 Msg $79: "DISRUPTOR"
B $765C,4,16 Msg $7A: "POWER REQ 80 K"
B $7660,4,16 Msg $7B: "WEIGHT... 50 E"
B $7664,14,16 Msg $7C: "HIGH CLASS WEAPON DESIGNED / TO TARGET ON ALL DROIDS / IN RANGE"
B $7672,2,16 Msg $7D: "NONE"
B $7674,2,16 Msg $7E: "  "
B $7676,2,16 Msg $7F: "  "
B $7678,2,16 Msg $80: "  "
B $767A,2,16 Msg $81: "DETECTOR"
B $767C,3,16 Msg $82: "POWER REQ NONE"
B $767F,4,16 Msg $83: "WEIGHT... 10 E"
B $7683,13,16 Msg $84: "FITTED TO SECURITY / DROIDS TO DISPLAY / ACTIVE LEVELS IN RED"
B $7690,2,16 Msg $85: "OVERDRIVE"
B $7692,4,16 Msg $86: "POWER REQ 80 K"
B $7696,4,16 Msg $87: "THRUST... 40 E"
B $769A,9,16 Msg $88: "DESIGNED TO INCREASE / LOAD OF DRIVE UNIT"
B $76A3,3,16 Msg $89: "POWER BOOST"
B $76A6,4,16 Msg $8A: "MAX POWER 80 K"
B $76AA,4,16 Msg $8B: "WEIGHT... 50 E"
B $76AE,16,16 Msg $8C: "IMPROVED POWER CAPACITY / ACHIEVED AND EXTRA WEIGHT / NO LOAD DUE TO EXTRA THRUST"
B $76BE,3,16 Msg $8D: "LASER SHIELDS"
B $76C1,4,16 Msg $8E: "POWER REQ 80 K"
B $76C5,4,16 Msg $8F: "WEIGHT... 20 E"
B $76C9,12,16 Msg $90: "DESIGNED TO PROTECT / FROM LASER COMBAT / HIGH POWER DEMANDS"
B $76D5,3,16 Msg $91: "DISRUPTOR SHIELDS"
B $76D8,4,16 Msg $92: "POWER REQ 160 K"
B $76DC,4,16 Msg $93: "WEIGHT... 20 E"
B $76E0,14,16 Msg $94: "FITTED TO BATTLE AND / HIGH CLASS DROIDS TO / PROTECT FROM DISRUPTOR"
B $76EE,3,16 Msg $95: "RAM THRUSTER"
B $76F1,4,16 Msg $96: "POWER REQ 160 K"
B $76F5,4,16 Msg $97: "WEIGHT... 20 E"
B $76F9,10,16 Msg $98: "FITTED FOR ANTI DROID USE / IN CLOSE COMBAT"
B $7703,7,16 Msg $99: "PREPARE TO TRANSPORT TO / THE CITY OF"
B $770A,4,16 Msg $9A: "SECURITY UNIT INTERFACED"
B $770E,4,16 Msg $9B: "INTERFACED PARTS BURNT OUT"
B $7712,3,16 Msg $9C: "HIGH SCORE"
B $7715,2,16 Msg $9D: "WELL DONE KLP 2"
B $7717,19,16 Msg $9E: "DROIDS CLEARED 10-50 PTS / LEVEL COMPLETED 500 PTS / CITY COMPLETED 2000 PTS / PRESS FIRE TO START"
B $772A,2,16 Msg $9F: "INPUT YOUR INITIALS / WITH MOVE AND FIRE"

; ============================================================================
; SOUND EFFECTS TABLE ($772C-$77AB) & UNUSED STUB ($77AC-$77BF)
; ============================================================================
b $772C Beeper sound effects table (16 effects)
D $772C 16 eight-byte sound effect parameter records (referenced via #R$61C0 and played by the IM2 interrupt handler at #R$BD2D). Sound effect #N$11 (17) is generated procedurally as white noise. See the #LINK(SoundEffects)(Sound Effects page).
B $772C,8,8 SFX #01 ($01): ambient hum tick
B $7734,8,8 SFX #02 ($02): pulse laser fire
B $773C,8,8 SFX #03 ($03): heavy/dual laser fire
B $7744,8,8 SFX #04 ($04): droid/shield impact
B $774C,8,8 SFX #05 ($05): grapple pulse launch
B $7754,8,8 SFX #06 ($06): grapple node capture / flash
B $775C,8,8 SFX #07 ($07): menu click
B $7764,8,8 SFX #08 ($08): interface/component beep
B $776C,8,8 SFX #09 ($09): power/grapple warning tone
B $7774,8,8 SFX #10 ($0A): disruptor weapon fire
B $777C,8,8 SFX #11 ($0B): energy recharger tick
B $7784,8,8 SFX #12 ($0C): collision thud
B $778C,8,8 SFX #13 ($0D): terminal/level access chime
B $7794,8,8 SFX #14 ($0E): lift ascending step tone
B $779C,8,8 SFX #15 ($0F): lift descending step tone
B $77A4,8,8 SFX #16 ($10): city/level complete fanfare tick

i $77AC
@ $77C0 org

; ============================================================================
; CUSTOM-ENCODED WORD & PHRASE DICTIONARY ($77C0-$7E9B)
; ============================================================================
t $77C0 Custom-encoded word and phrase dictionary (226 entries)
D $77C0 226 length-prefixed strings encoded in Quazatron's proprietary glyph alphabet, looked up 1-based by #R$B1ED.
B $77C0,18,16 Word $01: "CONTROL SELECTION"
B $77D2,12,16 Word $02: "1. KEYBOARD"
B $77DE,22,16 Word $03: "2. CURSOR KEYS OR AGF"
B $77F4,22,16 Word $04: "3. SINCLAIR INTERFACE"
B $780A,24,16 Word $05: "4. KEMPSTON OR PORT 31"
B $7822,35,16 Word $06: "SELECT 1 TO 4 / ENTER TO START GAME"
B $7845,8,16 Word $07: "MOBILE"
B $784D,8,16 Word $08: "WEAPON"
B $7855,8,16 Word $09: "GRAPPLE"
B $785D,7,16 Word $0A: "UNIT.."
B $7864,11,16 Word $0B: "AUTOMATON"
B $786F,7,16 Word $0C: "CYBORG"
B $7876,6,16 Word $0D: "DROID"
B $787C,6,16 Word $0E: "ROBOT"
B $7882,6,16 Word $0F: "DRONE"
B $7888,7,16 Word $10: "DEVICE"
B $788F,3,16 Word $11: "  "
B $7892,10,16 Word $12: "COMMAND"
B $789C,9,16 Word $13: "SECURITY"
B $78A5,7,16 Word $14: "BATTLE"
B $78AC,6,16 Word $15: "LOGIC"
B $78B2,7,16 Word $16: "MEDIC"
B $78B9,7,16 Word $17: "REPAIR"
B $78C0,8,16 Word $18: "UTILITY"
B $78C8,8,16 Word $19: "MENIAL"
B $78D0,7,16 Word $1A: "COLOUR"
B $78D7,6,16 Word $1B: "TIME"
B $78DD,6,16 Word $1C: "CLASS"
B $78E3,10,16 Word $1D: "         "
B $78ED,9,16 Word $1E: "DEADLOCK"
B $78F6,7,16 Word $1F: "FAILED"
B $78FD,10,16 Word $20: "COMPLETE"
B $7907,6,16 Word $21: "DRIVE"
B $790D,7,16 Word $22: "POWER"
B $7914,8,16 Word $23: "WEAPON"
B $791C,8,16 Word $24: "CHASSIS"
B $7924,8,16 Word $25: "DEVICES"
B $792C,9,16 Word $26: "DAMAGED"
B $7935,11,16 Word $27: "INTERFACED"
B $7940,8,16 Word $28: "PREPARE"
B $7948,3,16 Word $29: "TO"
B $794B,8,16 Word $2A: "PART..."
B $7953,7,16 Word $2B: "PAUSED"
B $795A,8,16 Word $2C: "NOTES.."
B $7962,8,16 Word $2D: "CIRCUIT"
B $796A,7,16 Word $2E: "SELECT"
B $7971,9,16 Word $2F: "..EXIT.."
B $797A,29,16 Word $30: "                            "
B $7997,21,16 Word $31: "                    "
B $79AC,15,16 Word $32: "ACCESS GRANTED"
B $79BB,28,16 Word $33: "TRANSMISSION /  /  TERMINATED"
B $79D7,17,16 Word $34: "MEKNOTECH KLP 2"
B $79E8,8,16 Word $35: "COMBAT"
B $79F0,7,16 Word $36: "LOCKED"
B $79F7,3,16 Word $37: "IN"
B $79FA,9,16 Word $38: "REQUIRED"
B $7A03,6,16 Word $39: "PARTS"
B $7A09,8,16 Word $3A: "ENGAGE / "
B $7A11,5,16 Word $3B: "ZETA"
B $7A16,8,16 Word $3C: "EPSILON"
B $7A1E,6,16 Word $3D: "DELTA"
B $7A24,8,16 Word $3E: "GAMMA"
B $7A2C,5,16 Word $3F: "BETA"
B $7A31,6,16 Word $40: "ALPHA"
B $7A37,7,16 Word $41: "THRUST"
B $7A3E,13,16 Word $42: "PROGRAMMER"
B $7A4B,11,16 Word $43: "ANDREWOID"
B $7A56,8,16 Word $44: "AAAARGH"
B $7A5E,2,16 Word $45: " / "
B $7A60,5,16 Word $46: "DATA"
B $7A65,8,16 Word $47: "DISPLAY"
B $7A6D,10,16 Word $48: "TRANSPORT"
B $7A77,7,16 Word $49: "LINEAR"
B $7A7E,6,16 Word $4A: "MK 1"
B $7A84,11,16 Word $4B: "POWER REQ"
B $7A8F,10,16 Word $4C: "THRUST..."
B $7A99,12,16 Word $4D: "MAX POWER"
B $7AA5,11,16 Word $4E: "WEIGHT..."
B $7AB0,3,16 Word $4F: "10"
B $7AB3,3,16 Word $50: "20"
B $7AB6,3,16 Word $51: "30"
B $7AB9,3,16 Word $52: "40"
B $7ABC,3,16 Word $53: "50"
B $7ABF,3,16 Word $54: "60"
B $7AC2,3,16 Word $55: "80"
B $7AC5,4,16 Word $56: "100"
B $7AC9,4,16 Word $57: "120"
B $7ACD,4,16 Word $58: "130"
B $7AD1,4,16 Word $59: "140"
B $7AD5,4,16 Word $5A: "150"
B $7AD9,4,16 Word $5B: "160"
B $7ADD,4,16 Word $5C: "180"
B $7AE1,4,16 Word $5D: "200"
B $7AE5,4,16 Word $5E: "240"
B $7AE9,4,16 Word $5F: "320"
B $7AED,4,16 Word $60: "400"
B $7AF1,2,16 Word $61: "K"
B $7AF3,2,16 Word $62: "E"
B $7AF5,9,16 Word $63: "STANDARD"
B $7AFE,5,16 Word $64: "UNIT"
B $7B03,6,16 Word $65: "WEAK"
B $7B09,4,16 Word $66: "BUT"
B $7B0D,9,16 Word $67: "RELIABLE"
B $7B16,6,16 Word $68: "MK 2"
B $7B1C,10,16 Word $69: "IMPROVED"
B $7B26,5,16 Word $6A: "LOAD"
B $7B2B,9,16 Word $6B: "CAPACITY"
B $7B34,9,16 Word $6C: "ACHIEVED"
B $7B3D,6,16 Word $6D: "WITH"
B $7B43,3,16 Word $6E: "NO"
B $7B46,9,16 Word $6F: "INCREASE"
B $7B4F,6,16 Word $70: "MK 3"
B $7B55,3,16 Word $71: "AN"
B $7B58,11,16 Word $72: "OVERDRIVEN"
B $7B63,3,16 Word $73: "AT"
B $7B66,8,16 Word $74: "EXPENSE"
B $7B6E,3,16 Word $75: "OF"
B $7B71,6,16 Word $76: "EXTRA"
B $7B77,12,16 Word $77: "GRAVITRONIC"
B $7B83,4,16 Word $78: "ONE"
B $7B87,4,16 Word $79: "THE"
B $7B8B,6,16 Word $7A: "FIRST"
B $7B91,5,16 Word $7B: "ANTI"
B $7B96,5,16 Word $7C: "GRAV"
B $7B9B,7,16 Word $7D: "DRIVES"
B $7BA2,6,16 Word $7E: "MANY"
B $7BA8,6,16 Word $7F: "STILL"
B $7BAE,4,16 Word $80: "USE"
B $7BB2,4,16 Word $81: "DUE"
B $7BB6,12,16 Word $82: "RELIABILITY"
B $7BC2,5,16 Word $83: "LOW"
B $7BC7,5,16 Word $84: "COST"
B $7BCC,7,16 Word $85: "FITTED"
B $7BD3,7,16 Word $86: "DROIDS"
B $7BDA,6,16 Word $87: "HEAVY"
B $7BE0,5,16 Word $88: "DUTY"
B $7BE5,2,16 Word $89: "A"
B $7BE7,7,16 Word $8A: "ROBUST"
B $7BEE,5,16 Word $8B: "DUAL"
B $7BF3,10,16 Word $8C: "CHEMIFAX"
B $7BFD,9,16 Word $8D: "DESIGNED"
B $7C06,6,16 Word $8E: "MEET"
B $7C0C,9,16 Word $8F: "DEMANDS"
B $7C15,5,16 Word $90: "TWO"
B $7C1A,10,16 Word $91: "ULTRAGRAV"
B $7C24,5,16 Word $92: "HIGH"
B $7C29,6,16 Word $93: "SHORT"
B $7C2F,5,16 Word $94: "LIFE"
B $7C34,11,16 Word $95: "ROBOTRONIC"
B $7C3F,5,16 Word $96: "NEW"
B $7C44,6,16 Word $97: "BEING"
B $7C4A,7,16 Word $98: "TESTED"
B $7C51,6,16 Word $99: "LIGHT"
B $7C57,4,16 Word $9A: "FOR"
B $7C5B,5,16 Word $9B: "FAST"
B $7C60,10,16 Word $9C: "TRIOBATIC"
B $7C6A,8,16 Word $9D: "CYBONIC"
B $7C72,9,16 Word $9E: "DURALITE"
B $7C7B,5,16 Word $9F: "NONE"
B $7C80,9,16 Word $A0: "REPLACED"
B $7C89,6,16 Word $A1: "WHEN"
B $7C8F,9,16 Word $A2: "DAMAGED"
B $7C98,10,16 Word $A3: "TRIALIUM"
B $7CA2,10,16 Word $A4: "CHROMITE"
B $7CAC,7,16 Word $A5: "LONGER"
B $7CB3,6,16 Word $A6: "MADE"
B $7CB9,4,16 Word $A7: "OLD"
B $7CBD,9,16 Word $A8: "PLASTEEL"
B $7CC6,5,16 Word $A9: "RAM"
B $7CCB,8,16 Word $AA: "SHIELDS"
B $7CD3,8,16 Word $AB: "PROTECT"
B $7CDB,9,16 Word $AC: "MEMORY"
B $7CE4,9,16 Word $AD: "STRESSED"
B $7CED,7,16 Word $AE: "LUXURY"
B $7CF4,6,16 Word $AF: "PULSE"
B $7CFA,6,16 Word $B0: "LASER"
B $7D00,11,16 Word $B1: "INDUSTRIAL"
B $7D0B,4,16 Word $B2: "AND"
B $7D0F,14,16 Word $B3: "DISINTEGRATOR"
B $7D1D,7,16 Word $B4: "DEADLY"
B $7D24,11,16 Word $B5: "AUTOCANNON"
B $7D2F,7,16 Word $B6: "GILLEN"
B $7D36,5,16 Word $B7: "SHIP"
B $7D3B,10,16 Word $B8: "DISRUPTOR"
B $7D45,7,16 Word $B9: "TARGET"
B $7D4C,3,16 Word $BA: "ON"
B $7D4F,4,16 Word $BB: "ALL"
B $7D53,6,16 Word $BC: "RANGE"
B $7D59,9,16 Word $BD: "DETECTOR"
B $7D62,7,16 Word $BE: "ACTIVE"
B $7D69,7,16 Word $BF: "LEVELS"
B $7D70,4,16 Word $C0: "RED"
B $7D74,10,16 Word $C1: "OVERDRIVE"
B $7D7E,6,16 Word $C2: "BOOST"
B $7D84,8,16 Word $C3: "WEIGHT"
B $7D8C,7,16 Word $C4: "THRUST"
B $7D93,6,16 Word $C5: "FROM"
B $7D99,9,16 Word $C6: "THRUSTER"
B $7DA2,6,16 Word $C7: "CLOSE"
B $7DA8,9,16 Word $C8: "CORALLOY"
B $7DB1,12,16 Word $C9: "THE CITY OF"
B $7DBD,17,16 Word $CA: "WELL DONE KLP 2"
B $7DCE,10,16 Word $CB: "BURNT OUT"
B $7DD8,10,16 Word $CC: "QUAZATRON"
B $7DE2,10,16 Word $CD: "BEEBATRON"
B $7DEC,10,16 Word $CE: "COMMODO"
B $7DF6,11,16 Word $CF: "AMSTRADOS"
B $7E01,10,16 Word $D0: "SPECTORON"
B $7E0B,9,16 Word $D1: "ATARILIX"
B $7E14,8,16 Word $D2: "AMIGOS"
B $7E1C,7,16 Word $D3: "IBMOS"
B $7E23,11,16 Word $D4: "COMPLETED"
B $7E2E,2,16 Word $D5: " "
B $7E30,3,16 Word $D6: "70"
B $7E33,3,16 Word $D7: "90"
B $7E36,11,16 Word $D8: "PRESS FIRE"
B $7E41,6,16 Word $D9: "10-50"
B $7E47,6,16 Word $DA: "SCORE"
B $7E4D,8,16 Word $DB: "CLEARED"
B $7E55,4,16 Word $DC: "PTS"
B $7E59,6,16 Word $DD: "LEVEL"
B $7E5F,4,16 Word $DE: "500"
B $7E63,5,16 Word $DF: "2000"
B $7E68,6,16 Word $E0: "START"
B $7E6E,41,16 Word $E1: "INPUT YOUR INITIALS / WITH MOVE AND FIRE"
B $7E97,5,16 Word $E2: "CITY"

i $7E9C
@ $7F00 org

; ============================================================================
; TAPE-LOADING BRIEFING DOSSIER & LOADER ($7F00-$85FF)
; ============================================================================
t $7F00 Tape-loading briefing dossier (3 pages, reused as isometric backbuffer)
D $7F00 Three pages of custom-encoded backstory displayed on screen by the tape loader at #N$8500 while the remaining three game blocks load from tape. Reclaimed at runtime from #N$8080 upwards as the offscreen isometric viewport pixel buffer.
D $7F00 #UDGTABLE { #CALL(briefing_page(0,briefing_1)) } { Page 1: The Planet Quartech } TABLE#
B $7F00,317,16 Page 1 ($7F00-$813C): SUBJECT. THE PLANET QUARTECH ... A CLOSE QUARTERS GRAPPLE UNIT.
B $813D,408,16 Page 2 ($813D-$82D4): SUBJECT. GRAPPLE DEVICE ... REGARDED AS EXTREMELY HAZARDOUS
B $82D5,555,16 Page 3 ($82D5-$84FF): SUBJECT. KLP 2 ALIAS KLEPTO ... EXPENDABLE.

i $8500
@ $9603 org

; ============================================================================
; ISOMETRIC ARCHITECTURAL TILE GRAPHICS ($9603-$9BFF)
; ============================================================================
w $9603 Isometric architectural tile pointer table
D $9603 Pointer table of 46 valid entries (plus 4 zeroed slots and 1 alignment byte) addressing strip-encoded AND-mask tile bitmaps in #R$9670-#N$9BFF.
D $9603 #UDGTABLE { #CALL(sprite_sheet(tiles,tiles_sheet)) } { All 46 isometric architectural tiles ($9603-$9BFF) } TABLE#
W $9603,108,2
B $966F,1,1 Alignment byte

b $9670 Isometric architectural tile bitmaps (46 sprites)
D $9670 Variable-length strip-encoded tile bitmaps plotted by #R$B07D.
B $9670,34,16 Architectural tile #00
B $9692,34,16 Architectural tile #01
B $96B4,25,16 Architectural tile #02
B $96CD,19,16 Architectural tile #03
B $96E0,30,16 Architectural tile #04
B $96FE,27,16 Architectural tile #05
B $9719,30,16 Architectural tile #06
B $9737,24,16 Architectural tile #07
B $974F,30,16 Architectural tile #08
B $976D,30,16 Architectural tile #09
B $978B,23,16 Architectural tile #10
B $97A2,28,16 Architectural tile #11
B $97BE,29,16 Architectural tile #12
B $97DB,28,16 Architectural tile #13
B $97F7,26,16 Architectural tile #14
B $9811,24,16 Architectural tile #15
B $9829,31,16 Architectural tile #16
B $9848,31,16 Architectural tile #17
B $9867,24,16 Architectural tile #18
B $987F,12,16 Architectural tile #19
B $988B,29,16 Architectural tile #20
B $98A8,24,16 Architectural tile #21
B $98C0,29,16 Architectural tile #22
B $98DD,25,16 Architectural tile #23
B $98F6,30,16 Architectural tile #24
B $9914,28,16 Architectural tile #25
B $9930,24,16 Architectural tile #26
B $9948,20,16 Architectural tile #27
B $995C,28,16 Architectural tile #28
B $9978,24,16 Architectural tile #29
B $9990,27,16 Architectural tile #30
B $99AB,24,16 Architectural tile #31
B $99C3,30,16 Architectural tile #32
B $99E1,30,16 Architectural tile #33
B $99FF,40,16 Architectural tile #34
B $9A27,64,16 Architectural tile #35
B $9A67,63,16 Architectural tile #36
B $9AA6,46,16 Architectural tile #37
B $9AD4,30,16 Architectural tile #38
B $9AF2,30,16 Architectural tile #39
B $9B10,60,16 Architectural tile #40
B $9B4C,60,16 Architectural tile #41
B $9B88,22,16 Architectural tile #42
B $9B9E,22,16 Architectural tile #43
B $9BB4,14,16 Architectural tile #44
B $9BC2,62,16 Architectural tile #45

; ============================================================================
; IM2 VECTOR TABLE & DYNAMIC RUNTIME BUFFERS ($9C00-$A3FF)
; ============================================================================
i $9C00
@ $A403 org

w $A403 Entity, droid, weapon, explosion and icon sprite pointer table
D $A403 85 pointer slots addressing strip-encoded OR/AND sprites in #R$A4C4-#N$AEFF. See the #LINK(Graphics)(Graphics page).
D $A403 #UDGTABLE { #CALL(sprite_sheet(sprites,sprites_sheet)) } { Entity, droid, weapon, and explosion sprites ($A403-$AEFF) } TABLE#
W $A403,170,2
B $A4AD,23,16 Padding / spare pointer slots

b $A4C4 Entity, droid, weapon, explosion and icon sprite bitmaps
D $A4C4 Strip-encoded OR/AND sprite bitmaps plotted by #R$B07D.
B $A4C4,90,16 Sprite #00: KLP 2 body — front view
B $A51E,89,16 Sprite #01: KLP 2 body — front-right
B $A577,89,16 Sprite #02: KLP 2 body — side view
B $A5D0,90,16 Sprite #03: KLP 2 body — back-right
B $A62A,90,16 Sprite #07: KLP 2 body — rear view
B $A684,46,16 Sprite #08: KLP 2 eyes — neutral wide
B $A6B2,42,16 Sprite #09: KLP 2 eyes — cheerful/upward
B $A6DC,30,16 Sprite #10: KLP 2 eyes — squinted
B $A6FA,34,16 Sprite #11: KLP 2 eyes — furrowed
B $A71C,46,16 Sprite #12: KLP 2 eyes — alarmed/surprised
B $A74A,6,16 Sprite #13: Blank 1-byte dummy sprite
B $A750,6,16 Sprite #14: Blank 1-byte dummy sprite
B $A756,7,16 Sprite #15: KLP 2 idle eyebrow/glance frame 1
B $A75D,12,16 Sprite #16: KLP 2 idle eyebrow/glance frame 2
B $A769,14,16 Sprite #17: KLP 2 idle eyebrow/glance frame 3
B $A777,12,16 Sprite #18: KLP 2 idle eyebrow/glance frame 4
B $A783,7,16 Sprite #19: KLP 2 idle eyebrow/glance frame 5
B $A78A,6,16 Sprite #20: Blank 1-byte dummy sprite ($A42B)
B $A790,10,16 Sprite #21: KLP 2 idle blink frame 1
B $A79A,14,16 Sprite #22: KLP 2 idle blink frame 2
B $A7A8,14,16 Sprite #23: KLP 2 idle blink frame 3
B $A7B6,11,16 Sprite #24: Terminal 3D mini-map cliff wall (left)
B $A7C1,11,16 Sprite #25: Terminal 3D mini-map cliff wall (right)
B $A7CC,20,16 Sprite #26: Terminal 3D mini-map isometric tile #1
B $A7E0,20,16 Sprite #27: Terminal 3D mini-map isometric tile #2
B $A7F4,30,16 Sprite #28: Terminal 3D mini-map isometric tile #3
B $A812,23,16 Sprite #29: Terminal 3D mini-map isometric tile #4
B $A829,23,16 Sprite #30: Terminal 3D mini-map isometric tile #5
B $A840,29,16 Sprite #31: Terminal 3D mini-map isometric tile #6
B $A85D,20,16 Sprite #32: Terminal 3D mini-map isometric tile #7
B $A871,20,16 Sprite #33: Terminal 3D mini-map isometric tile #8
B $A885,20,16 Sprite #34: Terminal 3D mini-map isometric tile #9
B $A899,20,16 Sprite #35: Terminal 3D mini-map isometric tile #10
B $A8AD,20,16 Sprite #36: Terminal 3D mini-map isometric tile #11
B $A8C1,20,16 Sprite #37: Terminal 3D mini-map isometric tile #12
B $A8D5,40,16 Sprite #38: Terminal menu icon — KLP 2 status
B $A8FD,40,16 Sprite #39: Terminal menu icon — City map diamond
B $A925,40,16 Sprite #40: Terminal menu icon — Droid data / circuit
B $A94D,40,16 Sprite #41: Terminal menu icon — Help / '?'
B $A975,80,16 Sprite #42: Enemy droid body shell (frame 1)
B $A9C5,82,16 Sprite #43: Enemy droid body shell (frame 2)
B $AA17,30,16 Sprite #46: Teleport / impact sparkle burst (frame 1)
B $AA35,35,16 Sprite #47: Teleport / impact sparkle burst (frame 2)
B $AA58,34,16 Sprite #48: Teleport / impact sparkle burst (frame 3)
B $AA7A,6,16 Sprite #49: Blank 1-byte dummy sprite
B $AA80,35,16 Sprite #50: Pulse Laser bolt — diagonal (frame 1)
B $AAA3,34,16 Sprite #51: Pulse Laser bolt — diagonal (frame 2)
B $AAC5,33,16 Sprite #54: Pulse Laser bolt — vertical (frame 1)
B $AAE6,33,16 Sprite #55: Pulse Laser bolt — vertical (frame 2)
B $AB07,26,16 Sprite #56: Pulse Laser bolt — horizontal (frame 1)
B $AB21,25,16 Sprite #57: Pulse Laser bolt — horizontal (frame 2)
B $AB3A,42,16 Sprite #58: Dual Laser twin bolt — diagonal (frame 1)
B $AB64,39,16 Sprite #59: Dual Laser twin bolt — diagonal (frame 2)
B $AB8B,20,16 Sprite #62: Dual Laser twin bolt — vertical (frame 1)
B $AB9F,23,16 Sprite #63: Dual Laser twin bolt — vertical (frame 2)
B $ABB6,21,16 Sprite #64: Dual Laser twin bolt — horizontal (frame 1)
B $ABCB,22,16 Sprite #65: Dual Laser twin bolt — horizontal (frame 2)
B $ABE1,67,16 Sprite #66: Disintegrator lightning arc (frame 1)
B $AC24,71,16 Sprite #67: Disintegrator lightning arc (frame 2)
B $AC6B,74,16 Sprite #68: Disintegrator lightning arc (frame 3)
B $ACB5,20,16 Sprite #69: Autocannon / Plasma orb (frame 1)
B $ACC9,18,16 Sprite #70: Autocannon / Plasma orb (frame 2)
B $ACDB,21,16 Sprite #71: Autocannon / Plasma orb (frame 3)
B $ACF0,12,16 Sprite #72: Droid explosion (frame 1 — initial spark)
B $ACFC,58,16 Sprite #73: Droid explosion (frame 2 — starburst)
B $AD36,38,16 Sprite #74: Droid explosion (frame 3 — full blast)
B $AD5C,35,16 Sprite #75: Droid explosion (frame 4 — ragged blast)
B $AD7F,69,16 Sprite #76: Droid explosion (frame 5 — smoke rings)
B $ADC4,35,16 Sprite #77: Droid explosion (frame 6 — debris)
B $ADE7,32,16 Sprite #78: Droid explosion (frame 7 — fading sparks)
B $AE07,13,16 Sprite #79: KLP 2 power-indicating mouth — happy smile (full energy)
B $AE14,6,16 Sprite #80: KLP 2 power-indicating mouth — slight smile (good energy)
B $AE1A,7,16 Sprite #81: KLP 2 power-indicating mouth — wavy/worried (low energy)
B $AE21,14,16 Sprite #82: KLP 2 power-indicating mouth — sad frown (critical energy)
B $AE2F,39,16 Sprite #83: KLP 2 spinning hat / radar dome (frame 1; mirrored to #85 at startup)
B $AE56,41,16 Sprite #84: KLP 2 spinning hat / radar dome (frame 2; mirrored to #86 at startup)
B $AE7F,129,16 Additional sprite / auxiliary graphic data ($AE7F-$AEFF)

; ============================================================================
; GAME STATE VARIABLES & CONFIGURATION TABLES ($AF00-$B06F)
; ============================================================================
g $AF00 Game state variables and viewport parameters
D $AF00 Individually addressed core game variables covering level/city state, sprite blitter coordinates, viewport scrolling, active entity physics, KLP 2 installed components (#R$AF87-#R$AF8A), KLP 2 energy (#R$AF93, #R$AFA9, #R$AFAA), and control input flags.
B $AF00,1,1 enemy Disruptor flash state (0=none, 1=flash pending, 2=apply damage)
B $AF01,2,2 general scratch pointer (terminal/map tables)
B $AF03,1,1 sprite decode loop counter
B $AF04,1,1 remaining vertical strip count in sprite blitter
B $AF05,1,1 clipped remaining strip rows in sprite blitter
B $AF06,1,1 general loop / height counter
B $AF07,1,1 vertical cliff wall stack counter
B $AF08,1,1 global frame / animation counter
B $AF09,1,1 active dirty-rectangle / entity counter
B $AF0A,1,1 vertical clip skip offset in dirty-rect blitter
B $AF0B,1,1 current city level (0-7)
B $AF0C,1,1 current city index (0=Quazatron .. 7=IBMOS)
B $AF0D,1,1 active HUD control mode (0=MOBILE, 1=WEAPON, 2=GRAPPLE)
B $AF0E,1,1 sprite blitter base X pixel offset (16-bit)
B $AF0F,1,1 sprite blitter base X high byte
B $AF10,2,2 sprite blitter base Y pixel offset
B $AF12,2,2 offscreen target buffer address (16-bit)
B $AF14,1,1 blitter destination screen column (0-31)
B $AF15,1,1 blitter destination pixel Y (0-151)
B $AF16,1,1 sprite vertical clip limit (height - 1)
B $AF17,1,1 sprite/buffer height in pixel rows
B $AF18,2,2 current pointer into $A2D1 dirty-rect queue (16-bit)
B $AF1A,1,1 remaining dirty rectangles to blit
B $AF1B,1,1 blitter horizontal byte column (0-4)
B $AF1C,1,1 viewport camera origin X (half-tiles)
B $AF1D,1,1 viewport camera origin Y (half-tiles)
B $AF1E,1,1 KLP 2 level spawn camera X
B $AF1F,1,1 KLP 2 level spawn camera Y
B $AF20,1,1 KLP 2 level spawn world X
B $AF21,1,1 KLP 2 level spawn world Y
B $AF22,1,1 active lift shaft index (0-7)
B $AF23,2,2 pointer to active lift entry in $6C88 (16-bit)
B $AF25,2,2 projected isometric screen X offset (16-bit)
B $AF27,2,2 projected isometric screen Y offset (16-bit)
B $AF29,2,2 current isometric column vertical Y cursor (16-bit)
B $AF2B,1,1 active viewport scroll / burnout state code
B $AF2C,1,1 remaining isometric scroll steps
B $AF2D,1,1 single-column vs full-viewport render mode flag
B $AF2E,1,1 viewport bottom Y pixel clip boundary
B $AF2F,1,1 viewport render height parameter
B $AF30,1,1 viewport starting screen column
B $AF31,1,1 viewport starting pixel Y
B $AF32,1,1 viewport column start X offset
B $AF33,1,1 viewport column start Y offset
B $AF34,1,1 scroll step camera delta X
B $AF35,1,1 scroll step camera delta Y
B $AF36,50,16 full/scroll viewport parameter template table ($AF36-$AF67)
B $AF68,1,1 grapple / mode-switch latch flag
B $AF69,1,1 column clipped below viewport flag ($FF = stop column)
B $AF6A,1,1 column base isometric X coordinate
B $AF6B,1,1 column base isometric Y coordinate
B $AF6C,1,1 current diagonal scan isometric X coordinate
B $AF6D,2,2 current diagonal scan isometric Y coordinate
B $AF6F,2,2 current entity record pointer in $A000 (16-bit)
B $AF71,4,4 saved entity record pointer in $A000 (16-bit)
B $AF75,1,1 entity render flag / droid class scratch
B $AF76,1,1 active entity type ID ($7F=KLP 2, 1-32=enemy droid, >=$30=projectile)
B $AF77,1,1 active entity world X coordinate
B $AF78,1,1 active entity world Y coordinate
B $AF79,1,1 active entity elevation Z
B $AF7A,1,1 active entity ramp/knockback state
B $AF7B,1,1 active entity X velocity
B $AF7C,1,1 active entity Y velocity
B $AF7D,1,1 active entity animation timer (hi) / frame index (lo)
B $AF7E,1,1 active entity facing / animation speed
B $AF7F,2,2 active entity sprite table pointer (16-bit)
B $AF81,1,1 active entity animation frame count
B $AF82,1,1 inspected/defeated droid Drive component byte
B $AF83,1,1 inspected/defeated droid Chassis/Weapon byte
B $AF84,1,1 inspected/defeated droid Power component byte
B $AF85,1,1 active/inspected enemy droid Device byte (bits 0-2=tier; bit 4=Ram, bit 5=Laser Shield, bit 6=Disruptor Shield, bit 7=Detector)
B $AF86,1,1 KLP 2 weapon firing cooldown counter
B $AF87,1,1 KLP 2 installed Drive byte (hi nibble = tier 0-7)
B $AF88,1,1 KLP 2 installed Chassis (hi) & Weapon (lo) byte
B $AF89,1,1 KLP 2 installed Power byte (hi nibble = tier 0-7)
B $AF8A,1,1 KLP 2 installed Device byte (bits 0-2 = tier; bit 4=Ram, bit 5=Laser Shield, bit 6=Disruptor Shield, bit 7=Detector)
B $AF8B,1,1 KLP 2 entity type marker ($7F)
B $AF8C,1,1 KLP 2 world X coordinate
B $AF8D,1,1 KLP 2 world Y coordinate
B $AF8E,1,1 KLP 2 world elevation Z
B $AF8F,1,1 KLP 2 X velocity
B $AF90,1,1 KLP 2 Y velocity
B $AF91,2,2 KLP 2 facing / movement state
B $AF93,1,1 KLP 2 current energy level (0-$3F)
B $AF94,1,1 KLP 2 screen X coordinate
B $AF95,1,1 KLP 2 screen Y coordinate
B $AF96,1,1 map tile byte currently beneath KLP 2
B $AF97,1,1 KLP 2 turret animation flag
B $AF98,1,1 KLP 2 weapon recoil / turret state
B $AF99,1,1 KLP 2 turret sprite index
B $AF9A,2,2 KLP 2 chassis sprite pointer (16-bit)
B $AF9C,2,2 KLP 2 turret overlay sprite pointer (16-bit)
B $AF9E,2,2 KLP 2 thruster/antenna sprite pointer (16-bit)
B $AFA0,2,2 KLP 2 auxiliary sprite pointer (16-bit)
B $AFA2,1,1 KLP 2 current facing direction (0-7)
B $AFA3,1,1 KLP 2 target facing direction (0-7)
B $AFA4,1,1 KLP 2 visual turn/angle counter
B $AFA5,1,1 KLP 2 movement/collision status flag
B $AFA6,1,1 KLP 2 movement speed (3-6, calculated by $BA84)
B $AFA7,1,1 fire-held / grapple-engaged flag
B $AFA8,1,1 active weapon/disruptor timer
B $AFA9,1,1 KLP 2 maximum energy capacity (decays if overloaded)
B $AFAA,1,1 KLP 2 passive energy drain rate (1-6, calculated by $BA84)
B $AFAB,1,1 terminal selected menu option
B $AFAC,1,1 terminal/map loop index
B $AFAD,1,1 grapple / part-selection state flag
B $AFAE,1,1 current isometric tile effective height
B $AFAF,1,1 previous tile height along isometric column ($FF=void)
B $AFB0,1,1 current tile elevation * 8 (pixels)
B $AFB1,1,1 current tile feature type (0-6)
B $AFB2,2,2 pointer to sampled map tile byte (16-bit)
B $AFB4,2,2 pointer to active 256-byte level map ($61C5 + lvl*256)
B $AFB6,1,1 8-byte Z-sorted sprite staging record (depth key at $AFB6)
B $AFB7,1,1 physics collision result flag
B $AFB8,2,2 projected sprite screen X (16-bit)
B $AFBA,1,1 projected sprite screen Y
B $AFBB,2,2 staged entity sprite bitmap pointer (16-bit)
B $AFBD,1,1 staged entity droid class ID
B $AFBE,2,2 Z-sort insertion scratch pointer (16-bit)
B $AFC0,2,2 current tail pointer of $A320 Z-sorted render list (16-bit)
B $AFC2,2,2 active sprite pointer table ($9603 tiles or $A403 sprites)
B $AFC4,1,1 selected input device (1=Keys, 2=Cursor, 3=Sinclair, 4=Kempston)
B $AFC5,1,1 previous-frame fire button state (for edge detection)
B $AFC6,1,1 raw input state: Up/Left/Right/Down/Fire ($AFC6-$AFCA)
B $AFC7,1,1 raw input state: Down
B $AFC8,1,1 raw input state: Left
B $AFC9,1,1 raw input state: Right
B $AFCA,1,1 edge-triggered Fire button flag (1 = pressed this frame)
B $AFCB,2,2 pointer to active input device scan table (16-bit)
B $AFCD,1,1 signed horizontal input delta (-1, 0, +1)
B $AFCE,1,1 signed vertical input delta (-1, 0, +1)

b $AFCF Input device port/bit-mask tables
D $AFCF Key-scan and Kempston joystick bit-mask tables read by #R$B61F.
B $AFCF,6,6 Kempston joystick bit masks (Left, Right, Down, Up, Fire, terminator)
B $AFD5,16,3 Keyboard scan table (port LO, port HI, mask x 5 + terminator)
B $AFE5,16,3 Cursor Keys / AGF scan table
B $AFF5,16,3 Sinclair Interface 2 scan table

g $B005 General runtime variables, level palettes, score and sound flags
D $B005 Individually addressed runtime variables: wall texture style (#R$B008), 8 level colour palettes (#R$B014), column attribute table (#R$B024), BCD score (#R$B050), pending bonus points (#R$B05A), and SFX request/active channel (#R$B060, #R$B065).
B $B005,3,3 active weapon/device HUD indicator selector
B $B008,1,1 active level isometric wall texture base (2, 10, 18 or 26)
B $B009,2,2 sprite save-buffer allocation pointer (16-bit)
B $B00B,3,3 sprite table entry lookup scratch pointer (16-bit)
B $B00E,2,2 current display file address in text printer (16-bit)
B $B010,2,2 current string byte pointer in text printer (16-bit)
B $B012,2,2 current tail pointer of active entity table $A000 (16-bit)
B $B014,16,2 8 level colour attribute pairs (void attr, playfield attr)
B $B024,32,16 32-column terrain/void vertical attribute boundary buffer
B $B044,1,1 active level void/border attribute byte
B $B045,1,1 active level playfield attribute byte
B $B046,2,2 screen attribute blit pointer scratch (16-bit)
B $B048,1,1 column attribute boundary temp value
B $B049,1,1 saved attribute byte under lift schematic cursor
B $B04A,2,2 attribute address of flashing lift schematic cursor (16-bit)
B $B04C,1,1 level number saved before entering lift schematic
B $B04D,1,1 remaining word count in sentence printer ($B265)
B $B04E,2,2 current token pointer in sentence printer ($B265)
B $B050,2,2 current score (3-byte packed BCD, 6 digits)
B $B052,1,1 current score least-significant BCD byte
B $B053,1,1 length byte (6) of unpacked HUD score string
B $B054,6,6 6-digit unpacked HUD score characters ($B054-$B059)
B $B05A,2,2 pending bonus points waiting to tick into score (16-bit)
B $B05C,2,2 KLP 2 Disruptor flash active flag (1 = damage all unshielded enemies on screen)
B $B05E,1,1 KLP 2 mode-switch / fire debounce counter
B $B05F,1,1 HUD mode-toggle key debounce flag
B $B060,1,1 requested sound effect ID (1-17, played by IM2 $BD2D)
B $B061,1,1 KLP 2 weapon recharge / firing cooldown timer (ticked down by Power unit at $E33E)
B $B062,1,1 length byte (2) of HUD target enemy droid code string
B $B063,1,1 HUD target enemy droid code character 1
B $B064,1,1 HUD target enemy droid code character 2
B $B065,11,11 currently playing sound effect ID (0 = silent)

; ============================================================================
; MAIN Z80 GAME CODE & LOCAL MODULE DATA ($B070-$E6D6)
; ============================================================================
c $B070 Advance screen address down one character row
D $B070 Advances a ZX Spectrum display file address in HL down by one 8-pixel character row (32 bytes), crossing screen thirds cleanly. Returns with carry clear if the new address reaches or exceeds attribute RAM (#N$5800).
R $B070 HL Display file address
R $B070 O:HL Next character row address
 $B070,1 Add 32 to L to advance one 8-pixel character row
 $B074,1 Return if still within the same screen third
 $B076,2 Advance H by $08 to enter the next screen third
 $B078,2 Check whether address reached attribute RAM ($5800)

c $B07D Plot strip-encoded sprite into offscreen buffer
D $B07D Core high-speed sprite and isometric tile blitter used for both the 46 architectural tiles (#R$9603) and all 85 entity/droid/weapon/explosion sprites (#R$A403). Plots a strip-encoded sprite into a 4-byte-wide (32-pixel) linear offscreen work buffer at (#R$AF12) with height (#R$AF17), performing full 2D clipping and arbitrary horizontal pixel shifting via self-modifying code.
D $B07D SPRITE BINARY FORMAT: Byte 0 = strip_count (1..20 vertical strips). Followed by strip_count variable-length strips, each formatted as: [0] signed 8-bit X_offset (pixels from #R$AF0E); [1] signed 8-bit Y_offset (pixels from #R$AF10); [2] mode_and_height byte — bit 7 (#N$80) = AND-mask mode (CPL + AND (HL), clears 1-bits to bright paper), bit 6 (#N$40) = COPY overwrite (NOP + NOP), bits 7&6 clear = OR draw mode (NOP + OR (HL), sets 1-bits to black ink), bits 0-5 (& #N$3F) = strip height H (1..63 rows, 0 returns immediately); [3..3+H-1] H raw 1-byte bitmap rows (MSB = leftmost pixel).
D $B07D HORIZONTAL +7 BIAS & 4-WAY SELF-MODIFYING DISPATCH: Adding +7 to (base_X + X_offset) maps every strip that touches the 32-pixel buffer (X = -7..+31) into the unsigned range 0..38 (#N$00-#N$26); anything outside is clipped in one check (#N$B178). The low 3 bits (X_biased & 7) are written directly into three JR displacements (#N$B154, #N$B192, #N$B1B6) ahead of 7x ADD HL,HL chains so each bitmap byte is shifted left (7 - shift) bits in one unrolled jump, while the upper bits (X_biased >> 3, #R$AF1B = 0..4) dispatch to one of four unrolled 4-byte-stride loops: exact byte-aligned fast path when shift == 7 (#N$B1D2), left-edge clipped when col == 0 (#N$B1AE), right-edge clipped when col == 4 (#N$B18A), or general 2-byte shifted loop when col == 1..3 (#N$B14C).
R $B07D HL Pointer to strip-encoded sprite data (from #R$9603 or #R$A403)
R $B07D ($AF0E) Signed 16-bit base X pixel coordinate inside 32-pixel buffer
R $B07D ($AF10) Base Y pixel coordinate
R $B07D ($AF12) Target 4-byte-wide linear offscreen buffer address (e.g. $8080)
R $B07D ($AF16) Vertical clip limit (buffer height - 1)
R $B07D ($AF17) Buffer height in pixel rows
N $B07D Read strip_count (byte 0 of sprite) into $AF04, then begin the per-strip decoding loop: sign-extend X_offset, add base X ($AF0E) + 7 bias, reject horizontally off-screen strips (< 0 or > $26), and self-modify the bit-shift JR offsets.
 $B07D,1 Byte 0 of sprite: read total number of vertical strips
 $B07F,3 Store remaining strip counter in $AF04 (strip loop re-enters here)
 $B082,1 Strip byte 0: read signed 8-bit X offset into C
 $B085,3 Load HL from sprite blitter base X pixel offset (16-bit)
 $B088,1 Sign-extend C into 16-bit BC (B = $00 if positive, $FF if negative)
 $B08C,1 HL = base_X ($AF0E) + signed X_offset
 $B08D,3 Add +7 bias so visible X range (-7..+31) maps to unsigned 0..38 ($00..$26)
 $B092,1 If high byte D != 0, strip is off the left or far right -> skip strip ($B178)
 $B097,2 Compare biased X (E) against $26 (38): if E > 38, strip is off-right -> skip ($B178)
 $B09D,1 Extract shift = X_biased & 7 (0..6 = shift count; 7 = exact byte alignment)
 $B0A0,3 Patch JR displacement in General loop ($B154), Right-clip ($B192) & Left-clip ($B1B6)
 $B0A3,3 Self-modify sprite blitter instruction at #N$B192
 $B0A6,3 Self-modify sprite blitter instruction at #N$B1B6
N $B0A9 Decode strip Y_offset (byte 1) and mode_and_height (byte 2): select the 2-byte opcode pair (B, A) for AND-mask ($2F/$A6 = CPL; AND (HL)), COPY ($00/$00), or OR ($00/$B6 = NOP; OR (HL)), and patch all five write sites across the four inner loops.
 $B0A9,3 Strip byte 1: add signed Y_offset to base Y ($AF10) -> D
 $B0AF,1 Strip byte 2: read mode_and_height byte into A and C (HL now points to bitmap data)
 $B0B2,2 Bit 7 set -> AND-mask mode: A = $A6 (AND (HL)), B = $2F (CPL)
 $B0BE,2 Bit 6 set -> COPY mode: A = $00 (NOP); else OR mode: B = $00 (NOP), A = $B6 (OR (HL))
 $B0C9,3 Patch opcode 2 (AND/OR/NOP) at all 5 write sites: $B15F, $B164, $B1DA, $B1C2, $B19D
 $B0CC,3 Self-modify sprite blitter instruction at #N$B164
 $B0CF,3 Self-modify sprite blitter instruction at #N$B1DA
 $B0D2,3 Self-modify sprite blitter instruction at #N$B1C2
 $B0D5,3 Self-modify sprite blitter instruction at #N$B19D
 $B0D8,1 Patch opcode 1 (CPL/NOP) at all 5 write sites: $B15E, $B163, $B19C, $B1C1, $B1D9
 $B0D9,3 Self-modify sprite blitter instruction at #N$B15E
 $B0DC,3 Self-modify sprite blitter instruction at #N$B163
 $B0DF,3 Self-modify sprite blitter instruction at #N$B19C
 $B0E2,3 Self-modify sprite blitter instruction at #N$B1C1
 $B0E5,3 Self-modify sprite blitter instruction at #N$B1D9
 $B0E8,1 Mask bits 0-5 of mode_and_height to get strip height H (0..63) in C
 $B0EC,1 Safety guard: return immediately if strip height == 0
N $B0ED Vertical clipping: if Y wrapped negative (D > $AF16), skip clipped top rows and clamp D = 0 (or skip strip completely at $B17E if entirely above top). Then clip against buffer bottom ($AF17), saving unplotted tail row count in $AF05.
 $B0ED,3 Compare D against vertical clip limit ($AF16): if D <= $AF16, top is in-bounds ($B108)
 $B0F4,1 Top-clipped (D wrapped negative): compute visible height = D + C
 $B0F6,3 If no carry or sum == 0, entire strip lies above row 0 -> skip C bytes at $B17E
 $B0FC,1 Store remaining visible strip height in C and advance bitmap pointer HL by (-D) rows
 $B106,2 Clamp starting Y row D = 0
 $B108,3 Bottom clip: B = available buffer rows from D to bottom (($AF17) - D)
 $B10D,1 Compare strip height C against available rows B
 $B111,1 Strip fits vertically: draw all C rows, unplotted tail ($AF05) = 0
 $B113,3 Save count of clipped bottom rows in $AF05 (skipped later at $B171)
N $B116 Compute destination buffer address DE = ($AF12) + (Y * 4) + (X_biased >> 3), save byte column (0..4) in $AF1B, and dispatch to the matching unrolled loop.
 $B116,1 Compute byte column = X_biased >> 3 (0..4) and save in $AF1B
 $B11C,3 Store A in blitter horizontal byte column (0-4)
 $B120,1 Compute buffer row offset DE = (Y * 4) + byte_column (4 bytes per row)
 $B133,3 Add offscreen buffer base ($AF12) -> DE = destination byte address, BC = bitmap ptr, L = row count
 $B139,3 Check patched shift ($B154): if shift == 7 (exact byte boundary), jump to fast path ($B1D2)
 $B141,1 Back up DE by 1 byte because shifted strip spans (col - 1) and (col)
 $B142,3 Check byte column ($AF1B): 0 -> left-edge clip ($B1AE), 4 -> right-edge clip ($B18A)
N $B14C Loop 1 — General 2-byte shifted strip (col 1..3, shift 0..6): shifts each bitmap byte left by (7 - shift) via the self-modified JR at $B153 into the 7x ADD HL,HL chain, then blends both high byte (D -> col-1) and low byte (E -> col) with 4-byte row stride.
 $B14E,1 Load next 8-pixel bitmap byte from (BC) into HL = (0, byte)
 $B153,2 Self-modified JR skips into the 7x ADD HL,HL shift chain (executes 7 - shift shifts)
 $B15D,1 Blend left byte (D) into buffer (HL) via self-modified opcodes ($B15E-$B15F)
 $B161,1 Advance to right byte (HL+1) and blend right spillover byte (E) via $B163-$B164
 $B166,1 Advance +3 more bytes (total +4 bytes/row stride in 32-pixel buffer)
 $B16B,1 Decrement remaining row counter in A' and loop to $B14D
 $B171,3 Restore bitmap pointer HL and skip any bottom-clipped tail rows ($AF05)
N $B178 Strip skip & loop tail: advance sprite pointer HL past skipped or bottom-clipped bitmap bytes ($AF05), decrement remaining strip count ($AF04), and loop back to $B07F until all strips are plotted.
 $B178,1 Horizontally clipped strip: skip Y_offset byte, read height (& $3F), skip bitmap bytes
 $B182,3 Decrement strip counter ($AF04); loop back to $B07F for next strip or RET when done
N $B18A Loop 2 — Right-edge clipped shifted strip (col == 4, X = 25..31): shifts each bitmap byte via $B191 and writes ONLY the left/high byte (D) into column 3, discarding pixels past X = 31.
 $B191,2 Self-modified JR into 7x ADD HL,HL shift chain (right-edge clipped loop)
 $B19B,1 Blend only left/high byte (D) into column 3; discard right spillover past X=31
 $B19F,1 Advance HL by +4 bytes to next row in 32-pixel buffer
N $B1AE Loop 3 — Left-edge clipped shifted strip (col == 0, X = -7..-1): shifts each bitmap byte via $B1B5 and writes ONLY the right/low spillover byte (E) into column 0, discarding pixels left of X = 0.
 $B1B5,2 Self-modified JR into 7x ADD HL,HL shift chain (left-edge clipped loop)
 $B1BF,1 Skip off-left column (-1) and blend only right/low spillover byte (E) into column 0
 $B1C4,1 Advance HL by +3 bytes (total +4 bytes/row stride)
N $B1D2 Loop 4 — Byte-aligned unshifted fast path (shift == 7, X = 0, 8, 16, 24): copies/blends 1 byte per row directly without any bit shifting, advancing HL by 4 bytes per row.
 $B1D7,1 Fast unshifted loop: load bitmap byte (DE), blend via $B1D9-$B1DA, write to (HL)
 $B1DC,1 Advance HL by +4 bytes to next row and loop with DJNZ

c $B1E6 Look up length-prefixed entry in UI tile or word dictionary table
D $B1E6 Traverses a chain of length-prefixed entries to locate the A-th entry (1-based). Entry point #R$B1E6 selects the UI tile string table (#R$69C5 via #R$61AE); #R$B1ED selects the 226-word dictionary (#R$77C0); #R$B1F0 walks any table already in HL.
R $B1E6 A 1-based entry index
R $B1E6 O:HL Address of length byte of the requested entry
 $B1E6,3 Load UI tile string table base ($69C5) via #R$61AE
 $B1E9,2 Clear bit 7 (UI-table selector flag)
 $B1ED,3 Point HL at 226-word custom-encoded dictionary (#R$77C0)
 $B1F4,1 Skip past current length-prefixed entry (length byte + payload)

c $B1FB Print custom-encoded string at screen address
D $B1FB Plots a length-prefixed string of custom glyph indices at HL onto the Spectrum display file at DE using the 184-glyph custom font at #R$6DF9. Byte #N$FF triggers a double-row newline from #R$B263.
R $B1FB HL Address of length-prefixed custom-encoded string
R $B1FB DE Screen display file address ($4000-$57FF)
 $B1FB,4 Store DE in saved line-start screen address for $FF newlines
 $B203,4 Store DE in current display file address in text printer (16-bit)
 $B208,3 Store HL in current string byte pointer in text printer (16-bit)
 $B20C,2 Check for $FF newline control code
 $B211,3 Load HL from saved line-start screen address for $FF newlines
 $B214,3 Call #R$B070 to advance screen address HL down one character row
 $B217,3 Call #R$B070 to advance screen address HL down one character row
 $B21A,3 Store HL in saved line-start screen address for $FF newlines
 $B223,1 Multiply glyph index by 8 bytes per character
 $B226,4 Add custom 184-glyph font base ($6DF9 via #R$61BC)
 $B22B,4 Load DE from current display file address in text printer (16-bit)
 $B233,2 Copy all 8 pixel rows of the glyph into Spectrum display RAM
 $B251,4 Load DE from current display file address in text printer (16-bit)
 $B25C,3 Load HL from current string byte pointer in text printer (16-bit)

b $B263 Saved line-start screen address for text printer
D $B263 2-byte local variable holding the display file address of the start of the current text line for #R$B1FB and #R$B265.

c $B265 Print word-indexed sentence from encyclopedia table
D $B265 Prints the A-th compressed sentence from #R$73B9 (via #R$61BE) at screen address DE, looking up each word in #R$77C0 via #R$B1ED and inserting spaces automatically (except after newline token #N$45).
R $B265 A 1-based sentence index into #R$73B9
R $B265 DE Screen display file address
 $B265,4 Store DE in saved line-start screen address for $FF newlines
 $B269,3 Load HL from master pointer to 159 encyclopedia sentences ($73B9)
 $B26C,3 Call #R$B1F0 to traverse length-prefixed table at HL to entry A
 $B273,3 Store A in remaining word count in sentence printer ($B265)
 $B277,3 Store A in last word token printed by $B265
 $B27B,3 Store HL in current token pointer in sentence printer ($B265)
 $B27E,3 Call #R$B1ED to look up word in $77C0 dictionary
 $B281,3 Call #R$B1FF to print custom-encoded string at DE
 $B284,3 Load A from last word token printed by $B265
 $B287,2 Check for newline token ($45) — skip trailing space if matched
 $B28C,3 Load HL from current token pointer in sentence printer ($B265)
 $B28F,3 Load A from remaining word count in sentence printer ($B265)

b $B296 Current word token scratch byte
D $B296 1-byte local scratch storing the last word token printed by #R$B265.

c $B297 Batch-print list of positioned strings and sentences
D $B297 Processes a #N$FF-terminated list of 3-byte records at HL: (ID, screen_LO, screen_HI), dispatching to #R$B265 (sentences), #R$B1E6 (UI tile strings), or #R$B1ED (dictionary words).
R $B297 HL Pointer to batch print list terminated by $FF
 $B299,2 Stop when reaching $FF end-of-list terminator
 $B2A5,3 Store HL in saved batch-print list pointer
 $B2A8,2 Bit 7 of screen HI selects word-indexed sentence (#R$B265)
 $B2AD,3 Call #R$B265 to print word-indexed sentence from $73B9 at DE
 $B2B2,2 Bit 7 of ID selects UI tile table (#R$B1E6) vs word dictionary (#R$B1ED)
 $B2B6,3 Call #R$B1ED to look up word in $77C0 dictionary
 $B2BB,3 Call #R$B1E6 to look up UI tile string in $69C5 table
 $B2BE,3 Call #R$B1FB to print custom-encoded string at DE (saving line start)
 $B2C1,3 Load HL from saved batch-print list pointer

b $B2C7 Saved batch-print list pointer
D $B2C7 2-byte local pointer preserved across calls in #R$B297.

c $B2C9 Fill viewport pixel bitmap (top 19 rows)
D $B2C9 Fills the upper 19 character rows of the Spectrum display file (#N$4000-#N$4FFF and #N$5000-#N$575F, leaving the bottom 5-row HUD panel untouched) with byte A.
R $B2C9 A Fill byte ($00 to clear, $FF to fill solid)
 $B2C9,3 Point HL at top of Spectrum display file ($4000)
 $B2CF,3 Fill first two screen thirds ($4000-$4FFF, 4096 bytes)
 $B2D5,3 Fill character rows 16-18 of bottom third ($5000-$575F), preserving bottom HUD

c $B2E7 Fill viewport attribute area (top 19 rows)
D $B2E7 Fills the upper 19 character rows of the attribute file (#N$5800-#N$5A5F, 608 bytes) with attribute byte A.
R $B2E7 A Attribute byte
 $B2E7,3 Fill top 19 attribute rows ($5800-$5A5F, 608 bytes), preserving bottom HUD

c $B2F4 Hidden developer hex memory monitor (disabled)
D $B2F4 Steve Turner's built-in live hex memory monitor/editor, still called on every input poll by #R$B61F but disabled immediately before release by an unconditional RET at #N$B303. When re-enabled (POKE 45827,200 + press '1', or POKE 46115,1), it displays and edits RAM live across the top row of the screen and jumps to #N$F70F on key '0'. See #LINK(Facts)(Trivia) and #LINK(Pokes)(Pokes).
N $B2F4 Entry check: if the hidden monitor is inactive, poll key '1' and hit the unconditional RET at $B303 that Steve Turner placed before retail release.
 $B2F4,3 Load A from hidden hex monitor active flag (0=disabled, 1=active)
 $B2FA,3 Select I/O port $F7FE (keys 1, 2, 3, 4, 5)
 $B2FD,2 Read keys 1, 2, 3, 4, 5
 $B303,1 Unconditional RET disables the hidden hex monitor in retail release (was RET Z!)
 $B304,2 Unreachable stub that sets $B423 = 1 to latch hex monitor active
 $B306,3 Store A in hidden hex monitor active flag (0=disabled, 1=active)
N $B309 Format the watched address ($B402), current/edited byte ($B404), and read/write mode ($B405) into hex digits, and highlight the active cursor nibble at the top of the screen.
 $B30C,3 Load HL from hidden hex monitor watched 16-bit memory address
 $B30F,3 Load A from hidden hex monitor mode byte ($00=read, $20=write)
 $B315,2 If mode ($B405) == $20, poke edited byte ($B404) into watched address (HL)
 $B31C,3 Store A in hidden hex monitor edited byte value
 $B321,3 Load A from hidden hex monitor edited byte value
 $B325,3 Point HL at hidden hex monitor watched 16-bit memory address
 $B329,3 Call #R$B3F5 to convert byte (HL) into two hex digit glyphs at (DE)
 $B32D,3 Call #R$B3F5 to convert byte (HL) into two hex digit glyphs at (DE)
 $B333,3 Call #R$B3F5 to convert byte (HL) into two hex digit glyphs at (DE)
 $B338,3 Call #R$B3F5 to convert byte (HL) into two hex digit glyphs at (DE)
 $B33B,3 Load A from hidden hex monitor cursor nibble index (0-6)
 $B33E,3 Point HL at top of Spectrum attribute file ($5800)
 $B348,3 Point HL at top of Spectrum attribute file ($5800)
N $B35B Poll keys 5-0: key '0' exits to Steve Turner's external debugger at $F70F; keys 5-8 move the nibble cursor or increment/decrement the selected hex nibble.
 $B35B,3 Select I/O port $EFFE (keys 0, 9, 8, 7, 6)
 $B35E,2 Read keys 0, 9, 8, 7, 6
 $B363,3 Select I/O port $F7FE (keys 1, 2, 3, 4, 5)
 $B366,2 Read keys 1, 2, 3, 4, 5
 $B36C,2 Check if key '0' is pressed to exit monitor back to external debugger
 $B370,2 Restore standard Interrupt Mode 1
 $B373,3 Jump to $F70F (Steve Turner's external PDS/Devpac debugger — crashes retail 48K!)
 $B385,3 Point HL at hidden hex monitor cursor nibble index (0-6)
 $B388,3 Point DE at hidden hex monitor watched 16-bit memory address
N $B3D3 Format 8 live memory bytes starting at ($B402) and print the 28-character hex monitor line across the top row of the screen ($4000).
 $B3D3,3 Load HL from hidden hex monitor watched 16-bit memory address
 $B3DC,3 Call #R$B3F5 to convert byte (HL) into two hex digit glyphs at (DE)
 $B3E5,3 Call #R$B3F5 to convert byte (HL) into two hex digit glyphs at (DE)
 $B3EB,3 Point DE at top of Spectrum display file ($4000)
 $B3EE,3 Point HL at hidden hex monitor 28-char display string buffer
 $B3F1,3 Call #R$B1FB to print custom-encoded string at DE (saving line start)

c $B3F5 Convert byte at (HL) to two hex digit glyphs
D $B3F5 Uses Z80 RLD instructions to unpack the high and low nibbles of (HL) into two custom font digit bytes (0-15) written to (DE) and (DE+1).
R $B3F5 HL Address of byte to format
R $B3F5 DE Output buffer address
 $B3F5,1 Use RLD to unpack high and low nibbles of (HL) into two font digit bytes at (DE)

b $B401 Hidden hex monitor state and display string buffer
D $B401 35 bytes of local state for #R$B2F4: cursor nibble index (#N$B401), watched address (#N$B402), edit byte (#N$B404), mode (#N$B405), display string (#N$B406), and active flag (#N$B423).

c $B424 Blit clipped 4-column dirty rectangle to screen
D $B424 Copies a 4-character-wide offscreen buffer rectangle directly onto the Spectrum display file (#N$4000-#N$52FF), clipping cleanly against the 32x152 viewport boundaries using self-modified unrolled loops.
N $B424 Clip the dirty rectangle vertically against the 152-pixel viewport height ($98).
 $B424,3 Load A from sprite/buffer height in pixel rows
 $B428,3 Load A from blitter destination pixel Y (0-151)
 $B437,3 Store A in general loop / height counter
 $B43D,3 Store A in vertical clip skip offset in dirty-rect blitter
 $B441,3 Store A in blitter destination pixel Y (0-151)
 $B447,3 Store A in vertical clip skip offset in dirty-rect blitter
 $B44B,3 Store A in general loop / height counter
 $B456,3 Store A in general loop / height counter
N $B459 Clip the dirty rectangle horizontally against the 32-column screen width.
 $B459,3 Load A from blitter destination screen column (0-31)
 $B46F,3 Store A in blitter destination screen column (0-31)
N $B483 Calculate the source offscreen buffer pointer, patch the unrolled copy width at $B4C1/$B4D3, convert destination (column, pixel Y) to a Spectrum display file address, and copy rows.
 $B483,3 Load HL from offscreen target buffer address (16-bit)
 $B48A,3 Load A from vertical clip skip offset in dirty-rect blitter
 $B493,3 Self-modify dirty-rect blitter loop at #N$B4D3
 $B49C,3 Self-modify dirty-rect blitter loop at #N$B4C1
 $B49F,3 Load A from blitter destination pixel Y (0-151)
 $B4A8,3 Load A from blitter destination screen column (0-31)
 $B4BB,3 Load A from general loop / height counter

c $B4F1 Look up sprite pointer and decode dimensions
D $B4F1 Indexes the 1-based sprite number A into the active sprite table (#R$AFC2 — either #R$9603 or #R$A403) and prepares sprite metadata / frame pointer.
R $B4F1 A 1-based sprite table index
R $B4F1 O:HL Pointer to sprite entry
 $B4F2,3 Load HL from active sprite pointer table ($9603 tiles or $A403 sprites)
 $B4FF,3 Store HL in sprite table entry lookup scratch pointer (16-bit)
 $B502,3 Load A from active entity animation timer (hi) / frame index (lo)
 $B50D,3 Store HL in active entity sprite table pointer (16-bit)
 $B510,3 Load HL from sprite table entry lookup scratch pointer (16-bit)
 $B51C,3 Store A in active entity animation frame count
 $B52A,3 Store A in sprite decode loop counter
 $B534,3 Store HL in sprite table entry lookup scratch pointer (16-bit)
 $B537,3 Point HL at sprite scratchpad buffer ($A180)
 $B54A,4 Load DE from sprite save-buffer allocation pointer (16-bit)
 $B550,3 Load HL from sprite table entry lookup scratch pointer (16-bit)
 $B557,3 Store HL in sprite table entry lookup scratch pointer (16-bit)
 $B562,3 Store A in remaining vertical strip count in sprite blitter
 $B577,3 Store A in clipped remaining strip rows in sprite blitter
 $B586,3 Load A from clipped remaining strip rows in sprite blitter
 $B58C,3 Load A from remaining vertical strip count in sprite blitter
 $B592,3 Load A from sprite decode loop counter
 $B596,3 Store A in sprite decode loop counter
 $B59B,4 Store DE in sprite save-buffer allocation pointer (16-bit)
 $B59F,3 Load HL from active entity sprite table pointer (16-bit)

c $B5A3 Pseudo-random number generator (ROM-seeded)
D $B5A3 Generates a pseudo-random byte in A by walking an incrementing pointer (#N$B5BA) across the ZX Spectrum ROM (#N$0000-#N$3FFF).
R $B5A3 O:A Pseudo-random byte (0-255)
 $B5A3,3 Store HL in PRNG saved HL register
 $B5A6,3 Increment ROM entropy pointer ($B5BA) and wrap inside $0000-$3FFF
 $B5AE,3 Store HL in PRNG incrementing ROM read pointer ($0000-$3FFF)
 $B5B4,3 Load HL from PRNG saved HL register

b $B5B8 PRNG saved HL and ROM pointer variables
D $B5B8 4 bytes of local storage for #R$B5A3 (#N$B5B8 saved HL, #N$B5BA ROM index).

c $B5BC Paint attribute rectangles from descriptor list
D $B5BC Reads a #N$FF-terminated list of 5-byte records at HL: (width, height, attr_LO, attr_HI, attr_byte) and fills each attribute rectangle.
R $B5BC HL Pointer to attribute rectangle descriptor list

b $B5EB Attribute painter scratch bytes
D $B5EB 3 local scratch bytes for #R$B5BC.

c $B5EE Display status text in bottom-left HUD bar
D $B5EE Displays dictionary word A inside the left yellow status box of the bottom HUD panel (#N$50A2), switching to flashing red/white (#N$9F) for 'DAMAGED' (#N$22).
R $B5EE A Dictionary word index (1-based)
 $B5F1,2 Use flashing red/white ($9F) for DAMAGED ($22), else bright yellow ($70)
 $B5FF,3 Call #R$B5BC to paint attribute rectangles from list at HL
 $B605,3 Call #R$B297 to batch-print list of positioned strings/sentences at HL

b $B609 HUD status bar print and attribute templates
D $B609 13-byte batch print and attribute rectangle data used by #R$B5EE.

c $B616 Refresh current HUD control mode label
D $B616 Displays 'MOBILE', 'WEAPON', or 'GRAPPLE' in the HUD bar based on #R$AF0D (0-2).
 $B616,3 Load A from active HUD control mode (0=MOBILE, 1=WEAPON, 2=GRAPPLE)
 $B61B,3 Call #R$B5EE to display status word A in bottom-left HUD bar

c $B61F Read active keyboard or joystick controls
D $B61F Polls the selected control method (#R$AFC4: 1=Keyboard, 2=Cursor/AGF, 3=Sinclair, 4=Kempston port #N$1F), computes signed directional deltas (#R$AFCD/#R$AFCE) and edge-triggered fire (#R$AFCA), and calls the disabled hex monitor #R$B2F4.
N $B61F Poll either the 5 keyboard/joystick port entries (modes 1-3) or Kempston port $1F (mode 4), storing raw 0/1 flags in $AFC6-$AFCA.
 $B61F,3 Load HL from pointer to active input device scan table (16-bit)
 $B622,3 Point DE at raw input state: Up/Left/Right/Down/Fire ($AFC6-$AFCA)
 $B625,3 Load A from selected input device (1=Keys, 2=Cursor, 3=Sinclair, 4=Kempston)
 $B628,2 If control device == 4, branch to Kempston port $1F reader at $B645
 $B630,2 Read keyboard/joystick port in BC
 $B645,3 Select I/O port $001F (Kempston joystick (port $1F))
 $B648,2 Read Kempston joystick (port $1F)
N $B65A Convert raw directional flags into signed deltas ($AFCD horizontal, $AFCE vertical) and edge-detect the Fire button so held fire triggers only once in $AFCA.
 $B65A,3 Load A from raw input state: Left
 $B65E,3 Load A from raw input state: Right
 $B662,3 Store A in signed horizontal input delta (-1, 0, +1)
 $B665,3 Load A from raw input state: Up/Left/Right/Down/Fire ($AFC6-$AFCA)
 $B669,3 Load A from raw input state: Down
 $B66D,3 Store A in signed vertical input delta (-1, 0, +1)
 $B670,3 Edge-detect Fire so holding Fire only triggers $AFCA on the first frame
 $B674,3 Load A from edge-triggered Fire button flag (1 = pressed this frame)
 $B677,3 Store A in previous-frame fire button state (for edge detection)
 $B682,3 Store A in edge-triggered Fire button flag (1 = pressed this frame)
 $B687,3 Call #R$B2F4 to run hidden developer hex memory monitor (disabled by RET at $B303)

c $B68B Wait for controls and fire button release
D $B68B Polls #R$B61F until all directional inputs and the fire button have been released.
 $B68C,3 Store A in fire-held / grapple-engaged flag
 $B68F,3 Load A from previous-frame fire button state (for edge detection)
 $B693,3 Load A from signed horizontal input delta (-1, 0, +1)
 $B698,3 Load A from signed vertical input delta (-1, 0, +1)
 $B69E,3 Call #R$B61F to read active keyboard or joystick controls

c $B6AA Poll controls and handle Pause ('H') key
D $B6AA Calls #R$B61F and checks key 'H' to toggle in-game pause ('PAUSED').
 $B6AA,3 Call #R$B61F to read active keyboard or joystick controls
 $B6AD,3 Load A from Pause ('H') key debounce flag
 $B6B1,3 Select I/O port $DFFE (keys P, O, I, U, Y)
 $B6B4,2 Read keys P, O, I, U, Y
 $B6BD,3 Load A from edge-triggered Fire button flag (1 = pressed this frame)
 $B6C3,3 Point HL at Pause ('H') key debounce flag
 $B6CE,3 Call #R$B5EE to display status word A in bottom-left HUD bar ("PAUSED")
 $B6D1,3 Point HL at top of Spectrum display file ($4000)
 $B6DD,3 Call #R$B68B to wait for all directional and fire controls to be released
 $B6E0,3 Call #R$B616 to refresh active HUD control mode label (MOBILE/WEAPON/GRAPPLE)
 $B6E4,3 Store A in Pause ('H') key debounce flag

b $B6E8 Pause key debounce flag
D $B6E8 1-byte debounce flag for the Pause ('H') key in #R$B6AA.

c $B6E9 Play beeper music or jingle (with Fire-button skip)
D $B6E9 Steve Turner's detuned dual-oscillator beeper music player. Looks up tune index A (0-6) in the 7-entry pointer table at #R$B742 (tune #6 points to the 656-note Title Screen theme at #R$EC00) and synthesises each period byte for 5,168 inner-loop ticks (~0.13 s/note) by running two slightly detuned counters (period B and B-1) into a 1-bit toggle flip-flop in register A. Pressing Fire (#R$AFCA) aborts playback early.
R $B6E9 A Tune index (0=Grapple/New city, 1=Deadlock/Game Over, 2=Failed/Burnt out, 3=Complete, 4=Chime, 5=Silent, 6=Title theme at $EC00)
N $B6E9 Silence IM2 sound effects ($B060/$B065 = 0), disable interrupts for cycle-accurate speaker timing, and look up tune A (0-6) in the 7-entry pointer table at $B742 (tune #6 points to the 656-note title theme at $EC00).
 $B6E9,1 Disable interrupts for cycle-accurate beeper synthesis
 $B6EC,3 Clear pending SFX request (#R$B060 = 0)
 $B6EF,3 Store A in currently playing sound effect ID (0 = silent)
 $B6F3,3 Point HL at 7-entry 16-bit tune pointer table ($B742-$B74F)
 $B6FC,3 Save tune data start pointer in current note cursor ($B740)
N $B6FF Per-note loop: poll controls ($B61F) so pressing Fire ($AFCA) skips the tune, fetch the next period byte from ($B740) until $FF, set Oscillator 1 period B = note and Oscillator 2 period C = B - 1 (slight detune for a shimmering chorus), and run 5,168 ticks (~0.13 s/note).
 $B6FF,3 Call #R$B61F to read active keyboard or joystick controls
 $B705,3 Load A from edge-triggered Fire button flag (1 = pressed this frame)
 $B709,2 Abort music early if Fire button was pressed
 $B70B,1 Read next note period byte from tune sequence
 $B70C,2 $FF marks end of tune -> re-enable interrupts and return ($B73E)
 $B710,1 B = Oscillator 1 reload period (0 wraps to 256 -> ~155 Hz bass)
 $B712,1 C = Oscillator 2 reload period (B - 1 -> slight detune chorus)
 $B717,1 Initialise Osc 1 counter H = B; Osc 2 counter L = (cursor_lo * 4) for phase offset
 $B71C,3 Note duration = 48 ($30) + 20 * 256 = 5,168 ticks (~0.13 s per note)
N $B720 Inner dual-oscillator toggle-flip-flop loop (~88 T-states/tick, ~39.8 kHz): every underflow of H (period B) or L (period B-1) ORs $10 into A. Because A stays at $01 (LOW) or $09 (HIGH), ADD A,$08; AND $10; OR $02; OUT ($FE),A; SRL A acts as a 1-bit speaker toggle flip-flop while holding border red ($02).
 $B720,1 Tick Oscillator 1; on underflow trigger flip-flop ($10) and reload H = B
 $B726,1 Tick Oscillator 2; on underflow trigger flip-flop ($10) and reload L = C
 $B72C,2 Toggle flip-flop: $01+$08->$00 (LOW), $11+$08->$10 (HIGH), $09+$08->$10 (HOLD), $19+$08->$00 (TOGGLE LOW)
 $B730,2 OR $02 to keep ULA border colour RED while driving beeper bit 4
 $B732,2 Write border colour / beeper bit to ULA port $FE
 $B734,2 Shift speaker bit 4 -> bit 3 ($09 HIGH / $01 LOW) to latch flip-flop state for next tick
 $B73E,1 Re-enable IM 2 interrupts and return

w $B740 Beeper music cursor and 7-entry tune pointer table
D $B740 Current note pointer (#N$B740) followed by seven 16-bit pointers (#N$B742-#N$B74F) for tunes 0-6 played by #R$B6E9. Entry #6 (#N$B74E) points to the 656-note Title Screen theme at #R$EC00.
W $B740,2,2 Current note pointer scratch variable for #R$B6E9
W $B742,2,2 Tune #0 pointer -> #N$B750 (Grapple start / Transporting to city, 10 notes)
W $B744,2,2 Tune #1 pointer -> #N$B76D (Grapple Deadlock / Game Over, 12 notes)
W $B746,2,2 Tune #2 pointer -> #N$B764 (Grapple Failed / Parts burnt out, 8-note descending sweep)
W $B748,2,2 Tune #3 pointer -> #N$B75B (Grapple Complete victory jingle, 8 notes)
W $B74A,2,2 Tune #4 pointer -> #N$B77A (Single confirmation chime, 1 note)
W $B74C,2,2 Tune #5 pointer -> #N$B77C (Empty / silent, 0 notes)
W $B74E,2,2 Tune #6 pointer -> #R$EC00 (Title screen theme tune, 656 notes)

b $B750 Short in-game beeper jingles (tunes 0-5)
D $B750 Six #N$FF-terminated note-period sequences for #R$B6E9: tune #0 (#N$B750, 10 notes: Grapple start / New city), tune #3 (#N$B75B, 8 notes: Grapple complete), tune #2 (#N$B764, 8-note descending sweep: Failed / Parts burnt out), tune #1 (#N$B76D, 12 notes: Deadlock / Game Over), tune #4 (#N$B77A, 1-note chime), and tune #5 (#N$B77C, silent).
B $B750,11,11 Tune #0: Grapple start / New city ($46/$32 x 5, $FF-terminated)
B $B75B,9,9 Tune #3: Grapple Complete victory jingle ($80/$73/$66/$73 x 2, $FF-terminated)
B $B764,9,9 Tune #2: Grapple Failed / Parts burnt out (descending sweep $AC..$00, $FF-terminated)
B $B76D,13,13 Tune #1: Grapple Deadlock / Game Over ($50/$61/$50/$62 x 3, $FF-terminated)
B $B77A,2,2 Tune #4: Short confirmation chime ($50, $FF)
B $B77C,1,1 Tune #5: Silent ($FF)

c $B77D Tick pending bonus points into BCD score
D $B77D Decrements pending bonus points (#R$B05A), adds 1 to the 3-byte packed BCD score (#R$B050) using DAA, and falls through to #R$B795.
 $B77D,3 Load HL from pending bonus points waiting to tick into score (16-bit)
 $B784,3 Store HL in pending bonus points waiting to tick into score (16-bit)
 $B787,3 Add 1 to 3-byte packed BCD score ($B050-$B052) using carry + DAA
 $B790,1 Decimal-adjust A for packed BCD score arithmetic

c $B795 Unpack BCD score and draw on HUD panel
D $B795 Unpacks the 3-byte BCD score (#R$B050) into 6 font digits at #R$B054 and prints them at #N$50B8.
 $B795,2 Unpack 3 BCD score bytes into 6 font digits at $B054-$B059 via RLD
 $B797,3 Point HL at current score (3-byte packed BCD, 6 digits)
 $B79A,3 Point DE at 6-digit unpacked HUD score characters ($B054-$B059)
 $B7AB,3 Point HL at length byte (6) of unpacked HUD score string
 $B7AE,3 Point DE at HUD 6-digit score display ($50B8)
 $B7B1,3 Call #R$B1FB to print custom-encoded string at DE (saving line start)

c $B7B8 Draw outer blue circuit-board border
D $B7B8 Paints the blue circuit-board border attributes and graphic tiles around framed UI screens.
 $B7BB,3 Call #R$B5BC to paint attribute rectangles from list at HL
 $B7C1,3 Call #R$B297 to batch-print list of positioned strings/sentences at HL

b $B7C5 Outer circuit-board border attribute and tile lists
D $B7C5 90 bytes defining attribute rectangles (#N$B7C5) and tile strings (#N$B7EE) for #R$B7B8.

c $B81F Static noise transition effect
D $B81F Animated static/dissolve transition before entering the terminal or game-over screen.
R $B81F A Effect duration / intensity
 $B81F,3 Store A in general loop / height counter
 $B824,3 Call #R$B2E7 to fill top 19 viewport attribute rows with A
 $B827,3 Call #R$B7B8 to draw outer blue circuit-board border
 $B82A,3 Load A from general loop / height counter
 $B82D,3 Store A in general loop / height counter
 $B830,3 Call #R$B77D to tick pending bonus points ($B05A) into 6-digit BCD score
 $B836,3 Call #R$B5A3 to generate pseudo-random byte in A (ROM-seeded)
 $B83E,2 Write border colour / beeper bit to ULA port $FE
 $B84A,3 Call #R$B1FB to print custom-encoded string at DE (saving line start)
 $B868,3 Load A from general loop / height counter

b $B870 Transition effect scratch variables
D $B870 2 bytes of local state for #R$B81F.

c $B872 Print target enemy droid code in HUD box
D $B872 Displays the 2-character enemy droid designation (#R$B062) at #N$50B5.
 $B872,3 Point DE at HUD target droid code display ($50B5)
 $B875,3 Point HL at length byte (2) of HUD target enemy droid code string
 $B878,3 Call #R$B1FB to print custom-encoded string at DE (saving line start)

c $B87C Initialise red HUD control panel and zero score
D $B87C Sets border red, paints the bottom 5-row HUD panel (#R$69D3), zeroes score, and refreshes the HUD.
 $B87E,2 Set border colour to red (port $FE = $02)
 $B883,3 Call #R$B5BC to paint attribute rectangles from list at HL
 $B889,3 Call #R$B297 to batch-print list of positioned strings/sentences at HL
 $B88F,3 Store HL in pending bonus points waiting to tick into score (16-bit)
 $B894,3 Point HL at current score (3-byte packed BCD, 6 digits)
 $B89C,3 Call #R$B795 to unpack BCD score ($B050) and print on HUD panel
 $B8A1,3 Store A in HUD target enemy droid code character 2
 $B8A4,3 Store A in HUD target enemy droid code character 1
 $B8A7,3 Call #R$B872 to print target enemy droid 2-char code on HUD panel

b $B8AB Bottom HUD panel tile and attribute layout data
D $B8AB 80 bytes defining the HUD tile call and 15 attribute rectangles for #R$B87C.

c $B8FB Draw blank framed screen with QUAZATRON logo
D $B8FB Clears top 19 rows, draws the blue circuit border (#R$B7B8), and plots the metallic QUAZATRON logo (#R$6BA0/#R$6BAF).
 $B8FC,3 Call #R$B2C9 to fill top 19 viewport bitmap rows with A
 $B901,3 Call #R$B2E7 to fill top 19 viewport attribute rows with A
 $B907,3 Call #R$B297 to batch-print list of positioned strings/sentences at HL
 $B90D,3 Call #R$B5BC to paint attribute rectangles from list at HL
 $B910,3 Call #R$B7B8 to draw outer blue circuit-board border

b $B914 QUAZATRON title logo batch-print and attribute list
D $B914 18 bytes plotting UI tile strings #N$A0 and #N$A1 at #N$4089/#N$40A9 with white/yellow attributes.

c $B926 Control Selection menu screen
D $B926 Draws the blue Control Selection menu (options 1-4) and enters the interactive loop at #R$B95D.
 $B927,3 Call #R$B2C9 to fill top 19 viewport bitmap rows with A
 $B92C,2 Set border colour to blue (port $FE = $01)
 $B930,3 Call #R$B2E7 to fill top 19 viewport attribute rows with A
 $B933,3 Call #R$B7B8 to draw outer blue circuit-board border
 $B939,3 Call #R$B5BC to paint attribute rectangles from list at HL
 $B93F,3 Call #R$B297 to batch-print list of positioned strings/sentences at HL
 $B942,2 Jump to #R$B95D (run Control Selection key 1-4 / ENTER loop)

b $B944 Control Selection screen text and attribute lists
D $B944 25 bytes of attribute and batch-print records for #R$B926.

c $B95D Control Selection menu input loop
D $B95D Highlights the active control option (1-4), updates #R$AFC4/#R$AFCB on keys 1-4, and starts on ENTER.
 $B967,3 Load A from selected input device (1=Keys, 2=Cursor, 3=Sinclair, 4=Kempston)
 $B977,3 Select I/O port $BFFE (keys ENTER, L, K, J, H)
 $B97A,2 Read keys ENTER, L, K, J, H
 $B982,3 Select I/O port $F7FE (keys 1, 2, 3, 4, 5)
 $B985,2 Read keys 1, 2, 3, 4, 5
 $B99B,3 Store A in selected input device (1=Keys, 2=Cursor, 3=Sinclair, 4=Kempston)
 $B9A0,3 Load A from selected input device (1=Keys, 2=Cursor, 3=Sinclair, 4=Kempston)
 $B9AF,4 Store DE in pointer to active input device scan table (16-bit)
 $B9B3,3 Call #R$B61F to read active keyboard or joystick controls
 $B9B6,3 Call #R$B68B to wait for all directional and fire controls to be released
 $B9B9,3 Call #R$B87C to initialise red bottom HUD panel and reset score to 000000

b $B9BD Control device scan-table pointer list and scratch
D $B9BD 19 bytes containing pointers to #R$AFD5, #R$AFE5, #R$AFF5, and #R$AFCF plus local scratch.

c $B9D0 Print full droid designation and class name
D $B9D0 Prints 'UNIT..' followed by 'MEKNOTECH KLP 2' (#N$7F) or the 2-char droid code and class name decoded from #R$6BBE, including Easter-egg classes 'ST' (PROGRAMMER) and 'AB' (ANDREWOID).
R $B9D0 DE Screen display file address
N $B9D0 Print 'UNIT..' followed by 'MEKNOTECH KLP 2' for the player ($7F), or decode the enemy droid's 2-char code and class name from $6BBE.
 $B9D2,3 Call #R$B1ED to look up word in $77C0 dictionary ("UNIT..")
 $B9D5,3 Call #R$B1FB to print custom-encoded string at DE (saving line start)
 $B9D9,4 Store DE in current display file address in text printer (16-bit)
 $B9DD,3 Load A from active entity type ID ($7F=KLP 2, 1-32=enemy droid, >=$30=projectile)
 $B9E0,2 Check if entity is KLP 2 ($7F -> print 'MEKNOTECH KLP 2')
 $B9EC,3 Load HL from master pointer to 33 droid designations ($6BBE)
 $B9F4,3 Call #R$BA54 to translate mini-font droid code byte to standard font glyph
 $B9FB,3 Call #R$BA54 to translate mini-font droid code byte to standard font glyph
 $BA01,4 Load DE from current display file address in text printer (16-bit)
 $BA09,3 Call #R$B1FB to print custom-encoded string at DE (saving line start)
N $BA0D Decode the full droid class name, with special Easter-egg branches for 'ST' (PROGRAMMER) and 'AB' (ANDREWOID) and boss class 'A1' (AUTOMATON).
 $BA1E,2 Check Easter-egg second byte: $7A = PROGRAMMER (ST), $7B = ANDREWOID (AB)
 $BA2F,2 Check boss class: $11 = AUTOMATON (A1)
 $BA37,3 Call #R$B1ED to look up word in $77C0 dictionary
 $BA3A,3 Call #R$B1FB to print custom-encoded string at DE (saving line start)
 $BA4D,3 Call #R$B1ED to look up word in $77C0 dictionary
 $BA50,3 Call #R$B1FB to print custom-encoded string at DE (saving line start)

c $BA54 Convert mini-font droid code byte to standard font glyph
D $BA54 Translates a compact droid glyph code (#N$7A-#N$8F) via #N$BA6D.
R $BA54 DE Pointer to mini-font code byte
R $BA54 O:A Standard font glyph code

b $BA60 Droid class suffix word-index and mini-font translation tables
D $BA60 36 bytes: suffix word indices (#N$BA60), 2-char buffer (#N$BA6A), mini-font translation table (#N$BA6D), and saved pointer (#N$BA82).

c $BA84 Recalculate KLP 2 speed and power drain from installed components
D $BA84 Sums thrust/weight and power deltas across KLP 2's 5 component slots (#R$AF87-#R$AF8A) from #R$6D59 and clamps speed (#R$AFA6) and power drain (#R$AFAA).
N $BA84 Sum thrust/weight (D) and power (E) across KLP 2's Drive, Power, Weapon, Chassis, and Device slots using $6D59. Overdrive (Device tier 2, $02) adds +4 thrust / -8 power; Power Boost (Device tier 3, $03) adds +0 thrust / +8 power; Shields & Ram Thruster cost -1 thrust and -8 or -16 power.
 $BA87,3 Extract Drive tier (bits 4-6 of $AF87) and add thrust/power stats from $6D59
 $BA8E,3 Call #R$BAEC to accumulate component thrust/power deltas from $6D59 table
 $BA91,3 Extract Power tier (bits 4-6 of $AF89) and add thrust/power stats from $6D79
 $BA9A,3 Call #R$BAEC to accumulate component thrust/power deltas from $6D59 table
 $BA9D,3 Extract Weapon tier (bits 0-2 of $AF88) and add thrust/power stats from $6DB9
 $BAA6,3 Call #R$BAEC to accumulate component thrust/power deltas from $6D59 table
 $BAA9,3 Extract Chassis tier (bits 4-6 of $AF88) and add thrust/power stats from $6D99
 $BAB2,3 Call #R$BAEC to accumulate component thrust/power deltas from $6D59 table
 $BAB5,3 Extract Device tier (bits 0-2 of $AF8A) and add stats from $6DD9 (Overdrive +4 thrust/-8 pwr; Power Boost +8 pwr; Shields/Ram -1 thrust/-8..-16 pwr)
 $BABE,3 Call #R$BAEC to accumulate component thrust/power deltas from $6D59 table
N $BAC1 Clamp net power drain into 1-6 ($AFAA — Power Boost keeps this at 1, while heavy gear/Overdrive/Shields raise burnout rate) and net movement speed into 3-6 ($AFA6 — Overdrive boosts speed toward max 6).
 $BAC1,1 Convert net power surplus/deficit E into passive burnout rate $AFAA (clamped 1..6; Power Boost keeps at 1)
 $BAD2,3 Store A in KLP 2 passive energy drain rate (1-6, calculated by $BA84)
 $BAD5,1 Clamp net thrust D into KLP 2 max movement speed $AFA6 (3..6; Overdrive boosts toward 6)
 $BAE8,3 Store A in KLP 2 movement speed (3-6, calculated by $BA84)

c $BAEC Add single component stats from $6D59 table
D $BAEC Adds thrust/weight (D) and power (E) for component offset A in #R$6D59.
R $BAEC A Byte offset into $6D59
R $BAEC DE Running (thrust, power) totals
 $BAEF,3 Load HL from master pointer to 40 droid component stat records ($6D59)

c $BAFB Display droid component specification screen
D $BAFB Lists all five installed component names (DRIVE, POWER, WEAPON, CHASSIS, DEVICES) for #R$AF82-#R$AF85.
 $BAFC,3 Call #R$B2C9 to fill top 19 viewport bitmap rows with A
 $BAFF,3 Call #R$B7B8 to draw outer blue circuit-board border
 $BB05,3 Call #R$B5BC to paint attribute rectangles from list at HL
 $BB0B,3 Call #R$B9D0 to print full droid designation and class name at DE
 $BB0E,3 Load A from inspected/defeated droid Power component byte
 $BB19,3 Load A from inspected/defeated droid Drive component byte
 $BB1C,3 Call #R$BB6E to shift high nibble of A into low nibble
 $BB1F,3 Call #R$BB5F to look up component encyclopedia sentence ID in $6D59
 $BB26,3 Call #R$BB6E to shift high nibble of A into low nibble
 $BB2B,3 Call #R$BB5F to look up component encyclopedia sentence ID in $6D59
 $BB31,3 Load A from inspected/defeated droid Chassis/Weapon byte
 $BB39,3 Call #R$BB5F to look up component encyclopedia sentence ID in $6D59
 $BB40,3 Call #R$BB6E to shift high nibble of A into low nibble
 $BB45,3 Call #R$BB5F to look up component encyclopedia sentence ID in $6D59
 $BB4B,3 Load A from active/inspected enemy droid Device byte (bits 0-2=tier; bit 4=Ram, bit 5=Laser Shield, bit 6=Disruptor Shield, bit 7=Detector)
 $BB52,3 Call #R$BB5F to look up component encyclopedia sentence ID in $6D59
 $BB5B,3 Call #R$B297 to batch-print list of positioned strings/sentences at HL

c $BB5F Look up component encyclopedia sentence index
D $BB5F Reads byte 3 of the matching record in #R$6D59 to obtain its sentence ID in #R$73B9.
 $BB5F,4 Load DE from master pointer to 40 droid component stat records ($6D59)

c $BB6E Shift high nibble into low nibble (RRA x 4; AND $0F)
D $BB6E Utility subroutine shifting bits 4-7 of A into bits 0-3.

b $BB75 Component specification screen layout and print templates
D $BB75 54 bytes of attribute and batch-print records for #R$BAFB.

c $BBAB Interactive post-grapple part selection ('SELECT REQUIRED PARTS')
D $BBAB Lets the player select which parts from a defeated droid to scavenge and interface onto KLP 2, replenishing full energy when taking a Power unit.
 $BBBA,3 Call #R$B5BC to paint attribute rectangles from list at HL
 $BBC0,3 Call #R$B297 to batch-print list of positioned strings/sentences at HL
 $BBC8,3 Load A from grapple / part-selection state flag
 $BBCC,3 Call #R$B5A3 to generate pseudo-random byte in A (ROM-seeded)
 $BBE0,3 Call #R$B6AA to poll controls and check Pause ('H') key
 $BBE3,3 Load A from edge-triggered Fire button flag (1 = pressed this frame)
 $BBE9,3 Load A from signed horizontal input delta (-1, 0, +1)
 $BBED,3 Load A from signed vertical input delta (-1, 0, +1)
 $BC19,3 Call #R$B5BC to paint attribute rectangles from list at HL
 $BC1E,3 Call #R$B6E9 to play beeper music / jingle A (0-5=jingles, 6=title theme at $EC00; Fire skips) [tune #4: Confirmation chime ($B77A)]
 $BC57,3 Load A from active/inspected enemy droid Device byte (bits 0-2=tier; bit 4=Ram, bit 5=Laser Shield, bit 6=Disruptor Shield, bit 7=Detector)
 $BC5E,3 Store A in KLP 2 installed Device byte (bits 0-2 = tier; bit 4=Ram, bit 5=Laser Shield, bit 6=Disruptor Shield, bit 7=Detector)
 $BC6E,3 Load A from active/inspected enemy droid Device byte (bits 0-2=tier; bit 4=Ram, bit 5=Laser Shield, bit 6=Disruptor Shield, bit 7=Detector)
 $BC73,3 Load A from inspected/defeated droid Chassis/Weapon byte
 $BC7D,3 Load A from inspected/defeated droid Drive component byte
 $BC80,3 Store A in KLP 2 installed Drive byte (hi nibble = tier 0-7)
 $BC85,3 Load A from inspected/defeated droid Power component byte
 $BC88,3 Store A in KLP 2 installed Power byte (hi nibble = tier 0-7)
 $BC8B,2 New Power unit installed: restore full energy ($3F) and max capacity ($AFA9)
 $BC8D,3 Store A in KLP 2 maximum energy capacity (decays if overloaded)
 $BC90,3 Store A in KLP 2 current energy level (0-$3F)
 $BC95,3 Load A from inspected/defeated droid Chassis/Weapon byte
 $BC9E,3 Load A from KLP 2 installed Chassis (hi) & Weapon (lo) byte
 $BCA4,3 Store A in KLP 2 installed Chassis (hi) & Weapon (lo) byte
 $BCA9,3 Load A from inspected/defeated droid Chassis/Weapon byte
 $BCAF,3 Load A from KLP 2 installed Chassis (hi) & Weapon (lo) byte
 $BCB5,3 Store A in KLP 2 installed Chassis (hi) & Weapon (lo) byte
 $BCC0,3 Call #R$B070 to advance screen address HL down one character row
 $BCCE,3 Call #R$B297 to batch-print list of positioned strings/sentences at HL
 $BCD3,3 Call #R$B6E9 to play beeper music / jingle A (0-5=jingles, 6=title theme at $EC00; Fire skips) [tune #4: Confirmation chime ($B77A)]
 $BCD9,3 Load A from KLP 2 installed Power byte (hi nibble = tier 0-7)
 $BCDF,3 Load A from inspected/defeated droid Power component byte
 $BCE5,3 Store A in KLP 2 installed Power byte (hi nibble = tier 0-7)
 $BCE8,3 Call #R$BA84 to recalculate KLP 2 speed ($AFA6) and power drain ($AFAA) from components
 $BCEE,3 Store A in HUD target enemy droid code character 1
 $BCF4,3 Store A in HUD target enemy droid code character 2
 $BCF7,3 Call #R$B872 to print target enemy droid 2-char code on HUD panel

b $BCFB Part selection UI local state and layout data
D $BCFB 50 bytes of cursor state, selection flags, and print templates for #R$BBAB.

c $BD2D IM2 interrupt handler and beeper sound effects engine
D $BD2D 50 Hz IM 2 handler driving 16 tonal/sweep SFX from #R$772C plus procedural white-noise explosion SFX 17 (#N$BD63) on port #N$FE.
N $BD2D Save alternate registers and check $B060 for a newly requested sound effect (1-16 tonal, 17 procedural white-noise explosion).
 $BD31,3 Load A from requested sound effect ID (1-17, played by IM2 $BD2D)
 $BD37,3 Store A in currently playing sound effect ID (0 = silent)
 $BD3A,2 Check for SFX $11 (17): procedural white-noise explosion
 $BD3E,3 Load HL from master pointer to 16 beeper sound effects ($772C)
 $BD47,3 Clear pending SFX request (#R$B060 = 0)
 $BD4F,3 Copy 8-byte SFX descriptor from $772C + (A-1)*8 into active channel $BDFD
 $BD56,3 Load A from currently playing sound effect ID (0 = silent)
N $BD63 Procedural SFX $11 (17): play 16 frames of PRNG-driven white-noise explosion toggles on port $FE.
 $BD65,3 Store A in active SFX frame counter / explosion timer
 $BD69,3 Clear pending SFX request (#R$B060 = 0)
 $BD6C,2 Toggle beeper 48 times using random bits from PRNG ($B5A3) for white noise
 $BD6E,3 Call #R$B5A3 to generate pseudo-random byte in A (ROM-seeded)
 $BD75,2 Write border colour / beeper bit to ULA port $FE
 $BD7E,3 Point HL at active SFX frame counter / explosion timer
 $BD85,3 Store A in currently playing sound effect ID (0 = silent)
N $BD8A Play one frame of the active tonal/pitch-sweep sound effect from the 8-byte buffer at $BDFD.
 $BD8A,3 Load A from active SFX channel 8-byte parameter buffer
 $BD93,2 Write border colour / beeper bit to ULA port $FE
 $BD9F,3 Load A from active SFX frequency / pitch byte
 $BDA3,3 Store A in active SFX channel 8-byte parameter buffer
 $BDA6,3 Point HL at active SFX duration / repeat byte
 $BDAD,3 Point HL at active SFX frame counter / explosion timer
 $BDB4,3 Store A in currently playing sound effect ID (0 = silent)
 $BDBE,3 Request sound effect ID in A via #R$B060
 $BDD4,3 Load A from active SFX frequency / pitch byte
 $BDD9,3 Store A in active SFX frequency / pitch byte
 $BDEF,3 Store A in active SFX channel 8-byte parameter buffer
 $BDF5,3 Store A in active SFX duration / repeat byte

b $BDFD Active sound effect channel buffer
D $BDFD 11 bytes holding active 8-byte SFX parameters (#N$BDFD-#N$BE04) plus 3 timing bytes.

c $BE08 Plot architectural half-tile sprite at current column Y
D $BE08 Clips Y (#R$AF29), selects left/right half-tile sprite from #R$9603, and plots via #R$B07D.
R $BE08 A Base 1-based tile sprite index in $9603
 $BE09,3 Load HL from current isometric column vertical Y cursor (16-bit)
 $BE0D,3 Store A in sprite blitter base Y pixel offset
 $BE18,3 Load A from viewport bottom Y pixel clip boundary
 $BE1E,3 Load A from current diagonal scan isometric Y coordinate
 $BE27,3 Call #R$B4F1 to look up sprite pointer A in active table ($AFC2)
 $BE2E,3 Call #R$B07D to plot strip-encoded sprite into offscreen buffer
 $BE34,3 Store A in column clipped below viewport flag ($FF = stop column)

c $BE38 Render full 3D isometric city viewport into offscreen buffer
D $BE38 Renders the visible 16x16 isometric level map (#R$AFB4) into #N$8080-#N$95FF using diagonal half-tile columns, ramp geometry, stacked cliff walls (#R$BFFF), and AND-mask tiles (#R$9603).
N $BE38 Select the architectural tile table ($9603), initialise viewport coordinates, and pre-fill the offscreen work buffer ($8080) with $FF (solid black ink).
 $BE38,3 Point HL at isometric architectural tile sprite pointer table ($9603)
 $BE3B,3 Store HL in active sprite pointer table ($9603 tiles or $A403 sprites)
 $BE3F,3 Store A in sprite blitter base X high byte
 $BE42,3 Point HL at isometric column work buffer ($8080)
 $BE45,3 Store HL in offscreen target buffer address (16-bit)
 $BE4A,3 Store A in active entity animation timer (hi) / frame index (lo)
 $BE4D,3 Load A from viewport starting pixel Y
 $BE50,3 Store A in blitter destination pixel Y (0-151)
 $BE53,3 Load A from viewport render height parameter
 $BE56,3 Store A in sprite/buffer height in pixel rows
 $BE5A,3 Store A in sprite vertical clip limit (height - 1)
 $BE5D,3 Load A from viewport camera origin X (half-tiles)
 $BE61,3 Load A from viewport column start X offset
 $BE65,3 Store A in current diagonal scan isometric X coordinate
 $BE68,3 Store A in column base isometric X coordinate
 $BE6B,3 Load A from viewport camera origin Y (half-tiles)
 $BE6F,3 Load A from viewport column start Y offset
 $BE73,3 Store A in current diagonal scan isometric Y coordinate
 $BE76,3 Store A in column base isometric Y coordinate
 $BE79,3 Load A from viewport starting screen column
 $BE7C,3 Store A in blitter destination screen column (0-31)
 $BE7F,3 Load HL from offscreen target buffer address (16-bit)
 $BE82,3 Call #R$C044 to pre-fill offscreen isometric buffer with $FF (solid ink)
 $BE87,3 Store A in sprite blitter base X pixel offset (16-bit)
 $BE8C,3 Store A in previous tile height along isometric column ($FF=void)
 $BE90,3 Store A in column clipped below viewport flag ($FF = stop column)
 $BE96,3 Store HL in current isometric column vertical Y cursor (16-bit)
N $BE99 Main diagonal column scan: step down-left across the 16x16 map (gx -= 2, gy += 2) until reaching the front edge of the level.
 $BE99,3 Load A from current diagonal scan isometric X coordinate
 $BE9F,3 Load A from current diagonal scan isometric Y coordinate
 $BEA9,3 Load A from previous tile height along isometric column ($FF=void)
 $BEB4,3 Call #R$BFFF to stack vertical isometric cliff wall segments
 $BEB9,3 Call #R$BE08 to plot isometric architectural half-tile sprite at current column Y
 $BEBC,3 Load A from column clipped below viewport flag ($FF = stop column)
 $BEC5,3 Call #R$C12B to record terrain/void attribute boundaries in $B024 column table
 $BED3,3 Call #R$C12B to record terrain/void attribute boundaries in $B024 column table
 $BEE8,3 Store A in previous tile height along isometric column ($FF=void)
 $BEEB,3 Call #R$C19A to advance isometric column Y coordinate ($AF29) by 8 pixels
N $BEF1 Compute the 16x16 map byte offset ((gy >> 2) << 4) | (gx >> 2), extract tile elevation (bits 4-7) and feature type (bits 0-2), and adjust ramp heights (features 1 & 2).
 $BEF1,1 Compute 16x16 map offset ((gy >> 2) << 4) | (gx >> 2) into DE
 $BF06,3 Load HL from pointer to active 256-byte level map ($61C5 + lvl*256)
 $BF0B,3 Store A in ramp extra-drop flag for lower ramp half
 $BF0E,1 Extract tile elevation (bits 4-7) into $AFB0 (pixels) and $AFAE (units)
 $BF12,3 Store A in current tile elevation * 8 (pixels)
 $BF1A,3 Store A in current isometric tile effective height
 $BF1E,1 Extract tile feature type (0=floor, 1-2=ramps, 3=lift, 4=terminal, 5=grating, 6=recharger)
 $BF21,3 Store A in current tile feature type (0-6)
 $BF2C,3 Load A from current diagonal scan isometric Y coordinate
 $BF35,3 Load A from current diagonal scan isometric Y coordinate
 $BF3E,3 Store A in ramp extra-drop flag for lower ramp half
 $BF43,3 Store A in current isometric tile effective height
 $BF4A,3 Store A in current isometric tile effective height
 $BF4D,3 Load A from previous tile height along isometric column ($FF=void)
 $BF54,3 Load A from current tile elevation * 8 (pixels)
 $BF5B,3 Load HL from current isometric column vertical Y cursor (16-bit)
 $BF60,3 Load A from current tile feature type (0-6)
 $BF6F,3 Store HL in current isometric column vertical Y cursor (16-bit)
 $BF72,3 Load A from previous tile height along isometric column ($FF=void)
 $BF7D,3 Call #R$C12B to record terrain/void attribute boundaries in $B024 column table
N $BF82 Stack vertical cliff walls via $BFFF whenever elevation drops, then carve out the bright floor or feature tile face using AND-mask sprites from $9603.
 $BF83,3 Call #R$BFFF to stack vertical isometric cliff wall segments
 $BF86,3 Load A from ramp extra-drop flag for lower ramp half
 $BF8C,3 Call #R$C19A to advance isometric column Y coordinate ($AF29) by 8 pixels
 $BF8F,3 Select plain floor ($B008 + 7) or special feature tile (feat * 2 + $21)
 $BF97,3 Load A from active level isometric wall texture base (2, 10, 18 or 26)
 $BFA0,3 Call #R$BE08 to plot isometric architectural half-tile sprite at current column Y
 $BFA3,3 Call #R$C19A to advance isometric column Y coordinate ($AF29) by 8 pixels
 $BFA6,3 Load A from current isometric tile effective height
 $BFA9,3 Store A in previous tile height along isometric column ($FF=void)
 $BFAC,3 Load A from column clipped below viewport flag ($FF = stop column)
 $BFB2,3 Step diagonally down-left along column: gy += 2, gx -= 2
 $BFB7,3 Store A in current diagonal scan isometric Y coordinate
 $BFBA,3 Load A from current diagonal scan isometric X coordinate
 $BFBF,3 Store A in current diagonal scan isometric X coordinate
N $BFC5 Advance to the next 16-pixel vertical column across the viewport and flush completed strips into $8300.
 $BFC5,3 Step to next 16-pixel vertical column: gx += 2, gy += 2
 $BFCA,3 Store A in column base isometric Y coordinate
 $BFCD,3 Store A in current diagonal scan isometric Y coordinate
 $BFD0,3 Load A from column base isometric X coordinate
 $BFD5,3 Store A in column base isometric X coordinate
 $BFD8,3 Store A in current diagonal scan isometric X coordinate
 $BFDB,3 Load A from single-column vs full-viewport render mode flag
 $BFE2,3 Load A from sprite blitter base X pixel offset (16-bit)
 $BFEC,3 Call #R$C1A5 to copy rendered column strip into linear viewport buffer ($8300)
 $BFEF,3 Load A from blitter destination screen column (0-31)
 $BFFB,3 Call #R$C1A5 to copy rendered column strip into linear viewport buffer ($8300)

c $BFFF Stack vertical isometric cliff wall segments
D $BFFF Draws A stacked wall segments (top, middle, base) in the active level wall style (#R$B008).
R $BFFF A Height difference in elevation units
 $C002,3 Store A in vertical cliff wall stack counter
 $C007,3 Load A from active level isometric wall texture base (2, 10, 18 or 26)
 $C00B,3 Call #R$BE08 to plot isometric architectural half-tile sprite at current column Y
 $C00E,3 Call #R$C19A to advance isometric column Y coordinate ($AF29) by 8 pixels
 $C011,3 Load A from vertical cliff wall stack counter
 $C017,3 Store A in vertical cliff wall stack counter
 $C020,3 Load A from active level isometric wall texture base (2, 10, 18 or 26)
 $C024,3 Call #R$BE08 to plot isometric architectural half-tile sprite at current column Y
 $C027,3 Call #R$C19A to advance isometric column Y coordinate ($AF29) by 8 pixels
 $C02A,3 Load A from column clipped below viewport flag ($FF = stop column)
 $C030,3 Load A from vertical cliff wall stack counter
 $C038,3 Load A from active level isometric wall texture base (2, 10, 18 or 26)
 $C03C,3 Call #R$BE08 to plot isometric architectural half-tile sprite at current column Y
 $C03F,3 Call #R$C19A to advance isometric column Y coordinate ($AF29) by 8 pixels

b $C043 Ramp extra-drop flag
D $C043 1-byte local flag set by #R$BE38 when rendering the lower half of a sloped ramp.

c $C044 Pre-fill offscreen isometric buffer with $FF
D $C044 Fills the offscreen viewport work buffer at (#R$AF12) with #N$FF (solid black ink).
 $C044,3 Load A from sprite/buffer height in pixel rows
 $C04F,3 Load HL from offscreen target buffer address (16-bit)

c $C05A Blit offscreen isometric viewport ($8300) to screen ($4000)
D $C05A Copies the linear 19-row viewport backbuffer (#N$8300-#N$95FF) to Spectrum display RAM (#N$4000-#N$52FF) and paints playfield/void attributes from #R$B024.
N $C05A Copy the 19-row linear offscreen viewport ($8300-$95FF) into the interleaved ZX Spectrum display file ($4000-$52FF).
 $C05A,3 Point DE at linear offscreen isometric viewport backbuffer ($8300-$95FF)
 $C05D,3 Point HL at top of Spectrum display file ($4000)
N $C0C3 Paint playfield vs blue-void attributes across rows 0-18 ($5800-$5A5F) using the per-column boundary table at $B024.
 $C0C3,3 Point DE at 32-column terrain/void vertical attribute boundary buffer
 $C0C6,3 Point HL at top of Spectrum attribute file ($5800)
 $C0CC,4 Store DE in screen attribute blit pointer scratch (16-bit)
 $C0DB,3 Load A from active level void/border attribute byte
 $C0E4,4 Load DE from screen attribute blit pointer scratch (16-bit)
 $C0F5,3 Load A from active level playfield attribute byte
 $C101,3 Load A from active level void/border attribute byte
 $C106,3 Load A from active level playfield attribute byte
 $C122,4 Load DE from screen attribute blit pointer scratch (16-bit)

c $C12B Update void/playfield column attribute boundary table
D $C12B Records terrain top/bottom pixel boundaries per character column in #R$B024.
 $C12B,3 Load A from sprite blitter base X pixel offset (16-bit)
 $C135,3 Load A from blitter destination screen column (0-31)
 $C13C,3 Point HL at 32-column terrain/void vertical attribute boundary buffer
 $C141,3 Store A in column attribute boundary temp value
 $C145,3 Load HL from current isometric column vertical Y cursor (16-bit)
 $C14C,3 Load A from blitter destination pixel Y (0-151)
 $C168,3 Load A from column attribute boundary temp value
 $C177,3 Load A from column attribute boundary temp value
 $C185,3 Load A from column attribute boundary temp value

b $C199 Unused RET byte
D $C199 Single unused RET (#N$C9) padding byte.

c $C19A Advance isometric column Y coordinate by 8 pixels
D $C19A Adds 8 to #R$AF29.
 $C19A,3 Load HL from current isometric column vertical Y cursor (16-bit)
 $C1A1,3 Store HL in current isometric column vertical Y cursor (16-bit)

c $C1A5 Copy rendered column strip into linear viewport buffer
D $C1A5 Transfers a rendered 4-byte-wide column strip from #N$8080 into #N$8300-#N$95FF.
 $C1A5,3 Load A from blitter destination screen column (0-31)
 $C1A9,3 Load A from blitter destination pixel Y (0-151)
 $C1B7,3 Point DE at linear offscreen isometric viewport backbuffer ($8300-$95FF)
 $C1BB,4 Load DE from offscreen target buffer address (16-bit)
 $C1BF,3 Load A from sprite/buffer height in pixel rows
 $C1C2,3 Store A in general loop / height counter
 $C1C6,3 Load A from blitter destination pixel Y (0-151)
 $C1CB,3 Load A from single-column vs full-viewport render mode flag
 $C1D5,3 Load A from active viewport scroll / burnout state code
 $C1E6,3 Load A from general loop / height counter
 $C1EA,3 Store A in general loop / height counter
 $C203,3 Load A from general loop / height counter
 $C207,3 Store A in general loop / height counter

c $C20D Save background pixels behind entity sprite
D $C20D Saves background bytes from #N$8300 into an entity save buffer prior to sprite plotting.
 $C20D,4 Load DE from offscreen target buffer address (16-bit)
 $C213,3 Load A from blitter destination screen column (0-31)
 $C21A,3 Load A from blitter destination pixel Y (0-151)
 $C229,3 Load A from blitter destination pixel Y (0-151)
 $C22D,3 Load A from sprite/buffer height in pixel rows
 $C23D,3 Load A from sprite/buffer height in pixel rows
 $C241,3 Point BC at linear offscreen isometric viewport backbuffer ($8300-$95FF)
 $C248,3 Store A in general loop / height counter
 $C25B,3 Load A from general loop / height counter

b $C262 Unused padding bytes
D $C262 3 zero padding bytes.

c $C265 Insert entity into Z-sorted isometric sprite render list
D $C265 Inserts an 8-byte sprite record (#R$AFB6) into the painter's-algorithm Z-sorted list at #N$A320.
 $C265,3 Scan $A320 Z-sorted render list to insert 8-byte sprite record in ascending depth order
 $C26B,3 Load A from 8-byte Z-sorted sprite staging record (depth key at $AFB6)
 $C274,3 Store HL in Z-sort insertion scratch pointer (16-bit)
 $C278,3 Store HL in current tail pointer of $A320 Z-sorted render list (16-bit)
 $C27D,3 Load HL from Z-sort insertion scratch pointer (16-bit)
 $C288,4 Load DE from current tail pointer of $A320 Z-sorted render list (16-bit)
 $C293,3 Load HL from current tail pointer of $A320 Z-sorted render list (16-bit)
 $C29B,3 Store HL in current tail pointer of $A320 Z-sorted render list (16-bit)
 $C29F,2 Shift remaining Z-sorted records right with LDDR to open an 8-byte slot
 $C2A3,3 Point HL at 8-byte Z-sorted sprite staging record (depth key at $AFB6)

c $C2AC Advance entity animation timer and select current frame pointer
D $C2AC Ticks animation timer in #R$AF7D and updates sprite pointer #R$AFBB.
 $C2AC,3 Load A from active entity animation timer (hi) / frame index (lo)
 $C2B1,3 Store A in active entity animation timer (hi) / frame index (lo)
 $C2B5,3 Load A from active entity type ID ($7F=KLP 2, 1-32=enemy droid, >=$30=projectile)
 $C2C3,3 Store A in staged entity droid class ID
 $C2CB,3 Load A from active entity facing / animation speed
 $C2D8,3 Load A from active entity animation frame count
 $C2E8,3 Store A in active entity animation timer (hi) / frame index (lo)
 $C2EB,3 Load HL from active entity sprite table pointer (16-bit)
 $C2EE,3 Load A from active entity animation timer (hi) / frame index (lo)
 $C2FC,3 Store HL in staged entity sprite bitmap pointer (16-bit)

c $C300 Update entity 3D movement, ramp height and wall collision
D $C300 3D isometric physics engine handling velocity, map bounds, ramp slope elevation, and wall/cliff collisions.
N $C300 Apply velocity ($AF7B, $AF7C) to world coordinates ($AF78, $AF79), test 16x16 map boundaries, and handle ramp height interpolation and cliff/wall collisions.
 $C301,3 Store A in physics collision result flag
 $C304,3 Load A from active entity type ID ($7F=KLP 2, 1-32=enemy droid, >=$30=projectile)
 $C30F,3 Load A from active viewport scroll / burnout state code
 $C316,3 Load A from active entity ramp/knockback state
 $C31D,3 Load A from active entity X velocity
 $C321,3 Load A from active entity Y velocity
 $C326,3 Load A from active entity world Y coordinate
 $C336,3 Load A from active entity type ID ($7F=KLP 2, 1-32=enemy droid, >=$30=projectile)
 $C348,3 Store A in active entity Y velocity
 $C34F,3 Load A from active entity world X coordinate
 $C35D,3 Load A from active entity type ID ($7F=KLP 2, 1-32=enemy droid, >=$30=projectile)
 $C36F,3 Store A in active entity X velocity
 $C375,3 Load A from active entity X velocity
 $C379,3 Load A from active entity Y velocity
 $C37D,3 Load A from physics collision result flag
 $C396,3 Store A in physics collision result flag
 $C399,3 Call #R$C6B8 to read level map tile byte at world coordinates (D, E)
 $C39D,3 Load A from active entity type ID ($7F=KLP 2, 1-32=enemy droid, >=$30=projectile)
 $C3A8,3 Load A from active entity elevation Z
 $C3B6,3 Store A in map tile byte currently beneath KLP 2
 $C3CC,3 Load A from active entity type ID ($7F=KLP 2, 1-32=enemy droid, >=$30=projectile)
 $C3D3,3 Load A from active entity X velocity
 $C3E2,3 Store A in active entity X velocity
 $C3EF,3 Load A from active entity type ID ($7F=KLP 2, 1-32=enemy droid, >=$30=projectile)
 $C3F6,3 Load A from active entity Y velocity
 $C402,3 Store A in active entity Y velocity
 $C405,3 Load A from active entity elevation Z
 $C416,3 Store A in active entity elevation Z
 $C41A,3 Store A in active entity world X coordinate
 $C41E,3 Store A in active entity world Y coordinate
 $C424,3 Load A from active entity elevation Z
 $C42E,3 Store A in active entity world X coordinate
 $C432,3 Store A in active entity world Y coordinate
 $C435,3 Load A from active entity type ID ($7F=KLP 2, 1-32=enemy droid, >=$30=projectile)
 $C43C,3 Load A from active entity elevation Z
 $C448,3 Store A in KLP 2 movement/collision status flag
 $C44D,3 Request SFX #15 (lift descending step tone) via #R$B060
 $C456,3 Store A in active entity ramp/knockback state
 $C459,3 Load A from active entity world X coordinate
 $C45D,3 Load A from active entity world Y coordinate
 $C461,3 Call #R$C6B8 to read level map tile byte at world coordinates (D, E)
 $C464,3 Load A from active entity ramp/knockback state
 $C468,3 Load A from current tile elevation * 8 (pixels)
 $C46C,3 Load A from active entity elevation Z
 $C47D,3 Store A in active entity elevation Z
 $C480,3 Load A from active entity facing / animation speed
 $C48A,3 Store A in active entity facing / animation speed
 $C491,3 Request SFX #10 (disruptor weapon fire) via #R$B060
 $C495,3 Store A in active entity ramp/knockback state
 $C49C,3 Store A in active entity elevation Z
 $C49F,3 Load A from active entity facing / animation speed
 $C4A7,3 Store A in active entity facing / animation speed
 $C4AA,3 Load A from active entity X velocity
 $C4AE,3 Load A from active entity Y velocity
 $C4B2,3 Load A from active entity type ID ($7F=KLP 2, 1-32=enemy droid, >=$30=projectile)
 $C4B7,2 If carry, jump to #R$C537 (handle enemy droid patrol, wall turning and weapon firing)
 $C4BE,3 Load A from signed horizontal input delta (-1, 0, +1)
 $C4D2,3 Load KLP 2 max X speed $AFA6 (3-6, boosted by Drive + Overdrive in $BA84) and blend velocity
 $C4E3,3 Load A from signed vertical input delta (-1, 0, +1)
 $C4F9,3 Load KLP 2 max Y speed $AFA6 (3-6, boosted by Drive + Overdrive in $BA84) for upward acceleration
 $C503,3 Load KLP 2 max Y speed $AFA6 (3-6, boosted by Drive + Overdrive in $BA84) for downward acceleration

b $C52F 4-way isometric direction vector table
D $C52F 8 bytes storing four (dX, dY) unit movement pairs.

c $C537 Enemy droid patrol, wall-turn and laser-spawn helper
D $C537 Handles enemy patrol turning, laser spawning, and isometric screen projection.
 $C53B,3 Call #R$B5A3 to generate pseudo-random byte in A (ROM-seeded)
 $C550,3 Call #R$B5A3 to generate pseudo-random byte in A (ROM-seeded)
 $C563,3 Load A from inspected/defeated droid Drive component byte
 $C58C,3 Load HL from pointer to sampled map tile byte (16-bit)
 $C5BD,3 Load A from active entity elevation Z
 $C5DF,3 Load A from active entity Y velocity
 $C5E3,3 Load A from active entity X velocity
 $C60D,3 Store A in active entity animation timer (hi) / frame index (lo)
 $C612,3 Load A from active entity type ID ($7F=KLP 2, 1-32=enemy droid, >=$30=projectile)
 $C61B,3 Store A in active entity type ID ($7F=KLP 2, 1-32=enemy droid, >=$30=projectile)
 $C61E,3 Load A from physics collision result flag
 $C623,3 Store A in physics collision result flag
 $C626,3 Point HL at teleport starburst sprite pointer sub-table ($A45F)
 $C629,3 Store HL in active entity sprite table pointer (16-bit)
 $C62E,3 Store A in active entity animation frame count
 $C633,3 Store A in active entity animation timer (hi) / frame index (lo)
 $C638,3 Store A in active entity facing / animation speed
 $C63F,3 Store A in active entity X velocity
 $C643,3 Store A in active entity Y velocity
 $C646,3 Load A from active entity world X coordinate
 $C64B,3 Load A from active entity world Y coordinate
 $C654,4 Load DE from projected isometric screen X offset (16-bit)
 $C65B,3 Store HL in projected sprite screen X (16-bit)
 $C67A,3 Load A from active entity elevation Z
 $C685,4 Load DE from projected isometric screen Y offset (16-bit)
 $C68D,3 Store A in projected sprite screen Y
 $C69D,3 Load A from active entity world X coordinate
 $C6A3,3 Load A from active entity world Y coordinate
 $C6AB,3 Store A in 8-byte Z-sorted sprite staging record (depth key at $AFB6)
 $C6AF,3 Load A from physics collision result flag
 $C6B4,3 Store A in physics collision result flag

c $C6B8 Read level map tile byte at world coordinates (D, E)
D $C6B8 Samples #R$AFB4 at (D, E), splitting elevation into #R$AFB0 and feature into #R$AFB1.
R $C6B8 D World Y coordinate
R $C6B8 E World X coordinate
 $C6C7,3 Load HL from pointer to active 256-byte level map ($61C5 + lvl*256)
 $C6CB,3 Store HL in pointer to sampled map tile byte (16-bit)
 $C6D5,3 Store A in current tile elevation * 8 (pixels)
 $C6DC,3 Store A in current tile feature type (0-6)

b $C6E0 Collision scratch byte and unreferenced code fragment
D $C6E0 1-byte local variable (#N$C6E0) followed by 31 bytes of unreferenced code.

c $C700 Grapple circuit-board minigame
D $C700 Full Paradroid-style real-time circuit-board duel: announces the target droid, procedurally generates the 12-row dual-side circuit board in scratch RAM (#N$E700-#N$E7BF), renders the circuit layout, computes each side's pulse budget from their Power units, lets the player pick a side (Yellow/Left or Blue/Right), runs the timed pulse-placement duel against the enemy AI, and resolves victory (#R$BBAB), deadlock (rematch), or defeat burnout (#N$CB56).
D $C700 BOARD MEMORY LAYOUT & COLUMN DIRECTION (#N$E700-#N$E7BF, 192 bytes): Two mirrored 12-row x 4-column grids of 2-byte cells (8 bytes/row): Left/Yellow side occupies #N$E700-#N$E75F (48 cells, stepping left-to-right #N$CEBC = +1 from screen col 5) and Right/Blue side occupies #N$E760-#N$E7BF (48 cells, stepping right-to-left #N$CEBC = -1 from screen col 26). On BOTH sides, columns are ordered INWARD from the outer edge toward the middle of the board: col 0 = outermost INPUT column (where players inject pulses via #R$CB7E), col 1 = first interior gate column, col 2 = innermost interior gate column, and col 3 = central OUTPUT column feeding directly into the 12 central target nodes (#N$58CF, screen cols 15-16).
D $C700 CIRCUIT ELEMENT TYPES (2-byte cell = type, attr_flags): type 0 = blank / cut wire (#N$25); 1 = 3-row vertical bridge top cap (#N$75); 2 = vertical bridge middle bar (#N$76 — acts as 1-to-2 Splitter fan-out when bit 7 is set, or 2-to-1 AND-Merger when bit 7 is clear); 3 = vertical bridge bottom cap (#N$77); 4 = Inverter node (#N$9B, flips an active pulse to the opponent's colour); 5 = Blocker (backward-pointing triangle #N$74/#N$73 mirrored, bit 7 set — cuts the wire ahead and stops signals); 6 = plain horizontal wire (#N$78, initial default); 7 = Amplifier (forward-pointing triangle #N$73/#N$74 mirrored — latches permanently ON once energised by a pulse, ignoring later OFF states in #R$CD05). Byte 1 stores the screen attribute colour in bits 0-6 (#N$16 Yellow / #N$11 Blue / #N$10 off) and the wire-break / blocker flag in bit 7 (#N$80).
D $C700 PROCEDURAL GENERATION ORDER (#N$C73A-#N$C87A — INPUTS TO OUTPUTS): After pre-filling all 96 cells with ($06, $10) plain wire, the generator scans Left (#N$CEB7 = 2) then Right (#N$CEB7 = 1), top-to-bottom across all 12 rows (#N$CEB8 = 12..1), sweeping INWARD from the inputs toward the central outputs: #N$C74B skips outer input col 0, the inner loop visits col 1 (#N$CEB9 = 2, closer to inputs) then col 2 (#N$CEB9 = 1, closer to outputs), and #N$C86E skips output col 3. Columns 0 and 3 are never rolled directly — they are only modified as neighbours (col-1 / col+1) of bridges or gap propagation. For each plain wire cell (type 6), a 4-bit PRNG roll (#R$B5A3 & $0F, 0-15) selects: 0 (1/16) = type 7 latching Amplifier; 1 (1/16, if >=3 rows left and col-1 is not a bridge) = 3-row 1-to-2 Splitter bridge (with Blockers at col-1 on rows r and r+2); 2 (1/16, if >=3 rows left and col+1 is not a bridge) = 3-row 2-to-1 AND-Merger bridge (with a Blocker at col-1 on row r+1 and gaps at col+1 on rows r and r+2); 3 (1/16, innermost col 2 only) = type 4 opponent-coloured Inverter; 4 (1/16, innermost col 2 only) = type 5 standalone Blocker; 5-15 (11/16) = plain horizontal wire. Existing gap cells (type 0) either propagate inward into col+1 or (1/16) sprout a Splitter bridge; existing Blocker cells (type 5) have a 1/16 chance to chain a Merger bridge.
N $C700 Announce target droid ('PREPARE TO ENGAGE SECURITY DEVICE'), clear the viewport, paint the red circuit-board background ($CF53), and draw the static frame plus 12 solid horizontal wire rows ($CF10).
 $C700,3 Call #R$B8FB to draw blank framed screen with QUAZATRON title logo
 $C706,3 Call #R$B9D0 to print full droid designation and class name at DE
 $C70E,3 Call #R$B265 to print word-indexed sentence from $73B9 at DE
 $C712,3 Call #R$CE9D to display Grapple status word ($CEB3[A]) in HUD and play matching jingle ($B6E9)
 $C716,3 Call #R$B2C9 to fill top 19 viewport bitmap rows with A
 $C71B,3 Call #R$B2E7 to fill top 19 viewport attribute rows with A
 $C721,3 Call #R$B5BC to paint attribute rectangles from list at HL
 $C727,3 Call #R$B297 to batch-print list of positioned strings/sentences at HL
N $C72A Board memory initialisation: pre-fill all 96 two-byte cells in $E700-$E7BF (2 sides x 12 rows x 4 columns: col 0 = outer inputs .. col 3 = central outputs) with type $06 (plain horizontal wire) and attr $10 (unpowered).
 $C72A,3 Start of 192-byte Grapple board matrix ($E700-$E7BF: 2 sides x 12 rows x 4 cols x 2 bytes)
 $C72D,3 Store HL in Grapple circuit matrix cell pointer ($E700-$E7BF)
 $C730,2 Loop 96 times ($60 cells) to initialise every cell to plain wire
 $C732,2 Set cell byte 0 = $06 (plain horizontal wire)
 $C735,2 Set cell byte 1 = $10 (unpowered black-on-red, bit 7 clear = wire intact)
N $C73A Outer generation loop (inputs -> outputs): generate Left side ($CEB7=2, Yellow $16, $E700-$E75F) then Right side ($CEB7=1, Blue $11, $E760-$E7BF). Each row skips outer input col 0 ($C74B), rolls interior col 1 ($CEB9=2) then innermost col 2 ($CEB9=1) moving inward toward the central outputs, and skips col 3 ($C86E).
 $C73A,2 Start with Left/Yellow side ($CEB7 = 2); second pass generates Right/Blue side ($CEB7 = 1)
 $C73C,3 Store A in Grapple active side selector (2=Left/Yellow, 1=Right/Blue)
 $C73F,3 Call #R$CC20 to configure Left ($CEB7=2, Yellow) or Right ($CEB7=1, Blue) Grapple side parameters
 $C742,3 Load side's primary colour attribute ($16 Yellow left / $11 Blue right) into B
 $C746,2 Set bit 7 ($80) in C = side colour + wire-break/blocker flag
 $C749,2 Process all 12 circuit rows top-to-bottom ($CEB8 = $0C down to 1)
 $C74B,1 Skip outer input col 0 (+2 bytes) so generation sweeps inward starting at col 1
 $C74D,3 Store A in Grapple board row loop counter (12 down to 1, mapping to rows 0..11)
 $C750,2 Process 2 interior gate columns moving inward: $CEB9 = 2 (col 1) -> 1 (col 2)
 $C752,3 Store A in Grapple column loop counter (inward from inputs toward centre)
N $C755 Cell dispatch (moving inward: col 1 then col 2): untouched plain wire (type 6) rolls a random element at $C791; an existing blank gap (type 0) branches to $C778; an existing blocker (type 5) has a 1/16 chance to chain into a 3-row merger bridge ($C81E).
 $C755,3 Store HL in Grapple circuit matrix cell pointer ($E700-$E7BF)
 $C759,2 Type $06 (untouched plain wire) -> jump to PRNG gate selector ($C791)
 $C75E,2 Type $00 (blank gap created by earlier bridge) -> handle at $C778
 $C760,2 Type $05 (blocker placed by earlier bridge) -> 1/16 chance to chain a 2-to-1 merger bridge
 $C765,3 Call #R$B5A3 to generate pseudo-random byte in A (ROM-seeded)
 $C768,2 Roll 1-in-16 chance (A & $0F == 0)
 $C76D,3 Load A from Grapple board row loop counter (12 down to 1, mapping to rows 0..11)
 $C770,2 Ensure at least 3 rows remain ($CEB8 >= 3) so a 3-row bridge fits
N $C778 Existing blank gap (type 0): 1-in-16 chance (if >=3 rows remain) to graft a 3-row splitter bridge at $C7D3; otherwise propagate the blank gap ($00, $90) one column inward into col+1.
 $C778,3 Call #R$B5A3 to generate pseudo-random byte in A (ROM-seeded)
 $C77B,2 Roll 1-in-16 chance to graft a 3-row splitter bridge onto this blank gap
 $C77F,3 Load A from Grapple board row loop counter (12 down to 1, mapping to rows 0..11)
 $C789,2 Propagate blank gap inward into col+1: type = $00 (blank), flags = $90 (blocked)
N $C791 Untouched horizontal wire (type 6): roll PRNG ($B5A3) & $0F (0..15): 0 -> type 7 latching Amplifier ($C7AD); 1 -> 3-row 1-to-2 Splitter bridge ($C7B4); 2 -> 3-row 2-to-1 AND-Merger bridge ($C800); 3 -> type 4 Inverter ($C844, col 2 only); 4 -> type 5 Blocker ($C854, col 2 only); 5..15 -> keep plain wire.
 $C791,3 Call #R$B5A3 to generate pseudo-random byte in A (ROM-seeded)
 $C794,2 Mask PRNG to 4 bits (0..15) to pick random circuit element
 $C796,2 Roll == 0 (1/16): place type $07 latching Amplifier ($C7AD)
 $C798,2 Roll == 1 (1/16): attempt 3-row 1-to-2 Splitter bridge ($C7B4)
 $C79C,2 Roll == 2 (1/16): attempt 3-row 2-to-1 AND-Merger bridge ($C800)
 $C7A0,2 Roll == 3 (1/16): attempt type $04 opponent-coloured Inverter ($C844, col 2 only)
 $C7A5,2 Roll == 4 (1/16): attempt type $05 wire-breaking Blocker ($C854, col 2 only)
 $C7AA,3 Rolls 5..15 (11/16): keep cell as plain horizontal wire ($06)
 $C7AD,2 Write type $07 (latching Amplifier, forward triangle) with side colour B
N $C7B4 3-row forward 1-to-2 Splitter bridge (R == 1): requires >=3 rows remaining and col-1 not already a bridge (types 1/2/3). Places a Blocker (5,C) at col-1 on rows r and r+2, top cap (1,B) at row r, middle splitter bar (2,C) + cut wire at row r+1, and bottom cap (3,B) at row r+2. A pulse entering row r+1 fans out to BOTH rows r and r+2.
 $C7B4,3 Load A from Grapple board row loop counter (12 down to 1, mapping to rows 0..11)
 $C7B7,2 Abort splitter bridge if fewer than 3 rows remain ($CEB8 < 3)
 $C7BC,1 Step back to col-1 (toward inputs) and abort if col-1 is already part of a bridge (types 1/2/3)
 $C7CE,2 Write col-1 = type $05 (Blocker) with wire-break colour C to terminate upper straight rail
 $C7D3,2 Row r, col: write type $01 (vertical bridge top cap) with side colour B
 $C7D7,3 Advance +7 bytes (to row r+1, col: 1 row = 8 bytes minus 1 byte already incremented)
 $C7DB,2 Row r+1, col: write type $02 (1-to-2 Splitter middle bar) with wire-break colour C
 $C7E0,1 If row r+1, col+1 is still plain wire ($06), cut it into blank gap ($00, $90)
 $C7F0,1 Row r+2, col-1: if plain wire ($06), convert to Blocker ($05); always apply colour C
 $C7FA,2 Row r+2, col: write type $03 (vertical bridge bottom cap) with side colour B
N $C800 3-row 2-to-1 AND-Merger bridge (R == 2): requires >=3 rows remaining and col+1 not already a bridge (types 1/2/3). Cuts col+1 on rows r and r+2 to blank ($00,$90), places Blocker (5,C) at col-1 of row r+1, and writes vertical bar (1,C), (2,B), (3,C) across rows r..r+2. Both rows r and r+2 must be powered to drive row r+1 forward.
 $C800,3 Load A from Grapple board row loop counter (12 down to 1, mapping to rows 0..11)
 $C803,2 Abort merger bridge if fewer than 3 rows remain ($CEB8 < 3)
 $C807,1 Inspect col+1 (toward outputs) and abort if it is already part of a bridge (types 1/2/3)
 $C816,2 Cut row r, col+1 to blank gap ($00, $90) and step back to row r, col
 $C81E,2 Row r, col: write type $01 (merger top input cap) with wire-break colour C
 $C822,3 Advance +5 bytes to row r+1, col-1
 $C826,1 Row r+1, col-1: if plain wire ($06), convert to Blocker ($05, C) so only rows r & r+2 feed merger
 $C830,2 Row r+1, col: write type $02 (2-to-1 AND-Merger middle bar) with side colour B
 $C834,3 Advance +7 bytes to row r+2, col
 $C838,2 Row r+2, col: write type $03 (merger bottom input cap, C) and cut col+1 to blank gap ($00, $90)
N $C844 Single-cell gates (R == 3 or R == 4, innermost gate column col 2 / $CEB9 == 1 only): R=3 places a type 4 Inverter node in opponent's colour ($CECE); R=4 places a type 5 wire-breaking Blocker.
 $C844,3 Load A from Grapple column loop counter (inward from inputs toward centre)
 $C847,2 Skip Inverter placement in outer interior col 1 ($CEB9 == 2); only place in innermost col 2 ($CEB9 == 1)
 $C84B,2 Write type $04 (Inverter node) with opponent's colour ($CECE)
 $C854,3 Load A from Grapple column loop counter (inward from inputs toward centre)
 $C857,2 Skip standalone Blocker in outer interior col 1 ($CEB9 == 2); only place in innermost col 2
 $C85B,2 Write type $05 (wire-breaking Blocker, backward triangle) with wire-break colour C
N $C85F Advance inward across columns ($CEB9: 2->1 = col 1 -> col 2, +2 bytes/cell), then down rows ($CEB8: 12..1, skipping central output col 3 and next row's input col 0), and across sides ($CEB7: 2->1).
 $C85F,3 Load HL from Grapple circuit matrix cell pointer ($E700-$E7BF)
 $C862,1 Advance matrix pointer +2 bytes inward to next column (col 1 -> col 2)
 $C864,3 Load A from Grapple column loop counter (inward from inputs toward centre)
 $C86B,3 Load A from Grapple board row loop counter (12 down to 1, mapping to rows 0..11)
 $C86E,1 End of row: skip central output col 3 (+2 bytes) and loop to next row ($C74B skips next col 0)
 $C874,3 Load A from Grapple active side selector (2=Left/Yellow, 1=Right/Blue)
N $C87B Circuit board rendering pass (inward col 0 -> col 1 -> col 2): walk both sides ($CEB7=2,1), all 12 rows ($CEB8=12..1), and the 3 visible gate columns ($CEB9=3..1, spaced 3 screen chars apart along $CEBC). Skip plain wire (type 6), mirror Amplifier ($07) and Blocker ($05) triangles via $CED4/$CED3, plot glyph via $CBD2, and paint its attribute.
 $C87B,2 Begin visual rendering pass: Left/Yellow side ($CEB7 = 2) then Right/Blue side ($CEB7 = 1)
 $C87D,3 Store A in Grapple active side selector (2=Left/Yellow, 1=Right/Blue)
 $C880,3 Call #R$CC20 to configure Left ($CEB7=2, Yellow) or Right ($CEB7=1, Blue) Grapple side parameters
 $C883,2 Render 12 rows ($CEB8 = $0C) x 3 visible gate columns inward ($CEB9 = 3 -> cols 0, 1, 2)
 $C885,3 Store A in Grapple board row loop counter (12 down to 1, mapping to rows 0..11)
 $C88A,3 Store A in Grapple column loop counter (inward from inputs toward centre)
 $C88D,3 Store HL in Grapple circuit matrix cell pointer ($E700-$E7BF)
 $C895,2 Skip plotting plain wire ($06) — already drawn as continuous rails by $CF10
 $C899,2 Mirror Amplifier ($07) glyph via $CED4 (forward triangle: $07/$73 left, $05/$74 right)
 $C8A2,2 Mirror Blocker ($05) glyph via $CED3 (backward triangle: $05/$74 left, $07/$73 right)
 $C8A9,3 Call #R$CBD2 to look up Grapple element glyph in $CF07 and plot at screen address DE
 $C8AE,2 Write cell colour attribute (bits 0-6) to screen attribute byte (DE)
 $C8B2,2 Test bit 7 ($80): if set, erase the 2 horizontal wire cells immediately inward
N $C8B8 Wire-break erase pass: if bit 7 ($80) of cell byte 1 was set (Blocker, blank gap, or blocked bridge cap), overwrite the 2 horizontal wire cells immediately inward with spaces ($CEC2), then normalise byte 1 to $90 (blocked) or $10 (open/unpowered) for live signal simulation ($CD05).
 $C8BE,3 Store A in general loop / height counter
 $C8C1,3 Load HL from Grapple horizontal screen step (+1 Left->Right, -1 Right->Left)
 $C8C6,3 Print 1-space string ($CEC2) twice along inward direction $CEBC (+1 left / -1 right)
 $C8C9,3 Call #R$B1FB to print custom-encoded string at DE (saving line start)
 $C8CD,3 Load A from general loop / height counter
 $C8D6,4 Load DE from Grapple horizontal screen step (+1 Left->Right, -1 Right->Left)
 $C8DA,1 Advance screen cursor 3 columns inward (3 * $CEBC) to next gate column
 $C8DE,3 Load HL from Grapple circuit matrix cell pointer ($E700-$E7BF)
 $C8E3,2 Normalise cell byte 1 for $CD05 simulation: $90 if blocked (bit 7 set), else $10 (unpowered)
 $C8EE,3 Load A from Grapple column loop counter (inward from inputs toward centre)
 $C8F7,3 Store HL in Grapple circuit matrix cell pointer ($E700-$E7BF)
 $C8FA,3 Rewind 9 character columns (3 gates x 3 cols) and step down 1 row via $B070
 $C907,3 Call #R$B070 to advance screen address HL down one character row
 $C90B,3 Load HL from Grapple circuit matrix cell pointer ($E700-$E7BF)
 $C90E,3 Load A from Grapple board row loop counter (12 down to 1, mapping to rows 0..11)
 $C915,3 Load A from Grapple active side selector (2=Left/Yellow, 1=Right/Blue)
N $C91C Calculate pulse budgets from Power units ($AF84 enemy -> $CEC6 capped at 13; $AF89 KLP 2 -> $CEC4), reset player side choice ($CEC8 = 0 Yellow/Left), and load 99-tick BCD countdown timer ($CEDB = $99).
 $C91C,3 Compute enemy droid pulse budget = min(13, ($AF84 & 7) * 2 + 4) -> $CEC6
 $C92D,3 Compute KLP 2 pulse budget = ($AF89 & 7) * 2 + 3 -> $CEC4
 $C939,3 Store A in Grapple player chosen side/colour (0=Left/Yellow, 1=Right/Blue)
 $C93C,2 Initialise Grapple countdown timer ($CEDB) to $99 (99 BCD)
 $C93E,3 Store A in Grapple 2-digit BCD countdown timer ($99 down to $00)
 $C943,3 Store A in Grapple active side selector (2=Left/Yellow, 1=Right/Blue)
 $C946,3 Call #R$CC20 to configure Left ($CEB7=2, Yellow) or Right ($CEB7=1, Blue) Grapple side parameters
 $C949,3 Call #R$CC96 to deduct 1 pulse from active side's budget and reset or retire its cursor
 $C94C,3 Load A from Grapple active side selector (2=Left/Yellow, 1=Right/Blue)
 $C952,3 Load A from Grapple player chosen side/colour (0=Left/Yellow, 1=Right/Blue)
 $C962,3 Call #R$B5BC to paint attribute rectangles from list at HL
 $C96B,3 Load A from Grapple player chosen side/colour (0=Left/Yellow, 1=Right/Blue)
 $C97A,3 Call #R$B5BC to paint attribute rectangles from list at HL
 $C97F,3 Load A from Grapple player chosen side/colour (0=Left/Yellow, 1=Right/Blue)
 $C986,3 Call #R$B1E6 to look up UI tile string in $69C5 table
 $C989,3 Call #R$B1FB to print custom-encoded string at DE (saving line start)
 $C98E,3 Load A from Grapple player chosen side/colour (0=Left/Yellow, 1=Right/Blue)
 $C995,3 Call #R$B1E6 to look up UI tile string in $69C5 table
 $C998,3 Call #R$B1FB to print custom-encoded string at DE (saving line start)
 $C99D,3 Load A from Grapple player chosen side/colour (0=Left/Yellow, 1=Right/Blue)
 $C9A6,3 Call #R$B1E6 to look up UI tile string in $69C5 table
 $C9A9,3 Call #R$B1FB to print custom-encoded string at DE (saving line start)
 $C9AE,3 Load A from Grapple player chosen side/colour (0=Left/Yellow, 1=Right/Blue)
 $C9B7,3 Call #R$B1E6 to look up UI tile string in $69C5 table
 $C9BA,3 Call #R$B1FB to print custom-encoded string at DE (saving line start)
 $C9BD,3 Call #R$CC78 to repaint Left/Right remaining-pulse bar graphs ($CEEC)
 $C9C2,3 Call #R$B5EE to display status word A in bottom-left HUD bar ("COLOUR")
 $C9C5,3 Call #R$CE79 to decrement 2-digit BCD Grapple countdown timer ($CEDB) and print at $50A9
 $C9D6,2 Write border colour / beeper bit to ULA port $FE
 $C9EA,3 Call #R$B61F to read active keyboard or joystick controls
 $C9ED,3 Load A from edge-triggered Fire button flag (1 = pressed this frame)
 $C9F3,3 Load A from signed horizontal input delta (-1, 0, +1)
 $C9F7,3 Load A from signed vertical input delta (-1, 0, +1)
 $CA04,3 Store A in Grapple player chosen side/colour (0=Left/Yellow, 1=Right/Blue)
 $CA0C,3 Store A in Grapple 2-digit BCD countdown timer ($99 down to $00)
 $CA11,3 Store A in Grapple majority/score scratch byte
 $CA16,3 Call #R$B5EE to display status word A in bottom-left HUD bar ("TIME")
 $CA19,3 Load HL from master pointer to 184-glyph custom font ($6DF9)
 $CA3F,3 Load A from Grapple 2-digit BCD countdown timer ($99 down to $00)
 $CA4E,2 Write border colour / beeper bit to ULA port $FE
 $CA5B,3 Call #R$CE79 to decrement 2-digit BCD Grapple countdown timer ($CEDB) and print at $50A9
 $CA60,3 Point HL at Grapple majority/score scratch byte
 $CA67,3 Load A from Grapple player chosen side/colour (0=Left/Yellow, 1=Right/Blue)
 $CA70,3 Store A in Grapple active side selector (2=Left/Yellow, 1=Right/Blue)
 $CA73,3 Call #R$CC20 to configure Left ($CEB7=2, Yellow) or Right ($CEB7=1, Blue) Grapple side parameters
 $CA76,3 Call #R$B61F to read active keyboard or joystick controls
 $CA79,3 Load A from Grapple 2-digit BCD countdown timer ($99 down to $00)
 $CA87,3 Store A in Grapple active pulse / cursor new row (0-11)
 $CA8A,3 Load A from signed horizontal input delta (-1, 0, +1)
 $CA8E,3 Load A from signed vertical input delta (-1, 0, +1)
 $CAA5,3 Call #R$CCBE to move edge pulse-launcher cursor from old row B to new row A
 $CAA8,3 Load A from edge-triggered Fire button flag (1 = pressed this frame)
 $CAAE,3 Call #R$CB7E to launch a new Grapple pulse into outer input column (col 0) at row $CED7
 $CAB1,3 Call #R$CD05 to simulate Grapple circuit propagation, animate pulse rails, and tally central nodes
 $CAB4,3 Load A from Grapple majority/score scratch byte
 $CABB,3 Call #R$B5A3 to generate pseudo-random byte in A (ROM-seeded)
 $CAC3,3 Load A from Grapple player chosen side/colour (0=Left/Yellow, 1=Right/Blue)
 $CAC7,3 Store A in Grapple active side selector (2=Left/Yellow, 1=Right/Blue)
 $CACA,3 Call #R$CC20 to configure Left ($CEB7=2, Yellow) or Right ($CEB7=1, Blue) Grapple side parameters
 $CAD4,3 Load A from Grapple 2-digit BCD countdown timer ($99 down to $00)
 $CAE5,3 Call #R$CB5D to pick random AI target Grapple row (0-11) and step direction ($CEEB)
 $CAEC,3 Store A in Grapple active pulse / cursor new row (0-11)
 $CAF5,3 Call #R$CB7E to launch a new Grapple pulse into outer input column (col 0) at row $CED7
 $CAFF,3 Call #R$CB5D to pick random AI target Grapple row (0-11) and step direction ($CEEB)
 $CB04,3 Load A from Grapple AI cursor vertical step direction (+1 down, $FF up)
 $CB18,3 Call #R$CCBE to move edge pulse-launcher cursor from old row B to new row A
 $CB1B,3 Call #R$CD05 to simulate Grapple circuit propagation, animate pulse rails, and tally central nodes
 $CB21,3 Load A from grapple / part-selection state flag
 $CB2C,3 Call #R$B265 to print word-indexed sentence from $73B9 at DE
 $CB31,3 Call #R$CE9D to display Grapple status word ($CEB3[A]) in HUD and play matching jingle ($B6E9)
 $CB40,3 Call #R$B265 to print word-indexed sentence from $73B9 at DE
 $CB45,3 Call #R$CE9D to display Grapple status word ($CEB3[A]) in HUD and play matching jingle ($B6E9)
N $CB48 Handle Grapple outcome: victory opens component specs ($BAFB) and part scavenging ($BBAB); defeat zeros KLP 2's energy ($AF93 = 0).
 $CB48,3 Call #R$BAFB to display droid component specification screen
 $CB4B,3 Call #R$BBAB to run post-grapple interactive part selection ('SELECT REQUIRED PARTS')
 $CB52,3 Call #R$CE9D to display Grapple status word ($CEB3[A]) in HUD and play matching jingle ($B6E9)
 $CB55,1 Grapple defeated: zero KLP 2 energy ($AF93 = 0) to trigger burnout
 $CB56,3 Store A in KLP 2 current energy level (0-$3F)
 $CB59,3 Call #R$B68B to wait for all directional and fire controls to be released

c $CB5D Pick random AI target Grapple row and step direction
D $CB5D Generates a random target row (0-11) in #N$CEC9 different from the AI cursor's current row (#N$CEC7) and sets vertical movement direction #N$CEEB (+1 down / #N$FF up).
 $CB5D,3 Call #R$B5A3 to generate pseudo-random byte in A (ROM-seeded)
 $CB68,3 Save new random AI target row (0-11) in $CEC9; retry if equal to current AI row ($CEC7)
 $CB74,2 Set AI vertical step direction $CEEB = +1 (move down) if target > current, else $FF (move up)
 $CB7A,3 Store A in Grapple AI cursor vertical step direction (+1 down, $FF up)

c $CB7E Launch a new Grapple pulse into outer input column (col 0)
D $CB7E Locates (row #N$CED7, col 0) via #R$CBEE. If it is an unoccupied plain wire (#N$06), plays SFX #16, writes a 12-tick live pulse (#N$C8, side colour #N$CECD) into #N$E700/#N$E760, plots the forward launcher arrow (#N$CED4), restores plain wire behind it, and deducts 1 pulse via #R$CC96.
N $CB7E Locate (row $CED7, outer input col 0) via $CBEE; if it is an unoccupied plain wire ($06), inject a live 12-tick pulse ($C8, side colour $CECD), play SFX #16, plot the launcher arrow ($CED4), erase the edge cursor behind it, and deduct 1 pulse via $CC96.
 $CB7E,3 Load A from Grapple active pulse / cursor new row (0-11)
 $CB82,2 Convert row ($CED7) to inverted row counter $CEB8 = 12 - row, and $CEB9 = 3 (outer input col 0)
 $CB85,3 Store A in Grapple board row loop counter (12 down to 1, mapping to rows 0..11)
 $CB8A,3 Store A in Grapple column loop counter (inward from inputs toward centre)
 $CB8D,3 Call #R$CBEE to compute screen bitmap address DE ($CEBE) for circuit cell ($CEB8, $CEB9)
 $CB90,3 Compute matrix pointer HL = side_base ($CED5) + row * 8 (col 0 of active row)
 $CB99,4 Load BC from Grapple active side matrix base ($E700 Left, $E760 Right)
 $CB9F,2 Abort launch if col 0 is not an unoccupied plain wire ($06)
 $CBA4,3 Request SFX #16 (city/level complete fanfare tick) via #R$B060
 $CBA7,2 Write active pulse byte 0 = $C8 (high nibble $C0 = 12 lifetime ticks) & byte 1 = side colour ($CECD)
 $CBB1,3 Plot forward launcher arrow ($CED4) in side colour ($CECD) at col 0 on screen
 $CBB4,3 Call #R$CBD2 to look up Grapple element glyph in $CF07 and plot at screen address DE
 $CBBB,3 Step 1 cell outward (-$CEBC) behind col 0 and restore plain wire ($78, $10) where cursor sat
 $CBBE,4 Load DE from Grapple horizontal screen step (+1 Left->Right, -1 Right->Left)
 $CBC8,3 Call #R$CBDE to plot single Grapple tile glyph A at screen address DE and convert DE to attr addr
 $CBCE,3 Call #R$CC96 to deduct 1 pulse from active side's budget and reset or retire its cursor

c $CBD2 Look up and plot Grapple circuit element glyph
D $CBD2 Maps element index A through the 8-byte glyph table at #N$CF07 (#N$25, #N$75, #N$76, #N$77, #N$9B, #N$74, #N$78, #N$73) and plots it at DE via #R$CBDE.
R $CBD2 A Element index (0-7)
R $CBD2 DE Screen display file address
 $CBD2,3 Look up custom font glyph in 8-entry element table $CF07[A] ($25,$75,$76,$77,$9B,$74,$78,$73)
 $CBDA,3 Call #R$CBDE to plot single Grapple tile glyph A at screen address DE and convert DE to attr addr

c $CBDE Plot single Grapple glyph at DE and convert DE to attribute address
D $CBDE Writes glyph A into the 1-character string buffer at #N$CEC0, prints it at DE via #R$B1FB, and converts DE to the matching Spectrum attribute address (#N$5800-#N$5AFF) via #R$CE6F while restoring HL from #N$CEBA.
R $CBDE A Custom font glyph code
R $CBDE DE Screen bitmap address (returned as attribute address)
 $CBDE,3 Store glyph A into 1-char scratch string at $CEC0 ($01, A) and print at DE via $B1FB
 $CBE3,3 Call #R$B1FB to print custom-encoded string at DE (saving line start)
 $CBE7,3 Convert screen bitmap address DE to attribute address DE ($5800-$5AFF) via $CE6F
 $CBEA,3 Load HL from Grapple circuit matrix cell pointer ($E700-$E7BF)

c $CBEE Compute screen bitmap address for Grapple circuit cell
D $CBEE Converts the inverted row/column loop counters (#N$CEB8 = 12..1, #N$CEB9 = 3..1) into the screen display file address for the active side (#N$CECA = #N$40C5 Left or #N$40DA Right, stepping 3 cols per gate along #N$CEBC). Saves result in #N$CEBE and returns it in DE while preserving HL.
R $CBEE O:DE Screen bitmap address of circuit cell (also stored in $CEBE)
 $CBEE,3 Store HL in Grapple saved HL pointer across $CBEE address lookup
 $CBF1,3 Compute DE = 3 * $CEBC (+3 left / -3 right) = screen column pitch between gate columns
 $CBFC,3 Add (3 - $CEB9) * DE to side origin $CECA ($40C5 left / $40DA right) for column 0, 1, or 2
 $CC09,3 Step HL down (12 - $CEB8) character rows via $B070 for row 0..11
 $CC13,3 Call #R$B070 to advance screen address HL down one character row
 $CC18,3 Save computed screen bitmap address in $CEBE and return it in DE (restoring HL from $CED9)
 $CC1C,3 Load HL from Grapple saved HL pointer across $CBEE address lookup

c $CC20 Configure Left or Right Grapple side parameters
D $CC20 Sets side-specific pointers, colours, and mirrored glyph indices from #N$CEB7: Left (#N$CEB7=2) uses step +1, matrix #N$E700, screen #N$40C5, Yellow #N$16, pulse #N$71, Amplifier #N$07 / Blocker #N$05; Right (#N$CEB7=1) uses step -1, matrix #N$E760, screen #N$40DA, Blue #N$11, pulse #N$72, Amplifier #N$05 / Blocker #N$07.
 $CC20,3 Load A from Grapple active side selector (2=Left/Yellow, 1=Right/Blue)
 $CC26,3 Left side ($CEB7=2): step +1, matrix $E700, screen $40C5, pulse $71, Yellow $16 / Blue $11, Amp $07 / Blk $05
 $CC29,3 Point HL at Grapple circuit-board / terminal scratch workspace ($E700)
 $CC4A,3 Right side ($CEB7=1): step -1, matrix $E760, screen $40DA, pulse $72, Blue $11 / Yellow $16, Amp $05 / Blk $07
 $CC6C,4 Store BC in Grapple horizontal screen step (+1 Left->Right, -1 Right->Left)
 $CC70,3 Store HL in Grapple active side matrix base ($E700 Left, $E760 Right)

c $CC78 Repaint Left/Right remaining-pulse bar graphs
D $CC78 Writes KLP 2's (#N$CEC4 + 1) and the enemy droid's (#N$CEC6 + 1) remaining pulse bar heights into the attribute-rectangle table at #N$CEEC (swapping Left/Right slots according to #N$CEC8) and repaints both bars via #R$B5BC.
 $CC7E,3 Load A from Grapple player chosen side/colour (0=Left/Yellow, 1=Right/Blue)
 $CC85,3 Write KLP 2 ($CEC4+1) and Enemy ($CEC6+1) bar heights into $CEF2/$CEFC and repaint via $B5BC
 $CC92,3 Call #R$B5BC to paint attribute rectangles from list at HL

c $CC96 Deduct 1 pulse from active side and reset or retire cursor
D $CC96 Selects KLP 2's (#N$CEC4) or the enemy's (#N$CEC6) remaining pulse count. If already 0, marks that side's cursor retired (#N$80); otherwise decrements the count, resets its cursor row to #N$FF, hides the outer edge arrow (#R$CCBE), and refreshes the pulse bars (#R$CC78).
 $CC96,3 Load A from Grapple active side selector (2=Left/Yellow, 1=Right/Blue)
 $CC9B,3 Load A from Grapple player chosen side/colour (0=Left/Yellow, 1=Right/Blue)
 $CC9E,1 Select active side's remaining-pulse counter ($CEC4 KLP 2 or $CEC6 Enemy)
 $CCA8,1 If 0 pulses remain, mark cursor byte = $80 (retired) and return
 $CCAF,1 Decrement pulse budget, reset cursor row to $FF, hide edge arrow ($CCBE), and update bar ($CC78)
 $CCB7,3 Call #R$CCBE to move edge pulse-launcher cursor from old row B to new row A
 $CCBA,3 Call #R$CC78 to repaint Left/Right remaining-pulse bar graphs ($CEEC)

c $CCBE Move outer-edge Grapple pulse-launcher cursor
D $CCBE Plots the forward launcher arrow (#N$CED4, side colour #N$CECD) at new row A on the side's outer cursor track (#N$4084 Left / #N$409B Right) via #R$CCF7, and erases the old cursor at row B back to plain wire (#N$06, #N$10) when A != B.
R $CCBE A New cursor row (0-11, or $FF off-board)
R $CCBE B Previous cursor row (0-11)
 $CCBE,3 Store A in Grapple active pulse / cursor new row (0-11)
 $CCC2,3 Store A in Grapple previous cursor row (0-11) to erase
 $CCC5,3 Load A from Grapple active side selector (2=Left/Yellow, 1=Right/Blue)
 $CCC9,3 Select outer cursor track screen base: $4084 (col 4, Left) or $409B (col 27, Right)
 $CCD1,3 Plot forward launcher arrow ($CED4) at new row A in side colour ($CECD)
 $CCD5,3 Load A from Grapple active pulse / cursor new row (0-11)
 $CCDB,3 Call #R$CCF7 to plot Grapple glyph E at character row (A + 2) below screen base HL
 $CCE2,3 Load A from Grapple active pulse / cursor new row (0-11)
 $CCE6,3 Load A from Grapple previous cursor row (0-11) to erase
 $CCE9,1 If old row B != new row A, erase old cursor position back to plain wire ($06, $10)
 $CCF0,3 Call #R$CCF7 to plot Grapple glyph E at character row (A + 2) below screen base HL

c $CCF7 Plot Grapple glyph E at row (A + 2) below screen base HL
D $CCF7 Steps screen address HL down (A + 2) character rows via #R$B070 and plots element glyph index E via #R$CBD2.
R $CCF7 A Row offset (0-11)
R $CCF7 E Grapple element index (0-7)
R $CCF7 HL Base screen display address
 $CCF7,2 Step HL down (A + 2) character rows via $B070 and plot glyph index E via $CBD2
 $CCFA,3 Call #R$B070 to advance screen address HL down one character row
 $CD01,3 Call #R$CBD2 to look up Grapple element glyph in $CF07 and plot at screen address DE

c $CD05 Simulate Grapple circuit propagation, animate pulse rails & tally central nodes
D $CD05 Heart of the Grapple duel, called every tick for the active side (#N$CED5 = #N$E700 Left or #N$E760 Right). Sweeps INWARD column by column from outer inputs to central outputs (col 0 -> col 1 -> col 2, 12 rows each): (1) decays live launched pulses in col 0 (byte 0 >= #N$10, losing #N$10 every 8th frame while timer #N$CEDB > 0, expiring back to plain wire at 0); (2) stops immediately on blocked cells (byte 1 bit 7 set: Blockers, gaps, blocked bridge caps); (3) evaluates 2-to-1 AND-Merger bridges (type #N$02 middle bar outputs ON only when BOTH rows r-1 and r+1 are powered); (4) draws animated pulse-wave (#N$71/#N$72) or plain-wire (#N$78) rail cells; (5) propagates the signal into col+1 — fanning 1-to-2 Splitters (type #N$02) to rows r-1 and r+1, flipping active pulses at Inverters (type #N$04) to opponent colour #N$CECE, and LATCHING Amplifiers (type #N$07) permanently ON by ignoring subsequent OFF (#N$10) states; and (6) walks central output col 3 to colour the 12 central target nodes (#N$58CF: Yellow #N$30 / Blue #N$08), tally KLP 2's net lead in #R$AFAD, and update the 2x2 majority box (#N$CF01 at #N$588F).
N $CD05 Scan the active side ($CED5 = $E700 Left or $E760 Right) column by column moving INWARD from outer inputs to central outputs ($CEB9 = 3 -> col 0, 2 -> col 1, 1 -> col 2), visiting all 12 rows ($CEB8 = 12..1) per column.
 $CD05,3 Start at active side matrix base ($CED5 = $E700 Left or $E760 Right), outer input col 0 ($CEB9 = 3)
 $CD0A,3 Store A in Grapple column loop counter (inward from inputs toward centre)
 $CD0F,3 Store HL in Grapple circuit matrix cell pointer ($E700-$E7BF)
 $CD12,3 Store A in Grapple board row loop counter (12 down to 1, mapping to rows 0..11)
 $CD15,3 Call #R$CBEE to compute screen bitmap address DE ($CEBE) for circuit cell ($CEB8, $CEB9)
N $CD18 Check for a live launched pulse in col 0 (byte 0 >= $10): decay its high-nibble lifetime by -$10 every 8th frame while timer $CEDB > 0 (or every frame once $CEDB == 0). While non-zero, drive active pulse colour ($CECD); at zero, expire back to plain wire ($06, $10).
 $CD18,1 Read cell byte 0: values >= $10 are active launched pulses (high nibble = remaining ticks)
 $CD1D,3 Load A from Grapple 2-digit BCD countdown timer ($99 down to $00)
 $CD21,2 While countdown timer $CEDB > 0, decay active pulse only every 8th frame ($CECC & 7 == 0)
 $CD2B,2 Decrement pulse lifetime high nibble by $10; if non-zero, keep driving active side colour ($CECD)
 $CD38,2 Pulse lifetime reached 0 -> revert cell to plain wire ($06, $10) and turn rail OFF
N $CD41 Non-pulse cell (byte 0 < $10): read byte 1 state/flags. If bit 7 is set ($80-$FF = Blocker, blank gap, or blocked bridge cap), skip drawing & propagation ($CDED). Otherwise select plain wire ($78) if unpowered ($10) or active pulse glyph ($CED1) if powered.
 $CD41,1 Regular circuit element (byte 0 < $10): C = element type, A = byte 1 (colour + bit 7 blocker flag)
 $CD44,2 Bit 7 set ($80-$FF: Blocker, blank gap, or blocked bridge cap) -> stop! Skip drawing & propagation ($CDED)
 $CD4C,2 If unpowered ($10), pick plain wire glyph ($78); if powered, pick active pulse wave glyph ($CED1)
N $CD58 2-to-1 AND-Merger evaluation (type $02 middle bar): inspect both vertical neighbours — top cap (row r-1, HL-8) and bottom cap (row r+1, HL+16). Only if NEITHER is unpowered ($90) — i.e., BOTH inputs are simultaneously energised — strip bit 7 and drive this output rail ON!
 $CD59,2 Check if cell is type $02 (middle bar of a 3-row 2-to-1 AND-Merger bridge)
 $CD5D,3 Step -8 bytes to row r-1 byte 1 (merger top input cap); if $90 (unpowered), merger stays OFF
 $CD66,3 Step +16 bytes to row r+1 byte 1 (merger bottom input cap); if $90 (unpowered), merger stays OFF
 $CD6F,2 BOTH merger inputs (r-1 and r+1) are powered! Strip bit 7 and drive output rail ON ($CD71)
N $CD7A Draw animated rail segment on screen: plain wire ($06) paints 3 character cells (gate + 2 rail cells); any other gate keeps its symbol intact by stepping 1 cell inward ($CEBC) and painting only the 2 rail cells immediately ahead.
 $CD7A,3 Load HL from Grapple circuit matrix cell pointer ($E700-$E7BF)
 $CD7E,2 Plain wire ($06) draws 3 cells (self + 2 ahead); gates keep their symbol by stepping +$CEBC & drawing 2
 $CD84,3 Load HL from Grapple horizontal screen step (+1 Left->Right, -1 Right->Left)
 $CD91,3 Plot glyph ($CECF: $78 wire or $71/$72 pulse) and paint colour ($CED0) for each rail cell
 $CD94,3 Call #R$CBDE to plot single Grapple tile glyph A at screen address DE and convert DE to attr addr
 $CD9F,3 Load HL from Grapple horizontal screen step (+1 Left->Right, -1 Right->Left)
N $CDAA Propagate current signal colour D ($CED0) one column inward into (col + 1): type $02 (Splitter bar) fans out to BOTH row r-1 and row r+1; type $04 (Inverter) flips active pulses to opponent colour ($CECE); type $07 (Amplifier) ignores OFF ($10) so it LATCHES permanently ON once powered; all other cells copy D while preserving bit 7.
 $CDAA,3 Load HL from Grapple circuit matrix cell pointer ($E700-$E7BF)
 $CDAD,1 Advance HL +2 bytes inward to next column (col + 1); D = current signal colour ($CED0)
 $CDB5,2 Next cell is type $02 (1-to-2 Splitter bar) -> fan signal D out to rows r-1 & r+1 ($CDC8)
 $CDB9,2 Next cell is type $04 (Inverter) -> flip active signal to opponent colour ($CDDC)
 $CDBD,2 Next cell is type $07 (Amplifier) -> latch permanently ON once powered ($CDE7)
 $CDC1,1 Standard propagation: write signal D into (col+1) byte 1 while preserving bit 7 blocker flag
 $CDC8,3 1-to-2 Splitter fan-out: write D into BOTH row r-1 (HL-8) and row r+1 (HL+16), preserving bit 7
 $CDDC,1 Inverter: pass $10 (OFF) through, or flip any active signal to opponent's colour ($CECE)
 $CDE7,1 Amplifier latch: ignore $10 (OFF) so cell stays permanently powered once triggered by a pulse!
N $CDED Advance +8 bytes to next row; after 12 rows rewind -94 bytes ($FFA2 = -96 + 2) to row 0 of the next column inward (col + 1). After finishing col 0, 1, 2, HL points to row 0 of central output column col 3.
 $CDED,3 Load HL from Grapple circuit matrix cell pointer ($E700-$E7BF)
 $CDF0,3 Step +8 bytes down to next row; loop across all 12 rows ($CEB8 = 12..1)
 $CDF4,3 Load A from Grapple board row loop counter (12 down to 1, mapping to rows 0..11)
 $CDFB,3 Rewind -94 bytes ($FFA2 = -12*8 + 2) to row 0 of next column inward (col + 1); loop col 0, 1, 2
 $CDFF,3 Load A from Grapple column loop counter (inward from inputs toward centre)
N $CE06 Central output column (col 3) & majority tally: walk all 12 rows alongside the 2-cell central target column at $58CF (+32 bytes/row), painting Yellow ($30) or Blue ($08) for powered outputs, accumulating KLP 2's net lead in $AFAD (+1 own / -1 opponent), and colouring the 2x2 majority box ($CF01 at $588F).
 $CE06,3 HL now points to row 0, central output col 3; clear net balance $AFAD and point DE at central nodes $58CF
 $CE0F,3 Store A in Grapple board row loop counter (12 down to 1, mapping to rows 0..11)
 $CE16,2 If col 3 output is powered ($16 Yellow -> $30, $11 Blue -> $08), paint both central node cells at (HL),(HL+1)
 $CE26,2 Score central node: B = +1 if Yellow ($30) else -1 ($FF), negated if player chose Blue ($CEC8=1)
 $CE2F,3 Load A from Grapple player chosen side/colour (0=Left/Yellow, 1=Right/Blue)
 $CE39,3 Accumulate player's net central-node lead into $AFAD (>0 winning, 0 tie, <0 losing)
 $CE3D,3 Store A in grapple / part-selection state flag
 $CE49,3 Load A from Grapple board row loop counter (12 down to 1, mapping to rows 0..11)
 $CE4F,3 Set 2x2 majority box colour ($CF05 at $588F): Yellow ($30) if Yellow leads, Blue ($08) if Blue leads, Black ($00) if tied
 $CE53,3 Load A from grapple / part-selection state flag
 $CE6B,3 Call #R$B5BC to paint attribute rectangles from list at HL

c $CE6F Convert Spectrum screen bitmap address DE to attribute address
D $CE6F Transforms display file high byte D (#N$40-#N$57) into the corresponding attribute RAM high byte (#N$58-#N$5A) using <code>D = ((D >> 3) & $0F) | $50</code>, leaving column/row bits in E unchanged.
R $CE6F DE Screen bitmap address ($4000-$57FF)
R $CE6F O:DE Attribute RAM address ($5800-$5AFF)
 $CE6F,1 Convert Spectrum display address D ($40-$57) to attribute high byte ($58-$5A): ((D >> 3) & $0F) | $50

c $CE79 Decrement 2-digit BCD Grapple countdown timer and print at $50A9
D $CE79 Subtracts 1 from #N$CEDB using DAA, unpacks both BCD digits via RLD into #N$CEDD-#N$CEDE, prints the 2-digit timer on the bottom HUD at #N$50A9, and returns the remaining BCD count in A.
R $CE79 O:A Remaining BCD countdown value ($00-$99)
 $CE79,3 Point HL at Grapple 2-digit BCD countdown timer ($99 down to $00)
 $CE7F,2 Decrement BCD countdown timer ($CEDB) by 1 using DAA and unpack both digits via RLD to $50A9
 $CE81,1 Decimal-adjust A for packed BCD score arithmetic
 $CE96,3 Call #R$B1FB to print custom-encoded string at DE (saving line start)
 $CE99,3 Load A from Grapple 2-digit BCD countdown timer ($99 down to $00)

c $CE9D Display Grapple status word in HUD and play matching jingle
D $CE9D Looks up status word index A in #N$CEB3 (0=GRAPPLE, 1=DEADLOCK, 2=FAILED, 3=COMPLETE), displays it in the bottom-left HUD via #R$B5EE, and plays tune A via #R$B6E9.
R $CE9D A Status/jingle index (0=GRAPPLE, 1=DEADLOCK, 2=FAILED, 3=COMPLETE)
 $CE9E,3 Store A in Grapple status banner / jingle index (0=GRAPPLE, 1=DEADLOCK, 2=FAILED, 3=COMPLETE)
 $CEA3,3 Look up HUD status word in $CEB3[A] ($09 GRAPPLE, $1E DEADLOCK, $1F FAILED, $20 COMPLETE) & play jingle A
 $CEA8,3 Call #R$B5EE to display status word A in bottom-left HUD bar
 $CEAB,3 Load A from Grapple status banner / jingle index (0=GRAPPLE, 1=DEADLOCK, 2=FAILED, 3=COMPLETE)
 $CEAE,3 Call #R$B6E9 to play beeper music / jingle A (0-5=jingles, 6=title theme at $EC00; Fire skips)

b $CEB2 Grapple minigame state variables, board templates and layouts
D $CEB2 262 bytes of local state, pulse arrays, colour tables, and screen/attribute layouts for #R$C700.

c $CFB8 Computer Terminal & Droid Data Display encyclopedia
D $CFB8 Displays 'ACCESS GRANTED' and launches the interactive Droid Data Display encyclopedia and map viewer (#R$D021).
N $CFB8 Run the static-noise transition, display KLP 2's unit header and 'ACCESS GRANTED', and enter the terminal menu.
 $CFB8,3 Call #R$B68B to wait for all directional and fire controls to be released
 $CFBD,3 Call #R$B81F to run static-noise screen transition effect
 $CFC0,3 Call #R$B8FB to draw blank framed screen with QUAZATRON title logo
 $CFC6,3 Call #R$B5BC to paint attribute rectangles from list at HL
 $CFCC,3 Call #R$B9D0 to print full droid designation and class name at DE
 $CFD4,3 Call #R$B1ED to look up word in $77C0 dictionary ("ACCESS GRANTED")
 $CFD7,3 Call #R$B1FB to print custom-encoded string at DE (saving line start)
 $CFDC,3 Store A in active entity animation timer (hi) / frame index (lo)
 $CFE0,3 Store A in sprite blitter base X high byte
 $CFE5,3 Store A in sprite blitter base X pixel offset (16-bit)
 $CFE8,3 Store A in sprite blitter base Y pixel offset
 $CFED,3 Store A in sprite/buffer height in pixel rows
 $CFF1,3 Store A in sprite vertical clip limit (height - 1)
 $CFF4,3 Point HL at Grapple circuit-board / terminal scratch workspace ($E700)
 $CFF7,3 Store HL in offscreen target buffer address (16-bit)
 $CFFA,3 Point HL at entity/droid/weapon/explosion sprite pointer table ($A403)
 $CFFD,3 Store HL in active sprite pointer table ($9603 tiles or $A403 sprites)
 $D000,2 Jump to #R$D021 (run Computer Terminal interactive menu and encyclopedia browser)

b $D002 Terminal menu icon coordinates and attribute template
D $D002 31 bytes defining terminal icon positions (#N$D002) and attribute box (#N$D01B).

c $D021 Terminal main interactive menu and encyclopedia browser
D $D021 Renders terminal menu icons, component specs, and multi-line encyclopedia descriptions from #R$73B9.
N $D021 Draw the terminal menu icons and run the interactive Droid Data Display encyclopedia browser.
 $D024,3 Store HL in general scratch pointer (terminal/map tables)
 $D027,3 Load A from terminal selected menu option
 $D02A,3 Store A in terminal/map loop index
 $D02D,3 Call #R$C044 to pre-fill offscreen isometric buffer with $FF (solid ink)
 $D030,3 Load HL from general scratch pointer (terminal/map tables)
 $D038,3 Store A in blitter destination screen column (0-31)
 $D03D,3 Store A in blitter destination pixel Y (0-151)
 $D043,3 Store HL in general scratch pointer (terminal/map tables)
 $D046,3 Call #R$B4F1 to look up sprite pointer A in active table ($AFC2)
 $D04D,3 Call #R$B07D to plot strip-encoded sprite into offscreen buffer
 $D050,3 Call #R$B424 to blit clipped 4-column dirty rectangle to screen RAM
 $D053,3 Load HL from general scratch pointer (terminal/map tables)
 $D05C,3 Store HL in general scratch pointer (terminal/map tables)
 $D05F,3 Load A from terminal/map loop index
 $D063,3 Store A in terminal/map loop index
 $D07B,3 Call #R$B68B to wait for all directional and fire controls to be released
 $D07E,3 Call #R$B6AA to poll controls and check Pause ('H') key
 $D081,3 Load A from signed vertical input delta (-1, 0, +1)
 $D085,3 Load A from signed horizontal input delta (-1, 0, +1)
 $D08B,3 Load A from edge-triggered Fire button flag (1 = pressed this frame)
 $D091,3 Load A from terminal selected menu option
 $D0A2,3 Call #R$C05A to blit offscreen isometric viewport ($8300) to screen ($4000) and update attributes
 $D0A5,3 Call #R$B68B to wait for all directional and fire controls to be released
 $D0AA,3 Load A from terminal selected menu option
 $D0B0,3 Store A in terminal selected menu option
 $D0B6,3 Call #R$D452 to draw 8-level city map and lift shaft schematic
 $D0B9,3 Call #R$B6AA to poll controls and check Pause ('H') key
 $D0BC,3 Load A from edge-triggered Fire button flag (1 = pressed this frame)
 $D0C7,3 Call #R$B2C9 to fill top 19 viewport bitmap rows with A
 $D0CC,3 Call #R$B2E7 to fill top 19 viewport attribute rows with A
 $D0CF,3 Point HL at entity/droid/weapon/explosion sprite pointer table ($A403)
 $D0D2,3 Store HL in active sprite pointer table ($9603 tiles or $A403 sprites)
 $D0D6,3 Store A in sprite blitter base X high byte
 $D0D9,3 Point HL at Grapple circuit-board / terminal scratch workspace ($E700)
 $D0DC,3 Store HL in offscreen target buffer address (16-bit)
 $D0E1,3 Store A in active entity animation timer (hi) / frame index (lo)
 $D0E5,3 Store A in blitter destination pixel Y (0-151)
 $D0EA,3 Store A in sprite/buffer height in pixel rows
 $D0EE,3 Store A in sprite vertical clip limit (height - 1)
 $D0F3,3 Store A in viewport bottom Y pixel clip boundary
 $D0F8,3 Store A in current diagonal scan isometric X coordinate
 $D0FB,3 Store A in column base isometric X coordinate
 $D100,3 Store A in current diagonal scan isometric Y coordinate
 $D103,3 Store A in column base isometric Y coordinate
 $D107,3 Store A in blitter destination screen column (0-31)
 $D10A,3 Load HL from offscreen target buffer address (16-bit)
 $D10D,3 Call #R$C044 to pre-fill offscreen isometric buffer with $FF (solid ink)
 $D111,3 Store A in sprite blitter base X pixel offset (16-bit)
 $D116,3 Store A in previous tile height along isometric column ($FF=void)
 $D11C,3 Store HL in current isometric column vertical Y cursor (16-bit)
 $D11F,3 Load A from current diagonal scan isometric X coordinate
 $D125,3 Load A from current diagonal scan isometric Y coordinate
 $D12F,3 Load A from previous tile height along isometric column ($FF=void)
 $D137,3 Call #R$D501 to plot vertical column of mini-tiles in terminal/map preview
 $D13D,3 Call #R$D51B to advance mini-tile Y coordinate ($AF29) by 4 pixels
 $D158,3 Load HL from pointer to active 256-byte level map ($61C5 + lvl*256)
 $D163,3 Store A in current isometric tile effective height
 $D16A,3 Store A in current tile feature type (0-6)
 $D177,3 Store A in current isometric tile effective height
 $D17A,3 Load A from previous tile height along isometric column ($FF=void)
 $D181,3 Load A from current isometric tile effective height
 $D189,3 Load HL from current isometric column vertical Y cursor (16-bit)
 $D18E,3 Store HL in current isometric column vertical Y cursor (16-bit)
 $D194,3 Call #R$D501 to plot vertical column of mini-tiles in terminal/map preview
 $D197,3 Load A from current tile feature type (0-6)
 $D1AB,3 Call #R$BE08 to plot isometric architectural half-tile sprite at current column Y
 $D1AE,3 Call #R$D51B to advance mini-tile Y coordinate ($AF29) by 4 pixels
 $D1B1,3 Load A from current isometric tile effective height
 $D1B4,3 Store A in previous tile height along isometric column ($FF=void)
 $D1B7,3 Load A from current diagonal scan isometric Y coordinate
 $D1BC,3 Store A in current diagonal scan isometric Y coordinate
 $D1BF,3 Load A from current diagonal scan isometric X coordinate
 $D1C4,3 Store A in current diagonal scan isometric X coordinate
 $D1CA,3 Call #R$B424 to blit clipped 4-column dirty rectangle to screen RAM
 $D1CD,3 Load A from column base isometric Y coordinate
 $D1D2,3 Store A in column base isometric Y coordinate
 $D1D5,3 Store A in current diagonal scan isometric Y coordinate
 $D1D8,3 Load A from column base isometric X coordinate
 $D1DD,3 Store A in column base isometric X coordinate
 $D1E0,3 Store A in current diagonal scan isometric X coordinate
 $D1E3,3 Load A from sprite blitter base X pixel offset (16-bit)
 $D1ED,3 Load A from blitter destination screen column (0-31)
 $D1FA,3 Point HL at KLP 2 installed Drive byte (hi nibble = tier 0-7)
 $D1FD,3 Point DE at inspected/defeated droid Drive component byte
 $D205,3 Call #R$BAFB to display droid component specification screen
 $D208,3 Load HL from master pointer to 34 droid component loadouts ($6C00)
 $D20F,3 Store HL in general scratch pointer (terminal/map tables)
 $D213,3 Store A in active entity type ID ($7F=KLP 2, 1-32=enemy droid, >=$30=projectile)
 $D216,3 Call #R$B6AA to poll controls and check Pause ('H') key
 $D219,3 Load A from edge-triggered Fire button flag (1 = pressed this frame)
 $D220,3 Load A from signed horizontal input delta (-1, 0, +1)
 $D224,3 Load A from signed vertical input delta (-1, 0, +1)
 $D22A,3 Load HL from general scratch pointer (terminal/map tables)
 $D230,3 Point DE at inspected/defeated droid Drive component byte
 $D235,3 Store HL in general scratch pointer (terminal/map tables)
 $D238,3 Load A from inspected/defeated droid Power component byte
 $D23E,3 Load A from KLP 2 installed Power byte (hi nibble = tier 0-7)
 $D246,3 Point HL at active entity type ID ($7F=KLP 2, 1-32=enemy droid, >=$30=projectile)
 $D24F,3 Call #R$BAFB to display droid component specification screen
 $D252,3 Call #R$B68B to wait for all directional and fire controls to be released
 $D25B,3 Call #R$B5BC to paint attribute rectangles from list at HL
 $D25E,3 Load HL from master pointer to 40 droid component stat records ($6D59)
 $D26A,3 Load A from KLP 2 installed Power byte (hi nibble = tier 0-7)
 $D277,3 Store HL in general scratch pointer (terminal/map tables)
 $D27D,3 Call #R$B5BC to paint attribute rectangles from list at HL
 $D281,3 Call #R$B2C9 to fill top 19 viewport bitmap rows with A
 $D284,3 Call #R$B7B8 to draw outer blue circuit-board border
 $D28A,3 Call #R$B297 to batch-print list of positioned strings/sentences at HL
 $D290,4 Store DE in current display file address in text printer (16-bit)
 $D294,3 Load HL from general scratch pointer (terminal/map tables)
 $D29F,3 Store A in general loop / height counter
 $D2B8,4 Load DE from current display file address in text printer (16-bit)
 $D2BC,3 Call #R$B1FB to print custom-encoded string at DE (saving line start)
 $D2C9,4 Store DE in current display file address in text printer (16-bit)
 $D2D1,3 Load A from general loop / height counter
 $D2D7,3 Load HL from general scratch pointer (terminal/map tables)
 $D2DB,3 Store A in general loop / height counter
 $D2E1,3 Call #R$B265 to print word-indexed sentence from $73B9 at DE
 $D2E4,3 Load A from general loop / height counter
 $D2EB,3 Call #R$B265 to print word-indexed sentence from $73B9 at DE
 $D2EE,3 Load A from general loop / height counter
 $D2F6,3 Call #R$B265 to print word-indexed sentence from $73B9 at DE
 $D2F9,3 Load A from general loop / height counter
 $D301,3 Call #R$B265 to print word-indexed sentence from $73B9 at DE
 $D304,3 Call #R$B68B to wait for all directional and fire controls to be released
 $D307,3 Call #R$B6AA to poll controls and check Pause ('H') key
 $D30A,3 Load A from edge-triggered Fire button flag (1 = pressed this frame)
 $D310,3 Load A from signed horizontal input delta (-1, 0, +1)
 $D314,3 Load A from signed vertical input delta (-1, 0, +1)
 $D31A,3 Load HL from general scratch pointer (terminal/map tables)
 $D323,3 Store A in active entity type ID ($7F=KLP 2, 1-32=enemy droid, >=$30=projectile)

b $D329 Terminal browser local state and layout tables
D $D329 45 bytes of local pointers, menu labels, and coordinate tables for #R$D021.

c $D356 Inter-level Lift controller and level transfer
D $D356 Displays the city schematic (#R$D452), matches KLP 2's tile against the 21-entry lift table (#R$6C88), animates lift travel with SFX #N$0E/#N$0F, and transfers KLP 2 to the chosen level.
N $D356 Draw the 8-level city schematic and locate KLP 2's current (level, tile X, tile Y) in the 21-entry lift table ($6C88).
 $D356,3 Call #R$B68B to wait for all directional and fire controls to be released
 $D359,3 Load A from current city level (0-7)
 $D35C,3 Store A in level number saved before entering lift schematic
 $D35F,3 Call #R$D452 to draw 8-level city map and lift shaft schematic
 $D362,3 Load HL from master pointer to 21 inter-level lifts ($6C88)
 $D365,3 Load A from KLP 2 world X coordinate
 $D36B,3 Load A from KLP 2 world Y coordinate
 $D371,3 Load A from current city level (0-7)
 $D391,3 Store A in active lift shaft index (0-7)
 $D394,3 Store HL in pointer to active lift entry in $6C88 (16-bit)
 $D397,3 Load HL from master pointer to 8 lift shaft schematic entries ($6D30)
 $D3A6,3 Load HL from master pointer to 8 level map schematic entries ($6D07)
 $D3A9,3 Load A from current city level (0-7)
 $D3BB,3 Store HL in attribute address of flashing lift schematic cursor (16-bit)
 $D3BF,3 Store A in saved attribute byte under lift schematic cursor
N $D3C4 Interactive lift shaft loop: wait for Up/Down to ride to an adjacent level (animating the flashing white cursor with SFX $0E/$0F) or Fire to exit onto the selected level.
 $D3C4,3 Load A from edge-triggered Fire button flag (1 = pressed this frame)
 $D3CB,3 Load A from signed horizontal input delta (-1, 0, +1)
 $D3CF,3 Load A from signed vertical input delta (-1, 0, +1)
 $D3D5,3 Call #R$B6AA to poll controls and check Pause ('H') key
 $D3DA,3 Load HL from pointer to active lift entry in $6C88 (16-bit)
 $D3E3,2 Play ascending ($0E) or descending ($0F) lift step tone
 $D3F3,3 Request sound effect ID in A via #R$B060
 $D3F6,3 Load HL from attribute address of flashing lift schematic cursor (16-bit)
 $D3F9,3 Load A from saved attribute byte under lift schematic cursor
 $D3FF,3 Store A in saved attribute byte under lift schematic cursor
 $D404,3 Store HL in attribute address of flashing lift schematic cursor (16-bit)
 $D41C,3 Load HL from pointer to active lift entry in $6C88 (16-bit)
 $D420,3 Store HL in pointer to active lift entry in $6C88 (16-bit)
 $D426,1 Update active level ($AF0B) and landing coordinates ($AF1E-$AF21)
 $D427,3 Store A in current city level (0-7)
 $D42E,3 Store A in KLP 2 level spawn world X
 $D435,3 Store A in KLP 2 level spawn camera X
 $D43C,3 Store A in KLP 2 level spawn world Y
 $D445,3 Store A in KLP 2 level spawn camera Y
 $D448,3 Call #R$D45F to draw 8 level bars on schematic (intended to highlight active levels red with Detector; bugged at $D498)
 $D44B,3 Call #R$B68B to wait for all directional and fire controls to be released

c $D452 Draw 8-level city map and lift shaft schematic
D $D452 Draws the 8 horizontal level bars (#R$6D07) and 8 vertical cyan lift shafts (#R$6D30). Each 8-cell level bar is coloured white (#N$07) for KLP 2's current level (#R$AF0B), yellow (#N$06) when cleared or without a Detector, and is intended to be coloured bright red (#N$42) for active levels when a Detector (#R$AF8A bit 7) is fitted. However, a bug at #N$D498 loads <code>HL = $60EE</code> (unused zeroed RAM between the BASIC loader and the Z80 stack) instead of #N$8078 (the actual 8-byte remaining-droids-per-level array updated by #R$DF6C, #R$D971, and #R$E3DA), so active levels are never highlighted in red in the retail release.
N $D452 Clear top 19 viewport rows to magenta-on-black ink ($03) and solid bitmap ($FF), then draw the blue circuit-board border ($B7B8).
 $D452,2 Attribute $03 = magenta ink on black paper (initial viewport fill)
 $D454,3 Call #R$B2E7 to fill top 19 viewport attribute rows with A
 $D457,2 Bitmap $FF = solid filled pixels before drawing schematic cutouts
 $D459,3 Call #R$B2C9 to fill top 19 viewport bitmap rows with A
 $D45C,3 Call #R$B7B8 to draw outer blue circuit-board border
 $D45F,3 Load HL from master pointer to 8 level map schematic entries ($6D07)
 $D463,3 Store A in terminal/map loop index
N $D466 Loop over the 8 horizontal level bars in $6D07 (each 5-byte entry = UI string ID, screen bitmap addr, attribute addr; terminated by $FF).
 $D467,2 End of $6D07 level-bar table ($FF terminator) -> draw lift shafts ($D4B7)
 $D46C,1 DE = screen bitmap destination for this level bar
 $D470,3 Store HL in general scratch pointer (terminal/map tables)
 $D473,3 Call #R$B1E6 to look up UI tile string in $69C5 table
 $D476,3 Call #R$B1FB to print custom-encoded string at DE (saving line start)
 $D479,3 Load HL from general scratch pointer (terminal/map tables)
 $D47C,1 DE = screen attribute address for this level bar's 8 character cells
 $D480,3 Store HL in general scratch pointer (terminal/map tables)
N $D483 Choose the 8-cell attribute colour for level C (0-7): white ($07) for KLP 2's current level ($AF0B), bright red ($42) for active levels when a Detector is fitted ($AF8A bit 7), or yellow ($06) otherwise.
 $D483,3 Load A from terminal/map loop index
 $D486,1 C = current level index (0..7); increment $AFAC for next iteration
 $D488,3 Store A in terminal/map loop index
 $D48B,3 Load A from current city level (0-7)
 $D48E,1 Is this level C equal to KLP 2's current level ($AF0B)?
 $D48F,2 Yes -> highlight current level bar in white ($07 at $D4AA)
N $D491 BUG (Detector map highlight broken): When bit 7 of $AF8A (Detector, Device byte $81) is set, $D498 loads HL = $60EE instead of $8078 (the real 8-byte remaining-droids-per-level array initialised at $DF6C, decremented at $D971, and summed at $E3DA). Addresses $60EE-$60F5 lie in the unused zero-filled RAM gap ($5D33-$6170) between the BASIC loader/variables and the Z80 stack below RAMTOP ($61A8, CLEAR 25000). Nothing in Quazatron ever writes to $60EE-$60F5, so (HL) is always 0 and active levels are never highlighted in red unless patched with POKE 54425,120 : POKE 54426,128.
 $D491,3 Load A from KLP 2 installed Device byte (bits 0-2 = tier; bit 4=Ram, bit 5=Laser Shield, bit 6=Disruptor Shield, bit 7=Detector)
 $D494,2 Test bit 7 ($80) of KLP 2's Device byte = Detector installed (Device $81)
 $D496,2 No Detector installed -> paint level bar yellow ($06 at $D4A6)
 $D498,3 BUG: loads $60EE (unused zeroed RAM!) instead of $8078 (remaining droids per level)
 $D49D,1 HL = $60EE + level C ($60EE-$60F5; always $00 on a 48K Spectrum!)
 $D49E,1 Read supposed remaining-droid count for level C (always 0 due to $60EE bug)
 $D49F,1 Test whether any active droids remain on level C
 $D4A0,2 Zero (always taken unless $60EE+C is non-zero) -> paint bar yellow ($06)
 $D4A2,2 Non-zero -> attribute $42 = BRIGHT red ink on black paper (active level)
 $D4A6,2 Attribute $06 = yellow ink on black paper (cleared level or no Detector)
 $D4AA,2 Attribute $07 = white ink on black paper (KLP 2's current level)
 $D4AC,2 Paint all 8 horizontal attribute cells of the level bar with A
 $D4B2,3 Load HL from general scratch pointer (terminal/map tables)
N $D4B7 Draw the 8 vertical lift shafts from $6D30 (each 5-byte entry = screen bitmap addr, height in char rows, attribute addr): paint cyan ($05) down the shaft attributes and stamp the 1-cell shaft glyph ($D4FE) down each row.
 $D4B7,3 Load HL from master pointer to 8 lift shaft schematic entries ($6D30)
 $D4BB,2 End of $6D30 lift-shaft table ($FF terminator) -> return ($D500)
 $D4BF,1 DE = top screen bitmap address of this vertical lift shaft
 $D4C3,1 Save shaft height (in character rows) into $AF06
 $D4C4,3 Store A in general loop / height counter
 $D4C8,1 BC = top screen attribute address of this vertical lift shaft
 $D4CC,3 Store HL in general scratch pointer (terminal/map tables)
 $D4CF,3 Load A from general loop / height counter
 $D4D5,2 Attribute $05 = cyan ink on black paper for each vertical shaft cell
 $D4D9,3 Step attribute pointer HL down 1 character row (+32 bytes)
 $D4E0,3 HL = 1-glyph lift shaft template ($D4FE: len 1, tile $27)
 $D4E3,3 Call #R$B1FB to print custom-encoded string at DE (saving line start)
 $D4E6,1 Advance bitmap pointer DE down 1 character row (+31 after $B1FB's +1)
 $D4F0,3 Load A from general loop / height counter
 $D4F4,3 Store A in general loop / height counter
 $D4F9,3 Load HL from general scratch pointer (terminal/map tables)

b $D4FE Schematic lift-shaft glyph template
D $D4FE 2-byte glyph template ($01, $27) for #R$D452.

c $D501 Plot schematic/terminal mini-tile column
D $D501 Plots A vertically stacked mini-tiles.
 $D504,3 Store A in vertical cliff wall stack counter
 $D509,3 Call #R$BE08 to plot isometric architectural half-tile sprite at current column Y
 $D50C,3 Load HL from current isometric column vertical Y cursor (16-bit)
 $D511,3 Store HL in current isometric column vertical Y cursor (16-bit)
 $D514,3 Load A from vertical cliff wall stack counter

c $D51B Advance mini-tile Y coordinate by 4 pixels
D $D51B Adds 4 to #R$AF29.
 $D51B,3 Load HL from current isometric column vertical Y cursor (16-bit)
 $D522,3 Store HL in current isometric column vertical Y cursor (16-bit)

c $D526 Spawn projectile or explosion effect entity
D $D526 Appends a new projectile or explosion into #N$A000 at (#R$B012) and triggers weapon/explosion SFX.
 $D526,3 Load HL from current tail pointer of active entity table $A000 (16-bit)
 $D52A,3 Store A in general loop / height counter
 $D530,3 Request sound effect ID in A via #R$B060
 $D534,3 Point DE at active entity world X coordinate
 $D54F,3 Load A from general loop / height counter
 $D58F,4 Store DE in current tail pointer of active entity table $A000 (16-bit)
 $D593,3 Point HL at active dirty-rectangle / entity counter

b $D598 Weapon projectile sprite & velocity lookup table
D $D598 35 bytes mapping weapon tiers and firing angles to sprite pointers in #R$A403.

c $D5BB Main active entity update loop (KLP 2, enemy droids, AI & combat)
D $D5BB Walks #N$A000 handling player input, weapon firing, enemy AI, combat damage (#R$DE42), droid explosions (10-50 pts + SFX #N$11), and Grapple initiation (#R$C700).
N $D5BB Poll controls & Pause ('H'), reset the Z-sorted render list ($A320), and iterate through all active entities in $A000 (KLP 2, enemy droids, projectiles, explosions).
 $D5BB,3 Call #R$B6AA to poll controls and check Pause ('H') key
 $D5BE,3 Point HL at Z-sorted isometric sprite render list ($A320)
 $D5C1,3 Store HL in current tail pointer of $A320 Z-sorted render list (16-bit)
 $D5C6,3 Point HL at active droid and projectile entity table ($A000)
 $D5C9,3 Store HL in current entity record pointer in $A000 (16-bit)
 $D5CC,3 Store HL in saved entity record pointer in $A000 (16-bit)
 $D5DC,3 Load A from active dirty-rectangle / entity counter
 $D5E0,3 Store A in active dirty-rectangle / entity counter
 $D5E6,3 Point DE at active entity type ID ($7F=KLP 2, 1-32=enemy droid, >=$30=projectile)
 $D5EE,3 Store HL in current entity record pointer in $A000 (16-bit)
 $D5F1,3 Store A in active entity type ID ($7F=KLP 2, 1-32=enemy droid, >=$30=projectile)
 $D5FD,3 Load HL from master pointer to 34 droid component loadouts ($6C00)
 $D604,3 Point DE at inspected/defeated droid Drive component byte
 $D60A,3 Store A in staged entity droid class ID
 $D60D,3 Call #R$C300 to update entity 3D movement, ramp elevation and wall collision
 $D610,3 Point HL at active dirty-rectangle / entity counter
 $D613,3 Load A from active entity elevation Z
 $D617,3 Load A from physics collision result flag
 $D628,3 Store A in active entity elevation Z
 $D62B,3 Load A from active entity type ID ($7F=KLP 2, 1-32=enemy droid, >=$30=projectile)
 $D63B,3 Load A from active weapon/disruptor timer
 $D64A,3 Store A in active entity elevation Z
 $D64D,3 Call #R$C2AC to tick entity animation timer and select current sprite frame pointer
 $D650,3 Load A from active entity type ID ($7F=KLP 2, 1-32=enemy droid, >=$30=projectile)
 $D657,3 Load A from active entity animation timer (hi) / frame index (lo)
 $D65F,3 Load A from active entity facing / animation speed
 $D666,3 Load A from active viewport scroll / burnout state code
N $D66D KLP 2 Disruptor blast check ($B05C): if KLP 2 fired a Disruptor this frame, damage every visible enemy droid by (40 - class_id) * 2 UNLESS the enemy has Disruptor Shields (bit 6 = $40 of $AF85, Device byte $45).
 $D66D,3 Load A from active entity type ID ($7F=KLP 2, 1-32=enemy droid, >=$30=projectile)
 $D675,3 Check if KLP 2 fired a Disruptor flash this frame ($B05C != 0)
 $D67B,3 Check enemy droid's Device byte ($AF85) bit 6 ($40) = Disruptor Shields
 $D67E,2 Bit 6 set (Device $45 = Disruptor Shields) -> enemy is completely immune to KLP 2's Disruptor!
 $D682,3 Point HL at active entity facing / animation speed
 $D685,2 Unshielded enemy takes Disruptor damage = (40 - enemy_class_id) * 2 (stronger droids resist more)
 $D68A,3 Call #R$DE42 to saturating subtract C from (HL), clamping at 0 [combat damage]
 $D696,3 Load A from active entity animation timer (hi) / frame index (lo)
 $D69E,3 Call #R$DDDF to check 3D bounding-box collision against active entities in $A000
 $D6A4,3 Load A from active entity type ID ($7F=KLP 2, 1-32=enemy droid, >=$30=projectile)
 $D6AE,3 Load A from active entity type ID ($7F=KLP 2, 1-32=enemy droid, >=$30=projectile)
N $D6C4 Enemy AI firing logic: roll firing probability scaled by city ($AF0C) and enemy Power tier ($AF84). Weapon tier 5 (Disruptor) triggers a full-screen enemy Disruptor flash ($AF00 = 1); weapon tiers 1-4 fire aligned projectiles ($D526).
 $D6C4,3 Load A from active dirty-rectangle / entity counter
 $D6CC,3 Load A from global frame / animation counter
 $D6D4,3 Call #R$B5A3 to generate pseudo-random byte in A (ROM-seeded)
 $D6DA,3 Load A from current city index (0=Quazatron .. 7=IBMOS)
 $D6E1,3 Load A from inspected/defeated droid Power component byte
 $D6EF,3 Load A from inspected/defeated droid Chassis/Weapon byte
 $D6F7,2 Check if enemy weapon tier == 5 (Disruptor): if so, trigger full-screen enemy Disruptor flash ($AF00 = 1)
 $D6FD,3 Store A in enemy Disruptor flash state (0=none, 1=flash pending, 2=apply damage)
 $D703,3 Load A from KLP 2 weapon firing cooldown counter
 $D721,3 Load A from KLP 2 world Y coordinate
 $D725,3 Load A from active entity world Y coordinate
 $D731,3 Load A from KLP 2 world X coordinate
 $D735,3 Load A from active entity world X coordinate
 $D73D,3 Load A from inspected/defeated droid Chassis/Weapon byte
 $D744,3 Call #R$D526 to spawn projectile or explosion entity into active entity table ($B012)
 $D747,3 Point HL at KLP 2 weapon firing cooldown counter
 $D74C,3 Store A in active entity X velocity
 $D74F,3 Store A in active entity Y velocity
 $D757,3 Load A from active entity facing / animation speed
 $D75F,3 Store A in active entity facing / animation speed
N $D765 Droid-to-KLP 2 contact: if KLP 2 is in GRAPPLE mode ($AF68 != 0), enter the Grapple circuit-board duel ($C700). Otherwise resolve ramming collision combat using Chassis armour + Ram Thruster ($AF8A/$AF85 bit 4 = $10).
 $D765,3 Load A from grapple / mode-switch latch flag
 $D76B,3 Call #R$C700 to run Grapple circuit-board minigame
 $D76E,3 Call #R$C05A to blit offscreen isometric viewport ($8300) to screen ($4000) and update attributes
 $D771,3 Call #R$DE49 to clear fire/grapple latch ($AF68) and refresh HUD control mode
 $D774,3 Load A from KLP 2 current energy level (0-$3F)
 $D780,3 Request SFX #7 (menu click) via #R$B060
 $D785,3 Store A in KLP 2 weapon recharge / firing cooldown timer (ticked down by Power unit at $E33E)
N $D788 Ram Thruster collision combat: compare KLP 2's ram rating C = chassis_tier*2 + ($10 if KLP 2 has Ram Thruster $AF8A bit 4) against enemy's rating B = enemy_chassis_tier*2 + ($10 if enemy has Ram Thruster $AF85 bit 4). Higher rating wins, damaging and knocking back the loser!
 $D788,3 Compute KLP 2 base ram rating C = KLP 2 chassis_tier * 2 (0..14)
 $D791,3 Check KLP 2 Device byte ($AF8A) bit 4 ($10) = Ram Thruster (Device $16)
 $D794,2 If KLP 2 has Ram Thruster ($10), add +16 to KLP 2's ram rating C (16..30, beating any non-Ram droid!)
 $D798,3 Compute enemy droid base ram rating B = enemy chassis_tier * 2 (0..14)
 $D7A1,3 Check enemy droid Device byte ($AF85) bit 4 ($10) = Ram Thruster (Device $16)
 $D7A4,2 If enemy has Ram Thruster ($10), add +16 to enemy's ram rating B (16..30)
 $D7A8,1 Compare enemy rating B vs KLP 2 rating C: if C > B (carry set), KLP 2 wins collision ($D7E8)!
N $D7AC Enemy won collision (B >= C): deal (B - C) >> 2 damage to KLP 2's energy ($AF93) via $DE42 and impart knockback velocity.
 $D7AC,2 Enemy won collision: KLP 2 takes (B - C) >> 2 energy damage via $DE42
 $D7B0,3 Point HL at KLP 2 current energy level (0-$3F)
 $D7B3,3 Call #R$DE42 to saturating subtract C from (HL), clamping at 0 [combat damage]
 $D7B6,3 Point HL at active entity X velocity
 $D7B9,3 Point DE at KLP 2 Y velocity
N $D7E8 KLP 2 won collision (C > B, e.g. with Ram Thruster): deal full (C - B) hull damage to the enemy droid ($AF7E) via $DE42 and knock the enemy back!
 $D7E8,3 KLP 2 won collision (e.g. Ram Thruster advantage): enemy takes full (C - B) hull damage via $DE42
 $D7EE,3 Call #R$DE42 to saturating subtract C from (HL), clamping at 0 [combat damage]
 $D7F1,3 Point DE at active entity X velocity
 $D7F4,3 Point HL at KLP 2 Y velocity
 $D823,3 Load A from active entity X velocity
 $D837,3 Store A in active entity X velocity
 $D83B,3 Load A from active entity Y velocity
 $D84F,3 Store A in active entity Y velocity
N $D870 BUG (chain-explosion splash damage): enemy colliding with an explosion loads B = $28 (40) then executes SUB A ($D878), zeroing A instead of computing 40 - enemy_class — so splash damage subtracts 0!
 $D870,3 Point HL at active entity facing / animation speed
 $D873,3 Load A from active entity type ID ($7F=KLP 2, 1-32=enemy droid, >=$30=projectile)
 $D876,2 BUG: loads B = $28 (40) then executes SUB A ($D878), zeroing A instead of computing 40 - enemy_class!
 $D87D,3 Call #R$DE42 to saturating subtract C from (HL), clamping at 0 [combat damage]
N $D883 Projectile & explosion hit resolution: enemy shots ($30-$3F) hitting KLP 2 check Chassis + Laser Shields ($AF8A bit 5 = $20, BUGGED at $D8AF due to missing LD A,B!); shots hitting enemies deal (power - enemy_class)*4 + 48 damage ($D8B5); explosions ($80+) hitting enemies repeat the SUB A ($D8DF) zero-damage bug.
 $D887,3 Load projectile damage ($AF7E = weapon_tier * 8: 8/16/24/32) into B
 $D88C,2 Check whether projectile hit KLP 2 ($7F -> $D896), another projectile (>= $21 -> $D8EA), or an enemy ($D8B5)
 $D896,3 Load A from active entity type ID ($7F=KLP 2, 1-32=enemy droid, >=$30=projectile)
 $D899,2 Ignore KLP 2's own projectiles ($40-$4F) so KLP 2 cannot shoot itself
 $D89E,3 Compute KLP 2 armour C = chassis_tier * 4 (bits 4-6 of $AF88 >> 2, masked $1E -> 0..28)
 $D8A6,3 Check KLP 2 Device byte ($AF8A) bit 5 ($20) = Laser Shields (Device $24)
 $D8A9,2 A becomes $20 if Laser Shields fitted, or $00 if NOT fitted!
 $D8AD,2 Laser Shields fitted: halve projectile damage B (SRA B) — BUG: missing 'LD A,B' before SUB C at $D8AF!
 $D8AF,1 BUG: subtracts C from A ($00 or $20) instead of B! Without Laser Shields -> 0 dmg; WITH Laser Shields -> (32 - C) dmg!
 $D8B5,1 Projectile hit enemy droid: damage = (B - enemy_class) * 4 + 48 (if B >= enemy_class)
 $D8C4,3 Call #R$DE42 to saturating subtract C from (HL), clamping at 0 [combat damage]
 $D8C9,3 Request SFX #10 (disruptor weapon fire) via #R$B060
 $D8DD,2 BUG: explosion splash loads B = $28 then executes SUB A ($D8DF), zeroing A so blast deals 0 damage!
 $D8E4,3 Call #R$DE42 to saturating subtract C from (HL), clamping at 0 [combat damage]
N $D8F2 Destroy enemy droid ($AF7E == 0): transform entity into a 7-frame explosion ($A493, SFX #17), award Power-scaled score (10-80 pts), decrement remaining level droids at $8078, and award 500 bonus pts if level cleared.
 $D8F2,3 Load A from active entity elevation Z
 $D8F9,3 Load A from active entity type ID ($7F=KLP 2, 1-32=enemy droid, >=$30=projectile)
 $D903,3 Store A in active entity type ID ($7F=KLP 2, 1-32=enemy droid, >=$30=projectile)
 $D907,3 Store A in active entity X velocity
 $D90A,3 Store A in active entity Y velocity
 $D90D,3 Store A in staged entity droid class ID
 $D912,3 Store A in active entity animation timer (hi) / frame index (lo)
 $D917,3 Store A in active entity facing / animation speed
 $D91C,3 Store A in active entity animation frame count
 $D91F,3 Point HL at 7-frame droid explosion sprite pointer sub-table ($A493)
 $D922,3 Store HL in active entity sprite table pointer (16-bit)
 $D927,3 Request SFX #17 (procedural white-noise explosion) via #R$B060
 $D92D,3 Load A from active entity type ID ($7F=KLP 2, 1-32=enemy droid, >=$30=projectile)
 $D93C,3 Point HL at active weapon/disruptor timer
 $D944,3 Store A in staged entity droid class ID
 $D947,3 Load A from active entity elevation Z
 $D94E,3 Load A from active weapon/device HUD indicator selector
 $D956,3 Store A in active weapon/device HUD indicator selector
 $D959,3 Load A from inspected/defeated droid Power component byte
 $D967,3 Load HL from pending bonus points waiting to tick into score (16-bit)
 $D96B,3 Store HL in pending bonus points waiting to tick into score (16-bit)
 $D96E,3 Call #R$DE57 to map weapon/device selector ($B005) to HUD indicator byte
 $D971,3 Point HL at remaining active droid counts per level (8 bytes, levels 0-7)
 $D974,3 Load A from current city level (0-7)
 $D981,3 Load HL from pending bonus points waiting to tick into score (16-bit)
 $D985,3 Store HL in pending bonus points waiting to tick into score (16-bit)
 $D98A,3 Store A in active level playfield attribute byte
 $D98D,3 Store A in active level void/border attribute byte
 $D992,3 Request SFX #12 (collision thud) via #R$B060
 $D995,3 Call #R$B77D to tick pending bonus points ($B05A) into 6-digit BCD score
 $D99A,3 Call #R$C05A to blit offscreen isometric viewport ($8300) to screen ($4000) and update attributes
 $D99F,3 Point HL at KLP 2 weapon firing cooldown counter
 $D9A3,3 Load A from active entity elevation Z
 $D9AB,3 Store A in active entity type ID ($7F=KLP 2, 1-32=enemy droid, >=$30=projectile)
 $D9AE,3 Load HL from blank 1-byte dummy sprite pointer ($A42B)
 $D9B1,3 Store HL in staged entity sprite bitmap pointer (16-bit)
 $D9B5,3 Store A in staged entity droid class ID
 $D9B8,3 Call #R$C265 to insert 8-byte sprite record ($AFB6) into Z-sorted render list ($A320)
 $D9BB,4 Load DE from saved entity record pointer in $A000 (16-bit)
 $D9BF,3 Point HL at active entity type ID ($7F=KLP 2, 1-32=enemy droid, >=$30=projectile)
 $D9C7,4 Store DE in saved entity record pointer in $A000 (16-bit)
 $D9CB,3 Load HL from current entity record pointer in $A000 (16-bit)
 $D9D1,3 Load HL from saved entity record pointer in $A000 (16-bit)
 $D9D6,3 Store HL in current tail pointer of active entity table $A000 (16-bit)
 $D9D9,3 Load A from active viewport scroll / burnout state code
 $D9E1,3 Point HL at KLP 2 entity type marker ($7F)
 $D9E4,3 Point DE at active entity type ID ($7F=KLP 2, 1-32=enemy droid, >=$30=projectile)
 $D9EC,3 Point HL at KLP 2 installed Drive byte (hi nibble = tier 0-7)
 $D9EF,3 Point DE at inspected/defeated droid Drive component byte
 $D9F7,3 Call #R$C300 to update entity 3D movement, ramp elevation and wall collision
 $D9FA,3 Load A from active entity ramp/knockback state
 $DA00,3 Load A from signed horizontal input delta (-1, 0, +1)
 $DA04,3 Load A from signed vertical input delta (-1, 0, +1)
 $DA43,3 Store A in KLP 2 mode-switch / fire debounce counter
 $DA46,3 Load A from fire-held / grapple-engaged flag
 $DA53,3 Store A in KLP 2 mode-switch / fire debounce counter
 $DA57,3 Load A from global frame / animation counter
 $DA5E,3 Load A from KLP 2 current facing direction (0-7)
 $DA62,3 Load A from KLP 2 current facing direction (0-7)
 $DA65,3 Store A in KLP 2 target facing direction (0-7)
 $DA7A,3 Store A in KLP 2 current facing direction (0-7)
 $DA7D,3 Load A from KLP 2 current facing direction (0-7)
 $DA88,3 Point HL at entity/droid/weapon/explosion sprite pointer table ($A403)
 $DA8D,3 Store HL in KLP 2 auxiliary sprite pointer (16-bit)
 $DA90,2 Jump to #R$DA9A (update KLP 2 turret orientation and weapon sprite)

b $DA92 Facing angle remapping table
D $DA92 8-byte direction-to-sprite-angle lookup table.

c $DA9A Update KLP 2 turret orientation and weapon animation
D $DA9A Selects KLP 2's chassis/turret sprite from #N$A413/#N$A42B based on installed weapon and facing.
 $DA9A,3 Load A from KLP 2 current facing direction (0-7)
 $DAA0,3 Point HL at KLP 2 eyes/face expression sprite sub-table ($A413, 5 frames)
 $DAA3,3 Load A from KLP 2 movement/collision status flag
 $DAAD,3 Store A in KLP 2 movement/collision status flag
 $DABA,3 Point HL at blank 1-byte dummy sprite pointer ($A42B)
 $DABD,3 Load A from KLP 2 X velocity
 $DAC4,3 Store A in KLP 2 movement/collision status flag
 $DAC7,3 Store HL in KLP 2 turret overlay sprite pointer (16-bit)
 $DACA,3 Load A from map tile byte currently beneath KLP 2
 $DAD3,3 Load A from signed horizontal input delta (-1, 0, +1)
 $DAD7,3 Load A from signed vertical input delta (-1, 0, +1)
 $DADD,3 Load A from KLP 2 visual turn/angle counter
 $DAE8,3 Store A in KLP 2 turret sprite index
 $DAEC,3 Store A in KLP 2 weapon recoil / turret state
 $DAEF,3 Store A in KLP 2 turret animation flag
 $DAF4,3 Load A from KLP 2 visual turn/angle counter
 $DAFC,3 Store A in KLP 2 visual turn/angle counter
 $DB01,3 Load A from KLP 2 weapon recoil / turret state
 $DB07,3 Load A from KLP 2 target facing direction (0-7)
 $DB0B,3 Load A from KLP 2 current facing direction (0-7)
 $DB0F,2 If non-zero, jump to #R$DB8C (draw Z-sorted sprites ($A320), shadows and stamped droid designations)
 $DB11,3 Call #R$B5A3 to generate pseudo-random byte in A (ROM-seeded)
 $DB15,3 Load A from KLP 2 turret animation flag
 $DB19,2 If zero, jump to #R$DB55 (select random turret spark / thruster animation frame)
 $DB28,3 Point HL at blank 1-byte dummy sprite pointer ($A42B)
 $DB2F,3 Store A in KLP 2 weapon recoil / turret state
 $DB32,3 Load A from KLP 2 weapon recoil / turret state
 $DB36,3 Load A from KLP 2 turret animation flag
 $DB3C,3 Store A in KLP 2 turret animation flag
 $DB42,3 Store A in KLP 2 weapon recoil / turret state
 $DB45,3 Store A in KLP 2 turret sprite index

b $DB4D Turret / antenna sprite index table
D $DB4D 8 bytes mapping facing angles to turret overlay sprites.

c $DB55 Select random turret spark / thruster frame
D $DB55 Picks a thruster/spark animation index from #R$DB73.
 $DB55,3 Load A from KLP 2 turret sprite index
 $DB5C,3 Call #R$B5A3 to generate pseudo-random byte in A (ROM-seeded)
 $DB65,3 Store A in KLP 2 turret sprite index
 $DB6A,2 If zero, jump to #R$DB79 (select hover/pulse animation frame from frame counter ($AF08))

b $DB73 Thruster animation index table
D $DB73 6 bytes of sprite indices for #R$DB55.

c $DB79 Select pulse / hover animation frame
D $DB79 Picks a hover/pulse frame index from #R$DB88 using #R$AF08.
 $DB79,3 Load A from global frame / animation counter
 $DB80,3 Store A in KLP 2 turret sprite index

b $DB88 Hover animation index table
D $DB88 4 bytes of sprite indices for #R$DB79.

c $DB8C Render all Z-sorted sprites, droid designations and hover shadows
D $DB8C Walks #N$A320, saves backgrounds (#R$C20D), queues dirty rects (#N$A2D1), plots shadows and sprites (#R$B07D), and stamps 2-char enemy droid designations (#R$6BBE + #R$6DF9).
 $DB94,3 Point HL at entity/droid/weapon/explosion sprite pointer table ($A403)
 $DB9A,3 Store HL in KLP 2 chassis sprite pointer (16-bit)
 $DB9D,3 Point HL at KLP 2 spinning hat / radar dome sprite sub-table ($A4A9, 2 stored + 2 mirrored frames)
 $DBA0,3 Store HL in active entity sprite table pointer (16-bit)
 $DBA5,3 Store A in active entity animation frame count
 $DBA8,3 Call #R$C2AC to tick entity animation timer and select current sprite frame pointer
 $DBAB,3 Load HL from staged entity sprite bitmap pointer (16-bit)
 $DBAE,3 Store HL in KLP 2 thruster/antenna sprite pointer (16-bit)
 $DBB1,3 Load A from KLP 2 current facing direction (0-7)
 $DBB7,3 Load A from KLP 2 movement/collision status flag
 $DBBD,3 Point HL at blank 1-byte dummy sprite pointer ($A42B)
 $DBC2,3 Load A from active entity facing / animation speed
 $DBD1,3 Point HL at KLP 2 power-indicating smile/mouth sprite sub-table ($A4A1, 4 frames)
 $DBD8,3 Point HL at active entity type ID ($7F=KLP 2, 1-32=enemy droid, >=$30=projectile)
 $DBDB,3 Point DE at KLP 2 entity type marker ($7F)
 $DBE3,3 Load A from projected sprite screen X (16-bit)
 $DBE6,3 Store A in KLP 2 screen X coordinate
 $DBE9,3 Load A from projected sprite screen Y
 $DBEC,3 Store A in KLP 2 screen Y coordinate
 $DBEF,3 Load A from physics collision result flag
 $DBF6,3 Store A in physics collision result flag
 $DBF9,3 Call #R$C265 to insert 8-byte sprite record ($AFB6) into Z-sorted render list ($A320)
 $DBFC,3 Point HL at global frame / animation counter
 $DC05,3 Point HL at active weapon/device HUD indicator selector
 $DC1A,3 Load HL from pending bonus points waiting to tick into score (16-bit)
 $DC1E,3 Store HL in pending bonus points waiting to tick into score (16-bit)
 $DC21,3 Call #R$DE57 to map weapon/device selector ($B005) to HUD indicator byte
 $DC24,3 Point HL at Grapple circuit-board / terminal scratch workspace ($E700)
 $DC27,3 Store HL in current pointer into $A2D1 dirty-rect queue (16-bit)
 $DC2A,3 Point HL at Z-sorted isometric sprite render list ($A320)
 $DC2D,3 Load A from active dirty-rectangle / entity counter
 $DC34,3 Store A in remaining dirty rectangles to blit
 $DC37,3 Point DE at 8-byte Z-sorted sprite staging record (depth key at $AFB6)
 $DC3F,3 Store HL in current entity record pointer in $A000 (16-bit)
 $DC42,3 Load HL from current pointer into $A2D1 dirty-rect queue (16-bit)
 $DC45,3 Store HL in offscreen target buffer address (16-bit)
 $DC48,3 Load A from physics collision result flag
 $DC60,3 Store HL in current pointer into $A2D1 dirty-rect queue (16-bit)
 $DC63,3 Store A in sprite/buffer height in pixel rows
 $DC67,3 Store A in sprite vertical clip limit (height - 1)
 $DC6A,3 Load A from physics collision result flag
 $DC75,3 Load A from projected sprite screen Y
 $DC79,3 Store A in blitter destination pixel Y (0-151)
 $DC7C,3 Load HL from projected sprite screen X (16-bit)
 $DC8C,3 Load A from physics collision result flag
 $DC95,3 Store A in blitter destination screen column (0-31)
 $DC98,3 Load A from remaining dirty rectangles to blit
 $DC9C,3 Point HL at dirty-rectangle screen blit queue ($A2D1)
 $DCA8,3 Point HL at offscreen target buffer address (16-bit)
 $DCB0,3 Call #R$C20D to save background pixels behind entity sprite before drawing
 $DCB3,3 Point HL at Z-sorted isometric sprite render list ($A320)
 $DCB6,3 Load A from active dirty-rectangle / entity counter
 $DCBE,3 Store A in entity render flag / droid class scratch
 $DCC6,3 Load A from blitter destination pixel Y (0-151)
 $DCCC,3 Store A in sprite blitter base Y pixel offset
 $DCD4,3 Store HL in Z-sort insertion scratch pointer (16-bit)
 $DCD7,3 Load A from blitter destination screen column (0-31)
 $DCE5,3 Store HL in sprite blitter base X pixel offset (16-bit)
 $DCE8,3 Load A from entity render flag / droid class scratch
 $DCEF,3 Load HL from KLP 2 auxiliary sprite pointer (16-bit)
 $DCF6,3 Call #R$B07D to plot strip-encoded sprite into offscreen buffer
 $DD00,3 Call #R$B07D to plot strip-encoded sprite into offscreen buffer
 $DD03,3 Load HL from KLP 2 chassis sprite pointer (16-bit)
 $DD0A,3 Call #R$B07D to plot strip-encoded sprite into offscreen buffer
 $DD0D,3 Load HL from KLP 2 thruster/antenna sprite pointer (16-bit)
 $DD10,3 Load A from sprite blitter base Y pixel offset
 $DD14,3 Load A from KLP 2 visual turn/angle counter
 $DD18,3 Store A in sprite blitter base Y pixel offset
 $DD1B,3 Call #R$B07D to plot strip-encoded sprite into offscreen buffer
 $DD1E,3 Load HL from KLP 2 turret overlay sprite pointer (16-bit)
 $DD24,3 Load A from KLP 2 visual turn/angle counter
 $DD28,3 Load A from sprite blitter base Y pixel offset
 $DD2C,3 Store A in sprite blitter base Y pixel offset
 $DD31,3 Call #R$B07D to plot strip-encoded sprite into offscreen buffer
 $DD34,3 Load HL from Z-sort insertion scratch pointer (16-bit)
 $DD39,3 Store HL in Z-sort insertion scratch pointer (16-bit)
 $DD41,3 Load HL from master pointer to 33 droid designations ($6BBE)
 $DD52,3 Call #R$DD9E to compute font bitmap address ($6DF9 + L * 8)
 $DD5C,3 Call #R$DD9E to compute font bitmap address ($6DF9 + L * 8)
 $DD62,3 Call #R$B07D to plot strip-encoded sprite into offscreen buffer
 $DD65,3 Load HL from Z-sort insertion scratch pointer (16-bit)
 $DD6F,3 Load HL from current entity record pointer in $A000 (16-bit)
 $DD72,3 Load A from remaining dirty rectangles to blit
 $DD79,3 Call #R$B77D to tick pending bonus points ($B05A) into 6-digit BCD score
 $DD7C,3 Load A from active dirty-rectangle / entity counter
 $DD93,3 Load A from active viewport scroll / burnout state code
 $DD9A,3 Call #R$C05A to blit offscreen isometric viewport ($8300) to screen ($4000) and update attributes

c $DD9E Multiply glyph code L by 8 and add font base ($6DF9)
D $DD9E Computes bitmap address in #R$6DF9 for a mini-font glyph stamped onto an enemy droid.
 $DDA3,4 Load BC from master pointer to 184-glyph custom font ($6DF9)

b $DDAE Sprite renderer local scratch and mask tables
D $DDAE 49 bytes of local variables and bitmask tables for #R$DB8C.

c $DDDF Check entity-to-entity bounding-box collision
D $DDDF Tests active entity (#R$AF77-#R$AF79) against every other entity in #N$A000 for 3D proximity collision.
 $DDDF,3 Point HL at active droid and projectile entity table ($A000)
 $DDE4,3 Load A from active entity world X coordinate
 $DDE9,3 Load A from active entity world Y coordinate
 $DDEE,3 Load A from active entity elevation Z
 $DDF8,3 Store A in general loop / height counter
 $DE09,3 Store A in general loop / height counter
 $DE0C,3 Point HL at KLP 2 entity type marker ($7F)
 $DE38,3 Load A from general loop / height counter

b $DE40 Collision result flags
D $DE40 2 bytes storing collision hit flags between #R$DDDF and #R$D5BB.

c $DE42 Saturating subtract C from (HL) [copy 1]
D $DE42 Subtracts C from (HL), clamping at 0. Used for combat/collision damage; identical to #R$E6BE.
R $DE42 HL Pointer to byte variable
R $DE42 C Amount to subtract

c $DE49 Reset fire/grapple latch and refresh HUD mode
D $DE49 Clears #R$AF68 and refreshes the HUD control mode bar via #R$B616.
 $DE4A,3 Store A in grapple / mode-switch latch flag
 $DE4D,3 Call #R$B616 to refresh active HUD control mode label (MOBILE/WEAPON/GRAPPLE)

c $DE57 Map weapon/device selector into HUD icon index
D $DE57 Translates #R$B005 via the 4-byte table at #R$DE6C.
 $DE57,3 Load A from active weapon/device HUD indicator selector

b $DE6C HUD indicator lookup table
D $DE6C 4 bytes ($20, $30, $18, $97) used by #R$DE57.

c $DE70 Main game entry point, IM2 setup, city/level init & main game loop
D $DE70 Primary entry point (PC = #N$DE70). Installs IM 2 (#R$BD2D), runs Control Selection (#R$B926) and Title screen, spawns 8x12 procedural droids in #N$A1B0, renders the isometric level (#R$BE38), and executes the main gameplay and smooth-scrolling loop.
N $DE70 Install the IM 2 interrupt handler (writing 'JP $BD2D' at $E6E6 and filling $9C00-$9D00 with $E6), then display the Control Selection menu and Title/High-Score screen.
 $DE70,3 Point HL at IM2 vector jump target ($E6E6)
 $DE73,2 Write opcode $C3 (JP) at $E6E6 (overwriting orphaned dead code!)
 $DE76,3 Load IM2 sound/interrupt handler address (#R$BD2D) into DE
 $DE7F,2 Set interrupt vector page register I = $9C
 $DE81,2 Switch Z80 to Interrupt Mode 2 (vectors via I=$9C -> $E6E6 -> #R$BD2D)
 $DE83,3 Fill 257-byte IM2 vector table ($9C00-$9D00) with $E6 -> vectors to $E6E6
 $DE91,3 Call #R$B926 to display and run Control Selection menu
 $DE94,3 Call #R$B8FB to draw blank framed screen with QUAZATRON title logo
 $DE9A,3 Call #R$B5BC to paint attribute rectangles from list at HL
 $DEA0,3 Call #R$B297 to batch-print list of positioned strings/sentences at HL
 $DEA9,3 Call #R$B1FB to print custom-encoded string at DE (saving line start)
 $DEAD,3 Point HL at high score initials string ('SRT   ')
 $DEB0,3 Call #R$B1FB to print custom-encoded string at DE (saving line start)
 $DEB5,3 Call #R$B6E9 to play beeper music / jingle A (0-5=jingles, 6=title theme at $EC00; Fire skips) [tune #6: Title screen theme ($EC00)]
 $DEB8,3 Call #R$B87C to initialise red bottom HUD panel and reset score to 000000
N $DEBB Initialise a new game: reset KLP 2 to starting components ($E67C), set City 0 (QUAZATRON), and display the transport banner.
 $DEBB,3 Call #R$E67C to reset KLP 2 to starting components ($6C00) and full energy capacity
 $DEBE,1 Start new game at City 0 (QUAZATRON)
 $DEBF,3 Store A in current city index (0=Quazatron .. 7=IBMOS)
 $DEC2,3 Call #R$B8FB to draw blank framed screen with QUAZATRON title logo
 $DECA,3 Call #R$B265 to print word-indexed sentence from $73B9 at DE ("PREPARE TO TRANSPORT TO / THE CITY OF")
 $DECD,3 Load A from current city index (0=Quazatron .. 7=IBMOS)
 $DED2,3 Call #R$B1ED to look up word in $77C0 dictionary
 $DED5,3 Call #R$B1FB to print custom-encoded string at DE (saving line start)
 $DED9,3 Call #R$B6E9 to play beeper music / jingle A (0-5=jingles, 6=title theme at $EC00; Fire skips) [tune #0: Grapple start / New city ($B750)]
 $DEDC,3 Point HL at sprite scratchpad buffer ($A180)
 $DEE4,3 Store HL in sprite save-buffer allocation pointer (16-bit)
 $DEE9,3 Store A in KLP 2 current energy level (0-$3F)
 $DEEE,3 Store A in KLP 2 level spawn camera X
 $DEF1,3 Store A in KLP 2 level spawn camera Y
 $DEF6,3 Store A in KLP 2 level spawn world Y
 $DEFB,3 Store A in KLP 2 level spawn world X
 $DEFE,3 Call #R$B5A3 to generate pseudo-random byte in A (ROM-seeded)
 $DF03,3 Store A in current city level (0-7)
 $DF06,3 Point HL at blank 1-byte dummy sprite pointer ($A42B)
 $DF09,3 Store HL in KLP 2 chassis sprite pointer (16-bit)
 $DF0C,3 Point HL at entity/droid/weapon/explosion sprite pointer table ($A403)
 $DF0F,3 Store HL in active sprite pointer table ($9603 tiles or $A403 sprites)
 $DF14,3 Store A in active entity animation timer (hi) / frame index (lo)
 $DF19,3 Call #R$B4F1 to look up sprite pointer A in active table ($AFC2) (sprite #2)
 $DF1E,3 Call #R$B4F1 to look up sprite pointer A in active table ($AFC2) (sprite #51)
 $DF23,3 Call #R$B4F1 to look up sprite pointer A in active table ($AFC2) (sprite #59)
 $DF28,3 Call #R$B4F1 to look up sprite pointer A in active table ($AFC2) (sprite #84)
N $DF2B Procedurally populate all 8 levels in the $A1B0 droid roster (12 enemy droids per level, scaling class difficulty by level and city).
 $DF2B,3 Scale max enemy droid class by current city ($AF0C * 4 + 6)
 $DF33,3 Point DE at 8-level droid roster ($A1B0, 36 bytes/level)
 $DF41,3 Call #R$B5A3 to generate pseudo-random byte in A (ROM-seeded)
 $DF49,3 Call #R$E6C5 to generate random grid-aligned spawn coordinates for a level droid
 $DF55,3 Call #R$B5A3 to generate pseudo-random byte in A (ROM-seeded)
 $DF64,3 Call #R$E6C5 to generate random grid-aligned spawn coordinates for a level droid
 $DF6C,3 Initialise all 8 levels to 12 remaining droids ($0C) at $8078-$807F
N $DF76 Enter the active level ($AF0B): calculate wall texture style ($B008), level map pointer ($AFB4), colour palette ($B044-$B045), spawn KLP 2 and level droids, and render the initial isometric viewport ($BE38).
 $DF76,3 Compute per-level wall texture style ((city + level) & 3) * 8 + 2
 $DF7A,3 Load A from current city index (0=Quazatron .. 7=IBMOS)
 $DF85,3 Store A in active level isometric wall texture base (2, 10, 18 or 26)
 $DF88,3 Load HL from master pointer to 8 city level maps ($61C5)
 $DF8E,3 Store HL in pointer to active 256-byte level map ($61C5 + lvl*256)
 $DF93,3 Load A from KLP 2 level spawn world Y
 $DF96,3 Store A in KLP 2 world Y coordinate
 $DF9C,3 Load A from KLP 2 level spawn world X
 $DF9F,3 Store A in KLP 2 world X coordinate
 $DFAF,3 Store A in KLP 2 world elevation Z
 $DFB7,3 Load A from KLP 2 level spawn camera X
 $DFBC,3 Store A in viewport camera origin X (half-tiles)
 $DFBF,3 Load A from KLP 2 level spawn camera Y
 $DFC4,3 Store A in viewport camera origin Y (half-tiles)
 $DFC7,3 Call #R$E69F to project isometric map offsets (B, C) to screen pixel offsets ($AF25, $AF27)
 $DFCC,3 Store A in KLP 2 visual turn/angle counter
 $DFD0,3 Store A in KLP 2 Disruptor flash active flag (1 = damage all unshielded enemies on screen)
 $DFD3,3 Store A in KLP 2 weapon recharge / firing cooldown timer (ticked down by Power unit at $E33E)
 $DFD6,3 Store A in enemy Disruptor flash state (0=none, 1=flash pending, 2=apply damage)
 $DFD9,3 Store A in active weapon/device HUD indicator selector
 $DFDC,3 Store A in KLP 2 movement/collision status flag
 $DFDF,3 Store A in KLP 2 X velocity
 $DFE2,3 Store A in KLP 2 Y velocity
 $DFE5,3 Store A in KLP 2 facing / movement state
 $DFE8,3 Store A in fire-held / grapple-engaged flag
 $DFEB,3 Store A in KLP 2 turret animation flag
 $DFEE,3 Store A in KLP 2 weapon recoil / turret state
 $DFF1,3 Store A in KLP 2 current facing direction (0-7)
 $DFF4,3 Store A in KLP 2 target facing direction (0-7)
 $DFF7,3 Store A in KLP 2 weapon firing cooldown counter
 $DFFA,3 Store A in active weapon/disruptor timer
 $DFFD,3 Store A in active dirty-rectangle / entity counter
 $E000,3 Store A in active viewport scroll / burnout state code
 $E003,3 Call #R$DE49 to clear fire/grapple latch ($AF68) and refresh HUD control mode
 $E006,3 Point HL at 32-column terrain/void vertical attribute boundary buffer
 $E013,3 Point HL at full/scroll viewport parameter template table ($AF36-$AF67)
 $E016,3 Point DE at remaining isometric scroll steps
 $E01E,3 Point HL at 32-column terrain/void vertical attribute boundary buffer
 $E028,3 Select level colour palette pair from $B014 indexed by (level - city) & 7
 $E02C,3 Load A from current city level (0-7)
 $E036,3 Point HL at 8 level colour attribute pairs (void attr, playfield attr)
 $E03B,3 Store A in active level void/border attribute byte
 $E040,3 Store A in active level playfield attribute byte
 $E043,3 Call #R$BE38 to render full 3D isometric city viewport into offscreen buffer ($8080)
 $E046,3 Point HL at entity/droid/weapon/explosion sprite pointer table ($A403)
 $E049,3 Store HL in active sprite pointer table ($9603 tiles or $A403 sprites)
 $E04E,3 Call #R$B4F1 to look up sprite pointer A in active table ($AFC2) (sprite #43)
 $E051,3 Store HL in active entity sprite table pointer (16-bit)
 $E054,3 Load A from current city level (0-7)
 $E057,3 Call #R$E690 to compute level droid roster pointer ($A1B0 + A * 36)
 $E05C,3 Point DE at active droid and projectile entity table ($A000)
 $E05F,3 Store A in general loop / height counter
 $E067,3 Store A in active entity type ID ($7F=KLP 2, 1-32=enemy droid, >=$30=projectile)
 $E082,3 Store HL in saved entity record pointer in $A000 (16-bit)
 $E08A,3 Load HL from pointer to active 256-byte level map ($61C5 + lvl*256)
 $E0A0,3 Load HL from active entity sprite table pointer (16-bit)
 $E0AC,3 Point HL at active dirty-rectangle / entity counter
 $E0B0,3 Load HL from saved entity record pointer in $A000 (16-bit)
 $E0B3,3 Load A from general loop / height counter
 $E0BC,4 Store DE in current tail pointer of active entity table $A000 (16-bit)
 $E0C0,3 Load A from active dirty-rectangle / entity counter
 $E0C8,3 Store A in active level playfield attribute byte
 $E0CB,3 Store A in active level void/border attribute byte
 $E0CE,3 Call #R$C05A to blit offscreen isometric viewport ($8300) to screen ($4000) and update attributes
 $E0D1,3 Point HL at entity/droid/weapon/explosion sprite pointer table ($A403)
 $E0D4,3 Store HL in active sprite pointer table ($9603 tiles or $A403 sprites)
 $E0D9,3 Store A in active dirty-rectangle / entity counter
N $E0DC Main per-frame gameplay loop: update all entities ($D5BB), flush dirty rectangles ($E656), trigger ambient hum SFX, and perform smooth 4-way isometric viewport scrolling when KLP 2 nears an edge.
 $E0DC,3 Call #R$D5BB to update all active entities (KLP 2, enemy droids, AI, weapons & combat)
 $E0DF,3 Call #R$E656 to flush dirty-rectangle blit queue ($A2D1) to screen RAM
 $E0E2,3 Load A from global frame / animation counter
 $E0E9,3 Load A from currently playing sound effect ID (0 = silent)
 $E0F1,3 Request SFX #1 (ambient hum tick) via #R$B060
 $E0F4,3 Check remaining scroll steps ($AF2C); scroll linear backbuffer $8300-$95FF if active
 $E0FC,3 Store A in remaining isometric scroll steps
 $E0FF,3 Load A from active viewport scroll / burnout state code
 $E120,3 Point DE at linear offscreen isometric viewport backbuffer ($8300-$95FF)
 $E12F,3 Point DE at linear offscreen isometric viewport backbuffer ($8300-$95FF)
 $E13A,3 Point DE at 32-column terrain/void vertical attribute boundary buffer
 $E164,3 Point HL at 32-column terrain/void vertical attribute boundary buffer
 $E18E,3 Load A from scroll step camera delta X
 $E192,3 Load A from viewport camera origin X (half-tiles)
 $E196,3 Store A in viewport camera origin X (half-tiles)
 $E19A,3 Load A from scroll step camera delta Y
 $E19E,3 Load A from viewport camera origin Y (half-tiles)
 $E1A2,3 Store A in viewport camera origin Y (half-tiles)
 $E1A6,3 Call #R$E69F to project isometric map offsets (B, C) to screen pixel offsets ($AF25, $AF27)
 $E1A9,3 Call #R$BE38 to render full 3D isometric city viewport into offscreen buffer ($8080)
 $E1B0,3 Store A in active viewport scroll / burnout state code
 $E1B3,3 Load A from KLP 2 screen X coordinate
 $E1C6,3 Load A from KLP 2 screen Y coordinate
 $E1DA,3 Store A in active viewport scroll / burnout state code
 $E1DD,3 Point HL at full/scroll viewport parameter template table ($AF36-$AF67)
 $E1E1,3 Point DE at remaining isometric scroll steps
 $E1EC,3 Load A from KLP 2 Disruptor flash active flag (1 = damage all unshielded enemies on screen)
 $E1F2,3 Call #R$C05A to blit offscreen isometric viewport ($8300) to screen ($4000) and update attributes
 $E1F6,3 Store A in KLP 2 Disruptor flash active flag (1 = damage all unshielded enemies on screen)
 $E1F9,3 Load A from grapple / mode-switch latch flag
 $E201,3 Store A in fire-held / grapple-engaged flag
 $E204,3 Load A from global frame / animation counter
 $E20D,3 Request SFX #8 (interface/component beep) via #R$B060
 $E210,3 Load A from edge-triggered Fire button flag (1 = pressed this frame)
 $E217,3 Call #R$DE49 to clear fire/grapple latch ($AF68) and refresh HUD control mode
 $E21D,3 Select I/O port $FBFE (keys Q, W, E, R, T)
 $E220,2 Read keys Q, W, E, R, T
 $E225,3 Load A from HUD mode-toggle key debounce flag
 $E235,3 Load A from active HUD control mode (0=MOBILE, 1=WEAPON, 2=GRAPPLE)
 $E23A,3 Store A in active HUD control mode (0=MOBILE, 1=WEAPON, 2=GRAPPLE)
 $E23D,3 Call #R$B616 to refresh active HUD control mode label (MOBILE/WEAPON/GRAPPLE)
 $E242,3 Store A in HUD mode-toggle key debounce flag
 $E245,3 Load A from KLP 2 mode-switch / fire debounce counter
 $E24C,3 Load A from fire-held / grapple-engaged flag
 $E257,3 Store A in fire-held / grapple-engaged flag
 $E25B,3 Load A from previous-frame fire button state (for edge detection)
 $E261,3 Load A from active HUD control mode (0=MOBILE, 1=WEAPON, 2=GRAPPLE)
 $E26F,3 Load A from map tile byte currently beneath KLP 2
 $E276,2 If zero, jump to #R$E2E6 (handle tile interactions (lifts, terminals, rechargers), energy drain & game over)
 $E280,3 Load A from KLP 2 mode-switch / fire debounce counter
 $E28A,3 Load A from KLP 2 weapon recharge / firing cooldown timer (ticked down by Power unit at $E33E)
 $E291,3 Load A from KLP 2 installed Chassis (hi) & Weapon (lo) byte
 $E296,2 Weapon tier 5 (Disruptor): set KLP 2 Disruptor blast flag ($B05C = 1), flash screen white ($0F), cooldown $80
 $E29C,3 Store A in KLP 2 Disruptor flash active flag (1 = damage all unshielded enemies on screen)
 $E2A1,3 Store A in KLP 2 weapon recharge / firing cooldown timer (ticked down by Power unit at $E33E)
 $E2A6,3 Call #R$B2E7 to fill top 19 viewport attribute rows with A
 $E2AB,3 Request SFX #6 (grapple node capture / flash) via #R$B060
 $E2B0,3 Load A from active weapon/disruptor timer
 $E2B8,3 Store A in active weapon/disruptor timer
 $E2BD,3 Store A in KLP 2 weapon recharge / firing cooldown timer (ticked down by Power unit at $E33E)
 $E2C9,3 Load A from KLP 2 installed Chassis (hi) & Weapon (lo) byte
 $E2D0,3 Call #R$D526 to spawn projectile or explosion entity into active entity table ($B012)

b $E2D6 8-direction isometric scroll/firing offset table
D $E2D6 16 bytes storing eight signed (dX, dY) pairs.

c $E2E6 In-game tile interaction, energy management, level/city clear & Game Over
D $E2E6 Handles Lift (#R$D356), Terminal (#R$CFB8), and Energy Recharger (feature 6) tiles, passive power drain and overload burnout (#R$E6BE), HUD energy bar, level droid saving, 2,000-pt City Completion, and Game Over / High Score initials entry.
N $E2E6 Check tile beneath KLP 2 for Lift pad ($D356), Computer Terminal ($CFB8), or Energy Recharger pad (feature 6, restoring $AF93 up to $AFA9).
 $E2E6,3 Call #R$D356 to run Inter-level Lift controller and level transfer
 $E2E9,3 Load A from level number saved before entering lift schematic
 $E2ED,3 Load A from current city level (0-7)
 $E2F4,3 Call #R$C05A to blit offscreen isometric viewport ($8300) to screen ($4000) and update attributes
 $E2FC,3 Store A in grapple / mode-switch latch flag
 $E307,3 Call #R$B5EE to display status word A in bottom-left HUD bar ("GRAPPLE")
 $E30C,3 Call #R$CFB8 to enter Computer Terminal & Droid Data Display encyclopedia
 $E311,3 Load A from map tile byte currently beneath KLP 2
 $E317,2 Check if standing on an Energy Recharger pad (feature 6)
 $E320,3 Load A from KLP 2 world elevation Z
 $E328,3 Load A from KLP 2 maximum energy capacity (decays if overloaded)
 $E32C,3 Load A from KLP 2 current energy level (0-$3F)
 $E332,1 Increment KLP 2 energy ($AF93) up to max capacity ($AFA9)
 $E336,3 Store A in KLP 2 current energy level (0-$3F)
 $E33B,3 Request SFX #11 (energy recharger tick) via #R$B060
N $E33E Tick KLP 2 weapon recharge ($B061) faster with higher Power units, process enemy Disruptor flash damage ($AF00, blocked by Disruptor Shields $AF8A bit 6 = $40), apply 64-frame overload burnout decay ($AFAA, lowered by Power Boost / raised by Overdrive & Shields), and redraw the yellow HUD energy bar ($5AA2).
 $E33E,3 Point HL at KLP 2 weapon recharge / firing cooldown timer (ticked down by Power unit at $E33E)
 $E341,3 Tick weapon recharge timer $B061 down by (10 + power_tier * 4) — stronger Power units recharge faster
 $E34B,3 Call #R$E6BE to saturating subtract C from (HL), clamping at 0 [energy drain]
 $E34E,3 Load A from enemy Disruptor flash state (0=none, 1=flash pending, 2=apply damage)
 $E35A,3 Request SFX #6 (grapple node capture / flash) via #R$B060
 $E35F,3 Call #R$B2E7 to fill top 19 viewport attribute rows with A
 $E366,3 Call #R$C05A to blit offscreen isometric viewport ($8300) to screen ($4000) and update attributes
 $E369,3 Enemy Disruptor hit: check KLP 2 Device byte ($AF8A) bit 6 ($40) = Disruptor Shields (Device $45)
 $E36C,2 Bit 6 set (Disruptor Shields fitted) -> KLP 2 is completely immune to enemy Disruptor flashes ($E386)!
 $E370,3 Unshielded KLP 2 takes enemy Disruptor damage = (24 + city) - KLP 2 chassis_tier * 2
 $E379,3 Load A from current city index (0=Quazatron .. 7=IBMOS)
 $E380,3 Point HL at KLP 2 current energy level (0-$3F)
 $E383,3 Call #R$E6BE to saturating subtract C from (HL), clamping at 0 [energy drain]
 $E387,3 Store A in enemy Disruptor flash state (0=none, 1=flash pending, 2=apply damage)
 $E38A,3 Load A from global frame / animation counter
 $E391,3 Every 64 frames, decay KLP 2 max capacity $AFA9 by ($AFAA >> 1) + 1 (Power Boost minimises $AFAA to 1; Overdrive/Shields/Ram raise it)
 $E398,3 Point HL at KLP 2 maximum energy capacity (decays if overloaded)
 $E39B,3 Call #R$E6BE to saturating subtract C from (HL), clamping at 0 [energy drain]
 $E39E,3 Load A from KLP 2 current energy level (0-$3F)
 $E3A2,3 Load A from KLP 2 maximum energy capacity (decays if overloaded)
 $E3A8,3 Store A in KLP 2 current energy level (0-$3F)
 $E3AB,3 Load A from KLP 2 current energy level (0-$3F)
 $E3B1,3 Point HL at yellow HUD energy bar attributes ($5AA2)
 $E3B8,3 Load A from global frame / animation counter
 $E3C3,3 Request SFX #13 (terminal/level access chime) via #R$B060
 $E3CD,3 Call #R$B5EE to display status word A in bottom-left HUD bar ("POWER")
 $E3D7,3 Call #R$B616 to refresh active HUD control mode label (MOBILE/WEAPON/GRAPPLE)
 $E3DA,3 Point HL at remaining active droid counts per level (8 bytes, levels 0-7)
N $E3EB KLP 2 energy depleted (burnout): animate explosion, reset to base KLP 2 chassis if spare components burnt out, or transition to Game Over.
 $E3EB,3 Load HL from current tail pointer of active entity table $A000 (16-bit)
 $E3EF,3 Store HL in saved entity table tail pointer during burnout
 $E3F4,3 Store A in KLP 2 current energy level (0-$3F)
 $E3F9,3 Store A in general loop / height counter
 $E3FF,3 Call #R$B5A3 to generate pseudo-random byte in A (ROM-seeded)
 $E407,3 Load A from KLP 2 world X coordinate
 $E40D,3 Call #R$B5A3 to generate pseudo-random byte in A (ROM-seeded)
 $E415,3 Load A from KLP 2 world Y coordinate
 $E41B,3 Point DE at KLP 2 world elevation Z
 $E436,3 Point DE at 7-frame droid explosion sprite pointer sub-table ($A493)
 $E440,3 Load A from general loop / height counter
 $E446,3 Store HL in current tail pointer of active entity table $A000 (16-bit)
 $E44B,3 Load A from active dirty-rectangle / entity counter
 $E44E,3 Store A in saved entity count during KLP 2 burnout animation
 $E453,3 Load A from KLP 2 installed Power byte (hi nibble = tier 0-7)
 $E45F,3 Store A in active viewport scroll / burnout state code
 $E464,3 Store A in active dirty-rectangle / entity counter
 $E468,3 Call #R$B5EE to display status word A in bottom-left HUD bar
 $E46D,3 Store A in global frame / animation counter
 $E470,3 Point HL at Z-sorted isometric sprite render list ($A320)
 $E473,3 Store HL in current tail pointer of $A320 Z-sorted render list (16-bit)
 $E47A,3 Request SFX #17 (procedural white-noise explosion) via #R$B060
 $E47D,3 Load HL from saved entity table tail pointer during burnout
 $E480,3 Call #R$D5C9 to process active entities starting from pointer HL
 $E483,3 Call #R$E656 to flush dirty-rectangle blit queue ($A2D1) to screen RAM
 $E486,3 Load A from global frame / animation counter
 $E48D,3 Load HL from saved entity table tail pointer during burnout
 $E491,3 Store HL in current tail pointer of active entity table $A000 (16-bit)
 $E494,3 Load A from saved entity count during KLP 2 burnout animation
 $E497,3 Store A in active dirty-rectangle / entity counter
 $E49A,3 Load A from active viewport scroll / burnout state code
 $E4A2,3 Call #R$E67C to reset KLP 2 to starting components ($6C00) and full energy capacity
 $E4A7,3 Store A in KLP 2 current energy level (0-$3F)
 $E4AC,3 Store A in HUD target enemy droid code character 1
 $E4AF,3 Store A in HUD target enemy droid code character 2
 $E4B2,3 Call #R$B872 to print target enemy droid 2-char code on HUD panel
 $E4B5,3 Call #R$B8FB to draw blank framed screen with QUAZATRON title logo
 $E4BD,3 Call #R$B265 to print word-indexed sentence from $73B9 at DE ("INTERFACED PARTS BURNT OUT")
 $E4C2,3 Call #R$B6E9 to play beeper music / jingle A (0-5=jingles, 6=title theme at $EC00; Fire skips) [tune #2: Grapple Failed / Parts burnt out ($B764)]
 $E4C5,3 Call #R$C05A to blit offscreen isometric viewport ($8300) to screen ($4000) and update attributes
N $E4CB Save surviving enemy droids from the active entity table ($A000) back into the level roster ($A1B0) before transferring levels.
 $E4CB,3 Load A from level number saved before entering lift schematic
 $E4CE,3 Call #R$E690 to compute level droid roster pointer ($A1B0 + A * 36)
 $E4D2,3 Point HL at active droid and projectile entity table ($A000)
 $E4D7,3 Store A in general loop / height counter
 $E4FB,3 Load A from general loop / height counter
 $E507,3 Load A from general loop / height counter
N $E513 City completed: display congratulatory banner, award 2,000 bonus points ($07D0), and advance to the next of the 8 cities.
 $E513,3 Call #R$B8FB to draw blank framed screen with QUAZATRON title logo
 $E518,3 Call #R$B1ED to look up word in $77C0 dictionary ("WELL DONE KLP 2")
 $E51E,3 Call #R$B1FB to print custom-encoded string at DE (saving line start)
 $E523,3 Call #R$B1ED to look up word in $77C0 dictionary ("THE CITY OF")
 $E529,3 Call #R$B1FB to print custom-encoded string at DE (saving line start)
 $E52D,3 Load A from current city index (0=Quazatron .. 7=IBMOS)
 $E532,3 Call #R$B1ED to look up word in $77C0 dictionary
 $E535,3 Call #R$B1FB to print custom-encoded string at DE (saving line start)
 $E53A,3 Call #R$B1ED to look up word in $77C0 dictionary ("COMPLETED")
 $E540,3 Call #R$B1FB to print custom-encoded string at DE (saving line start)
 $E543,3 Add 2,000 bonus points ($07D0) to pending score ($B05A) for completing city
 $E546,3 Load HL from pending bonus points waiting to tick into score (16-bit)
 $E54A,3 Store HL in pending bonus points waiting to tick into score (16-bit)
 $E54D,3 Call #R$B77D to tick pending bonus points ($B05A) into 6-digit BCD score
 $E552,3 Request SFX #14 (lift ascending step tone) via #R$B060
 $E557,3 Load A from current city index (0=Quazatron .. 7=IBMOS)
 $E55A,1 Advance to next city (wrapping 0..7 across all 8 computer-themed cities)
N $E560 Game Over: flush remaining score, compare against high score ($E633), and if beaten prompt the player to enter 3 initials ('INPUT YOUR INITIALS').
 $E562,3 Call #R$B81F to run static-noise screen transition effect
 $E565,3 Call #R$B8FB to draw blank framed screen with QUAZATRON title logo
 $E56D,3 Call #R$B1ED to look up word in $77C0 dictionary ("TRANSMISSION /  /  TERMINATED")
 $E570,3 Call #R$B1FB to print custom-encoded string at DE (saving line start)
 $E573,3 Call #R$B77D to tick pending bonus points ($B05A) into 6-digit BCD score
 $E57A,3 Call #R$B6E9 to play beeper music / jingle A (0-5=jingles, 6=title theme at $EC00; Fire skips) [tune #1: Grapple Deadlock / Game Over ($B76D)]
 $E57D,3 Compare final 6-digit score ($B054) against current high score ($E633)
 $E580,3 Point DE at 6-digit unpacked HUD score characters ($B054-$B059)
 $E598,3 Call #R$B8FB to draw blank framed screen with QUAZATRON title logo
 $E59E,3 Call #R$B5BC to paint attribute rectangles from list at HL
 $E5A4,3 Call #R$B297 to batch-print list of positioned strings/sentences at HL
 $E5B4,3 Store A in general loop / height counter
 $E5C4,3 Point HL at high score initials string ('SRT   ')
 $E5C7,3 Call #R$B1FB to print custom-encoded string at DE (saving line start)
 $E5CC,3 Call #R$B6E9 to play beeper music / jingle A (0-5=jingles, 6=title theme at $EC00; Fire skips) [tune #4: Confirmation chime ($B77A)]
 $E5CF,3 Call #R$B61F to read active keyboard or joystick controls
 $E5D2,3 Load A from edge-triggered Fire button flag (1 = pressed this frame)
 $E5D8,3 Load A from signed vertical input delta (-1, 0, +1)
 $E5DC,3 Load A from signed horizontal input delta (-1, 0, +1)
 $E612,3 Call #R$B68B to wait for all directional and fire controls to be released
 $E61F,3 Load A from general loop / height counter

b $E628 High score record (default 003000 SRT) and title screen print data
D $E628 46 bytes containing high score initials ('SRT   '), 6-digit high score ('003000'), and title-screen layout tables.

c $E656 Flush dirty-rectangle blit queue ($A2D1) to screen
D $E656 Blits all #R$AF09 queued dirty rectangles from #N$A2D1 to screen RAM via #R$B424.
 $E656,3 Point HL at dirty-rectangle screen blit queue ($A2D1)
 $E659,3 Store HL in current pointer into $A2D1 dirty-rect queue (16-bit)
 $E65C,3 Load A from active dirty-rectangle / entity counter
 $E661,3 Store A in remaining dirty rectangles to blit
 $E667,3 Point DE at offscreen target buffer address (16-bit)
 $E66C,3 Store HL in current pointer into $A2D1 dirty-rect queue (16-bit)
 $E66F,3 Call #R$B424 to blit clipped 4-column dirty rectangle to screen RAM
 $E672,3 Load HL from current pointer into $A2D1 dirty-rect queue (16-bit)
 $E675,3 Load A from remaining dirty rectangles to blit

c $E67C Reset KLP 2 to default starting components and full energy
D $E67C Copies KLP 2's starting 4-byte loadout from #R$6C00 to #R$AF87, recalculates stats via #R$BA84, and sets max energy #R$AFA9 = #N$3F.
 $E67C,3 Load HL from master pointer to 34 droid component loadouts ($6C00)
 $E67F,3 Point DE at KLP 2 installed Drive byte (hi nibble = tier 0-7)
 $E687,3 Call #R$BA84 to recalculate KLP 2 speed ($AFA6) and power drain ($AFAA) from components
 $E68C,3 Store A in KLP 2 maximum energy capacity (decays if overloaded)

c $E690 Compute level droid roster address ($A1B0 + A * 36)
D $E690 Returns HL = #N$A1B0 + A * 36 (12 droids x 3 bytes for level A).
R $E690 A Level number (0-7)
R $E690 O:HL Pointer into $A1B0 level droid roster
 $E690,3 Point HL at 8-level droid roster ($A1B0, 36 bytes/level)

c $E69F Project isometric map coordinates (B, C) to screen offsets
D $E69F Computes #R$AF25 = (B + C) * 4 and #R$AF27 = (B - C) * 2.
R $E69F B Isometric Y offset
R $E69F C Isometric X offset
 $E6A7,3 Store HL in projected isometric screen X offset (16-bit)
 $E6B7,3 Store HL in projected isometric screen Y offset (16-bit)

b $E6BB Saved entity count and pointer during burnout animation
D $E6BB 3 bytes (#N$E6BB saved #R$AF09, #N$E6BC saved #R$B012) used by #R$E2E6.

c $E6BE Saturating subtract C from (HL) [copy 2]
D $E6BE Subtracts C from (HL), clamping at 0. Used for energy/weapon drain and burnout decay; identical to #R$DE42.
R $E6BE HL Pointer to byte variable
R $E6BE C Amount to subtract

c $E6C5 Generate random spawn coordinates for a level droid
D $E6C5 Writes a grid-aligned X and random Y coordinate to (DE) and (DE+1) during droid population in #R$DE70.
 $E6CF,3 Call #R$B5A3 to generate pseudo-random byte in A (ROM-seeded)

; ============================================================================
; ORPHANED DEAD CODE ($E6D7-$EBFF) & TITLE SCREEN THEME TUNE ($EC00-$EE90)
; ============================================================================
i $E6D7
@ $EC00 org

b $EC00 Title screen theme tune (beeper note sequence)
D $EC00 656 note period bytes terminated by #N$FF at #N$EE90 (657 bytes total), played by #R$B6E9 (tune #6 via #R$B740 / #N$B74E) when #R$DE70 displays the Title Screen (#N$DEB5). Each byte sets Oscillator 1's period B (Oscillator 2 runs detuned at C = B - 1) for 5,168 inner-loop ticks (~0.13 s per note, ~85 seconds total; #N$00 = period 256, ~155 Hz bass). Pressing Fire skips playback.
B $EC00,656,16
B $EE90,1,1 End-of-tune terminator ($FF)

i $EE91
