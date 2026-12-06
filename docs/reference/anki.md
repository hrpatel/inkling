# Anki reference

Anki-specific detail: note design, review methodology, and the existing card design. Preserve the card HTML/CSS exactly.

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

## Existing card design

The user already has a preferred Anki discussion card template.

Preserve its existing design and styling.

### Front

```html
<div class="story-card">
  <div class="badge">{{Book_Chapter}}</div>

  {{#Scene_Image}}
    <div class="scene-img">{{Scene_Image}}</div>
  {{/Scene_Image}}

  {{#Story_Spark}}
    <div class="spark">📖 <em>Remember when...</em> {{Story_Spark}}</div>
  {{/Story_Spark}}

  <div class="question">{{Discussion_Question}}</div>
</div>
```

### Back

```html
<div class="story-card">
  <div class="badge">{{Book_Chapter}}</div>

  <div class="question">{{Discussion_Question}}</div>

  <hr class="divider">

  {{#Clue_Or_Connection}}
    <div class="clue-box">
      <strong>💡 Clue / Story Connection:</strong><br>
      {{Clue_Or_Connection}}
    </div>
  {{/Clue_Or_Connection}}

  <div class="parent-tip">
    ✨ <em>No right or wrong answers! Tap <strong>Good</strong> after chatting to revisit this thread later in the book.</em>
  </div>
</div>
```

### CSS

```css
.card {
  font-family: "Trebuchet MS", "Comic Sans MS", sans-serif;
  background-color: #fdfbf7;
  color: #2d3748;
  text-align: center;
  padding: 20px;
}

.story-card {
  max-width: 600px;
  margin: 0 auto;
  background: #ffffff;
  border: 3px solid #fbd38d;
  border-radius: 20px;
  padding: 24px;
  box-shadow: 0 6px 15px rgba(0, 0, 0, 0.06);
}

.badge {
  display: inline-block;
  background-color: #fefcbf;
  color: #975a16;
  font-weight: bold;
  font-size: 16px;
  padding: 6px 16px;
  border-radius: 999px;
  margin-bottom: 16px;
}

.scene-img img {
  max-height: 220px;
  border-radius: 14px;
  margin-bottom: 16px;
  box-shadow: 0 3px 8px rgba(0,0,0,0.1);
}

.spark {
  background-color: #ebf8ff;
  color: #2b6cb0;
  font-size: 18px;
  padding: 12px 16px;
  border-radius: 12px;
  margin-bottom: 18px;
  line-height: 1.4;
}

.question {
  font-size: 24px;
  font-weight: bold;
  color: #1a202c;
  line-height: 1.4;
  margin: 10px 0;
}

.divider {
  border: none;
  border-top: 2px dashed #e2e8f0;
  margin: 20px 0;
}

.clue-box {
  background-color: #f0fff4;
  border-left: 5px solid #48bb78;
  color: #22543d;
  font-size: 19px;
  padding: 14px;
  border-radius: 10px;
  text-align: left;
  line-height: 1.4;
}

.parent-tip {
  margin-top: 18px;
  font-size: 14px;
  color: #718096;
}
```

Suggested revisit intervals:
- Immediately after reading.
- Next reading session.
- 3–4 days later.
- One week later.
- End of book.
- One month later, where appropriate.

Anki ratings represent how meaningfully the conversation was revisited, not a grade.

Potential future integration:
- Export selected questions from Obsidian to Anki.
- Generate importable TSV or CSV.
- Maintain stable identifiers.
- Avoid duplicate imports.
- Preserve Anki scheduling history when updating card content.

Do not make Anki integration a prerequisite for the initial implementation.
