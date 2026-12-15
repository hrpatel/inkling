---
name: book-notes
description: Book notes in Books/. Use when adding a book, or when reading progress moves on ("we're on chapter 15").
---

Paths are relative to the vault root, the folder holding this `.claude/`.

A book note is one file, `Books/<title>.md`, or `Books/<title>/<title>.md` when the book has a folder for other files. It is built from `Templates/Book.md`. `Books/Chamber of Secrets.md` is the worked example when the vault still has it: match its shape and tone.

The **spoiler line** is the note's `progress` chapter. Everything in the note stays on the near side of it. Earlier books in the same series are fully read and fair to draw on; later books stay out.

## Add a book

1. Get the title, author, and current chapter, and ask whether the book is part of a series. For a series, get its name and the book's number, and confirm that every earlier book has been read. Ask which edition they read (for example American or British), since titles and wording can differ. Ask for anything missing.
2. Create `Books/<title>.md` from the template: fill `author`, `series` and `series_number` for a series, set `started` to today, `progress` to the current chapter, and the "Where we are" line to match.
3. Write 2 or 3 questions under Before you start: what the reader expects from this book, and for a series, what happened between books or what they remember from the last one.
4. Choose 4 to 6 themes that fit this book. Give each a tag, a unique short name of 5 letters or fewer, and a "What to notice" line. Fill the theme table, the grid columns, and one section per theme under Questions.
5. Write questions for every chapter from 1 to the spoiler line, with callbacks for a series (see Questions below).
6. Leave "Come back to these" with 2 to 4 open questions whose answers will shift as the book goes on.
7. For a series, look for the earlier book's note in `Books/` or `Archive/` (same `series`, lower `series_number`). Suggest its "Come back to these" questions and any questions that run across the series; add the ones the user picks to "Come back to these", each ending with the earlier book's name.
8. Finish with the check below.

## Advance a book

1. Read the note and get the new chapter.
2. Write questions for each chapter after the old `progress`, up to the new one, under the existing themes, with callbacks for a series. If a chapter's best question fits no theme, ask the user before adding a theme.
3. Update `progress` and the "Where we are" line.
4. Add a "Come back to these" question when a new chapter changes how a character or event looks.
5. Finish with the check below.

## Questions

- At least one question per chapter; two or three for a chapter with a lot happening.
- Each question starts with `**chN**` (for example `**ch7**`), where N is the chapter it is safe after. A question drawing on several chapters takes the last one.
- Within a theme, chapter-free questions come first, then the rest in chapter order.
- Tick the grid cell for each chapter and theme a question lands in.
- Anchor each question in a concrete scene, then ask why, what if, or what the reader thinks: open-ended, with room to disagree and change their mind. Questions explore; they never test recall.
- Write only from what a reader knows at the spoiler line. Your own knowledge of later events stays out, including hints and loaded wording.
- Questions only: answers are jots in daily notes, never in the book note.
- **Callbacks** (series only): where a chapter echoes a scene from an earlier book, add one question comparing the two. At most one callback per chapter, none when nothing fits, and never in place of the chapter's own question. End it with the earlier book's name as titled in the reader's edition (match titles already used in the note): `([[Title]])` if the vault has its note, otherwise `(*Title*)`.
- Read book notes only, never daily notes: the jots hold family conversations.

## Check

Run `python3 .claude/skills/book-notes/check_book.py "<path to the note>"`. Done when it prints `ok`.
