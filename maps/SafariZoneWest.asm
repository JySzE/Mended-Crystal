SafariZoneWest_MapScripts:
	def_scene_scripts

	def_callbacks

SafariZoneWestRestHouseSign:
	jumptext SafariZoneWestRestHouseSignText

SafariZoneWestNoticeSign:
	jumptext SafariZoneWestNoticeSignText

SafariZoneWestTrainerTipsSign:
	jumptext SafariZoneWestTrainerTipsSignText

SafariZoneWestAreaSign:
	jumptext SafariZoneWestAreaSignText

SafariZoneWestRestHouseSignText:
	text "REST HOUSE"
	done

SafariZoneWestNoticeSignText:
	text "REQUEST NOTICE"

	para "Please return any"
	line "SAFARI BALLs you"
	cont "don't use."

	para "Contact: WARDEN"
	done

SafariZoneWestTrainerTipsSignText:
	text "TRAINER TIPS"

	para "Zone Exploration"
	line "Campaign!"

	para "The Search for"
	line "the SECRET HOUSE!"
	done

SafariZoneWestAreaSignText:
	text "AREA 3"
	line "EAST: CENTER AREA"
	done

SafariZoneWest_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 20,  0, SAFARI_ZONE_NORTH, 1
	warp_event 21,  0, SAFARI_ZONE_NORTH, 2
	warp_event 26,  0, SAFARI_ZONE_NORTH, 3
	warp_event 27,  0, SAFARI_ZONE_NORTH, 4
	warp_event 29, 22, SAFARI_ZONE_CENTER, 3
	warp_event 29, 23, SAFARI_ZONE_CENTER, 4
	warp_event  3,  3, SAFARI_ZONE_SECRET_HOUSE, 1
	warp_event 11, 11, SAFARI_ZONE_WEST_REST_HOUSE, 1

	def_coord_events

	def_bg_events
	bg_event 12, 12, BGEVENT_READ, SafariZoneWestRestHouseSign
	bg_event 17,  3, BGEVENT_READ, SafariZoneWestNoticeSign
	bg_event 26,  4, BGEVENT_READ, SafariZoneWestTrainerTipsSign
	bg_event 24, 22, BGEVENT_READ, SafariZoneWestAreaSign

	def_object_events
