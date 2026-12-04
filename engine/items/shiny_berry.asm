; The Shiny Berry turns a party mon shiny, shown on the evolution screen: the
; mon animates in its old colors, then turns shiny as balls of light fly out,
; then sparkles (see ShinyBerryEffect and EvolutionAnimation). Found in fruit
; trees.

ShinyBerry_GetNewDVs:
; Return carry if the Shiny Berry won't have any effect on wCurPartyMon.
; Otherwise, set wShinyBerryNewDVs to its shiny DVs: Defense, Speed and Special
; are 10, and Attack is 3, 7, 11 or 15 (odd, so the HP DV is 8), as close as
; possible to its old Attack while keeping its gender (see GetGender).
	ld a, [wCurPartySpecies]
	cp UNOWN ; a shiny Unown could only be an I or a V
	jr z, .no_effect
	ld a, MON_DVS
	call GetPartyParamLocation
	ld b, h
	ld c, l
	farcall CheckShininess
	jr c, .no_effect

	ld a, MON_DVS
	call GetPartyParamLocation
	ld a, [hl]
	swap a
	and $f
	ld [wShinyBerryOldAttackDV], a
	xor a ; PARTYMON
	ld [wMonType], a
	predef GetGender
	call .GenderCode
	ld [wShinyBerryGender], a

; Try Attack DVs at a distance of 0, 1, 2... from the old one, above then below.
	ld e, 0
.search
	ld a, [wShinyBerryOldAttackDV]
	add e
	call .TryAttackDV
	ret nc
	ld a, [wShinyBerryOldAttackDV]
	sub e
	call .TryAttackDV
	ret nc
	inc e
	ld a, e
	cp 16
	jr c, .search

.no_effect
	scf
	ret

.TryAttackDV:
; a = Attack DV. If it's a shiny one with the same gender, set wShinyBerryNewDVs
; and return nc. Else return carry.
	cp 16
	jr nc, .no ; out of range
	ld d, a
	and %0011
	cp %0011 ; shiny (SHINY_ATK_MASK) and odd
	jr nz, .no
	ld a, d
	swap a
	or SHINY_DEF_DV
	ld [wShinyBerryNewDVs], a
	ld [wTempMonDVs], a
	ld a, SHINY_SPD_DV << 4 | SHINY_SPC_DV
	ld [wShinyBerryNewDVs + 1], a
	ld [wTempMonDVs + 1], a
	push de
	ld a, TEMPMON
	ld [wMonType], a
	predef GetGender
	call .GenderCode
	pop de
	ld b, a
	ld a, [wShinyBerryGender]
	cp b
	ret z ; nc
.no
	scf
	ret

.GenderCode:
; GetGender's result as a = 0 (female), 1 (male) or 2 (genderless)
	ld a, 2
	ret c
	ld a, 0
	ret z
	inc a
	ret

ShinyBerry_MakeShiny:
; wCurPartyMon becomes shiny with wShinyBerryNewDVs.
	ld a, [wCurPartyMon]
	ld hl, wPartyMonNicknames
	call GetNickname
	call CopyName1
	ld hl, .SparklingText
	call PrintText

	ld c, 50
	call DelayFrames

	xor a
	ldh [hBGMapMode], a
	hlcoord 0, 0
	lb bc, 12, SCREEN_WIDTH
	call ClearBox
	ld a, $1
	ldh [hBGMapMode], a
	call ClearSprites

; "Evolve" into itself. The new DVs are put in just before the balls of light,
; so it's shown shiny from then on (see EvolutionAnimation).
	ld a, [wCurPartySpecies]
	ld [wEvolutionOldSpecies], a
	ld [wEvolutionNewSpecies], a
	ld a, TRUE
	ld [wShinyBerryActive], a
	ld [wForceEvolution], a ; B can't stop it (if it ever checks)
	farcall EvolutionAnimation
	xor a
	ld [wShinyBerryActive], a
	ld [wForceEvolution], a
	call ClearSprites
	call ShinyBerry_ApplyDVs ; in case the animation didn't

