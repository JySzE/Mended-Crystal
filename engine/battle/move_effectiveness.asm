; On the move selection screen, the move info box shows how effective the
; selected move is against the opponent (x4, x2, x1, x1/2, x1/4 or x0) in its
; top right corner, color coded. Nothing is shown for status moves or moves
; whose damage can't be known ahead of time. It's drawn with sprites, so it
; can't leave colors behind on the battle screen.

DEF MOVE_EFFECTIVENESS_TILE EQU $0a ; vTiles0; the weather icon uses 0-3
DEF MOVE_EFFECTIVENESS_OAM EQUS "wShadowOAMSprite04" ; the weather icon uses 00-03
DEF MOVE_EFFECTIVENESS_PAL EQU PAL_BATTLE_OB_GRAY ; color 3 is swapped in, then put back
DEF MOVE_EFFECTIVENESS_X EQU 8 ; tiles; the info box's TYPE/ line
DEF MOVE_EFFECTIVENESS_Y EQU 9

ShowMoveEffectiveness:
; Called at the end of MoveInfoBox.
	call HideMoveEffectiveness

; MoveInfoBox shows "Disabled!" instead of the move's info
	ld a, [wPlayerDisableCount]
	and a
	jr z, .not_disabled
	swap a
	and $f
	ld b, a
	ld a, [wMenuCursorY]
	cp b
	ret z
.not_disabled

	ld a, [wPlayerMoveStruct + MOVE_POWER]
	and a
	ret z ; status move
	ld a, [wPlayerMoveStruct + MOVE_EFFECT]
	ld hl, TypelessMoveEffects
	ld de, 1
	call IsInArray
	ret c

	ld a, [wPlayerMoveStruct + MOVE_EFFECT]
	cp EFFECT_HIDDEN_POWER
	call z, .HiddenPowerType

	farcall BattleCheckTypeMatchup ; the player's move vs. the opponent

; Fixed damage moves only check for immunity.
	ld a, [wPlayerMoveStruct + MOVE_EFFECT]
	ld hl, ImmunityOnlyMoveEffects
	ld de, 1
	call IsInArray ; uses c, so get the matchup after
	ld a, [wTypeMatchup]
	ld c, a
	jr nc, .find_marker
	and a ; NO_EFFECT
	jr z, .find_marker
	ld c, EFFECTIVE ; same damage whatever the types

.find_marker
	ld hl, EffectivenessMarkers
.loop
	ld a, [hli]
	cp -1
	ret z
	cp c
	jr z, .found
	inc hl
	inc hl
	inc hl
	inc hl
	jr .loop

.found
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	push hl
	ld hl, vTiles0 tile MOVE_EFFECTIVENESS_TILE
	lb bc, BANK(EffectivenessMarkerGFX), 2
	call Request1bpp
	pop hl

; Color the marker. Remember the palette's color to put it back later.
	ldh a, [rSVBK]
	push af
	ld a, BANK(wOBPals2)
	ldh [rSVBK], a
	ld de, wOBPals2 palette MOVE_EFFECTIVENESS_PAL color 3
	ld a, [de]
	ld [wMoveEffectivenessSavedColor], a
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [de]
	ld [wMoveEffectivenessSavedColor + 1], a
	ld a, [hl]
	ld [de], a
	ld a, TRUE
	ld [wMoveEffectivenessShown], a
	pop af
	ldh [rSVBK], a
	ld a, TRUE
	ldh [hCGBPalUpdate], a

	ld hl, MOVE_EFFECTIVENESS_OAM
	ld b, MOVE_EFFECTIVENESS_TILE
	ld c, MOVE_EFFECTIVENESS_X * TILE_WIDTH + TILE_WIDTH ; OAM x is 8 pixels right
	call .AddSprite
	inc b
	ld a, c
	add TILE_WIDTH
	ld c, a
	; fallthrough
.AddSprite:
	ld a, MOVE_EFFECTIVENESS_Y * TILE_WIDTH + 2 * TILE_WIDTH ; OAM y is 16 pixels down
	ld [hli], a
	ld a, c
	ld [hli], a
	ld a, b
	ld [hli], a
	ld a, MOVE_EFFECTIVENESS_PAL
	ld [hli], a
	ret

.HiddenPowerType:
; Hidden Power's type comes from the user's DVs (see HiddenPowerDamage).
; The move data is reloaded before the move is used.
	ld hl, wBattleMonDVs
	ld a, [hl]
	and %0011
	ld b, a
	ld a, [hl]
	and %0011 << 4
	swap a
	add a
	add a
	or b
	inc a ; skip Normal
	cp BIRD
	jr c, .got_type
	inc a ; skip Bird
	cp UNUSED_TYPES
	jr c, .got_type
	add UNUSED_TYPES_END - UNUSED_TYPES
