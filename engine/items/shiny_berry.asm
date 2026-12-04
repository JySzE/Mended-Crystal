; The Shiny Berry turns a party mon shiny, shown on the evolution screen: the
; mon animates in its old colors, then turns shiny as balls of light fly out
; (see ShinyBerryEffect and EvolutionAnimation). Found in fruit trees.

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
