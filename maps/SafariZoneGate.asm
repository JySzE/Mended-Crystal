	object_const_def
	const SAFARIZONEGATE_OFFICER1
	const SAFARIZONEGATE_OFFICER2

SafariZoneGate_MapScripts:
	def_scene_scripts

	def_callbacks

SafariZoneGateRightDoorScript:
	applymovement PLAYER, SafariZoneGateStepLeftMovement
SafariZoneGateLeftDoorScript:
	turnobject PLAYER, LEFT
	checkflag ENGINE_SAFARI_ZONE
	iftrue .LeavingEarly
	opentext
	writetext SafariZoneGateWelcomeText
	promptbutton
	special PlaceMoneyTopRight
	writetext SafariZoneGateWouldYouLikeToJoinText
	yesorno
	iffalse .Declined
	checkmoney YOUR_MONEY, SAFARI_GAME_FEE
	ifequal HAVE_LESS, .NotEnoughMoney
	takemoney YOUR_MONEY, SAFARI_GAME_FEE
	special PlaceMoneyTopRight
	playsound SFX_TRANSACTION
	waitsfx
	writetext SafariZoneGateThatllBe500Text
	promptbutton
	writetext SafariZoneGateReceivedSafariBallsText
	playsound SFX_ITEM
	waitsfx
	promptbutton
	writetext SafariZoneGateCallYouOnThePAText
	waitbutton
	closetext
	callasm StartSafariGame
	setflag ENGINE_SAFARI_ZONE
	sjump .EnterSafariZone

.LeavingEarly:
	opentext
	writetext SafariZoneGateLeavingEarlyText
	yesorno
	iffalse .KeepPlaying
	writetext SafariZoneGateReturnSafariBallsText
	waitbutton
	closetext
	clearflag ENGINE_SAFARI_ZONE
	applymovement PLAYER, SafariZoneGateLeaveMovement
	end

.KeepPlaying:
	writetext SafariZoneGateGoodLuckText
	waitbutton
	closetext
.EnterSafariZone:
	applymovement PLAYER, SafariZoneGateEnterMovement
	playsound SFX_ENTER_DOOR
	special FadeOutPalettes
	waitsfx
	warpfacing UP, SAFARI_ZONE_CENTER, 14, 25
	end

.NotEnoughMoney:
	writetext SafariZoneGateNotEnoughMoneyText
	sjump .StepBack

.Declined:
	writetext SafariZoneGatePleaseComeAgainText
.StepBack:
	waitbutton
	closetext
	applymovement PLAYER, SafariZoneGateStepBackMovement
	end

SafariZoneGateOfficer1Script:
	jumptextfaceplayer SafariZoneGateWelcomeText

SafariZoneGateOfficer2Script:
	faceplayer
	opentext
	writetext SafariZoneGateFirstTimeHereText
	yesorno
	iffalse .Regular
	writetext SafariZoneGateExplanationText
	waitbutton
	closetext
	end

.Regular:
	writetext SafariZoneGateRegularText
	waitbutton
	closetext
	end

SafariZoneGateStepLeftMovement:
	step LEFT
	step_end

SafariZoneGateEnterMovement:
	step UP
	step_end

SafariZoneGateStepBackMovement:
	step DOWN
	step_end

SafariZoneGateLeaveMovement:
	step DOWN
	step DOWN
	step DOWN
	step_end

SafariZoneGateWelcomeText:
	text "Welcome to the"
	line "SAFARI ZONE!"
	done

SafariZoneGateWouldYouLikeToJoinText:
	text "For just ¥500,"
	line "you can catch all"
	cont "the #MON you"
	cont "want in the park!"

	para "Would you like to"
	line "join the hunt?"
	done

SafariZoneGateThatllBe500Text:
	text "That'll be ¥500"
	line "please!"

	para "We only use a"
	line "special # BALL"
	cont "here."
	done

SafariZoneGateReceivedSafariBallsText:
	text "<PLAYER> received"
	line "30 SAFARI BALLs!"
	done

SafariZoneGateCallYouOnThePAText:
	text "We'll call you on"
	line "the PA when you"
	cont "run out of time"
	cont "or SAFARI BALLs!"
	done

SafariZoneGatePleaseComeAgainText:
	text "OK! Please come"
	line "again!"
	done

SafariZoneGateNotEnoughMoneyText:
	text "Oops! Not enough"
	line "money!"
	done

SafariZoneGateLeavingEarlyText:
	text "Leaving early?"
	done

SafariZoneGateReturnSafariBallsText:
	text "Please return any"
	line "SAFARI BALLs you"
	cont "have left."
	done

SafariZoneGateGoodLuckText:
	text "Good luck!"
	done

SafariZoneGateFirstTimeHereText:
	text "Hi! Is it your"
	line "first time here?"
	done

SafariZoneGateExplanationText:
	text "SAFARI ZONE has 4"
	line "zones in it."

	para "Each zone has"
	line "different kinds"
	cont "of #MON. Use"
	cont "SAFARI BALLs to"
	cont "catch them!"

	para "When you run out"
	line "of time or SAFARI"
	cont "BALLs, it's game"
	cont "over for you!"

	para "Before you go,"
	line "open an unused"
	cont "#MON BOX so"
	cont "there's room for"
	cont "new #MON!"
	done

SafariZoneGateRegularText:
	text "Sorry, you're a"
	line "regular here!"
	done

SafariZoneGate_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4,  0, SAFARI_ZONE_CENTER, 1
	warp_event  5,  0, SAFARI_ZONE_CENTER, 2
	warp_event  4,  7, FUCHSIA_CITY, 7
	warp_event  5,  7, FUCHSIA_CITY, 7

	def_coord_events
	coord_event  4,  1, SCENE_ALWAYS, SafariZoneGateLeftDoorScript
	coord_event  5,  1, SCENE_ALWAYS, SafariZoneGateRightDoorScript

	def_bg_events

	def_object_events
	object_event  3,  1, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, SafariZoneGateOfficer1Script, -1
	object_event  0,  4, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, SafariZoneGateOfficer2Script, -1