.got_type
	ld [wPlayerMoveStruct + MOVE_TYPE], a
	ret

HideMoveEffectiveness:
	ld hl, MOVE_EFFECTIVENESS_OAM
	ld bc, 2 * SPRITEOAMSTRUCT_LENGTH
	xor a
	call ByteFill
	ldh a, [rSVBK]
	push af
	ld a, BANK(wOBPals2)
	ldh [rSVBK], a
	ld a, [wMoveEffectivenessShown]
	ld b, a
	xor a
	ld [wMoveEffectivenessShown], a
	pop af
	ldh [rSVBK], a
	ld a, b
	and a
	ret z

; Menus can hold off sprite updates for a few frames while they redraw, so make
; sure the marker is gone before its color is put back, or it flashes black.
	ldh a, [hOAMUpdate]
	push af
	xor a
	ldh [hOAMUpdate], a
	call DelayFrame
	pop af
	ldh [hOAMUpdate], a

	ldh a, [rSVBK]
	push af
	ld a, BANK(wOBPals2)
	ldh [rSVBK], a
	ld hl, wOBPals2 palette MOVE_EFFECTIVENESS_PAL color 3
	ld a, [wMoveEffectivenessSavedColor]
	ld [hli], a
	ld a, [wMoveEffectivenessSavedColor + 1]
	ld [hl], a
	ld a, TRUE
	ldh [hCGBPalUpdate], a
.done
	pop af
	ldh [rSVBK], a
	ret

TypelessMoveEffects:
; damage that ignores type in Gen 2
	db EFFECT_COUNTER
	db EFFECT_MIRROR_COAT
	db EFFECT_FUTURE_SIGHT
	db EFFECT_BEAT_UP
	db -1 ; end

ImmunityOnlyMoveEffects:
; fixed damage that only checks for immunity
	db EFFECT_STATIC_DAMAGE
	db EFFECT_LEVEL_DAMAGE
	db EFFECT_SUPER_FANG
	db EFFECT_PSYWAVE
	db EFFECT_OHKO
	db -1 ; end

MACRO effectiveness_marker
; wTypeMatchup, tiles, color
	db \1
	dw \2
	RGB \3, \4, \5
ENDM

EffectivenessMarkers:
; green is good, black is neutral, red is bad (like the type chart)
	effectiveness_marker SUPER_EFFECTIVE * 2,             EffectivenessMarkerGFX.Times4,       00, 20, 04
	effectiveness_marker SUPER_EFFECTIVE,                 EffectivenessMarkerGFX.Times2,       10, 24, 04
	effectiveness_marker EFFECTIVE,                       EffectivenessMarkerGFX.Times1,       00, 00, 00
	effectiveness_marker NOT_VERY_EFFECTIVE,              EffectivenessMarkerGFX.TimesHalf,    28, 06, 04
	effectiveness_marker NOT_VERY_EFFECTIVE / 2,          EffectivenessMarkerGFX.TimesQuarter, 18, 02, 02
	effectiveness_marker NO_EFFECT,                       EffectivenessMarkerGFX.Times0,       13, 13, 13
	db -1 ; end

MACRO font_glyph
; a font character's tile, by its code
	INCBIN "gfx/font/font.1bpp", (\1 - $80) * LEN_1BPP_TILE, LEN_1BPP_TILE
ENDM

DEF CHAR_TIMES EQU $f1 ; "×"
DEF CHAR_ZERO  EQU $f6 ; "0"

EffectivenessMarkerGFX:
.Times4:
	font_glyph CHAR_TIMES
	font_glyph CHAR_ZERO + 4
.Times2:
	font_glyph CHAR_TIMES
	font_glyph CHAR_ZERO + 2
.Times1:
	font_glyph CHAR_TIMES
	font_glyph CHAR_ZERO + 1
.TimesHalf:
	font_glyph CHAR_TIMES
	db %01000000 ; ½
	db %11000100
	db %01001000
	db %01010000
	db %00101100
	db %01000010
	db %00000100
	db %00001110
.TimesQuarter:
	font_glyph CHAR_TIMES
	db %01000000 ; ¼
	db %11000100
	db %01001000
	db %01010000
	db %00101010
	db %01001010
	db %00001110
	db %00000010
.Times0:
	font_glyph CHAR_TIMES
	font_glyph CHAR_ZERO
