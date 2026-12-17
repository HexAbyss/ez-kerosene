#!/usr/bin/env bash
# Brings a new Kerosene release into this fork. Run it on a branch (feat/sync-kerosene-X.Y.Z), from Git Bash:
#     bash tools/sync-upstream.sh [upstream-ref]        default: upstream/main
# It merges upstream, settles the conflicts that always come back, re-applies this fork's small changes to the
# source, checks they are all there, and stops with the rest (build.bat, new files) for you. docs/UPSTREAM.md
# has the whole routine.
set -euo pipefail
cd "$(dirname "$0")/.."
REF=${1:-upstream/main}
# The merge needs an identity; this is the one the repository's commits use. Override with GIT_NAME / GIT_EMAIL.
ID=(-c user.name="${GIT_NAME:-Fernando F.}" -c user.email="${GIT_EMAIL:-236281595+HexAbyss@users.noreply.github.com}")

[ "$(git branch --show-current)" != main ] || { echo "Run this on a branch, not main."; exit 1; }
git remote get-url upstream >/dev/null 2>&1 || git remote add upstream https://github.com/ACDevkit/Kerosene.git

if ! git rev-parse -q --verify MERGE_HEAD >/dev/null; then
    [ -z "$(git status --porcelain)" ] || { echo "Commit or stash your changes first."; exit 1; }
    git fetch upstream --no-tags   # upstream has tags with our names (v0.12.1-alpha), so none are fetched
    git "${ID[@]}" merge --no-commit --no-ff "$REF" || true
fi

# 1. Conflicts that always come back, and how this fork settles them.
conflicted() { git diff --name-only --diff-filter=U; }
for f in $(conflicted | grep '^src/' || true); do git checkout --theirs -- "$f"; done   # upstream's code; step 2 puts our changes back
for f in README.md SECURITY.md SUPPORT.md CONTRIBUTING.md CODE_OF_CONDUCT.md .github/ISSUE_TEMPLATE/bug_report.yml .github/ISSUE_TEMPLATE/config.yml .github/ISSUE_TEMPLATE/feature_request.yml; do
    conflicted | grep -qx "$f" && git checkout --ours -- "$f" || true
done
# the installers and the updater are gone from this fork
for f in release.bat release/INSTALL.txt release/INSTALL-larp.txt release/install.bat release/install.sh release/update.bat release/update.sh; do
    git ls-files --error-unmatch "$f" >/dev/null 2>&1 && git rm -q -f "$f" || true
done
# upstream's lowercase template would overwrite ours on Windows
git ls-files --error-unmatch .github/pull_request_template.md >/dev/null 2>&1 && git rm -q --cached .github/pull_request_template.md || true
git checkout HEAD -- .github/PULL_REQUEST_TEMPLATE.md

# 2. This fork's changes to the source: the data folder is EZKerosene, no update checks, its own name in the menu.
perl -0pi -e 's/(?<!EZ)Kerosene\\\\(?=[A-Za-z])/EZKerosene\\\\/g; s/mods\\\\Kerosene\b/mods\\\\EZKerosene/g' src/*.cpp src/*.h
perl -pi -e 's/geti\("update_check", 1\)/geti("update_check", 0)/' src/settings.cpp
perl -pi -e 's/info\("Kerosene", "Plugin version\."/info("EZ Kerosene", "Plugin version."/; s/info\("Kerosene", "A story-mode menu for GTA VI, built on the ViceHook SDK\."/info("EZ Kerosene", "A story-mode menu for GTA VI on Vodka, built on the ViceHook SDK. Based on Kerosene."/' src/settings.cpp
git add -A src README.md .github

# 3. Check that every change of the fork is still there.
fail=0
need() { grep -q -- "$2" "$1" || { echo "MISSING in $1: $2"; fail=1; }; }
need src/version.h 'KEROSENE_NAME           "EZ Kerosene"'
need src/updates.cpp 'g_enabled = false'
need src/settings.cpp 'geti("update_check", 0)'
need src/util.cpp 'diskPath'
need src/ui.cpp 'util::diskPath'
need src/main.cpp 'EZ Kerosene v%s'
need build.bat 'OUTASI'
[ -z "$(git grep -nE '(^|[^Z])Kerosene\\\\[a-zA-Z]' -- 'src/*.cpp' | grep -v '//' || true)" ] || { echo "Strings still point at Kerosene\\ (not EZKerosene\\):"; git grep -nE '(^|[^Z])Kerosene\\\\[a-zA-Z]' -- 'src/*.cpp' | grep -v '//' | head; fail=1; }

echo
echo "Still conflicted (settle by hand):"; conflicted || true
echo "New upstream version: $(grep -o '"[0-9.]*-[a-z0-9]*"' src/version.h | head -1)"
echo "Next: replace third-party/vicehook/ViceHook.dll if upstream shipped a new one, build, test, then commit."
exit $fail
