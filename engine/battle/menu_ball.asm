; In wild battles, once a ball has been thrown, the battle menu shows the last
; ball thrown this battle beside the time of day icon, with how many are left. It wobbles like a ball during a catch.
; Pressing START throws it (see LoadBattleMenu and BattlePack).

DEF BATTLE_MENU_BALL_TILE EQU 4 ; vTiles0; the time of day icon uses 0-3
DEF BATTLE_MENU_BALL_OAM EQUS "wShadowOAMSprite04" ; the time of day icon uses 00-03
DEF BATTLE_MENU_BALL_X EQU 36 ; pixels; centered over the count
DEF BATTLE_MENU_BALL_Y EQU 112

; Same timing as the catch wobble (Frameset_PokeBall5), then a rest.
DEF BALL_WOBBLE_FRAMES EQU 7
DEF BALL_REST_FRAMES EQU 120 ; 2 seconds
DEF BALL_WOBBLE_CYCLE EQU 5 * BALL_WOBBLE_FRAMES + BALL_REST_FRAMES

ShowBattleMenuBall:
	xor a
	ld [wBattleMenuBallShown], a
	ld a, [wBattleMode]
	dec a ; WILD_BATTLE?
	ret nz
	ld a, [wBattleType]
	cp BATTLETYPE_TUTORIAL
	ret z
	cp BATTLETYPE_CONTEST
	ret z
	call FindLastBallThrown
	ret nc

; how many are left, under the ball
	push hl
	hlcoord 4, 16
	ld a, "×"
	ld [hli], a
	ld a, " "
	ld [hli], a
	ld [hld], a
	pop de
	lb bc, PRINTNUM_LEADINGZEROS | 1, 2 ; ×09, not ×9
	call PrintNum

	ld de, BattleMenuBallGFX
	ld hl, vTiles0 tile BATTLE_MENU_BALL_TILE
	lb bc, BANK(BattleMenuBallGFX), 6
	call Request2bpp

; Color it like the thrown ball. The colors are borrowed from a palette that
; move animations use, so they're put back by HideBattleMenuBall.
	ldh a, [rSVBK]
	push af
	ld a, BANK(wOBPals2)
	ldh [rSVBK], a
	ld hl, wOBPals2 palette PAL_BATTLE_OB_RED color 1
	ld de, wBattleMenuBallSavedPal
	ld bc, 2 * PAL_COLOR_SIZE
	call CopyBytes
	pop af
	ldh [rSVBK], a
	ld a, [wCurItem]
	push af
	ld a, [wLastBallThrown]
	ld [wCurItem], a
	farcall LoadBattleAnimGFX.LoadBallPalette
	pop af
	ld [wCurItem], a

	xor a
	ld [wBattleMenuBallTimer], a
	call SetBattleMenuBallPose
	ldh a, [hVBlankCounter]
	ld [wBattleMenuBallLastVBlank], a
	ld a, TRUE
	ld [wBattleMenuBallShown], a
	ret

FindLastBallThrown:
; Return carry and hl = its quantity if any of the last ball thrown are left.
; If it ran out, move up to the next better ball in BallUpgradeOrder that the
; player has. It never moves back down, and the Master Ball is never picked.
	ld a, [wLastBallThrown]
	and a
	ret z
	call FindBallInPack
	ret c
	ld a, [wLastBallThrown]
	ld b, a
	ld hl, BallUpgradeOrder
