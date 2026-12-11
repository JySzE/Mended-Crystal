	object_const_def
	const SAFARIZONEEASTRESTHOUSE_SCIENTIST
	const SAFARIZONEEASTRESTHOUSE_ROCKER
	const SAFARIZONEEASTRESTHOUSE_SUPER_NERD

SafariZoneEastRestHouse_MapScripts:
	def_scene_scripts

	def_callbacks

SafariZoneEastRestHouseScientistScript:
	jumptextfaceplayer SafariZoneEastRestHouseScientistText

SafariZoneEastRestHouseRockerScript:
	jumptextfaceplayer SafariZoneEastRestHouseRockerText

SafariZoneEastRestHouseSuperNerdScript:
	jumptextfaceplayer SafariZoneEastRestHouseSuperNerdText

SafariZoneEastRestHouseScientistText:
	text "How many did you"
	line "catch? I'm bushed"
	cont "from the work!"
	done

SafariZoneEastRestHouseRockerText:
	text "I caught a"
	line "CHANSEY!"

	para "That makes this"
	line "all worthwhile!"
	done

SafariZoneEastRestHouseSuperNerdText:
	text "Whew! I'm tired"
	line "from all the fun!"
	done

SafariZoneEastRestHouse_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, SAFARI_ZONE_EAST, 5
	warp_event  3,  7, SAFARI_ZONE_EAST, 5

	def_coord_events

	def_bg_events

	def_object_events
	object_event  1,  3, SPRITE_SCIENTIST, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 1, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, SafariZoneEastRestHouseScientistScript, -1
	object_event  4,  2, SPRITE_ROCKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, SafariZoneEastRestHouseRockerScript, -1
	object_event  5,  2, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, SafariZoneEastRestHouseSuperNerdScript, -1
