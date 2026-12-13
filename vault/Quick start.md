# Quick start

Inkling is an Obsidian vault for reading a book with a child and keeping what you talk about. This guide covers setup and your first book.

## 1. Set up the vault

1. Install Obsidian on your computer, and on your phone if you want to jot from there.
2. Download this repo from GitHub (**Code → Download ZIP**) and copy its `vault` folder to where your notes will live. Rename it to anything you like. It will hold your family's conversations, so keep it private: not in git, not in a shared folder.
3. To use it on an iPhone, put the folder in iCloud Drive inside the **Obsidian** folder. On the Mac, right-click that Obsidian folder and choose **Keep Downloaded**, because Obsidian can't read files iCloud has offloaded.
4. In Obsidian, choose **Open folder as vault** and pick the folder. On the phone, open it from the vault list.
5. In **Settings → Core plugins**, check that **Daily notes**, **Templates** and **Bases** are on. The vault already points them at `Daily/` and `Templates/`.
6. Delete the example jots in `Daily/`. Keep [[Chamber of Secrets]] as a model until your first book note is done, then delete it, unless that's the book you're reading.

## 2. Add your first book

Follow "Add a book" in [[How to add and finish a book]]. In short: create a note in `Books/`, insert the **Book** template, choose four to six themes, and write a question or two for each chapter you've already read.

If you use Claude Code with this repo, you can instead say "add <title>, we're on chapter 3". The `book-notes` skill writes the note in the repo's `vault/`, and you copy it into your vault.

## 3. Read and talk

After each reading session:

1. Set `progress` and the "Where we are" line to the chapter you finished, and add questions for it.
2. Find that chapter's row in the grid. Its ticks show which themes have a question for it. Every question labelled up to that chapter is safe to ask.
3. Ask one and listen. There are no right answers; what matters is what they think and why.
4. Jot a line in today's daily note, as shown in [[How to jot]]. On an iPhone, set up Obsidian's Quick Capture to add to the daily note, and you can jot from the Lock Screen.
5. Every few chapters, ask a "Come back to these" question again and jot the new answer.

Answers live only in daily notes; the book note holds questions. The book note's backlinks gather every jot about the book, so you can see how answers change.

## 4. Finish the book

Follow "Finish a book" in [[How to add and finish a book]]. [[Books/Books.base|Books]] lists what you're reading and what you've finished.
