; Wild battles in the Safari Game. They work like Red and Blue's: you throw
; SAFARI BALLs, bait, and rocks yourself, and your party stays out of it.
; Script_startbattle sets BATTLETYPE_SAFARI, and DoBattle jumps here.

; The wild #MON's chance of fleeing each turn, out of 256, is half its base Speed
; plus this. Bait halves it and a rock makes it 1.5 times as high, for a few turns.
DEF SAFARI_FLEE_BONUS EQU 8

; How long bait and rocks last, counting the turn you throw them: this many
; turns, or up to 2 more.
DEF SAFARI_MIN_EATING_TURNS EQU 3
DEF SAFARI_MIN_ANGRY_TURNS  EQU 2

SafariBattle::
.loop
	call .DrawScreen
	farcall SafariBattleMenu
	ld a, TRUE
	ldh [hBGMapMode], a
	ld a, [wBattleMenuCursorPosition]
	dec a
	jr z, .ball
	dec a
	jr z, .bait
	dec a
	jr z, .rock
; run
	call SafariBattle_Run
	ret c
	jr .loop

.ball
	call SafariBattle_ThrowBall
	ret c ; caught
	jr z, .loop ; the box is full
	jr .wild_mon_turn

.bait
	call SafariBattle_ThrowBait
	jr .wild_mon_turn

.rock
	call SafariBattle_ThrowRock

.wild_mon_turn
	ld a, [wSafariBallsRemaining]
	and a
	jr z, .out_of_balls
	call SafariBattle_PrintMood
	call SafariBattle_CheckFlee
	jr nc, .loop
	ld a, [wOptions2]
	bit BATTLE_ANIM_SPEED, a
	jr nz, .fled_fast
	farcall WildFled_EnemyFled_LinkBattleCanceled
	jr .quick_exit

.fled_fast
; In 2x, the text shows while the run sound plays, like in PrintGotAwaySafely.
	call SafeLoadTempTilemapToTilemap
	call SafariBattle_SetDraw
	ld a, $ff
	ld [wCurSFX], a ; lowest priority, so the run sound can cut off the last one
	ld de, SFX_RUN
	call PlaySFX
	xor a
	ld [wCurSFX], a ; top priority, so the prompt's click can't cut it off
	ld hl, BattleText_WildFled
	call StdBattleTextbox
	jr .quick_exit

.out_of_balls
	ld hl, BattleText_OutOfSafariBalls
	call StdBattleTextbox
	call SafariBattle_SetDraw
.quick_exit
; With the 2x battle speed, fade out faster, like when you run.
	ld a, TRUE
	ld [wBattleQuickExit], a
	ret

.DrawScreen:
	xor a
	ldh [hBGMapMode], a
	call LoadTempTilemapToTilemap
	farcall EmptyBattleTextbox
	call UpdateBattleHuds
	farcall EmptyBattleTextbox
	jp LoadTilemapToTempTilemap

SafariBattle_SetDraw:
	ld a, [wBattleResult]
	and BATTLERESULT_BITMASK
	add DRAW
	ld [wBattleResult], a
	ret

SafariBattle_Run:
; Return carry if you got away. Like any wild battle, you can't run from a
; shiny #MON.
	farcall BattleCheckEnemyShininess
	jr c, .shiny
	call SafariBattle_SetDraw
	ld de, SFX_RUN
	call WaitPlaySFX
	farcall PrintGotAwaySafely
	call LoadTilemapToTempTilemap
	ld a, TRUE
	ld [wBattleQuickExit], a
	scf
	ret

.shiny
	ld hl, BattleText_CantEscape
	call StdBattleTextbox
	and a
	ret

