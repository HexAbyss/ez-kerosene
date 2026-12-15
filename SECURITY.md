# Security

EZ Kerosene is a mod that runs inside the game process, so a flaw in it can matter. Please report it privately.

## Reporting

Use **Security > Report a vulnerability** on this repository's GitHub page. Please do not open a public issue for it. Say what you found, how to reproduce it and which version you used.

A maintainer will answer as soon as they can, and will tell you what is planned. This is a small project, so there is no fixed response time.

## What is in scope

- Code in this repository (`src/`, the build scripts and the packaging).
- The prebuilt `third-party/vicehook/ViceHook.dll`, which is a copy of ViceHook's release. Problems in ViceHook itself are best reported at [ACDevkit/vicehook](https://github.com/ACDevkit/vicehook) as well.

## Staying safe as a user

- Download only from this repository's releases or build it yourself.
- Check `third-party/vicehook/ViceHook.dll.sha256` if you copy the DLL by hand.
- Only install other mods and addons you trust. They run in the game like this one does.
- The menu is for offline play only.
