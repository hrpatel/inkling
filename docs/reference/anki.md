# Anki reference

Anki-specific detail carried over from an earlier handoff draft. The vision doc (`docs/vision.md`) holds the card HTML/CSS.

## Anki note design

Proposed note type: `Book Discussion`

Fields:

| Field | Description |
|---|---|
| Book_Chapter | Book title and chapter or reading milestone |
| Scene_Image | Optional image illustrating a scene |
| Story_Spark | Optional reminder of an interesting story moment |
| Discussion_Question | Main discussion question |
| Clue_Or_Connection | Optional clue, evidence, or connection to another part of the story |

Potential future metadata fields:

- Book_ID
- Theme
- Question_Type
- Reading_Stage
- Discussion_Log
- Initial_Thinking
- Current_Thinking
- Obsidian_Link

Keep the initial implementation simple. Evaluate whether additional fields are actually necessary before adding them.

### Question categories

Use a consistent classification:

| Category | Purpose | Example |
|---|---|---|
| Recall | Remember important events | What happened when Harry discovered the diary? |
| Interpretation | Understand motivations | Why did Tom Riddle behave so kindly? |
| Evidence | Support an interpretation | What evidence supports your opinion? |
| Connection | Connect ideas | Where else have we seen prejudice? |
| Reflection | Reconsider beliefs | Has your opinion of Dumbledore changed? |

Suggested tags:

- `book::chamber_of_secrets`
- `theme::identity`
- `theme::prejudice`
- `theme::courage`
- `theme::friendship`
- `theme::power`
- `theme::truth`
- `type::recall`
- `type::interpretation`
- `type::evidence`
- `type::connection`
- `type::reflection`
- `stage::early`
- `stage::middle`
- `stage::ending`

## Spaced repetition methodology

The system should support gradually revisiting ideas rather than simply repeating questions immediately.

Suggested review progression:

| Review point | Purpose |
|---|---|
| Immediately after reading | Initial reaction and interpretation |
| Next reading session | Recall and reflection |
| 3–4 days later | Revisit an interesting idea |
| One week later | Connect earlier events to newer developments |
| End of book | Reflect on major themes |
| One month later | Long-term retention and reflection |

Anki should manage the actual review schedule using FSRS where available.

Suggested interpretation of review ratings:

- Again: Couldn't remember or meaningfully engage with the question.
- Hard: Needed considerable prompting.
- Good: Had a meaningful discussion and recalled relevant examples.
- Easy: Independently explained the idea and made additional connections.

These ratings are about the readiness of a discussion prompt to be revisited, not the child's performance or intelligence.

Avoid treating every chapter as requiring a card. Prioritize interesting ideas and moments.