.find_in_order
	ld a, [hli]
	cp -1
	ret z ; not in the order (e.g. one of Kurt's balls), so nothing to move up to
	cp b
	jr nz, .find_in_order
.next_better
	ld a, [hli]
	cp -1
	ret z ; none better left
	push hl
	push af
	call FindBallInPack
	jr c, .move_up
	pop af
	pop hl
	jr .next_better

.move_up
	pop af
	ld [wLastBallThrown], a
	pop de ; BallUpgradeOrder pointer
	scf
	ret

BallUpgradeOrder:
	db POKE_BALL
	db GREAT_BALL
	db ULTRA_BALL
	db -1 ; end

FindBallInPack:
; a = ball. Return carry and hl = its quantity if any are in the Pack.
	ld b, a
	ld hl, wBalls ; ball, quantity pairs, ended by -1
.loop
	ld a, [hli]
	cp -1
	jr z, .none
	cp b
	jr z, .found
	inc hl
	jr .loop

.found
	ld a, [hl]
	and a
	ret z
	scf
	ret

.none
	and a
	ret

AnimateBattleMenuBall:
; Called while the battle menu waits for input, which can be many times a frame.
	ldh a, [hVBlankCounter]
	ld hl, wBattleMenuBallLastVBlank
	cp [hl]
	ret z
	ld [hl], a
	ld hl, wBattleMenuBallTimer
	ld a, [hl]
	inc a
	cp BALL_WOBBLE_CYCLE
	jr c, .ok
	xor a
.ok
	ld [hl], a
	; fallthrough

SetBattleMenuBallPose:
; a = frame of the wobble cycle
	ld hl, BattleMenuBallPoses.Upright
	cp 1 * BALL_WOBBLE_FRAMES
	jr c, .got_pose
	ld hl, BattleMenuBallPoses.TiltRight
	cp 2 * BALL_WOBBLE_FRAMES
	jr c, .got_pose
	ld hl, BattleMenuBallPoses.Upright
	cp 3 * BALL_WOBBLE_FRAMES
	jr c, .got_pose
	ld hl, BattleMenuBallPoses.TiltLeft
	cp 4 * BALL_WOBBLE_FRAMES
	jr c, .got_pose
	ld hl, BattleMenuBallPoses.Upright
.got_pose
	ld de, BATTLE_MENU_BALL_OAM
	ld c, 4
.loop
	ld a, [hli] ; y
	ld [de], a
	inc de
	ld a, [hli] ; x
	ld [de], a
	inc de
	ld a, [hli] ; tile
	ld [de], a
	inc de
	ld a, [hli] ; attributes
	ld [de], a
	inc de
	dec c
	jr nz, .loop
	ret

HideBattleMenuBall:
	ld a, [wBattleMenuBallShown]
	and a
	ret z
	xor a
	ld [wBattleMenuBallShown], a

	ld hl, BATTLE_MENU_BALL_OAM
	ld bc, 4 * SPRITEOAMSTRUCT_LENGTH
	xor a
	call ByteFill
; Make sure the ball is gone before its colors are put back, or it can flash.
	ldh a, [hOAMUpdate]
	push af
	xor a
	ldh [hOAMUpdate], a
	call DelayFrame
	pop af
	ldh [hOAMUpdate], a

	hlcoord 4, 16
	ld a, " "
	ld [hli], a
	ld [hli], a
	ld [hl], a

	ldh a, [rSVBK]
	push af
	ld a, BANK(wOBPals2)
	ldh [rSVBK], a
	ld hl, wBattleMenuBallSavedPal
	ld de, wOBPals2 palette PAL_BATTLE_OB_RED color 1
	ld bc, 2 * PAL_COLOR_SIZE
	call CopyBytes
	pop af
	ldh [rSVBK], a
	ld a, TRUE
	ldh [hCGBPalUpdate], a
	ret

MACRO battle_menu_ball_sprite
; x tile, y tile, tile offset, attributes
	db BATTLE_MENU_BALL_Y + \2 * TILE_WIDTH + 2 * TILE_WIDTH ; OAM y is 16 pixels down
	db BATTLE_MENU_BALL_X + \1 * TILE_WIDTH + TILE_WIDTH ; OAM x is 8 pixels right
	db BATTLE_MENU_BALL_TILE + \3
	db PAL_BATTLE_OB_RED | \4
ENDM

BattleMenuBallPoses:
; The catch wobble's sprites (BATTLE_ANIM_OAMSET_0A and 0B)
.Upright:
	battle_menu_ball_sprite 0, 0, 0, 0
	battle_menu_ball_sprite 1, 0, 0, X_FLIP
	battle_menu_ball_sprite 0, 1, 1, 0
	battle_menu_ball_sprite 1, 1, 1, X_FLIP
.TiltRight:
	battle_menu_ball_sprite 0, 0, 2, 0
	battle_menu_ball_sprite 1, 0, 3, 0
	battle_menu_ball_sprite 0, 1, 4, 0
	battle_menu_ball_sprite 1, 1, 5, 0
.TiltLeft:
	battle_menu_ball_sprite 0, 0, 3, X_FLIP
	battle_menu_ball_sprite 1, 0, 2, X_FLIP
	battle_menu_ball_sprite 0, 1, 5, X_FLIP
	battle_menu_ball_sprite 1, 1, 4, X_FLIP

BattleMenuBallGFX:
INCBIN "gfx/battle_anims/pokeball.2bpp", 0, 6 * LEN_2BPP_TILE
