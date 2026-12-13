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
	writetext SafariZoneGateFeesText
	promptbutton
.ChooseGame:
	special PlaceMoneyTopRight
	writetext SafariZoneGateHowLongText
	loadmenu .MenuHeader
	verticalmenu
	closewindow
	ifequal 1, .RegularGame
	ifequal 2, .LongGame
	writetext SafariZoneGatePleaseComeAgainText
	waitbutton
	closetext
	applymovement PLAYER, SafariZoneGateStepBackMovement
	end

.RegularGame:
	checkmoney YOUR_MONEY, SAFARI_GAME_FEE
	ifequal HAVE_LESS, .NotEnoughMoney
	takemoney YOUR_MONEY, SAFARI_GAME_FEE
	callasm StartSafariGame
	special PlaceMoneyTopRight
	playsound SFX_TRANSACTION
	waitsfx
	writetext SafariZoneGateRegularFeeText
	promptbutton
	writetext SafariZoneGateSpecialBallText
	promptbutton
	writetext SafariZoneGateReceivedSafariBallsText
	sjump .ReceivedSafariBalls

.LongGame:
	checkmoney YOUR_MONEY, SAFARI_LONG_GAME_FEE
	ifequal HAVE_LESS, .NotEnoughMoney
	takemoney YOUR_MONEY, SAFARI_LONG_GAME_FEE
	callasm StartLongSafariGame
	special PlaceMoneyTopRight
	playsound SFX_TRANSACTION
	waitsfx
	writetext SafariZoneGateLongFeeText
	promptbutton
	writetext SafariZoneGateSpecialBallText
	promptbutton
	writetext SafariZoneGateReceivedMoreSafariBallsText
.ReceivedSafariBalls:
	playsound SFX_ITEM
	waitsfx
	promptbutton
	writetext SafariZoneGateCallYouOnThePAText
	waitbutton
	closetext
	setflag ENGINE_SAFARI_ZONE
	sjump .EnterSafariZone

.NotEnoughMoney:
	writetext SafariZoneGateNotEnoughMoneyText
	promptbutton
	sjump .ChooseGame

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

.MenuHeader:
	db MENU_BACKUP_TILES ; flags
	menu_coords 0, 4, SCREEN_WIDTH - 1, TEXTBOX_Y - 1
	dw .MenuData
	db 1 ; default option

.MenuData:
	db STATICMENU_CURSOR ; flags
	db 3 ; items
	db "{d:SAFARI_GAME_STEPS} STEPS    ¥{d:SAFARI_GAME_FEE}@"
	db "{d:SAFARI_LONG_GAME_STEPS} STEPS   ¥{d:SAFARI_LONG_GAME_FEE}@"
	db "CANCEL@"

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

SafariZoneGateFeesText:
	text "For just ¥500,"
	line "you can catch all"
	cont "the #MON you"
	cont "want in the park!"

	para "For ¥1000, you get"
	line "twice the time"
	cont "and SAFARI BALLs!"
	done

SafariZoneGateHowLongText:
	text "How long would you"
	line "like to play?"
	done

SafariZoneGateRegularFeeText:
	text "That'll be ¥500"
	line "please!"
	done

SafariZoneGateLongFeeText:
	text "That'll be ¥1000"
	line "please!"
	done

SafariZoneGateSpecialBallText:
	text "We only use a"
	line "special # BALL"
	cont "here."
	done

SafariZoneGateReceivedSafariBallsText:
	text "<PLAYER> received"
	line "30 SAFARI BALLs!"
	done

SafariZoneGateReceivedMoreSafariBallsText:
	text "<PLAYER> received"
	line "60 SAFARI BALLs!"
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
