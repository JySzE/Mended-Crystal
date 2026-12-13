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
	text "Toss some BAIT,"
	line "and a #MON will"
	cont "stop to eat it."

	para "While it's eating,"
	line "it's less likely"
	cont "to run away!"
	done

SafariZoneEastRestHouseRockerText:
	text "I once saw an"
	line "ESPEON here in the"
	cont "daytime!"

	para "My friend came at"
	line "night and saw an"
	cont "UMBREON instead!"

	para "We've been looking"
	line "for them ever"
	cont "since!"
	done

SafariZoneEastRestHouseSuperNerdText:
	text "A ROCK will make a"
	line "#MON easier to"
	cont "catch. One is all"
	cont "you need!"

	para "But it'll get mad,"
	line "so it might run!"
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
