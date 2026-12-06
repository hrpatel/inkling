# What can Obsidian Bases do today?

Research for [issue #2](https://github.com/hrpatel/inkling/issues/2). Checked 2026-12-06 against
Obsidian 1.16.0 (released 2026-12-02). Sources are official Obsidian help pages and the changelog.

## Answer in brief

Core Bases covers every view in `docs/vision.md` section 7 without Dataview. It has nested
AND/OR/NOT filters, formulas, multi-key sorting, one level of grouping, summaries, five layouts
(four core plus Map), embedding in notes, a `this` reference to the embedding note, and mobile
support. Two views need help from the data model: "thinking changed" needs an explicit
property, and spoiler-safe questions work best as a base embedded in each book note.

## Capabilities

**Data model.** A base is YAML in a `.base` file or a `base` code block. Top-level keys are
`filters`, `formulas`, `properties`, `summaries` and `views`. There is no `from` clause: a base
covers the whole vault until filtered. Note properties (`status` or `note.status`) are read only
from Markdown frontmatter. File properties (`file.name`, `file.mtime`, `file.tags`,
`file.links`, `file.backlinks`, ...) apply to all files.
[Bases syntax](https://obsidian.md/help/bases/syntax)

**Filters.** Global filters and per-view filters are combined with AND. Each is a string or a
recursive `and`/`or`/`not` object. Statements use `== != > < >= <=`, `! && ||`, arithmetic, and
functions such as `file.inFolder()`, `file.hasTag()`, `file.hasLink()`. The GUI offers
"All/Any/None of the following are true", filter groups, and a raw-syntax editor. Since 1.15
filters can be reordered and moved between "All views" and "This view".
[Bases syntax](https://obsidian.md/help/bases/syntax),
[Views](https://obsidian.md/help/bases/views),
[Changelog](https://obsidian.md/changelog)

**`this`.** In a base opened directly, `this` is the `.base` file. In a base embedded in a note
or Canvas, it is the embedding note. In a sidebar base, it is the active note. So
`file.hasLink(this.file)` lists notes linking to the current note, and `this.<property>` reads
the embedding note's frontmatter. 1.9.14 fixed `this` in Canvas embeds.
[Bases syntax](https://obsidian.md/help/bases/syntax),
[1.9.14 changelog](https://obsidian.md/changelog/2025-10-01-desktop-v1.9.14/)

**Formulas.** Defined once, shared by all views, may reference other formulas (no cycles).
Written as YAML strings, so text literals need nested quotes. Functions include `if`, `now`,
`today`, `date`, `duration`, `link`, `file`, `image`, `icon`; list `filter`, `map`, `reduce`,
`contains`, `flat`, `unique`, `sort`; string, number, date and regex methods. Date arithmetic
uses duration strings (`today() - "14d"`). `link.asFile()` and `file(path)` return a file object
whose `properties` can be read, which allows reading a linked note's properties; the docs imply
this from the signatures but give no worked example.
[Functions](https://obsidian.md/help/bases/functions),
[Bases syntax](https://obsidian.md/help/bases/syntax)

**Sorting.** Several sorts per view, reprioritized by dragging. Sorts can use formulas.
[Views](https://obsidian.md/help/bases/views)

**Grouping.** One `groupBy` property per view, so one level only. Groups can be sorted
automatically or manually, hidden, and collapsed in table, cards and list layouts.
`groupOrder` can list groups explicitly, and `null` includes items with no value. The Group menu
arrived in 1.14. Since 1.16, links to different headings of the same note group separately.
[Views](https://obsidian.md/help/bases/views),
[Bases syntax](https://obsidian.md/help/bases/syntax),
[Changelog](https://obsidian.md/changelog)

**Summaries.** Per-property column summaries. Built-ins are Average, Min, Max, Sum, Range,
Median, Stddev (numbers), Earliest, Latest, Range (dates), Checked, Unchecked (booleans), and
Empty, Filled, Unique (any). Custom summaries are formulas over `values`. Added as "table
summaries" in 1.10.
[Bases syntax](https://obsidian.md/help/bases/syntax),
[1.10.0 changelog](https://obsidian.md/changelog/2025-10-01-desktop-v1.10.0/)

**Views and layouts.** Several views per base, each with its own filters, sorts, grouping,
`limit` and summaries. Search, "New" (creates a note in the view), copy to clipboard and CSV
export are on the toolbar.

| Layout | Since | Notes |
|---|---|---|
| Table | 1.9 | Original layout; summaries; RTL since 1.14 |
| Cards | 1.9 | Grid, can show an image property (book covers) |
| List | 1.10 | Bulleted or numbered, multi-line content |
| Kanban | 1.14 | Columns by group; dragging a card edits the property |
| Map | 1.10 | Needs the official Maps **community** plugin and a `coordinates` property |

[Views](https://obsidian.md/help/bases/views),
[Map view](https://obsidian.md/help/bases/views/map),
[Changelog](https://obsidian.md/changelog)

**Embedding.** `![[File.base]]` embeds the first view and `![[File.base#View]]` a named one. A
`base` code block embeds an inline definition. "Bases: Insert new base" creates and embeds one.
Embedded kanban boards have no fixed height since 1.14.3.
[Create a base](https://obsidian.md/help/bases/create-base),
[Changelog](https://obsidian.md/changelog)

**Mobile.** Bases works on mobile. Results, Sort, Group and Properties sit in a Display menu;
since 1.15 filters are draggable cards there and the result count shows in the search bar.
Recent mobile releases (1.14 to 1.16) fixed CSV export, kanban scrolling and keyboard behaviour.
No help page lists a mobile feature gap.
[Views](https://obsidian.md/help/bases/views),
[Changelog](https://obsidian.md/changelog)

## Mapping to the wanted views

| View | Bases approach | Fit |
|---|---|---|
| Current reading | Filter books by folder and `status == "reading"`; cards with cover image | Full |
| Recent discussions | Filter discussions, `date >= today() - "14d"` or sort by date desc with `limit`; optionally group by `book` | Full |
| Questions safe to ask now | Base embedded in a book note: `file.hasLink(this.file) && chapter <= this.current_chapter` | Full when embedded; see risks |
| Themes explored | Themes folder base; on each theme note, embed `file.hasLink(this.file)` to list its discussions | Full |
| Discussions by book | `groupBy: book` | Full |
| Thinking changed | Filter on an explicit property, e.g. `thinking_changed: true` or a `revisits` link | Needs a property; Bases cannot detect change itself |

## Risks and open points

- A single vault-wide "safe questions" view would compare each question's chapter with its
  book's progress via `book.asFile().properties.current_chapter`. The docs imply this works but
  give no example, and warn that `file.properties` does not auto-refresh on vault changes.
  Prototype before relying on it; the embedded-in-book-note pattern avoids it.
- `file.backlinks` is flagged as performance-heavy; prefer `file.hasLink(this.file)` from the
  other side.
- Map view is a community plugin, not core. The MVP has no need for it.

## Limits that would push toward Dataview

None of the wanted views hits these, so Dataview is not needed for the MVP.

- Only frontmatter properties are read. Dataview's inline fields (`key:: value`) and querying
  tasks or list items inside notes are absent from the Bases docs.
- One grouping level per view.
- Each result row is a file; no documented way to emit one row per list item.
- Output is limited to the built-in layouts (plus plugin layouts); no free-form rendering like
  DataviewJS.
