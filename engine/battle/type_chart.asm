; In-battle type chart, shown while Select is held on the FIGHT/PKMN/PACK/RUN menu.
; Rows are the attacking type, columns the defending type. Each type has a
; color icon, shown above its column and beside its row label. The current
; opponent's type columns and the player's type rows are highlighted.
; Built from TypeMatchups at runtime.

	const_def
; The cell palettes double as icon palettes, so all 17 types get their own color.
	const TYPECHART_PAL_NORMAL    ; 0 x1 cells, labels; Normal and Steel icons
	const TYPECHART_PAL_SUPER     ; 1 x2 cells; Grass icon
	const TYPECHART_PAL_NOT_VERY  ; 2 x1/2 cells; Fighting and Fire icons
	const TYPECHART_PAL_NO_EFFECT ; 3 x0 cells; Dark and Ghost icons
	const TYPECHART_PAL_HIGHLIGHT ; 4 opponent's columns; Electric and Rock icons
	const TYPECHART_PAL_ICONS1    ; 5 Water, Ice, Flying icons
	const TYPECHART_PAL_ICONS2    ; 6 Poison, Psychic, Dragon icons
	const TYPECHART_PAL_ICONS3    ; 7 Ground, Bug icons; player's rows
DEF NUM_TYPECHART_PALS EQU const_value
DEF TYPECHART_PAL_PLAYER EQU TYPECHART_PAL_ICONS3

; The custom tiles temporarily replace the font ($80-$be); the chart covers
; the whole screen, so none of the font is needed while it is open.
DEF TYPECHART_FIRST_TILE EQU $80
	const_def TYPECHART_FIRST_TILE
	const TYPECHART_TILE_NORMAL    ; $80
	const TYPECHART_TILE_SUPER     ; $81
	const TYPECHART_TILE_NOT_VERY  ; $82
	const TYPECHART_TILE_NO_EFFECT ; $83
	const TYPECHART_TILE_ICONS     ; $84-$94 (one per type, in chart order)
