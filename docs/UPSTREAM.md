# Following Kerosene

EZ Kerosene is a fork. Each Kerosene release is merged in with git, so the history shows what came from where. The merge stays small because this fork keeps its own changes few and in known places.

## What this fork changes

| Where | Change |
| --- | --- |
| `src/*.cpp`, `src/*.h` | The data folder is `EZKerosene\`, in every string that names it |
| `src/version.h` | `KEROSENE_NAME` is "EZ Kerosene" (the version number is Kerosene's) |
| `src/EZKerosene.rc` | Renamed from `Kerosene.rc`; product name and file name |
| `src/util.cpp`, `src/core.h`, `src/ui.cpp` | Data files and pictures are read from inside the `.asi` (`embedded`, `diskPath`) |
| `src/settings.cpp`, `src/updates.cpp` | Update checks are off by default; the menu says EZ Kerosene |
| `src/main.cpp` | The start toast says EZ Kerosene |
| `build.bat`, `package.bat` | Pack the data into the `.asi`; output in `build\dist`; one flat zip |
| `third-party/vicehook/` | The ViceHook build that matches the Kerosene version |
| `README.md`, `docs/`, `.github/`, `art/ez-kerosene-*`, `.portwatch` | This fork's own |
| Removed | `release.bat`, `release/INSTALL*.txt`, the installers and the updater |

If you change a source file for a reason of your own, add a row here and a line to `need` in `tools/sync-upstream.sh`, so the next merge checks it.

## Merging a new Kerosene release

1. Open an issue ("Sync with Kerosene X.Y.Z"), then `git checkout -b feat/sync-kerosene-X.Y.Z` from `main`.
2. In Git Bash: `bash tools/sync-upstream.sh`. It adds the `upstream` remote, merges `upstream/main`, settles the usual conflicts, puts the changes in the table back into `src`, and checks they are all there.
3. Settle what it lists as still conflicted. This is normally `build.bat`: take upstream's version and keep `%OUTASI%` as the output.
4. Read the release notes at https://github.com/ACDevkit/Kerosene/releases. If the release ships a new `ViceHook.dll`, take it from the larp zip (`mods\ViceHook.dll`), check the zip against the release's SHA-256 list, and replace `third-party/vicehook/ViceHook.dll`, its `.sha256` file and the two licence files next to it. Update the version in `third-party/vicehook/README.md`.
5. `build.bat`, then try the `.asi` in Vodka (the [testing checklist](TESTING.md)).
6. Commit the merge, open the PR with `Closes #N`, and after it merges run `package.bat` and publish the release.

Tags: Kerosene's tags (`v0.12.1-alpha`) have the same names as ours, so the script never fetches them. This fork's release for Kerosene 0.13.0 is tagged `v0.13.0-alpha` and says in its notes which Kerosene it is built on.
