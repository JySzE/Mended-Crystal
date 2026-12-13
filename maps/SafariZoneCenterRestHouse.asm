	object_const_def
	const SAFARIZONECENTERRESTHOUSE_GIRL
	const SAFARIZONECENTERRESTHOUSE_SCIENTIST

SafariZoneCenterRestHouse_MapScripts:
	def_scene_scripts

	def_callbacks

SafariZoneCenterRestHouseGirlScript:
	jumptextfaceplayer SafariZoneCenterRestHouseGirlText

SafariZoneCenterRestHouseScientistScript:
	jumptextfaceplayer SafariZoneCenterRestHouseScientistText

SafariZoneCenterRestHouseGirlText:
	text "SARA: Where did"
	line "my boy friend,"
	cont "ERIK, go?"
	done

SafariZoneCenterRestHouseScientistText:
	text "I once saw a"
	line "BLISSEY in the"
	cont "grass out there!"

	para "It was gone before"
	line "I could throw a"
	cont "single BALL…"
	done

SafariZoneCenterRestHouse_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, SAFARI_ZONE_CENTER, 9
	warp_event  3,  7, SAFARI_ZONE_CENTER, 9

	def_coord_events

	def_bg_events

	def_object_events
	object_event  3,  2, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, SafariZoneCenterRestHouseGirlScript, -1
	object_event  1,  4, SPRITE_SCIENTIST, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 1, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, SafariZoneCenterRestHouseScientistScript, -1
