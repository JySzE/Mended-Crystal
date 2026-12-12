LoadBattleMenu:
	ld hl, BattleMenuHeader
	call LoadMenuHeader
.loop
	farcall ShowBattleMenuBall
	ld a, [wBattleMenuCursorPosition]
	ld [wMenuCursorPosition], a
	call InterpretBattleMenu
	push af
	farcall HideBattleMenuBall
	pop af
	jr c, .select_or_b
	call GetMenuJoypad
	bit START_F, a
	jr nz, .throw_ball
	ld a, [wMenuCursorPosition]
	ld [wBattleMenuCursorPosition], a
	call ExitMenu
	ret

.throw_ball
; START throws the ball that was shown (START only works while one is).
; Act like PACK was chosen; BattlePack sees wQuickBallCursor and throws it.
	ld a, [wMenuCursorPosition]
	ld [wQuickBallCursor], a ; restored after the throw
	ld a, [wLastBallThrown]
	ld [wCurItem], a
	ld a, 3 ; PACK
	ld [wBattleMenuCursorPosition], a
	call ExitMenu
	ret

.select_or_b
	call GetMenuJoypad
	bit SELECT_F, a
	jr nz, .type_chart
; B moves the cursor to RUN, so A can run away without using the D-pad.
	ld a, 4 ; RUN
	ld [wBattleMenuCursorPosition], a
	jr .loop

.type_chart
; Remember where the cursor was, then show the type chart while Select is held.
	ld a, [wMenuCursorY]
	dec a
	add a ; 2 columns
	ld b, a
	ld a, [wMenuCursorX]
	add b
	ld [wBattleMenuCursorPosition], a
	farcall ShowTypeChart
	jr .loop

SafariBattleMenu:
	ld hl, SafariBattleMenuHeader
	call LoadMenuHeader
	jr CommonBattleMenu

ContestBattleMenu:
	ld hl, ContestBattleMenuHeader
	call LoadMenuHeader
	; fallthrough

CommonBattleMenu:
	ld a, [wBattleMenuCursorPosition]
	ld [wMenuCursorPosition], a
	call _2DMenu
	jr c, .b_button
	ld a, [wMenuCursorPosition]
	ld [wBattleMenuCursorPosition], a
	call ExitMenu
	ret

.b_button
; B moves the cursor to RUN, like in LoadBattleMenu.
	ld a, 4 ; RUN
	ld [wBattleMenuCursorPosition], a
	jr CommonBattleMenu

BattleMenuHeader:
	db MENU_BACKUP_TILES ; flags
	menu_coords 8, 12, SCREEN_WIDTH - 1, SCREEN_HEIGHT - 1
	dw .MenuData
	db 1 ; default option

.MenuData:
	db STATICMENU_CURSOR | STATICMENU_ENABLE_SELECT ; flags (B is handled by LoadBattleMenu)
	dn 2, 2 ; rows, columns
	db 6 ; spacing
	dba .Text
	dbw BANK(@), NULL

.Text:
	db "FIGHT@"
	db "<PKMN>@"
	db "PACK@"
	db "RUN@"

SafariBattleMenuHeader:
	db MENU_BACKUP_TILES ; flags
	menu_coords 0, 12, SCREEN_WIDTH - 1, SCREEN_HEIGHT - 1
	dw .MenuData
	db 1 ; default option

.MenuData:
	db STATICMENU_CURSOR ; flags (B is handled by CommonBattleMenu)
	dn 2, 2 ; rows, columns
	db 11 ; spacing
	dba .Text
	dba .PrintSafariBallsRemaining

.Text:
	db "BALL×  @"
	db "BAIT@"
	db "THROW ROCK@"
	db "RUN@"

.PrintSafariBallsRemaining:
	hlcoord 7, 14
	ld de, wSafariBallsRemaining
	lb bc, PRINTNUM_LEADINGZEROS | 1, 2
	call PrintNum
	ret

ContestBattleMenuHeader:
	db MENU_BACKUP_TILES ; flags
	menu_coords 4, 12, SCREEN_WIDTH - 1, SCREEN_HEIGHT - 1
	dw .MenuData
	db 1 ; default option

.MenuData:
	db STATICMENU_CURSOR | STATICMENU_DISABLE_B ; flags
	dn 2, 2 ; rows, columns
	db 9 ; spacing
	dba .Text
	dba .PrintParkBallsRemaining

.Text:
	db "FIGHT@"
	db "<PKMN>@"
	db "BALL×  @"
	db "RUN@"

.PrintParkBallsRemaining:
	hlcoord 11, 16
	ld de, wParkBallsRemaining
	lb bc, PRINTNUM_LEADINGZEROS | 1, 2
	call PrintNum
	ret
