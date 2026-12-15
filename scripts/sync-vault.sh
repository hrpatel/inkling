#!/usr/bin/env bash
# Copy the template vault into a private vault.
#
# Usage: scripts/sync-vault.sh [-y] [vault path]
#   vault path  defaults to the path in .vault-path at the repo root (git ignores it);
#               a path passed in is saved there when the file doesn't exist yet
#   -y          copy without asking, after showing the preview
#
# Copies everything in vault/ except Daily/, .obsidian/ and .gitkeep files.
# Skips book notes already in the private vault's Archive/. Overwrites changed
# files and never deletes. Lists files in the private Templates/ and Books/ that
# the template no longer has, so you can delete them yourself.
set -euo pipefail

repo="$(cd "$(dirname "$0")/.." && pwd)"
src="$repo/vault"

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
if [[ -n ${1:-} && ! -f $repo/.vault-path ]]; then
  echo "$dest" > "$repo/.vault-path"
  echo "Saved the vault path to .vault-path. Next time you can run the script without it."
fi

excludes=(--exclude 'Daily/' --exclude '.obsidian/' --exclude '.gitkeep' --exclude '.DS_Store')
if [[ -d $dest/Archive ]]; then
  while IFS= read -r -d '' f; do
    name="$(basename "$f" .md)"
    excludes+=(--exclude "/Books/$name.md" --exclude "/Books/$name/")
  done < <(find "$dest/Archive" -name '*.md' -print0)
fi

changes="$(rsync -a --checksum --dry-run --itemize-changes "${excludes[@]}" "$src/" "$dest/" | grep '^>f' || true)"

if [[ -z $changes ]]; then
  echo "Already up to date."
else
  echo "To copy into $dest:"
  while IFS= read -r line; do
    flags="${line%% *}"
    file="${line#* }"
    if [[ $flags == *+++* ]]; then echo "  new      $file"; else echo "  replace  $file"; fi
  done <<< "$changes"

  if ! $yes; then
    read -r -p "Copy these? [y/N] " answer || answer=""
    if [[ $answer != [yY] ]]; then
      echo "Nothing copied. Run with -y to copy without the prompt."
      exit 0
    fi
  fi
  rsync -a --checksum "${excludes[@]}" "$src/" "$dest/"
  echo "Copied."
fi

leftovers=()
for dir in Templates Books; do
  [[ -d $dest/$dir ]] || continue
  while IFS= read -r -d '' f; do
    rel="${f#"$dest"/}"
    [[ -e $src/$rel ]] || leftovers+=("$rel")
  done < <(find "$dest/$dir" -type f ! -name '.DS_Store' -print0)
done
if (( ${#leftovers[@]} )); then
  echo "In your vault but not in the template (delete in Obsidian if no longer needed):"
  printf '  %s\n' "${leftovers[@]}"
fi