SafariBattle_ThrowBall:
; Return carry if it was caught, or z if the ball couldn't be thrown.
	call LoadStandardMenuHeader
	call ClearSprites
	ld a, SAFARI_BALL
	ld [wCurItem], a
	call DoItemEffect ; also takes it from wSafariBallsRemaining
	ld a, [wWildMon]
	and a
	jr nz, .caught

	xor a
	ldh [hBGMapMode], a
	farcall _LoadBattleFontsHPBar
	call ClearSprites
	call ExitMenu
	call UpdateBattleHuds
	call WaitBGMap
	call LoadTilemapToTempTilemap
	call ClearWindowData
	farcall FinishBattleAnim
	ld a, [wItemEffectSucceeded]
	sub 2 ; not used because the box is full?
	ret z
	or 1 ; nz, nc
	ret

.caught
	xor a
	ld [wWildMon], a
	ld a, [wBattleResult]
	and BATTLERESULT_BITMASK
	ld [wBattleResult], a ; WIN
	call ClearWindowData
	call SetPalettes
	scf
	ret

SafariBattle_ThrowBait:
; Bait makes it less likely to flee, and calms it down if it was angry. Unlike
; in Red and Blue, it doesn't lower the catch rate.
	ld hl, BattleText_ThrewBait
	call StdBattleTextbox
	xor a
	ld [wSafariMonAngerCount], a
	ld hl, wSafariMonEating
	ld c, SAFARI_MIN_EATING_TURNS
	ld de, ANIM_SAFARI_BAIT
	jr SafariBattle_ThrowBaitOrRock

SafariBattle_ThrowRock:
; A rock makes it more likely to flee, but doubles its catch rate for the rest
; of the battle. More rocks don't raise it further.
	ld hl, BattleText_ThrewRock
	call StdBattleTextbox
	ld a, [wEnemyMonSpecies]
	ld [wCurSpecies], a
	call GetBaseData
	ld a, [wBaseCatchRate]
	add a
	jr nc, .got_rate
	ld a, $ff
.got_rate
	ld [wEnemyMonCatchRate], a
	xor a
	ld [wSafariMonEating], a
	ld hl, wSafariMonAngerCount
	ld c, SAFARI_MIN_ANGRY_TURNS
	ld de, ANIM_SAFARI_ROCK
	; fallthrough

SafariBattle_ThrowBaitOrRock:
; Set the counter at hl to c turns, or up to 2 more, and play animation de.
.random
	call Random
	and %11
	cp 3
	jr nc, .random
	add c
	ld [hl], a

	ld a, e
	ld [wFXAnimID], a
	ld a, d
	ld [wFXAnimID + 1], a
	xor a
	ldh [hBattleTurn], a
	ld [wNumHits], a
	predef PlayBattleAnim
	ld c, 20
	ld a, [wOptions2]
	bit BATTLE_ANIM_SPEED, a
	jr z, .delay
	ld c, 20 / 4
.delay
	jp DelayFrames

SafariBattle_CheckFlee:
; Return carry if the wild #MON flees. This also uses up a turn of eating or
; being angry.
	ld a, [wEnemyMonSpecies]
	ld [wCurSpecies], a
	call GetBaseData
	ld a, [wBaseSpeed]
	srl a
	add SAFARI_FLEE_BONUS
	ld b, a

	ld hl, wSafariMonEating
	ld a, [hl]
	and a
	jr z, .not_eating
	dec [hl]
	srl b
.not_eating

	ld hl, wSafariMonAngerCount
	ld a, [hl]
	and a
	jr z, .not_angry
	dec [hl]
	ld a, b
	srl a
	add b
	ld b, a
.not_angry

	call Random
	cp b
	ret

SafariBattle_PrintMood:
; Say so if it's eating or angry.
	ld hl, BattleText_WildMonIsEating
	ld a, [wSafariMonEating]
	and a
	jr nz, .print
	ld hl, BattleText_WildMonIsAngry
	ld a, [wSafariMonAngerCount]
	and a
	ret z
.print
	push hl
	call SafeLoadTempTilemapToTilemap
	pop hl
	jp StdBattleTextbox