DEF TYPECHART_TILE_CORNER EQU TYPECHART_TILE_ICONS + NUM_TYPES ; $95-$97
DEF TYPECHART_TILE_LABELS EQU TYPECHART_TILE_CORNER + 3 ; $98-$b9 (2 per type)
DEF TYPECHART_TILE_ROCK_SPRITES EQU TYPECHART_TILE_LABELS + 2 * NUM_TYPES ; $ba-$bb
DEF TYPECHART_TILE_PLAYER EQU TYPECHART_TILE_ROCK_SPRITES + 2 ; $bc (x1 cell in the player's rows)
DEF TYPECHART_TILE_OUTLINE EQU TYPECHART_TILE_PLAYER + 1 ; $bd-$be (crossing outline sprites)
DEF NUM_TYPECHART_TILES EQU TYPECHART_TILE_OUTLINE + 2 - TYPECHART_FIRST_TILE
	assert TYPECHART_FIRST_TILE + NUM_TYPECHART_TILES <= $c0 ; restored below

; The Rock icon has more colors than a background tile allows, so it is drawn
; with 2 overlapping sprites. The battle's own sprites are saved meanwhile in
; the unused end of wScratchAttrmap (HDMA transfers only pad the first part).
DEF TYPECHART_ROCK_INDEX EQU 12 ; ROCK's position in TypeChartOrder
DEF TYPECHART_OAM_BACKUP_OFFSET EQU $300
	assert TYPECHART_OAM_BACKUP_OFFSET >= BG_MAP_WIDTH * SCREEN_HEIGHT
	assert TYPECHART_OAM_BACKUP_OFFSET + NUM_SPRITE_OAM_STRUCTS * SPRITEOAMSTRUCT_LENGTH <= BG_MAP_WIDTH * BG_MAP_HEIGHT

; Where a player's type row crosses an opponent's type column on a x2, x1/2 or
; x0 cell, a red outline (2 sprites) flashes around the cell. There are at most
; 2 x 2 crossings. The outline entries are kept after the backed-up OAM so they
; can be put back each time the flash turns on.
DEF TYPECHART_NUM_ROCK_SPRITES EQU 4
DEF TYPECHART_OUTLINE_OAM EQUS "(wShadowOAM + TYPECHART_NUM_ROCK_SPRITES * SPRITEOAMSTRUCT_LENGTH)"
DEF TYPECHART_OUTLINE_OAM_SIZE EQU 2 * 2 * 2 * SPRITEOAMSTRUCT_LENGTH
DEF TYPECHART_OUTLINE_BACKUP_OFFSET EQU TYPECHART_OAM_BACKUP_OFFSET + NUM_SPRITE_OAM_STRUCTS * SPRITEOAMSTRUCT_LENGTH
	assert TYPECHART_OUTLINE_BACKUP_OFFSET + TYPECHART_OUTLINE_OAM_SIZE <= BG_MAP_WIDTH * BG_MAP_HEIGHT
DEF TYPECHART_OUTLINE_OBPAL EQU 2 ; after the Rock's 2 sprite palettes
DEF TYPECHART_FLASH_BIT EQU 5 ; on and off for 32 frames each

DEF TYPECHART_LABEL_WIDTH EQU 3 ; tiles; the 17 columns fill the remaining 17

ShowTypeChart::
	call LoadStandardMenuHeader ; back up the whole battle screen
	call ClearPalettes
	ld hl, rLCDC
	res rLCDC_SPRITES_ENABLE, [hl] ; hide the weather/time-of-day icons
	xor a
	ldh [hBGMapMode], a

	ld de, TypeChartGFX
	ld hl, vTiles1 tile (TYPECHART_FIRST_TILE - $80)
	lb bc, BANK(TypeChartGFX), NUM_TYPECHART_TILES
	call Get2bppViaHDMA

	call TypeChart_DrawFrame
	call TypeChart_FillMatchups
	call TypeChart_HighlightFoe
	call TypeChart_HighlightPlayer
	call CopyTilemapAtOnce
	call TypeChart_PlaceRockSprites
	call TypeChart_PlaceOutlines
	call TypeChart_LoadPalettes
	call DelayFrame ; let the new OAM reach the screen first
	ld hl, rLCDC
	set rLCDC_SPRITES_ENABLE, [hl]

.wait
	call DelayFrame
	call TypeChart_FlashOutlines
	call GetJoypad
	ldh a, [hJoyDown]
	and SELECT
	jr nz, .wait

	call ClearPalettes
	ld hl, rLCDC
	res rLCDC_SPRITES_ENABLE, [hl]
	call TypeChart_RestoreOAM
	; restore the font tiles we borrowed ("A" to $bf)
	ld de, Font
	ld hl, vTiles1
	lb bc, BANK(Font), 32
	call Get1bppViaHDMA
	ld de, Font + 32 * LEN_1BPP_TILE
	ld hl, vTiles1 tile $20
	lb bc, BANK(Font), 32
	call Get1bppViaHDMA
	ld hl, rLCDC
	set rLCDC_SPRITES_ENABLE, [hl]
	call CloseWindow ; restores the battle screen's tiles and attributes
	ld b, SCGB_BATTLE_COLORS
	call GetSGBLayout
	jp SetPalettes

TypeChart_DrawFrame:
; Blank x1 cells everywhere, then the header row and row labels.
	hlcoord 0, 0
	ld bc, SCREEN_WIDTH * SCREEN_HEIGHT
	ld a, TYPECHART_TILE_NORMAL
	call ByteFill
	hlcoord 0, 0, wAttrmap
	ld bc, SCREEN_WIDTH * SCREEN_HEIGHT
	ld a, TYPECHART_PAL_NORMAL
	call ByteFill

	; header row: corner, then one icon per column
	hlcoord 0, 0
	ld a, TYPECHART_TILE_CORNER
	ld c, TYPECHART_LABEL_WIDTH + NUM_TYPES
.header
	ld [hli], a
	inc a
	cp TYPECHART_TILE_CORNER + TYPECHART_LABEL_WIDTH
	jr nz, .next_header
	ld a, TYPECHART_TILE_ICONS
.next_header
	dec c
	jr nz, .header

	hlcoord TYPECHART_LABEL_WIDTH, 0, wAttrmap
	ld de, TypeChartIconPals
	ld c, NUM_TYPES
.header_pals
	ld a, [de]
	inc de
	ld [hli], a
	dec c
	jr nz, .header_pals

	; row labels: the type's name (2 tiles), then its icon
	hlcoord 0, 1
	ld a, TYPECHART_TILE_LABELS
	ld b, 0 ; row
.row
	push hl
	ld [hli], a
	inc a
	ld [hli], a
	inc a
	push af ; next row's label tile
	ld a, TYPECHART_TILE_ICONS
	add b
	ld [hl], a
	ld de, wAttrmap - wTilemap
	add hl, de
	ld e, b
	ld d, 0
	push hl
	ld hl, TypeChartIconPals
	add hl, de
	ld a, [hl]
	pop hl
	ld [hl], a
	pop af
	pop hl
	ld de, SCREEN_WIDTH
	add hl, de
	inc b
	ld c, a
	ld a, b
	cp NUM_TYPES
	ld a, c
	jr nz, .row
	ret

TypeChart_FillMatchups:
	ld hl, TypeMatchups
.loop
	ld a, BANK(TypeMatchups)
	call GetFarByte
	inc hl
	cp -1
	ret z
	cp -2 ; Foresight marker; the entries after it still apply normally
	jr z, .loop

	call TypeChart_GetIndex
	ld d, a ; row (attacker), or -1
	ld a, BANK(TypeMatchups)
	call GetFarByte
	inc hl
	call TypeChart_GetIndex
	ld e, a ; column (defender), or -1
	ld a, BANK(TypeMatchups)
	call GetFarByte
	inc hl

	; skip types that aren't on the chart
	inc d
	jr z, .loop
	dec d
	inc e
	jr z, .loop
	dec e

	push hl
	lb bc, TYPECHART_TILE_SUPER, TYPECHART_PAL_SUPER
	cp SUPER_EFFECTIVE
	jr z, .got_cell
	lb bc, TYPECHART_TILE_NOT_VERY, TYPECHART_PAL_NOT_VERY
	cp NOT_VERY_EFFECTIVE
	jr z, .got_cell
	lb bc, TYPECHART_TILE_NO_EFFECT, TYPECHART_PAL_NO_EFFECT
	and a ; NO_EFFECT
	jr z, .got_cell
	lb bc, TYPECHART_TILE_NORMAL, TYPECHART_PAL_NORMAL
.got_cell
	call TypeChart_CellOffset
	push hl
	ld de, wTilemap
	add hl, de
	ld [hl], b
	pop hl
	ld de, wAttrmap
	add hl, de
	ld [hl], c
	pop hl
	jr .loop

TypeChart_HighlightFoe:
; Highlight the columns of the opponent's type(s).
	ld e, 0
.column
	ld hl, TypeChartOrder
	ld d, 0
	add hl, de
	ld a, [hl]
	ld hl, wEnemyMonType1
	cp [hl]
	jr z, .highlight
	inc hl
	cp [hl]
	jr nz, .next

.highlight
	; x1 cells in this column (colored cells keep their own color;
	; the header icon keeps its own palette)
	ld hl, wAttrmap + TYPECHART_LABEL_WIDTH
	add hl, de
	ld bc, SCREEN_WIDTH
	ld d, NUM_TYPES
.cell
	add hl, bc
	ld a, [hl]
	and a ; TYPECHART_PAL_NORMAL
	jr nz, .colored
	ld [hl], TYPECHART_PAL_HIGHLIGHT
.colored
	dec d
	jr nz, .cell

.next
	inc e
	ld a, e
	cp NUM_TYPES
	jr nz, .column
	ret

TypeChart_HighlightPlayer:
; Highlight the rows of the player's type(s) in their own color. Crossings with
; the opponent's columns keep the column color, since those were set first.
	ld hl, wAttrmap + SCREEN_WIDTH + TYPECHART_LABEL_WIDTH
	ld e, 0
.row
	push hl
	ld hl, TypeChartOrder
	ld d, 0
	add hl, de
	ld a, [hl]
	ld hl, wBattleMonType1
	cp [hl]
	jr z, .highlight
	inc hl
	cp [hl]
	jr nz, .next

.highlight
	; x1 cells in this row (colored cells keep their own color;
	; the row icon keeps its own palette)
	pop hl
	push hl
	ld d, NUM_TYPES
.cell
	ld a, [hl]
	and a ; TYPECHART_PAL_NORMAL
	jr nz, .colored
	ld [hl], TYPECHART_PAL_PLAYER
	push hl
	ld bc, wTilemap - wAttrmap
	add hl, bc
	ld [hl], TYPECHART_TILE_PLAYER
	pop hl
.colored
	inc hl
	dec d
	jr nz, .cell

.next
	pop hl
	ld bc, SCREEN_WIDTH
	add hl, bc
	inc e
	ld a, e
	cp NUM_TYPES
	jr nz, .row
	ret

TypeChart_GetIndex:
; Return the chart index of type a in a, or -1 if it isn't on the chart.
	push hl
	push bc
	ld hl, TypeChartOrder
	ld b, a
	ld c, 0
.find
	ld a, [hli]
	cp b
	jr z, .found
	inc c
	ld a, c
	cp NUM_TYPES
	jr nz, .find
	ld c, -1
.found
	ld a, c
	pop bc
	pop hl
	ret

TypeChart_CellOffset:
; hl = offset of the cell for row d, column e from the start of the screen.
	push bc
	ld h, 0
	ld l, d
	inc l ; skip the header row
	ld b, h
	ld c, l
	add hl, hl ; x2
	add hl, hl ; x4
	add hl, bc ; x5
	add hl, hl ; x10
	add hl, hl ; x20
	ld a, e
	add TYPECHART_LABEL_WIDTH
	ld c, a
	ld b, 0
	add hl, bc
	pop bc
	ret

TypeChart_LoadPalettes:
; The sprite palettes are put back by SCGB_BATTLE_COLORS when the chart closes.
	ldh a, [rSVBK]
	push af
	ld a, BANK(wBGPals1)
	ldh [rSVBK], a
	ld hl, TypeChartPals
	ld de, wBGPals1
	ld bc, NUM_TYPECHART_PALS palettes
	call CopyBytes
	ld hl, TypeChartObPals
	ld de, wOBPals1
	ld bc, TypeChartObPals.End - TypeChartObPals
	call CopyBytes
	pop af
	ldh [rSVBK], a
	jp SetPalettes

TypeChart_PlaceRockSprites:
; Save the battle's sprites, then show only the Rock icon's 2 sprite layers.
	ldh a, [rSVBK]
	push af
	ld a, BANK(wScratchAttrmap)
	ldh [rSVBK], a
	ld hl, wShadowOAM
	ld de, wScratchAttrmap + TYPECHART_OAM_BACKUP_OFFSET
	ld bc, wShadowOAMEnd - wShadowOAM
	call CopyBytes
	pop af
	ldh [rSVBK], a
	ld hl, wShadowOAM
	ld bc, wShadowOAMEnd - wShadowOAM
	xor a
	call ByteFill
	ld hl, TypeChartRockOAM
	ld de, wShadowOAM
	ld bc, TypeChartRockOAM.End - TypeChartRockOAM
	jp CopyBytes

TypeChart_RestoreOAM:
	ldh a, [rSVBK]
	push af
	ld a, BANK(wScratchAttrmap)
	ldh [rSVBK], a
	ld hl, wScratchAttrmap + TYPECHART_OAM_BACKUP_OFFSET
	ld de, wShadowOAM
	ld bc, wShadowOAMEnd - wShadowOAM
	call CopyBytes
	pop af
	ldh [rSVBK], a
	ret

MACRO typechart_rock_oam
; \1 = tile column, \2 = tile row; one entry per sprite layer
	db (\2) * TILE_WIDTH + 16, (\1) * TILE_WIDTH + 8, TYPECHART_TILE_ROCK_SPRITES, 0
	db (\2) * TILE_WIDTH + 16, (\1) * TILE_WIDTH + 8, TYPECHART_TILE_ROCK_SPRITES + 1, 1
ENDM

TypeChartRockOAM:
	typechart_rock_oam TYPECHART_LABEL_WIDTH + TYPECHART_ROCK_INDEX, 0 ; header
	typechart_rock_oam TYPECHART_LABEL_WIDTH - 1, 1 + TYPECHART_ROCK_INDEX ; row label
.End:
	assert TypeChartRockOAM.End - TypeChartRockOAM == TYPECHART_NUM_ROCK_SPRITES * SPRITEOAMSTRUCT_LENGTH

TypeChart_PlaceOutlines:
; Add outline sprites around the x2, x1/2 and x0 cells where a player's type
; row crosses an opponent's type column, and keep a copy for the flashing.
	ld de, TYPECHART_OUTLINE_OAM
	ld b, 0 ; row
.row
	ld a, b
	ld hl, wBattleMonType1
	call TypeChart_IsMonType
	jr nz, .next_row
	ld c, 0 ; column
.column
	ld a, c
	ld hl, wEnemyMonType1
	call TypeChart_IsMonType
	jr nz, .next_column

	; hl = this cell's attribute
	push de
	push bc
	ld hl, wAttrmap + SCREEN_WIDTH + TYPECHART_LABEL_WIDTH
	ld d, 0
	ld e, c
	add hl, de
	ld e, SCREEN_WIDTH
	inc b
.find_row
	dec b
	jr z, .got_row
	add hl, de
	jr .find_row
.got_row
	pop bc
	pop de
	ld a, [hl]
	cp TYPECHART_PAL_SUPER
	jr c, .next_column ; x1
	cp TYPECHART_PAL_NO_EFFECT + 1
	jr nc, .next_column ; x1 (highlighted)

	; h = OAM y, l = OAM x of the top-left sprite, 1px up and left of the cell
	ld a, b
	add a
	add a
	add a
	add TILE_WIDTH + 16 - 1 ; below the header row
	ld h, a
	ld a, c
	add a
	add a
	add a
	add TYPECHART_LABEL_WIDTH * TILE_WIDTH + 8 - 1
	ld l, a
	ld a, TYPECHART_TILE_OUTLINE
	call .add_sprite
	inc h
	inc l
	ld a, TYPECHART_TILE_OUTLINE + 1
	call .add_sprite

.next_column
	inc c
	ld a, c
	cp NUM_TYPES
	jr nz, .column
.next_row
	inc b
	ld a, b
	cp NUM_TYPES
	jr nz, .row

	ldh a, [rSVBK]
	push af
	ld a, BANK(wScratchAttrmap)
	ldh [rSVBK], a
	ld hl, TYPECHART_OUTLINE_OAM
	ld de, wScratchAttrmap + TYPECHART_OUTLINE_BACKUP_OFFSET
	ld bc, TYPECHART_OUTLINE_OAM_SIZE
	call CopyBytes
	pop af
	ldh [rSVBK], a
	ret

.add_sprite
; a = tile; h = y, l = x
	push af
	ld a, h
	ld [de], a
	inc de
	ld a, l
	ld [de], a
	inc de
	pop af
	ld [de], a
	inc de
	ld a, TYPECHART_OUTLINE_OBPAL
	ld [de], a
	inc de
	ret

TypeChart_IsMonType:
; Return z if the type at chart index a is either of the types at hl.
	push hl
	ld hl, TypeChartOrder
	add l
	ld l, a
	adc h
	sub l
	ld h, a
	ld a, [hl]
	pop hl
	cp [hl]
	ret z
	inc hl
	cp [hl]
	ret

TypeChart_FlashOutlines:
; Show the outlines for 32 frames, then hide them for 32 frames.
	ldh a, [hVBlankCounter]
	bit TYPECHART_FLASH_BIT, a
	jr z, .show
	ld hl, TYPECHART_OUTLINE_OAM
	ld bc, TYPECHART_OUTLINE_OAM_SIZE
	xor a
	jp ByteFill

.show
	ldh a, [rSVBK]
	push af
	ld a, BANK(wScratchAttrmap)
	ldh [rSVBK], a
	ld hl, wScratchAttrmap + TYPECHART_OUTLINE_BACKUP_OFFSET
	ld de, TYPECHART_OUTLINE_OAM
	ld bc, TYPECHART_OUTLINE_OAM_SIZE
	call CopyBytes
	pop af
	ldh [rSVBK], a
	ret

TypeChartObPals:
; sprite color 0 is transparent
	RGB 31,31,31, 07,06,03, 28,25,19, 12,08,03 ; Rock: outline, highlight, darkest
	RGB 31,31,31, 24,20,13, 21,16,08, 16,12,05 ; Rock: light, mid, dark
	RGB 31,31,31, 31,00,00, 31,00,00, 31,00,00 ; crossing outlines
.End:
	assert TypeChartObPals.End - TypeChartObPals == (TYPECHART_OUTLINE_OBPAL + 1) palettes

TypeChartOrder:
	db NORMAL, FIRE, WATER, ELECTRIC, GRASS, ICE, FIGHTING, POISON, GROUND
	db FLYING, PSYCHIC_TYPE, BUG, ROCK, GHOST, DRAGON, DARK, STEEL
	assert @ - TypeChartOrder == NUM_TYPES

TypeChartIconPals:
; palette for each type's icon, in chart order
	db TYPECHART_PAL_NORMAL, TYPECHART_PAL_NOT_VERY, TYPECHART_PAL_ICONS1, TYPECHART_PAL_HIGHLIGHT, TYPECHART_PAL_SUPER, TYPECHART_PAL_ICONS1, TYPECHART_PAL_NOT_VERY, TYPECHART_PAL_ICONS2, TYPECHART_PAL_ICONS3, TYPECHART_PAL_ICONS1, TYPECHART_PAL_ICONS2, TYPECHART_PAL_ICONS3, TYPECHART_PAL_HIGHLIGHT, TYPECHART_PAL_NO_EFFECT, TYPECHART_PAL_ICONS2, TYPECHART_PAL_NO_EFFECT, TYPECHART_PAL_NORMAL
	assert @ - TypeChartIconPals == NUM_TYPES

TypeChartPals:
; cells use color 0 = background, 1 = grid line, 3 = text
	RGB 31,31,31, 23,23,26, 21,20,14, 00,00,00 ; x1 cells, labels; c1 grid = Steel, c2 = Normal
	RGB 13,25,08, 06,16,03, 31,31,31, 00,00,00 ; x2 cells = Grass; c2 = white
	RGB 25,06,05, 16,03,03, 29,15,05, 31,31,31 ; x1/2 cells = Fighting; c2 = Fire
	RGB 10,07,06, 16,15,15, 14,10,19, 31,31,31 ; x0 cells = Dark; c2 = Ghost
	RGB 31,29,14, 24,21,08, 30,25,04, 00,00,00 ; opponent's columns; c1 = Rock, c2 = Electric
	RGB 31,31,31, 11,17,30, 11,22,23, 19,16,30 ; Water, Ice, Flying
	RGB 31,31,31, 20,07,20, 31,10,17, 13,07,30 ; Poison, Psychic, Dragon
	RGB 31,31,31, 24,18,07, 31,22,15, 17,21,03 ; Ground, Bug; player's rows (c2 = background, c1 = grid)
	assert @ - TypeChartPals == NUM_TYPECHART_PALS palettes

TypeChartGFX:
; cell: normal damage
	dw `00000001
	dw `00000001
	dw `00000001
	dw `00000001
	dw `00000001
	dw `00000001
	dw `00000001
	dw `11111111
; cell: 2 (super effective)
	dw `00333001
	dw `03000301
	dw `00000301
	dw `00003001
	dw `00030001
	dw `00300001
	dw `03333301
	dw `11111111
; cell: 1/2 (not very effective)
	dw `03000001
	dw `03003001
	dw `03030001
	dw `00303301
	dw `03000031
	dw `00000301
	dw `00003331
	dw `11111111
; cell: 0 (no effect)
	dw `00333001
	dw `03000301
	dw `03000301
	dw `03000301
	dw `03000301
	dw `03000301
	dw `00333001
	dw `11111111
; icon: NORMAL
	dw `22222222
	dw `22200222
	dw `22022022
	dw `20222202
	dw `20222202
	dw `22022022
	dw `22200222
	dw `22222222
; icon: FIRE
	dw `22232222
	dw `22233222
	dw `22333232
	dw `23333332
	dw `23323332
	dw `23322332
	dw `22333322
	dw `22222222
; icon: WATER
	dw `11111111
	dw `11110111
	dw `11100111
	dw `11000011
	dw `10110001
	dw `10111101
	dw `11000011
	dw `11111111
; icon: ELECTRIC
	dw `22223332
	dw `22233322
	dw `22333222
	dw `23333332
	dw `22233322
	dw `22333222
	dw `22332222
	dw `22222222
; icon: GRASS
	dw `00000000
	dw `00000020
	dw `02000220
	dw `02202220
	dw `02222200
	dw `00222000
	dw `00020000
	dw `00000000
; icon: ICE
	dw `22222222
	dw `20200202
	dw `22000022
	dw `20022002
	dw `20022002
	dw `22000022
	dw `20200202
	dw `22222222
; icon: FIGHTING
	dw `00000000
	dw `03030300
	dw `03030300
	dw `03333330
	dw `00003330
	dw `03300330
	dw `00333300
	dw `00000000
; icon: POISON
	dw `11111111
	dw `11111001
	dw `11111001
	dw `11001111
	dw `10000101
	dw `10000111
	dw `11001111
	dw `11111111
; icon: GROUND
	dw `11111111
	dw `11111111
	dw `11010011
	dw `11010011
	dw `10100001
	dw `10100001
	dw `11111111
	dw `11111111
; icon: FLYING
	dw `33333303
	dw `33330033
	dw `33000303
	dw `30003033
	dw `30000303
	dw `30000033
	dw `33000333
	dw `33333333
; icon: PSYCHIC_TYPE
	dw `22222222
	dw `20000002
	dw `20222202
	dw `20200202
	dw `20202202
	dw `20200002
	dw `20222222
	dw `22222222
; icon: BUG
	dw `33333333
	dw `30333303
	dw `33033033
	dw `30000003
	dw `30300303
	dw `30000003
	dw `33000033
	dw `33333333
; icon: ROCK
	dw `11111111
	dw `11111111
	dw `11111111
	dw `11111111
	dw `11111111
	dw `11111111
	dw `11111111
	dw `11111111
; icon: GHOST
	dw `22222222
	dw `22333322
	dw `23333332
	dw `23233232
	dw `23333332
	dw `23333332
	dw `23233232
	dw `22222222
; icon: DRAGON
	dw `33333333
	dw `30333303
	dw `30033003
	dw `33000033
	dw `30300303
	dw `30000003
	dw `33000033
	dw `33333333
; icon: DARK
	dw `00000000
	dw `00000000
	dw `03033030
	dw `03033030
	dw `03000030
	dw `03300330
	dw `00333300
	dw `00000000
; icon: STEEL
	dw `33333333
	dw `33111133
	dw `33111133
	dw `31133113
	dw `31133113
	dw `33111133
	dw `33111133
	dw `33333333
; corner 1
	dw `00000000
	dw `00300000
	dw `03030333
	dw `03330033
	dw `03030003
	dw `03030000
	dw `00000000
	dw `11111111
; corner 2
	dw `00000000
	dw `00000033
	dw `33000030
	dw `30000030
	dw `00000030
	dw `00000033
	dw `00000000
	dw `11111111
; corner 3
	dw `00000000
	dw `00300000
	dw `30330000
	dw `30333000
	dw `30330000
	dw `00300000
	dw `00000000
	dw `11111111
; label: NOR (left)
	dw `00000000
	dw `00300300
	dw `00330303
	dw `00330303
	dw `00303303
	dw `00303303
	dw `00300300
	dw `00000000
; label: NOR (right)
	dw `00000000
	dw `30033000
	dw `03030300
	dw `03030300
	dw `03033000
	dw `03030300
	dw `30030300
	dw `00000000
; label: FIR (left)
	dw `00000000
	dw `00333033
	dw `00300003
	dw `00330003
	dw `00300003
	dw `00300003
	dw `00300033
	dw `00000000
; label: FIR (right)
	dw `00000000
	dw `30330000
	dw `00303000
	dw `00303000
	dw `00330000
	dw `00303000
	dw `30303000
	dw `00000000
; label: WAT (left)
	dw `00000000
	dw `00300030
	dw `00300030
	dw `00300030
	dw `00303030
	dw `00303030
	dw `00030300
	dw `00000000
; label: WAT (right)
	dw `00000000
	dw `03003330
	dw `30300300
	dw `30300300
	dw `33300300
	dw `30300300
	dw `30300300
	dw `00000000
; label: ELE (left)
	dw `00000000
	dw `00333030
	dw `00300030
	dw `00330030
	dw `00300030
	dw `00300030
	dw `00333033
	dw `00000000
; label: ELE (right)
	dw `00000000
	dw `00333000
	dw `00300000
	dw `00330000
	dw `00300000
	dw `00300000
	dw `30333000
	dw `00000000
; label: GRA (left)
	dw `00000000
	dw `00033033
	dw `00300030
	dw `00300030
	dw `00303033
	dw `00303030
	dw `00033030
	dw `00000000
; label: GRA (right)
	dw `00000000
	dw `00030000
	dw `30303000
	dw `30303000
	dw `00333000
	dw `30303000
	dw `30303000
	dw `00000000
; label: ICE (left)
	dw `00000000
	dw `00333003
	dw `00030030
	dw `00030030
	dw `00030030
	dw `00030030
	dw `00333003
	dw `00000000
; label: ICE (right)
	dw `00000000
	dw `30333000
	dw `00300000
	dw `00330000
	dw `00300000
	dw `00300000
	dw `30333000
	dw `00000000
; label: FIG (left)
	dw `00000000
	dw `00333033
	dw `00300003
	dw `00330003
	dw `00300003
	dw `00300003
	dw `00300033
	dw `00000000
; label: FIG (right)
	dw `00000000
	dw `30033000
	dw `00300000
	dw `00300000
	dw `00303000
	dw `00303000
	dw `30033000
	dw `00000000
; label: POI (left)
	dw `00000000
	dw `00330003
	dw `00303030
	dw `00303030
	dw `00330030
	dw `00300030
	dw `00300003
	dw `00000000
; label: POI (right)
	dw `00000000
	dw `00333000
	dw `30030000
	dw `30030000
	dw `30030000
	dw `30030000
	dw `00333000
	dw `00000000
; label: GRO (left)
	dw `00000000
	dw `00033033
	dw `00300030
	dw `00300030
	dw `00303033
	dw `00303030
	dw `00033030
	dw `00000000
; label: GRO (right)
	dw `00000000
	dw `00030000
	dw `30303000
	dw `30303000
	dw `00303000
	dw `30303000
	dw `30030000
	dw `00000000
; label: FLY (left)
	dw `00000000
	dw `00333030
	dw `00300030
	dw `00330030
	dw `00300030
	dw `00300030
	dw `00300033
	dw `00000000
; label: FLY (right)
	dw `00000000
	dw `00303000
	dw `00303000
	dw `00030000
	dw `00030000
	dw `00030000
	dw `30030000
	dw `00000000
; label: PSY (left)
	dw `00000000
	dw `00330003
	dw `00303030
	dw `00303003
	dw `00330000
	dw `00300000
	dw `00300033
	dw `00000000
; label: PSY (right)
	dw `00000000
	dw `30303000
	dw `00303000
	dw `00030000
	dw `30030000
	dw `30030000
	dw `00030000
	dw `00000000
; label: BUG (left)
	dw `00000000
	dw `00330030
	dw `00303030
	dw `00330030
	dw `00303030
	dw `00303030
	dw `00330033
	dw `00000000
; label: BUG (right)
	dw `00000000
	dw `30033000
	dw `30300000
	dw `30300000
	dw `30303000
	dw `30303000
	dw `30033000
	dw `00000000
; label: ROC (left)
	dw `00000000
	dw `00330003
	dw `00303030
	dw `00303030
	dw `00330030
	dw `00303030
	dw `00303003
	dw `00000000
; label: ROC (right)
	dw `00000000
	dw `00033000
	dw `30300000
	dw `30300000
	dw `30300000
	dw `30300000
	dw `00033000
	dw `00000000
; label: GHO (left)
	dw `00000000
	dw `00033030
	dw `00300030
	dw `00300033
	dw `00303030
	dw `00303030
	dw `00033030
	dw `00000000
; label: GHO (right)
	dw `00000000
	dw `30030000
	dw `30303000
	dw `30303000
	dw `30303000
	dw `30303000
	dw `30030000
	dw `00000000
; label: DRA (left)
	dw `00000000
	dw `00330033
	dw `00303030
	dw `00303030
	dw `00303033
	dw `00303030
	dw `00330030
	dw `00000000
; label: DRA (right)
	dw `00000000
	dw `00030000
	dw `30303000
	dw `30303000
	dw `00333000
	dw `30303000
	dw `30303000
	dw `00000000
; label: DRK (left)
	dw `00000000
	dw `00330033
	dw `00303030
	dw `00303030
	dw `00303033
	dw `00303030
	dw `00330030
	dw `00000000
; label: DRK (right)
	dw `00000000
	dw `00303000
	dw `30303000
	dw `30330000
	dw `00303000
	dw `30303000
	dw `30303000
	dw `00000000
; label: STE (left)
	dw `00000000
	dw `00033033
	dw `00300003
	dw `00030003
	dw `00003003
	dw `00003003
	dw `00330003
	dw `00000000
; label: STE (right)
	dw `00000000
	dw `30333000
	dw `00300000
	dw `00330000
	dw `00300000
	dw `00300000
	dw `00333000
	dw `00000000
; sprite: Rock layer 1
	dw `00000000
	dw `00111100
	dw `01200010
	dw `01000010
	dw `01000010
	dw `01000310
	dw `00111100
	dw `00000000
; sprite: Rock layer 2
	dw `00000000
	dw `00000000
	dw `00012200
	dw `00122300
	dw `00223300
	dw `00233000
	dw `00000000
	dw `00000000
; cell: x1 in your type's row
	dw `22222221
	dw `22222221
	dw `22222221
	dw `22222221
	dw `22222221
	dw `22222221
	dw `22222221
	dw `11111111
; sprite: crossing outline, top/left (placed 1px up and left)
	dw `11111111
	dw `10000000
	dw `10000000
	dw `10000000
	dw `10000000
	dw `10000000
	dw `10000000
	dw `10000000
; sprite: crossing outline, bottom/right
	dw `00000001
	dw `00000001
	dw `00000001
	dw `00000001
	dw `00000001
	dw `00000001
	dw `00000001
	dw `11111111
	assert @ - TypeChartGFX == NUM_TYPECHART_TILES * LEN_2BPP_TILE
