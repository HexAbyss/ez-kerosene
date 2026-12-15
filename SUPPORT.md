# Support

## The menu does not open or something is broken

1. Read [Install in detail](README.md#install-in-detail) again and check that `mods` holds `ViceHook.dll` and `EZKerosene.asi`, and that Kerosene's own files are gone.
2. In the Vodka launcher, look at **Mods** and **Console**. Both should show the mod loaded.
3. Open `mods\ViceHook.log`. It says whether ViceHook found the game and loaded the plugin.
4. Press **Insert** in game to reload the menu.

## Still stuck

Open a [bug report](https://github.com/HexAbyss/ez-kerosene/issues/new/choose) and attach `mods\ViceHook.log`, your Vodka version and your EZ Kerosene version.

## Where other questions go

| About | Go to |
|---|---|
| Vodka itself (launcher, crashes, performance, shader cache) | [skuza-oss/vodka](https://github.com/skuza-oss/vodka/issues) |
| A menu feature, or a bug that also happens in Kerosene | [ACDevkit/Kerosene](https://github.com/ACDevkit/Kerosene/issues) |
| How this fork installs and builds | [here](https://github.com/HexAbyss/ez-kerosene/issues) |

Only Vodka is tested. Help with other emulators is not offered in this repository.
