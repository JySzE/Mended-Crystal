	object_const_def
	const SAFARIZONESECRETHOUSE_WARDEN

SafariZoneSecretHouse_MapScripts:
	def_scene_scripts

	def_callbacks

SafariZoneSecretHouseWardenScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_LEFTOVERS_FROM_SAFARI_ZONE
	iftrue .GotLeftovers
	writetext SafariZoneSecretHouseYouHaveWonText
	promptbutton
	verbosegiveitem LEFTOVERS
	iffalse .NoRoom
	setevent EVENT_GOT_LEFTOVERS_FROM_SAFARI_ZONE
.GotLeftovers:
	writetext SafariZoneSecretHouseLeftoversText
	waitbutton
	closetext
	end

.NoRoom:
	writetext SafariZoneSecretHouseNoRoomText
	waitbutton
	closetext
	end

SafariZoneSecretHouseYouHaveWonText:
	text "WARDEN: Ah! You"
	line "found the SECRET"
	cont "HOUSE!"

	para "The last one to"
	line "get here was a boy"
	cont "named RED, three"
	cont "years ago!"

	para "Congratulations!"
	line "You've won our"
	cont "campaign prize!"
	done

SafariZoneSecretHouseLeftoversText:
	text "I was saving those"
	line "LEFTOVERS for"
	cont "lunch, but you"
	cont "earned them!"

	para "Let a #MON hold"
	line "them, and it will"
	cont "regain a little HP"
	cont "each turn in"
	cont "battle."
	done

SafariZoneSecretHouseNoRoomText:
	text "You don't have"
	line "room for this"
	cont "fabulous prize!"
	done

SafariZoneSecretHouse_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, SAFARI_ZONE_WEST, 7
	warp_event  3,  7, SAFARI_ZONE_WEST, 7

	def_coord_events

	def_bg_events

	def_object_events
	object_event  3,  3, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, SafariZoneSecretHouseWardenScript, -1
