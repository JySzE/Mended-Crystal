; The Safari Game: 30 SAFARI BALLs and 500 steps, like in Red and Blue, or 60
; SAFARI BALLs and 999 steps for twice the fee.
; It starts and ends in maps/SafariZoneGate.asm.

StartSafariGame::
	ld hl, wStatusFlags2
	res STATUSFLAGS2_SAFARI_LONG_GAME_F, [hl]
	ld a, SAFARI_GAME_BALLS
	ld bc, SAFARI_GAME_STEPS
	jr StartSafariGameWithBallsAndSteps

StartLongSafariGame::
	ld hl, wStatusFlags2
	set STATUSFLAGS2_SAFARI_LONG_GAME_F, [hl]
	ld a, SAFARI_LONG_GAME_BALLS
	ld bc, SAFARI_LONG_GAME_STEPS
	; fallthrough

StartSafariGameWithBallsAndSteps:
	ld [wSafariBallsRemaining], a
	ld a, b
	ld [wSafariTimeRemaining], a ; big-endian, for PrintNum
	ld a, c
	ld [wSafariTimeRemaining + 1], a
	ret

CountSafariGameStep::
; Return carry if that was the last step.
	ld hl, wStatusFlags2
	bit STATUSFLAGS2_SAFARI_GAME_F, [hl]
	jr z, .nope
	ld hl, wSafariTimeRemaining
	ld a, [hli]
	or [hl]
	jr z, .time_up
	ld a, [hl]
	sub 1
	ld [hld], a
	jr nc, .no_borrow
	dec [hl]
.no_borrow
	ld a, [hli]
	or [hl]
	jr z, .time_up
.nope
	and a
	ret

.time_up
	ld a, BANK(SafariGameTimeUpScript)
	ld hl, SafariGameTimeUpScript
	jp CallScript

CheckSafariGameOutOfBalls::
; Return carry if you've used your last SAFARI BALL. This is checked once no
; script is running, so it waits for the battle's event to end.
	ld hl, wStatusFlags2
	bit STATUSFLAGS2_SAFARI_GAME_F, [hl]
	jr z, .nope
	ld a, [wSafariBallsRemaining]
	and a
	ret nz
	ld a, BANK(SafariGameOverScript)
	ld hl, SafariGameOverScript
	jp CallScript

.nope
	and a
	ret

SafariGameTimeUpScript:
	playsound SFX_ELEVATOR_END
	opentext
	writetext SafariGameTimeUpText
	promptbutton
	sjump SafariGameReturnToGateScript

SafariGameOverScript:
	playsound SFX_ELEVATOR_END
	opentext
SafariGameReturnToGateScript:
	writetext SafariGameOverText
	waitbutton
	closetext
	special FadeOutPalettes
	waitsfx
	warpfacing LEFT, SAFARI_ZONE_GATE, 4, 1
	opentext
	writetext SafariGameGoodHaulText
	waitbutton
	closetext
	clearflag ENGINE_SAFARI_ZONE
	applymovement PLAYER, SafariGameLeaveMovement
	end

SafariGameLeaveMovement:
	step DOWN
	step DOWN
	step DOWN
	step_end

SafariGameTimeUpText:
	text "PA: Ding-dong!"

	para "Time's up!"
	prompt

SafariGameOverText:
	text "PA: Your time in"
	line "the SAFARI ZONE is"
	cont "over!"
	done

SafariGameGoodHaulText:
	text "Did you get a"
	line "good haul?"
	cont "Come again!"
	done
