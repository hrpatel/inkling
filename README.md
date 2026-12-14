# Inkling

A space for curiosity and exploration. Inkling is an Obsidian vault for reading books with a child and keeping the conversations that come out of them, including how thinking changes over time. See [docs/vision.md](docs/vision.md) for the full vision and [GLOSSARY.md](GLOSSARY.md) for terms.

## What's here

```text
docs/
├── vision.md                 # identity, principles, definition of success
└── reference/anki.md         # Anki note design and existing card HTML/CSS
vault/                        # the template vault: open it in Obsidian
├── CLAUDE.md                 # vault guide for Claude Code
├── .claude/skills/book-notes/ # skill to add and advance book notes
├── Books/
│   ├── Books.base            # books being read and books finished
│   └── <title>.md            # one note per book; a folder only if it needs other files
├── Archive/                  # finished books, moved here from Books/
├── Daily/YYYY/MM/            # daily notes, where jots are captured
├── Templates/                # Book template
├── Quick start.md            # set up the vault and read a first book
├── How to jot.md
└── How to add and finish a book.md
GLOSSARY.md
```

Design decisions are tracked on the map, [Inkling Reading MVP design spec](https://github.com/hrpatel/inkling/issues/1), and its sub-issues. Research findings live on `research/*` branches, which are never merged.

## Using the vault

`vault/` is a template with generic example content. Real reading discussions go in a separate private vault (in iCloud, not in git). Copy files from `vault/` into the private vault as the template improves. Answers live only in daily notes, so replacing a book note with a newer copy loses nothing. New here? Start with [vault/Quick start.md](<vault/Quick start.md>).

## Privacy

This repo is public. Never put real family content in it: no names, no real jots, nothing copied back from the private vault.
