	object_const_def
	const SAFARIZONESECRETHOUSE_FISHING_GURU

SafariZoneSecretHouse_MapScripts:
	def_scene_scripts

	def_callbacks

SafariZoneSecretHouseFishingGuruScript:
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
	text "Ah! Finally!"

	para "You're the first"
	line "person to reach"
	cont "the SECRET HOUSE!"

	para "I was getting"
	line "worried that no"

	para "one would win our"
	line "campaign prize."

	para "Congratulations!"
	line "You have won!"
	done

SafariZoneSecretHouseLeftoversText:
	text "Let a #MON hold"
	line "those LEFTOVERS."

	para "It will nibble on"
	line "them and regain a"

	para "little HP each"
	line "turn in battle."

	para "They're very rare,"
	line "so take good care"
	cont "of them!"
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
	object_event  3,  3, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, SafariZoneSecretHouseFishingGuruScript, -1
