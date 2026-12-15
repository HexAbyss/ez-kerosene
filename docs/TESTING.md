# Testing EZ Kerosene

EZ Kerosene has been tried on Vodka by its maintainer and nowhere else. Testers close that gap: different PCs, GPUs, drivers and Vodka versions. This guide says what to write down, what to try and how to report it.

You do not need to read code. You need Vodka, a copy of the game it runs, and about twenty minutes.

## Before you start

Write these down. A report without them is hard to act on.

- EZ Kerosene version. The start notification says `EZ Kerosene v... ready`, and Settings > About shows it too.
- Vodka version, from the launcher.
- Windows version, GPU and driver version.
- Whether you changed anything in the launcher's Mods page (native mods on or off, an extra mods folder).

## Set up a clean test

1. Close the game. Back up your `mods` folder if it has anything else in it.
2. Remove Kerosene if you have it: `xinput1_4.dll`, `Kerosene.asi` and the `Kerosene` folder.
3. Download `ViceHook.dll` and `EZKerosene.asi` from the [latest release](https://github.com/HexAbyss/ez-kerosene/releases/latest) and put both in the `mods` folder next to `vodka.exe`. Nothing else is needed. The `EZKerosene` folder appears by itself.
4. Start the game from the Vodka launcher.

Pipelines may compile again the first time you start with mods on, because Vodka counts the mods setting as part of its configuration. That is Vodka's cache, not a fault of the menu.

## Checklist

Tick what works. Note what does not.

### Install and start
- [ ] The game starts with only the two files in `mods`.
- [ ] A notification says `EZ Kerosene ... ready`.
- [ ] `mods\ViceHook.log` has `plugin EZKerosene.asi loaded`.
- [ ] Vodka's Console shows `Mod ... loaded` with no error.

### Menu
- [ ] F4 opens and closes the menu.
- [ ] Arrows, Enter and Backspace work. With a pad, RB + d-pad left opens it.
- [ ] The banner and the headings are drawn with pictures. A plain wordmark and plain headings mean the packed pictures did not load.
- [ ] The vehicle and ped lists are full, and Mod Shop shows parts.

### Language
- [ ] Settings > Language to Português (Brasil) or another language, then **Insert**.
- [ ] The menu text changes with no game restart.
- [ ] `mods\ViceHook.log` has `i18n: <code> loaded` with a number of entries above zero.

### Reloading
- [ ] **Insert** reloads the menu and the game keeps running.
- [ ] The menu works after the reload. Repeat it a few times.
- [ ] Your settings are still there after a reload.

### Settings and files
- [ ] `mods\EZKerosene\` appears with `settings.ini` once you change a setting.
- [ ] A setting you changed is still set after you restart the game.
- [ ] Hotkeys: F2, F3, F11, F12 and F1 do what the README says. Rebind one in Settings > Hotkeys and check the new key.

### Pad
- [ ] If you have one, the pad works the menu (Xbox, PlayStation or Switch Pro).

### Turning it off
- [ ] Switch native mods off in the Vodka launcher: the game starts with no menu. Switch them on again: the menu is back.
- [ ] Delete the two files: the game starts normally.

## What to try for a few minutes

Use the menu the way you would to play: spawn a vehicle, change clothes, teleport, use Noclip, open the Spooner. You are looking for a crash, a menu row that does nothing, text that is garbled, or a hitch you did not have before. Settings > Advanced > Diagnostics runs a live check you can paste into a report.

## Reporting

Open a [Test report](https://github.com/HexAbyss/ez-kerosene/issues/new?template=test_report.yml). Include:

- The version details from the top of this guide.
- What you ticked and what failed.
- The tail of `mods\ViceHook.log`, or the lines that mention `i18n:`, `[Kerosene]` errors or a crash.
- A screenshot for anything visual.

One failure with clear steps is worth more than a long list with no detail. If something crashed the game, say what you did just before it.

## Please do not report

- Online play. The menu is for offline use and does not touch it.
- Other emulators. Only Vodka is tested here.
- Rows marked **N/A** in the menu. They are listed in [KNOWN-LIMITS.md](KNOWN-LIMITS.md).
- Problems that happen with the original Kerosene in the same way. Those belong to [ACDevkit/Kerosene](https://github.com/ACDevkit/Kerosene/issues), though a note here helps.
