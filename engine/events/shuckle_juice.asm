; After a battle where Shuckle turned its held Berry into Berry Juice, say so,
; and offer to give it another Berry from the Pack (see CheckShuckleBerryJuice).

	const_def 1 ; ShuckleJuice_Setup results (FALSE if it isn't holding the juice)
	const SHUCKLEJUICE_NO_BERRY
	const SHUCKLEJUICE_HAS_BERRY

ShuckleMadeBerryJuiceScript::
	callasm ShuckleJuice_Setup
	iffalse .end
	showemote EMOTE_SHOCK, PLAYER, 30 ; the "!" from a fishing bite
	opentext
	writetext .MadeJuiceText
	ifequal SHUCKLEJUICE_NO_BERRY, .done
	promptbutton
	writetext .GiveAnotherText
	yesorno
	iffalse .close
	callasm ShuckleJuice_GiveBerry
	iffalse .no_room
	writetext .SwappedText
	sjump .done

.no_room
	writetext .NoRoomText
.done
	waitbutton
.close
	closetext
.end
	end

.MadeJuiceText:
	text_far _ShuckleMadeBerryJuiceText
	text_end

.GiveAnotherText:
	text_far _ShuckleGiveAnotherBerryText
	text_end

.SwappedText:
	text_far _ShuckleTookBerryJuiceText
	text_end

.NoRoomText:
	text_far _ShuckleNoRoomForBerryJuiceText
	text_end

ShuckleJuice_Setup:
; wCurPartyMon = the Shuckle. Script var = FALSE if it isn't holding the
; Berry Juice anymore, else whether there's a Berry in the Pack to give it.
	ld a, [wCurPartyMon]
	ld hl, wPartyCount
	cp [hl]
	jr nc, .no
	ld e, a
	ld d, 0
	ld hl, wPartySpecies
	add hl, de
	ld a, [hl]
	cp SHUCKLE
	jr nz, .no
	ld a, MON_ITEM
	call GetPartyParamLocation
	ld a, [hl]
	cp BERRY_JUICE
	jr nz, .no

	ld a, [wCurPartyMon]
	ld hl, wPartyMonNicknames
	call GetNickname
	ld hl, wStringBuffer1
	ld de, wStringBuffer3
	ld bc, MON_NAME_LENGTH
	call CopyBytes

	ld a, BERRY
	ld [wCurItem], a
	ld hl, wNumItems
	call CheckItem
	ld a, SHUCKLEJUICE_NO_BERRY
	jr nc, .done
	ld a, SHUCKLEJUICE_HAS_BERRY
.done
	ld [wScriptVar], a
	ret

.no
	xor a ; FALSE
	ld [wScriptVar], a
	ret

ShuckleJuice_GiveBerry:
; Put the Berry Juice in the Pack and give the Shuckle a Berry.
; Script var = FALSE if there's no room for the Berry Juice.
	ld a, BERRY_JUICE
	ld [wCurItem], a
	ld a, 1
	ld [wItemQuantityChange], a
	ld hl, wNumItems
	call ReceiveItem
	jr nc, .no_room
	ld a, BERRY
	ld [wCurItem], a
	ld a, 1
	ld [wItemQuantityChange], a
	ld hl, wNumItems
	call TossItem
	ld a, MON_ITEM
	call GetPartyParamLocation
	ld [hl], BERRY
	ld a, TRUE
	ld [wScriptVar], a
	ret

.no_room
	xor a ; FALSE
	ld [wScriptVar], a
	ret
