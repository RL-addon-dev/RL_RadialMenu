# Changelog

## v1.2.5

- Fixed menus getting stuck open in Quick mode when the action bar key that opens them is also used to pick from the menu.
- With Select with Action Bar Keys, an action bar key that opens a menu now only opens it and won't select an action. In Relaxed mode, pressing the key a second time closes the menu.

## v1.2.4

- Fixed an issue where the mouse could get stuck when opening menus in Relaxed mode.

## v1.2.3

- Fixed submenus like Professions and Quest Items sometimes showing another character's list after switching characters.

## v1.2.2

- Account menus bound to a crossbar button now show up on that button for all your characters, not just the one you set it on (WoW Forever's gamepad UI).
- Menu macros no longer show a quick action your character can't use. They show the menu's default icon instead.
- Menus without a quick action can have their own macro icon. Pick one in the game's macro window and it stays on all your characters.

## v1.2.1

- In WoW Forever, menu macros for character menus no longer disappear from your bars when you switch between characters with the same name.
- New Select with Action Bar Keys setting. Use your action bar keys to pick from an open menu.
- Importing your menus on a new computer now makes the menu macros on your bars work again. Library menu macros work right away. Share strings made before this update can't do this, so share your menus again.

## v1.2.0

- The Library has new menus made from your flyouts: Portals, Teleports, Hero's Path, Call Pet, Skyriding and more. There's also a Stances & Forms menu, and in WoW Forever, a totem menu for each element plus Totem Utilities. Each one only shows on characters that can use it.
- Added menu macros that can be placed on your action bars. Click Place on Bar in a menu's settings, then drop the macro on any slot. The slot shows the menu's quick action, and its key opens the menu.
- Menu macros have a small badge, on your bars, in the macro window and inside other menus.
- In WoW Forever's gamepad UI, your existing macros are updated to the new menu macros.

## v1.1.4

- Flick to Select now works on a controller right after launching the game. Before, it only started working after a /reload.

## v1.1.3

- With Flick to Select on a controller, rolling the right stick from one action to another and letting go now uses the action you end on. Before, nothing was used.

## v1.1.2

- With Right-Click to Cancel on, opening a menu while turning with right click no longer leaves the mouse stuck turning. Letting go of right click frees the cursor so you can pick from the menu.

## v1.1.1

- In WoW Forever's gamepad UI, the settings open from the chat commands and Options → AddOns again, now that Blizzard fixed the crash.

## v1.1.0

- Supports Masque. The menu's actions and its quick action are separate groups, so each can have its own skin.

## v1.0.2

- Supports patch 12.1.7.
- Fixes the issues found by Ketho's WoW API checks.

## v1.0.1

The first release.

- Radial menus in the style of the game's ping wheel, one keybind per menu. Tap the keybind to use
  the quick action without the menu appearing.
- Menus can hold spells, items, toys, mounts, battle pets, macros, emotes, pet commands, equipment
  sets, action bars, and target and world markers.
- Works in combat. Actions you cannot use right now are hidden automatically, and icons show
  cooldowns, charges, range, and procs.
- Special actions: Close Menu, Last Used Action, and First Action.
- Submenus, scrolled through or spread into the menu.
- Library menus that fill themselves: consumables, quest items, hearthstones, gear, equipment sets,
  action bars, professions, specializations, and talent loadouts.
- Menus open at your cursor, or at a fixed position placed in Edit Mode.
- Share menus with a single string, with their submenus and macros.
- Controller support with ConsolePort and in WoW Forever's gamepad UI.
- Retail and WoW Forever.
