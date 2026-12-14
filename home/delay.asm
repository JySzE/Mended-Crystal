DelayFrame::
; Wait for one frame
	ld a, 1
	ld [wVBlankOccurred], a

; Wait for the next VBlank, halting to conserve battery
.halt
	halt
	nop
	ld a, [wVBlankOccurred]
	and a
	jr nz, .halt
	ret

BattleDelayFrames::
; Wait c frames, or half as many in 2x. c must be at least 2.
	ld a, [wOptions2]
	bit BATTLE_ANIM_SPEED, a
	jr z, DelayFrames
	srl c
	; fallthrough

DelayFrames::
; Wait c frames
	call DelayFrame
	dec c
	jr nz, DelayFrames
	ret