; Its stats change with its DVs. It keeps the damage it had taken, but won't
; faint from this.
	ld a, [wCurPartySpecies]
	ld [wCurSpecies], a
	call GetBaseData
	ld a, MON_LEVEL
	call GetPartyParamLocation
	ld a, [hl]
	ld [wCurPartyLevel], a

	ld a, MON_MAXHP
	call GetPartyParamLocation
	ld a, [hli]
	ld b, a
	ld c, [hl]
	push bc ; old max HP
	ld a, MON_MAXHP
	call GetPartyParamLocation
	ld d, h
	ld e, l
	ld a, MON_STAT_EXP - 1
	call GetPartyParamLocation
	ld b, TRUE
	predef CalcMonStats

	ld a, MON_MAXHP
	call GetPartyParamLocation
	ld a, [hli]
	ld d, a
	ld e, [hl] ; new max HP
	pop bc ; old max HP
	ld a, MON_HP + 1
	call GetPartyParamLocation
	ld a, [hld]
	or [hl]
	jr z, .got_hp ; fainted
; damage taken = old max HP - HP
	inc hl
	ld a, c
	sub [hl]
	ld c, a
	dec hl
	ld a, b
	sbc [hl]
	ld b, a
; HP = new max HP - damage taken, at least 1
	ld a, e
	sub c
	ld e, a
	ld a, d
	sbc b
	ld d, a
	jr c, .one_hp
	or e
	jr nz, .set_hp
.one_hp
	ld de, 1
.set_hp
	ld a, d
	ld [hli], a
	ld [hl], e
.got_hp

	ld hl, .NowShinyText
	call PrintText
	ld de, MUSIC_NONE
	call PlayMusic
	ld de, SFX_CAUGHT_MON
	call PlaySFX
	call WaitSFX
	ld c, 40
	call DelayFrames
	call ClearTilemap
	jp RestartMapMusic

.SparklingText:
	text "What? @"
	text_ram wStringBuffer2
	text_start
	line "is sparkling!"
	done

.NowShinyText:
	text "Congratulations!"

	para "Your @"
	text_ram wStringBuffer2
	text_start
	line "is now shiny!"
	done

ShinyBerry_ApplyDVs::
; Called by EvolutionAnimation just before the balls of light.
	ld a, MON_DVS
	call GetPartyParamLocation
	ld a, [wShinyBerryNewDVs]
	ld [hli], a
	ld a, [wShinyBerryNewDVs + 1]
	ld [hl], a
	ret

DEF SHINY_SPARKLE_TILE EQU $10 ; in vTiles0, after the balls of light
DEF SHINY_SPARKLE_FLICKER_PAL EQU PAL_BATTLE_OB_BROWN
; the middle of the mon's pic, a little high (in OAM coords: x + 8, y + 16)
DEF SHINY_SPARKLE_X EQU (7 + 7 / 2) * TILE_WIDTH + 4 + 8
DEF SHINY_SPARKLE_Y EQU (2 + 7 / 2) * TILE_WIDTH + 16
DEF SHINY_SPARKLE_STAR_FRAMES EQU 5 * 4

ShinyBerry_Sparkle::
; Called by EvolutionAnimation after the balls of light. The sparkle a shiny
; mon makes in battle (BattleAnim_SendOutMon.Shiny), without the screen flash:
; a star appears every 4 frames in a ring around the mon, 8 in all.
	ld de, ShinySparkleGFX
	ld hl, vTiles0 tile SHINY_SPARKLE_TILE
	lb bc, BANK(ShinySparkleGFX), 7
	call Request2bpp

; The stars flicker between the yellow palette and a lighter one.
	ld hl, .FlickerPal
	ld de, wOBPals1 palette SHINY_SPARKLE_FLICKER_PAL
	ld bc, 1 palettes
	ld a, BANK(wOBPals1)
	call FarCopyWRAM
	ld hl, .FlickerPal
	ld de, wOBPals2 palette SHINY_SPARKLE_FLICKER_PAL
	ld bc, 1 palettes
	ld a, BANK(wOBPals2)
	call FarCopyWRAM
	ld a, TRUE
	ldh [hCGBPalUpdate], a

	ld c, 0 ; frame
