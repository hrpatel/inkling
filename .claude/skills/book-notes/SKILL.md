---
name: book-notes
description: Book notes in vault/Books. Use when adding a book, or when reading progress moves on ("we're on chapter 15").
---

A book note is one file, `vault/Books/<title>.md`, or `vault/Books/<title>/<title>.md` when the book has a folder for other files. It is built from `vault/Templates/Book.md`. `vault/Books/Chamber of Secrets.md` is the worked example: match its shape and tone.

The **spoiler line** is the note's `progress` chapter. Everything in the note stays on the near side of it.

## Add a book

1. Get the title, author, and current chapter. Ask for any that are missing.
2. Create `vault/Books/<title>.md` from the template: fill `author`, set `started` to today, `progress` to the current chapter, and the "Where we are" line to match.
3. Choose 4 to 6 themes that fit this book. Give each a tag, a unique short name of 5 letters or fewer, and a "What to notice" line. Fill the theme table, the grid columns, and one section per theme under Questions.
4. Write questions for every chapter from 1 to the spoiler line (see Questions below).
5. Leave "Come back to these" with 2 to 4 open questions whose answers will shift as the book goes on.
6. Finish with the check and PR below.

## Advance a book

1. Read the note and get the new chapter.
2. Write questions for each chapter after the old `progress`, up to the new one, under the existing themes. If a chapter's best question fits no theme, ask the user before adding a theme.
3. Update `progress` and the "Where we are" line.
4. Add a "Come back to these" question when a new chapter changes how a character or event looks.
5. Finish with the check and PR below.

## Questions

- At least one question per chapter; two or three for a chapter with a lot happening.
- Each question starts with `**chN**` (for example `**ch7**`), where N is the chapter it is safe after. A question drawing on several chapters takes the last one.
- Within a theme, chapter-free questions come first, then the rest in chapter order.
- Tick the grid cell for each chapter and theme a question lands in.
- Anchor each question in a concrete scene, then ask why, what if, or what the reader thinks: open-ended, with room to disagree and change their mind. Questions explore; they never test recall.
- Write only from what a reader knows at the spoiler line. Your own knowledge of later events stays out, including hints and loaded wording.
- Questions only: answers are jots in daily notes, never in the book note.
- Keep content generic: this repo is public, so no names, ages, or anything about the family.

## Check and PR

Run `python3 .claude/skills/book-notes/check_book.py "<path to the note>"`. Done when it prints `ok`: the grid matches the question labels, every chapter up to the spoiler line has a question, and none goes past it.

Then commit on a branch named `books/<slug>` and open a PR to `main`.
