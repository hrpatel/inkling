# Inkling

A space for curiosity and exploration. Inkling is an Obsidian vault for reading books with a child and keeping the conversations that come out of them, including how thinking changes over time. See [docs/vision.md](docs/vision.md) for the full vision and [GLOSSARY.md](GLOSSARY.md) for terms.

Design decisions are tracked on the map, [Inkling Reading MVP design spec](https://github.com/hrpatel/inkling/issues/1), and its sub-issues. Research findings live on `research/*` branches, which are never merged.

## Using the vault

`vault/` is a template with generic example content. Real reading discussions go in a separate private vault (in iCloud, not in git). Copy files from `vault/` into the private vault as the template improves: `scripts/sync-vault.sh` previews and copies them (pass the private vault's path once and it is saved in `.vault-path`, which git ignores). Answers live only in daily notes, so replacing a book note with a newer copy loses nothing. New here? Start with [vault/Quick start.md](<vault/Quick start.md>).

## Privacy

This repo is public. Never put real family content in it: no names, no real jots, nothing copied back from the private vault.
