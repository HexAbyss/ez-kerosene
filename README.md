# EZ Kerosene

A version of [Kerosene](https://github.com/ACDevkit/Kerosene) made for [Vodka](https://github.com/skuza-oss/vodka). Same story-mode menu for GTA VI (Xbox Series build 1.0.2.1), offline only, with a much shorter install: two files in Vodka's `mods` folder.

All the menu code is Kerosene's, by ACDevkit and the Kerosene contributors (MIT). This fork changes the packaging and the names, not the features. For what the menu does, see [docs/FEATURES.md](docs/FEATURES.md) and the [Kerosene changelog](CHANGELOG.md). Bugs in the menu itself probably belong upstream too.

## Install

1. Close the game.
2. Copy the `mods` folder from the zip into the folder with `vodka.exe`. Merge it if one exists.
3. Start the game from the Vodka launcher and press **F4**.

You end up with:

```
mods\ViceHook.dll
mods\EZKerosene.asi
mods\EZKerosene\        data files (the Mod Shop needs them; the rest has built-in defaults)
```

Vodka loads every `.dll` and `.asi` in `mods` by itself and leaves the `.asi` files to `ViceHook.dll`, so there is no `xinput1_4.dll` and no installer. This needs a Vodka version with the native mods folder (0.4.12 or later). Check **Console** in the Vodka launcher if something fails to load.

If Kerosene is installed too, remove its `xinput1_4.dll`, `Kerosene.asi` and `Kerosene` folder first. Two copies fight over the same hook.

To uninstall, delete `ViceHook.dll`, `EZKerosene.asi` and the `EZKerosene` folder from `mods`.

## Keys under Vodka

Vodka uses F5 to F10 itself, so the menu takes the others.

| Action | Key |
|---|---|
| Menu | F4 |
| Clean recording | F3 |
| Ghost Observer | F2 |
| Noclip | F11 |
| First Person | F12 |
| Spooner Mode | F1 |

Every key can be changed in Settings > Hotkeys.

## What differs from Kerosene

- Built and packaged for Vodka only. The other emulators' installers, the loader and the updater are gone.
- Data lives in `mods\EZKerosene` instead of `mods\Kerosene`, so both can be told apart.
- The update check is off by default, because it looks at Kerosene's releases.
- The code for other emulators is still in the source and still works. It is just not packaged or supported here.

## Build

You need Visual Studio's C++ tools (MSVC and the Windows SDK).

```
build.bat
set VICEHOOK_DLL=C:\path\to\ViceHook.dll
package.bat
```

`build.bat` makes `build\EZKerosene.asi`. `package.bat` zips it with `ViceHook.dll` and the data folder into `dist\`. This repository only has ViceHook's SDK, so take `ViceHook.dll` from a Kerosene larp release (`mods\ViceHook.dll`). On Linux, `make` builds with clang-cl as upstream does.

Folding ViceHook into one file is tracked in [#1](https://github.com/HexAbyss/ez-kerosene/issues/1).

## Credits and licence

Kerosene is by [ACDevkit](https://github.com/ACDevkit/Kerosene) and its contributors. ViceHook and MinHook are credited in [release/THIRD-PARTY.txt](release/THIRD-PARTY.txt). MIT licence, see [LICENSE](LICENSE).

Not affiliated with Rockstar Games, Take-Two Interactive, the Vodka authors or the Kerosene authors. This repository contains no game files.
