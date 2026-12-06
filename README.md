# Inkling

A space for curiosity and exploration. Inkling is an Obsidian vault for reading books with a child and keeping the conversations that come out of them, including how thinking changes over time. See [docs/vision.md](docs/vision.md) for the full vision and [GLOSSARY.md](GLOSSARY.md) for terms.

## What's here

```text
docs/
├── vision.md                 # identity, principles, definition of success
└── reference/anki.md         # Anki note design and existing card HTML/CSS
vault/                        # the template vault: open it in Obsidian
├── Books/
│   ├── Books.base            # books being read and books finished
│   └── <title>/              # one folder per book: <title>.md and Questions.md
├── Archive/                  # finished books, moved here from Books/
├── Daily/YYYY/MM/            # daily notes, where jots are captured
├── Templates/                # Book and Questions templates
├── How to jot.md
└── How to add and finish a book.md
GLOSSARY.md
```

Design decisions are tracked on the map, [Inkling Reading MVP design spec](https://github.com/hrpatel/inkling/issues/1), and its sub-issues. Research findings live on `research/*` branches, which are never merged.

## Using the vault

`vault/` is a template with generic example content. Real reading discussions go in a separate private vault (in iCloud, not in git). Copy files from `vault/` into the private vault as the template improves.

## Privacy

This repo is public. Never put real family content in it: no names, no real jots, nothing copied back from the private vault.
