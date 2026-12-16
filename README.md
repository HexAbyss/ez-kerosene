<p align="center"><img src="art/ez-kerosene-banner.png" alt="EZ Kerosene" width="720"></p>

# EZ Kerosene

An easy-install story-mode menu for GTA VI (Xbox Series build 1.0.2.1) on [Vodka](https://github.com/skuza-oss/vodka). Offline only.

Two files, one folder, one key. No installer, no command prompt, no long steps.

## Quick install

1. Download [EZKerosene.zip](https://github.com/HexAbyss/ez-kerosene/releases/latest/download/EZKerosene.zip).
2. Extract it into Vodka's `mods` folder. In the Vodka launcher, **Mods > Open folder** opens it.
3. Start the game and press **F4**.

That is the whole install. Changed something later? Press **Insert** in game to reload the menu. You do not have to restart the game.

> **Tested on Vodka only.** This version was built and tried with Vodka. It has not been tested with VIctory, foxhound, darner, larp, Nerr, MiniXS, Ocean Drive or bandaid, and this fork is not meant for them. If you play on one of those, use the original [Kerosene](https://github.com/ACDevkit/Kerosene).

## Contents

- [Install in detail](#install-in-detail)
- [Reloading the menu](#reloading-the-menu)
- [About this fork](#about-this-fork)
- [Disclaimer](#disclaimer)
- [Controls](#controls)
- [Languages](#languages)
- [What differs from Kerosene](#what-differs-from-kerosene)
- [Testing and feedback](#testing-and-feedback)
- [Reporting a bug](#reporting-a-bug)
- [Contributing](#contributing)
- [Build](#build)
- [Documentation](#documentation)
- [Credits and licence](#credits-and-licence)

## Install in detail

1. Close the game.
2. Download `EZKerosene.zip` from the [latest release](https://github.com/HexAbyss/ez-kerosene/releases/latest) (or build it, see [Build](#build)) and extract it into the `mods` folder next to `vodka.exe`. In the Vodka launcher, **Mods > Open folder** opens it. The files sit at the top of the zip, so extract straight into `mods`, not into a new folder.
3. Start the game from the Vodka launcher and press **F4**.

```
mods\ViceHook.dll
mods\EZKerosene.asi            the menu, with its translations, Mod Shop data and pictures packed inside
mods\EZKerosene-licenses.txt   the licences, safe to delete
```

Vodka loads every `.dll` and `.asi` in `mods` by itself and leaves the `.asi` files to `ViceHook.dll`, so there is no `xinput1_4.dll`. This needs a Vodka version with the native mods folder (0.4.12 or later). If something fails to load, check **Console** in the Vodka launcher.

The menu creates `mods\EZKerosene\` by itself for your settings, bookmarks and saved outfits. A file you put there (an edited translation, a theme) is used instead of the packed one.

If Kerosene is installed too, remove its `xinput1_4.dll`, `Kerosene.asi` and `Kerosene` folder first. Two copies fight over the same hook.

To uninstall, delete `ViceHook.dll`, `EZKerosene.asi` and `EZKerosene-licenses.txt` from `mods`, and the `EZKerosene` folder too if you want to remove your settings.

## Reloading the menu

Press **Insert** in game. The menu reloads and the game keeps running. Use it after changing the language or after putting a new file in `mods`.

Insert is ViceHook's reload key, so it reloads every plugin. If another program (OptiScaler, for one) also uses Insert, move the reload key in **Settings > Hotkeys > Reload Plugins**.

## About this fork

EZ Kerosene is a fork of [Kerosene](https://github.com/ACDevkit/Kerosene) by ACDevkit and its contributors. The menu itself is Kerosene's work. This fork exists for one reason: a cleaner install. Vodka already loads `.dll` and `.asi` files from its own `mods` folder, so the menu can be two files, with the translations, Mod Shop data and pictures packed inside the `.asi`.

It is for people who want that simplicity: copy two files, start the game, press F4. If you want the full original, with installers for every emulator, the updater and the original community, Kerosene is the right place. Bugs in menu features probably belong there too (see [Reporting a bug](#reporting-a-bug)).

## Disclaimer

- Tested on Vodka only. Anything else is unsupported here.
- Offline use only. It never touches online play.
- A mod runs code inside the game process, like any other mod. Only install files you trust, and keep your saves backed up.
- This is an alpha. Expect rough edges, and read [docs/KNOWN-LIMITS.md](docs/KNOWN-LIMITS.md).
- Not affiliated with Rockstar Games, Take-Two Interactive, the Vodka authors or the Kerosene authors. GTA VI is a trademark of Take-Two Interactive. This repository contains no game files.

## Controls

| | Keyboard | Pad (Xbox / PlayStation) |
|---|---|---|
| Open / close | F4* | RB + d-pad left (R1 + left)* |
| Reload the menu, no game restart | Insert* | |
| Move / change value | Arrows (or Num 8 2 4 6) | d-pad |
| Select / Back | Enter (Num 5) / Backspace or - (Num 0) | A / B (cross / circle) |
| Ghost Observer / Noclip / First Person / Clean recording | F2 / F11 / F12 / F3* | two buttons you pick* |
| Any row of the menu (Key Bindings) | a key or combination you pick | two buttons you pick |
| Noclip, freecam | WASD, Space/E up, Ctrl/Q down, Shift fast, Alt slow | sticks, triggers |
| Spooner Mode on / off | F1* | two buttons you pick* |
| In Spooner Mode | WASD, Space/E up, Q down, mouse look; left click select (hold to drag), right click deselect, wheel nearer / farther, Shift / Alt / Ctrl + wheel turn; G ground, F freeze, R level, C copy, V spawn again, T attach, Delete, Tab object browser. Change them on Spooner > Controls | left stick fly, right stick look, LT / RT down / up, A select (hold to drag), B deselect, LB / RB turn (hold + right stick: rotate freely), d-pad up / down nearer / farther, X ground, Start freeze, R3 level, d-pad left copy, d-pad right attach, View twice delete, Y object browser, L3 fast |

\* Change them in **Settings > Hotkeys** (press a row, then the key, or hold one pad button and press another; Esc gives it no key). Vodka uses F5 to F10 itself (force on-foot, cursor lock, first person, camera auto-center, performance HUD, settings), so the menu keeps off them. Xbox, PlayStation and Switch Pro pads work over USB or Bluetooth with nothing to install, and WASD still drives while the menu is open.

## Languages

English, Deutsch, Español (Latinoamérica), Français, Polski, Português (Brasil), Русский, Türkçe and 简体中文. Pick one in **Settings > Language**, then press Insert to reload. Anything not translated yet shows in English. To translate, see [docs/TRANSLATING.md](docs/TRANSLATING.md).

## What differs from Kerosene

- Built and packaged for Vodka only. The other emulators' installers, the loader and the updater are gone.
- The data files are packed into the `.asi`, so there is no data folder to copy. Your settings live in `mods\EZKerosene` instead of `mods\Kerosene`, so both can be told apart.
- The update check is off by default, because it looks at Kerosene's releases.
- The code for other emulators is still in the source. It is not packaged, tested or supported here.

The features, menu and game code are Kerosene's. For what the menu does, see [docs/FEATURES.md](docs/FEATURES.md) and the [Kerosene changelog](CHANGELOG.md).

## Testing and feedback

Testers are welcome. [docs/TESTING.md](docs/TESTING.md) has what to collect, a checklist to run and how to report what you find. The short version: install the two files, work through the checklist, and open a **Test report** issue with your Vodka version, your GPU and the log lines it asks for.

## Reporting a bug

1. Check the [open issues](https://github.com/HexAbyss/ez-kerosene/issues) and [docs/KNOWN-LIMITS.md](docs/KNOWN-LIMITS.md).
2. Open a [bug report](https://github.com/HexAbyss/ez-kerosene/issues/new/choose) with your EZ Kerosene and Vodka versions, what you did, and `mods\ViceHook.log`.
3. Is it about how the install works, or a crash on Vodka? It belongs here. Is it a menu feature that misbehaves in the same way on the original? Report it upstream too, at [ACDevkit/Kerosene](https://github.com/ACDevkit/Kerosene/issues).

Need help rather than a fix? See [SUPPORT.md](SUPPORT.md). For a security problem, see [SECURITY.md](SECURITY.md).

## Contributing

Small pull requests are easiest to review. Read [CONTRIBUTING.md](CONTRIBUTING.md) first, and follow the [Code of Conduct](CODE_OF_CONDUCT.md). Translations, documentation fixes and test reports all count.

## Build

You need Visual Studio's C++ tools (MSVC and the Windows SDK).

```
build.bat
package.bat
```

`build.bat` fills `build\dist` with everything the `mods` folder needs: `EZKerosene.asi` (with `data\` packed inside) and `ViceHook.dll`. Copy those two files to `mods`. `package.bat` zips them into `dist\EZKerosene.zip`, the file the release ships.

`ViceHook.dll` is a prebuilt copy kept in [third-party/vicehook](third-party/vicehook) (MIT, with its licence and checksum), so nothing has to be downloaded. To use another build, set `VICEHOOK_DLL` to its path first. On Linux, `make` builds with clang-cl as upstream does.

Folding ViceHook into a single file is tracked in [#1](https://github.com/HexAbyss/ez-kerosene/issues/1).

## Documentation

| | |
|---|---|
| [docs/TESTING.md](docs/TESTING.md) | Guide for testers |
| [docs/FEATURES.md](docs/FEATURES.md) | What the menu does |
| [docs/KNOWN-LIMITS.md](docs/KNOWN-LIMITS.md) | What cannot work yet |
| [docs/DEVELOPING.md](docs/DEVELOPING.md) | How the code is organised and where data comes from |
| [docs/TRANSLATING.md](docs/TRANSLATING.md) | Adding or fixing a language |
| [docs/ADDONS.md](docs/ADDONS.md) | Writing an addon |
| [docs/LISTING.md](docs/LISTING.md) | Text and links for the PortWatch listing |
| [docs/UPSTREAM.md](docs/UPSTREAM.md) | How a new Kerosene release is merged in |
| [CONTRIBUTING.md](CONTRIBUTING.md) | How to contribute |
| [SUPPORT.md](SUPPORT.md) | Where to ask for help |
| [SECURITY.md](SECURITY.md) | Reporting a vulnerability |

## Credits and licence

Kerosene is by [ACDevkit](https://github.com/ACDevkit/Kerosene) and its contributors, who wrote the menu and the addon API. ViceHook and MinHook are credited in [release/THIRD-PARTY.txt](release/THIRD-PARTY.txt) and [third-party/vicehook](third-party/vicehook). Vodka is by [skuza-oss](https://github.com/skuza-oss/vodka).

MIT licence, see [LICENSE](LICENSE).
