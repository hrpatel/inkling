#!/bin/bash
# Tests for sync-vault.sh, run under macOS /bin/bash 3.2 against throwaway folders.
# Usage: scripts/test-sync-vault.sh
set -uo pipefail

here="$(cd "$(dirname "$0")" && pwd -P)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
repo="$tmp/repo"
dest="$tmp/private"
fails=0

check() { # description, then a command that must succeed
  local desc="$1"; shift
  if "$@"; then echo "ok    $desc"; else echo "FAIL  $desc"; fails=$((fails + 1)); fi
}
has() { grep -qF -- "$2" "$1"; }
lacks() { ! grep -qF -- "$2" "$1"; }
sync() { /bin/bash "$repo/scripts/sync-vault.sh" "$@" > "$tmp/out" 2>&1; }
put() { mkdir -p "$(dirname "$1")"; printf '%s\n' "$2" > "$1"; }
git_t() { git -C "$repo" -c user.name=t -c user.email=t@t -c commit.gpgsign=false "$@"; }

# Template repo, with history in which two files were dropped.
mkdir -p "$repo/scripts"
cp "$here/sync-vault.sh" "$repo/scripts/"
printf '%s\n' "vault/.obsidian/workspace*.json" > "$repo/.gitignore" # no .backups/ rule: the script's own must hold
v="$repo/vault"
put "$v/Quick start.md" "start"
put "$v/Templates/Book.md" "book v1"
put "$v/Books/Books.base" "base"
put "$v/Books/Example.md" "example book"
put "$v/Books/Folder/Folder.md" "folder book"
put "$v/Daily/2026/01/2026-01-01.md" "example jot"
put "$v/Archive/.gitkeep" ""
put "$v/.obsidian/templates.json" "templates"
put "$v/.obsidian/daily-notes.json" "daily"
put "$v/.claude/skills/s/SKILL.md" "skill"
put "$v/Old guide.md" "old"
put "$v/Daily/2026/01/old-jot.md" "old jot"
git -C "$repo" init -q
git_t add -A && git_t commit -qm one
git_t rm -q "vault/Old guide.md" "vault/Daily/2026/01/old-jot.md" && git_t commit -qm two
put "$v/.obsidian/workspace.json" "ignored device state"
put "$v/.obsidian/app.json" "untracked device setting"

# Private vault with the reader's own content.
put "$dest/.obsidian/app.json" "my settings"
put "$dest/Books/My Book.md" "my questions"
put "$dest/Daily/2026/02/2026-02-01.md" "my jot"
put "$dest/Old guide.md" "old"
put "$dest/Daily/2026/01/old-jot.md" "old jot"
put "$dest/My note.md" "mine"

echo "Guards"
mkdir -p "$tmp/plain"
sync -y "$tmp/plain"; check "refuses a folder without .obsidian" [ $? -eq 1 ]
mkdir -p "$v/.obsidian"
sync -y "$v"; check "refuses a vault inside the repo" [ $? -eq 1 ]
check "saves no .vault-path for a refused path" [ ! -e "$repo/.vault-path" ]

echo "First run"
echo n | sync "$dest"
check "declining copies nothing" [ ! -e "$dest/Quick start.md" ]
check "preview lists a spaced filename" has "$tmp/out" "new      Quick start.md"
sync -y
check "uses the saved .vault-path" [ "$(cat "$repo/.vault-path")" = "$(cd "$dest" && pwd -P)" ]
for f in "Quick start.md" Templates/Book.md Books/Books.base .obsidian/templates.json \
  .obsidian/daily-notes.json .claude/skills/s/SKILL.md; do
  check "copies $f" cmp -s "$v/$f" "$dest/$f"
done
for f in Books/Example.md Books/Folder/Folder.md Daily/2026/01/2026-01-01.md Archive/.gitkeep \
  .obsidian/workspace.json; do
  check "skips $f" [ ! -e "$dest/$f" ]
done
check "keeps the vault's own Obsidian settings" has "$dest/.obsidian/app.json" "my settings"
check "takes no backup when nothing is replaced" [ ! -e "$repo/.backups" ]

echo "Stale list"
check "lists a dropped framework file" has "$tmp/out" "  Old guide.md"
check "skips a dropped daily note" lacks "$tmp/out" "old-jot.md"
check "skips the reader's book note" lacks "$tmp/out" "My Book.md"
check "skips the reader's own note" lacks "$tmp/out" "My note.md"

echo "Replacing"
put "$dest/Templates/Book.md" "book edited in vault"
put "$v/Templates/Book.md" "book v2"
echo n | sync
check "preview diffs the replaced file" has "$tmp/out" "+book v2"
check "declining keeps the vault's copy" has "$dest/Templates/Book.md" "book edited in vault"
check "declining takes no backup" [ ! -e "$repo/.backups" ]
sync -y
check "replaces the file" has "$dest/Templates/Book.md" "book v2"
backup="$(ls -d "$repo"/.backups/2* 2> /dev/null | head -n 1)"
check "backs up the vault's copy" has "$backup/Templates/Book.md" "book edited in vault"
check "the backup folder ignores itself" has "$repo/.backups/.gitignore" "*"
check "git sees no backup files" [ -z "$(git -C "$repo" status --porcelain -- .backups)" ]

echo "Deleted example"
put "$dest/Books/Example.md" "example book"
sync -y
rm "$dest/Books/Example.md"
sync -y
check "a deleted example book stays deleted" [ ! -e "$dest/Books/Example.md" ]
sync -y
check "a second run is up to date" has "$tmp/out" "Already up to date."

echo
if (( fails )); then echo "$fails failed"; exit 1; fi
echo "all passed"
