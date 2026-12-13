	object_const_def
	const SAFARIZONEWESTRESTHOUSE_SCIENTIST
	const SAFARIZONEWESTRESTHOUSE_COOLTRAINER_M
	const SAFARIZONEWESTRESTHOUSE_TEACHER

SafariZoneWestRestHouse_MapScripts:
	def_scene_scripts

	def_callbacks

SafariZoneWestRestHouseScientistScript:
	jumptextfaceplayer SafariZoneWestRestHouseScientistText

SafariZoneWestRestHouseCooltrainerMScript:
	jumptextfaceplayer SafariZoneWestRestHouseCooltrainerMText

SafariZoneWestRestHouseTeacherScript:
	jumptextfaceplayer SafariZoneWestRestHouseTeacherText

SafariZoneWestRestHouseScientistText:
	text "Here's my secret!"

	para "Throw a ROCK, then"
	line "some BAIT."

	para "The BAIT calms the"
	line "#MON down, but"
	cont "it's still easier"
	cont "to catch!"
	done

SafariZoneWestRestHouseCooltrainerMText:
	text "Fast #MON run"
	line "away more often"
	cont "than slow ones."

	para "If you meet a fast"
	line "one, try BAIT!"
	done

SafariZoneWestRestHouseTeacherText:
	text "I once saw a huge"
	line "SNORLAX asleep in"
	cont "the tall grass!"

	para "I've hiked all day"
	line "looking for it"
	cont "again."
	done

SafariZoneWestRestHouse_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, SAFARI_ZONE_WEST, 8
	warp_event  3,  7, SAFARI_ZONE_WEST, 8

	def_coord_events

	def_bg_events

	def_object_events
	object_event  4,  4, SPRITE_SCIENTIST, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, SafariZoneWestRestHouseScientistScript, -1
	object_event  0,  2, SPRITE_COOLTRAINER_M, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, SafariZoneWestRestHouseCooltrainerMScript, -1
	object_event  6,  2, SPRITE_TEACHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, SafariZoneWestRestHouseTeacherScript, -1
