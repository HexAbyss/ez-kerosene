# Contributing

Thanks for helping. EZ Kerosene is a fork of [Kerosene](https://github.com/ACDevkit/Kerosene) made for a simple install on Vodka. Contributions that keep it simple are the easiest to accept.

## Where a change belongs

- **Install, packaging, build, docs, Vodka specifics:** here.
- **A menu feature or its behaviour in the game:** the menu is Kerosene's code, so the best place is upstream at [ACDevkit/Kerosene](https://github.com/ACDevkit/Kerosene). A pull request here that changes features will probably drift from upstream and be harder to keep in sync. Open an issue first if you are unsure.
- **Translations:** here or upstream, see [docs/TRANSLATING.md](docs/TRANSLATING.md).

## Before you start

1. Look at the [open issues](https://github.com/HexAbyss/ez-kerosene/issues). If your idea is not there, open one and say what you plan to do.
2. Work on a branch named `feat/...` or `fix/...`. Do not commit to `main`.
3. Keep the pull request small and about one thing.

## What every change should respect

- Vodka only. Do not add steps, extra files or an installer to the user's side. The point is two files and F4.
- Offline only. Nothing here may touch online play.
- No game files, keys or extracted assets in the repository.
- Keep Kerosene's credit and licence, and ViceHook's and MinHook's notices.
- Write the code, docs and commit messages in English.

## Building

You need Visual Studio's C++ tools. From the repository folder:

```
build.bat
```

It makes `build\dist\EZKerosene.asi` and copies `ViceHook.dll` beside it. Copy both to Vodka's `mods` folder and try your change in the game. [docs/DEVELOPING.md](docs/DEVELOPING.md) explains the layout of the code and the simulator in `tests/sim`.

## Opening the pull request

- Say what changed and why, and how you tried it. If you did not run it in the game, say so.
- Link the issue it closes with `Closes #N`.
- Fill in the pull request template.

A maintainer reviews and merges. Please do not merge your own pull request.

## Documentation, translations and testing

These count as contributions too. [docs/TESTING.md](docs/TESTING.md) is the guide for testers, and a good test report is as useful as a patch.

By contributing you agree your work is released under the [MIT licence](LICENSE), and that you follow the [Code of Conduct](CODE_OF_CONDUCT.md).
