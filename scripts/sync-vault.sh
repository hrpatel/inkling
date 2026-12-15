#!/usr/bin/env bash
# Copy the template vault's framework into a private vault.
#
# Usage: scripts/sync-vault.sh [-y] [vault path]
#   vault path  defaults to the path in .vault-path at the repo root (git ignores it);
#               a path passed in is saved there when the file doesn't exist yet
#   -y          copy without asking, after showing the preview
#
# Framework is every file in vault/ that is_framework accepts; daily notes,
# book notes and Archive/ belong to the private vault and are never touched.
# Source is the working copy (tracked and untracked files, minus what git ignores).
# Previews new files and diffs replaced ones, then asks. Before replacing a file,
# saves the vault's copy to .backups/<timestamp>/ (git ignores it). Never deletes;
# lists framework files that git history shows were dropped from the template.
set -euo pipefail

repo="$(cd "$(dirname "$0")/.." && pwd -P)"
src="$repo/vault"

# The one place scope is defined. $1 is a path relative to the vault root.
is_framework() {
  case "$1" in
    Daily/* | Archive/* | .trash/* | *.gitkeep | *.DS_Store) return 1 ;;
    Books/*/*) return 1 ;;
    Books/*.base) return 0 ;;
    Books/*) return 1 ;;
    .obsidian/daily-notes.json | .obsidian/templates.json) return 0 ;;
    .obsidian/*) return 1 ;;
  esac
  return 0
}

yes=false
if [[ ${1:-} == -y ]]; then yes=true; shift; fi

dest="${1:-}"
if [[ -z $dest && -f $repo/.vault-path ]]; then dest="$(head -n 1 "$repo/.vault-path")"; fi
dest="${dest/#\~/$HOME}"
dest="${dest%/}"
if [[ -z $dest ]]; then
  echo "No vault path. Pass one, or put it on the first line of $repo/.vault-path" >&2
  exit 1
fi
if [[ ! -d $dest/.obsidian ]]; then
  echo "Not an Obsidian vault (no .obsidian folder): $dest" >&2
  exit 1
fi
dest="$(cd "$dest" && pwd -P)"
if [[ $dest/ == "$repo"/* ]]; then
  echo "The vault is inside this repo; pass the private vault instead: $dest" >&2
  exit 1
fi
if [[ -n ${1:-} && ! -f $repo/.vault-path ]]; then
  echo "$dest" > "$repo/.vault-path"
  echo "Saved the vault path to .vault-path. Next time you can run the script without it."
fi

new=()
replace=()
while IFS= read -r -d '' path; do
  rel="${path#vault/}"
  [[ -f $src/$rel ]] && is_framework "$rel" || continue
  if [[ ! -e $dest/$rel ]]; then
    new+=("$rel")
  elif ! cmp -s "$src/$rel" "$dest/$rel"; then
    replace+=("$rel")
  fi
done < <(git -C "$repo" ls-files -z -co --exclude-standard -- vault/)

if (( ${#new[@]} + ${#replace[@]} == 0 )); then
  echo "Already up to date."
else
  echo "To copy into $dest:"
  for rel in ${new[@]+"${new[@]}"}; do echo "  new      $rel"; done
  for rel in ${replace[@]+"${replace[@]}"}; do echo "  replace  $rel"; done
  for rel in ${replace[@]+"${replace[@]}"}; do
    echo
    diff -u -L "private/$rel" -L "template/$rel" "$dest/$rel" "$src/$rel" || true
  done
  echo

  if ! $yes; then
    read -r -p "Copy these? [y/N] " answer || answer=""
    if [[ $answer != [yY] ]]; then
      echo "Nothing copied. Run with -y to copy without the prompt."
      exit 0
    fi
  fi

  if (( ${#replace[@]} )); then
    backup=".backups/$(date +%Y-%m-%d-%H%M%S)"
    mkdir -p "$repo/.backups"
    [[ -f $repo/.backups/.gitignore ]] || echo '*' > "$repo/.backups/.gitignore"
    for rel in "${replace[@]}"; do
      mkdir -p "$(dirname "$repo/$backup/$rel")"
      cp -p "$dest/$rel" "$repo/$backup/$rel"
    done
  fi
  for rel in ${new[@]+"${new[@]}"} ${replace[@]+"${replace[@]}"}; do
    mkdir -p "$(dirname "$dest/$rel")"
    cp -p "$src/$rel" "$dest/$rel"
  done
  echo "Copied."
  if (( ${#replace[@]} )); then echo "Old copies of replaced files are in $repo/$backup/"; fi
fi

stale=()
while IFS= read -r -d '' path; do
  rel="${path#vault/}"
  [[ -n $rel && ! -e $src/$rel && -e $dest/$rel ]] && is_framework "$rel" || continue
  stale+=("$rel")
done < <(git -C "$repo" log --no-renames --diff-filter=D -z --name-only --format= -- vault/ | sort -zu)
if (( ${#stale[@]} )); then
  echo "Dropped from the template but still in your vault (delete in Obsidian if no longer needed):"
  printf '  %s\n' "${stale[@]}"
fi