.loop
; A new star (with a shine) every 4 frames
	ld a, c
	cp 8 * 4
	jr nc, .no_new_star
	and %11
	jr nz, .no_new_star
	push bc
	ld de, SFX_SHINE
	call PlaySFX
	pop bc
.no_new_star

; d = palette, which changes every 3 frames
	ld a, c
	ld d, -1
.div3
	inc d
	sub 3
	jr nc, .div3
	bit 0, d
	ld d, PAL_BATTLE_OB_YELLOW
	jr z, .got_pal
	ld d, SHINY_SPARKLE_FLICKER_PAL
.got_pal

	push bc
	push de
	call ClearSprites
	pop de
	pop bc
	ld hl, wShadowOAM
	ld b, 0 ; star
.star_loop
; a = star's age = frame - 4 * star
	ld a, b
	add a
	add a
	ld e, a
	ld a, c
	sub e
	jr c, .next_star ; not here yet
	cp SHINY_SPARKLE_STAR_FRAMES
	call c, .DrawStar
.next_star
	inc b
	ld a, b
	cp 8
	jr c, .star_loop

	push bc
	call DelayFrame
	pop bc
	inc c
	ld a, c
	cp 8 * 4 + 32
	jr c, .loop
	jp ClearSprites

.DrawStar:
; a = age, b = star, d = palette, hl = OAM
	push bc
	push de
	srl a
	srl a
	ld e, a ; frame of Frameset_Sparkle: big, small, smaller, small, smaller
	push hl
	ld a, b
	add a
	ld c, a
	ld b, 0
	ld hl, .StarOffsets
	add hl, bc
	ld a, [hli]
	add SHINY_SPARKLE_X
	ld c, a
	ld a, [hl]
	add SHINY_SPARKLE_Y
	ld b, a
	pop hl
	ld a, e
	and a
	jr z, .big

	and 1
	xor 1
	add SHINY_SPARKLE_TILE
	ld e, a
	ld a, b
	sub 4
	ld [hli], a ; y
	ld a, c
	sub 4
	ld [hli], a ; x
	ld a, e
	ld [hli], a ; tile
	ld a, d
	ld [hli], a ; attributes
	pop de
	pop bc
	ret

.big
; four mirrored quarters
	ld a, b
	sub 8
	ld b, a
	ld a, c
	sub 8
	ld c, a
	ld e, 0
	call .PutBigQuarter
	ld a, c
	add 8
	ld c, a
	ld e, X_FLIP
	call .PutBigQuarter
	ld a, b
	add 8
	ld b, a
	ld e, X_FLIP | Y_FLIP
	call .PutBigQuarter
	ld a, c
	sub 8
	ld c, a
	ld e, Y_FLIP
	call .PutBigQuarter
	pop de
	pop bc
	ret

.PutBigQuarter:
	ld a, b
	ld [hli], a ; y
	ld a, c
	ld [hli], a ; x
	ld a, SHINY_SPARKLE_TILE + 6
	ld [hli], a ; tile
	ld a, d
	or e
	ld [hli], a ; attributes
	ret

.StarOffsets:
; x, y: a circle of radius 16, as an enemy's shiny sparkle in battle
	db -16,   0
	db -11,  11
	db   0,  16
	db  11,  11
	db  16,   0
	db  11, -11
	db   0, -16
	db -11, -11

.FlickerPal:
; PAL_BATTLE_OB_YELLOW, a shade lighter
	RGB 31, 31, 31
	RGB 31, 31, 31
	RGB 31, 31, 07
	RGB 31, 16, 01

ShinySparkleGFX:
INCBIN "gfx/battle_anims/speed.2bpp", 0, 7 * LEN_2BPP_TILE
