# Inkling — Project Vision and Implementation Handoff

## 1. Project identity

**Name:** Inkling

**Tagline:** A space for curiosity and exploration.

**Core idea:** From a first inkling to a deeper understanding.

Inkling is a personal knowledge and exploration system for capturing ideas, exploring stories, connecting concepts, and preserving how understanding evolves over time.

Its initial application is reading and discussing books with children, but the system should be designed to support broader forms of exploration in the future.

The project should not be thought of as simply:
- A book-tracking application.
- A reading-comprehension tool.
- An Anki integration.
- An Obsidian plugin.
- A children's educational application.

Instead, it is a lightweight framework for exploring ideas and preserving the conversations and discoveries that emerge along the way.

## 2. Vision

People develop understanding through curiosity, questions, conversations, reflection, and connections.

An initial thought might be incomplete or even incorrect. Through discussion, new information, and exposure to different perspectives, that thought evolves.

Inkling should help capture this process.

For example:

1. Encounter an interesting idea in a story.
2. Form an initial interpretation.
3. Discuss it with someone.
4. Explore alternative explanations.
5. Connect it to other ideas or experiences.
6. Revisit it later.
7. Record how the interpretation has changed.

The system should preserve both the initial thought and the journey toward a deeper understanding.

### Guiding principle

**Capture the evolution of thinking, not just the final answer.**

## 3. Design principles

### 3.1 Curiosity over assessment

Inkling should encourage exploration rather than test knowledge.

It should support:
- Open-ended questions.
- Multiple interpretations.
- Healthy disagreement.
- Reasoning and evidence.
- Exploring uncertainty.
- Changing one's mind.
- Connecting ideas across contexts.

There should be no grading, scoring, or ranking of a person's thinking.

### 3.2 Preserve context and evolution

An isolated answer is less valuable than an answer connected to the circumstances in which it was formed.

Preserve:
- The original question or observation.
- The context in which it arose.
- Initial thinking.
- Supporting evidence.
- Alternative interpretations.
- Follow-up questions.
- Later reflections.
- How understanding evolved.

Do not overwrite earlier thinking when an interpretation changes.

### 3.3 Connections matter

The system should make it easy to connect:
- Ideas to other ideas.
- Questions to discussions.
- Discussions to themes.
- Characters to motivations and decisions.
- Books to other books.
- Experiences to concepts.
- Initial thoughts to later discoveries.

Connections should emerge naturally rather than require extensive manual classification.

### 3.4 Minimal friction

Inkling must be easy to use.

Capture should take less effort than the exploration itself.

Avoid:
- Excessive metadata.
- Unnecessary note types.
- Complicated workflows.
- Mandatory documentation.
- Complex automation.
- Features that create maintenance without meaningful value.

### 3.5 Portable and user-owned

The information should remain accessible independently of any specific application.

Prefer:
- Markdown.
- Plain text.
- YAML metadata where useful.
- Git-friendly files.
- Stable links and identifiers.
- Open and documented formats.

Obsidian should be an interface to the information, not a proprietary data store.

## 4. Initial use case: Reading together

The first application of Inkling is reading books together with children.

The goal is to facilitate thoughtful discussions about stories and preserve the interesting ideas that emerge.

Potential discussion topics include:

- Character motivations.
- Decisions and consequences.
- Courage.
- Identity.
- Fairness and prejudice.
- Friendship and loyalty.
- Power and freedom.
- Truth and manipulation.
- Good intentions versus harmful actions.
- Different perspectives on the same event.

The system should support discussions that develop throughout a book and connections that emerge across multiple books.

### Example reading journey

A character initially appears cruel.

An early discussion might produce the interpretation:

"They're just a mean person."

Later, additional information leads to:

"Maybe they're afraid of something."

By the end of the book:

"They had reasons for acting that way, but that doesn't make their actions okay."

Inkling should preserve all three interpretations and the discussions that led to them.

### Initial example book

*Harry Potter and the Chamber of Secrets*

This should be the first example used to validate the system.

Potential themes:
- Identity and choices.
- Prejudice and fairness.
- Courage.
- Power and freedom.
- Truth and manipulation.
- Friendship and loyalty.

## 5. Conceptual information model

The initial system should support the following concepts.

These are logical concepts, not necessarily separate files or databases. Codex should challenge whether every concept needs its own note type.

### Ideas

The fundamental unit of exploration.

An idea might be:
- An observation.
- An interpretation.
- A question.
- A hypothesis.
- A connection.
- A realization.

An idea should be able to link to its context and related ideas.

### Questions

Questions initiate exploration.

Examples:
- Why do you think this happened?
- Could there be another explanation?
- What would change your mind?
- Is this character always right?
- Can someone have good intentions and still cause harm?
- Does having power make someone responsible for others?

Questions can be associated with a particular context or reused elsewhere.

### Discussions

A discussion captures an exploration that happened through conversation.

It should preserve:
- The original question.
- Context.
- Initial thinking.
- Observations.
- Evidence.
- Alternative perspectives.
- Follow-up questions.
- Evolving interpretations.

### Themes

Themes represent recurring concepts that connect different ideas and contexts.

Examples:
- Identity.
- Courage.
- Fairness.
- Responsibility.
- Friendship.
- Power.
- Truth.

Themes should be reusable across books and other future applications.

### Contexts

Contexts describe where an idea originated.

Initial context types might include:
- Book.
- Chapter.
- Story.
- Character.
- Real-world experience.
- Conversation.
- Other source material.

### People and perspectives

Where useful, distinguish between different perspectives.

For the initial family reading application, it may be useful to preserve:
- Child's initial interpretation.
- Parent's interpretation.
- Shared observations.
- Later interpretations.

Do not introduce unnecessary personal profiles or sensitive information.

## 6. Platform architecture

### Obsidian — Primary interface

Obsidian should be the primary environment for capturing, browsing, connecting, and exploring information.

Use:
- Markdown notes.
- Properties.
- Internal links.
- Templates.
- Bases.
- Backlinks.
- Graph view.

The user already has an established Obsidian vault using a modified PARA system, Daily Notes, People, Projects, and Areas.

Inkling should integrate into this existing vault rather than introduce another independent knowledge-management system.

A possible starting location:

```text
Reading/
├── Books/
├── Discussions/
├── Themes/
├── Characters/
├── Questions/
├── Templates/
└── Reading Dashboard.base
```

This is only a proposed structure. Inspect the existing vault before choosing its final location.

### Anki — Optional spaced-repetition companion

Anki should be used for reminders to revisit selected questions and conversations.

It is not the canonical source of information.

Its role is to:
- Schedule reminders.
- Prompt a return to interesting questions.
- Encourage revisiting earlier interpretations.

Do not duplicate complete discussion histories in Anki.

### Git — Version history and portability

Git should provide:
- Version history.
- Change tracking.
- Backup.
- Portability.
- A way to maintain reusable templates and conventions.

Avoid storing private family discussion notes in a public repository.

### AI and Codex — Exploration assistance

AI tools may eventually help:
- Generate discussion prompts.
- Summarize discussions.
- Identify recurring themes.
- Find connections.
- Track evolving interpretations.
- Suggest questions worth revisiting.
- Generate creative activities.
- Analyze information across books and contexts.

AI should assist exploration, not replace the human conversation.

## 7. Obsidian implementation

Prefer native Obsidian functionality before community plugins.

### Core features

**Properties**

Use YAML frontmatter for useful structured metadata.

**Templates**

Create reusable templates for books, discussions, themes, characters, and questions where appropriate.

**Bases**

Create dynamic views for:
- Current reading.
- Recent discussions.
- Questions to revisit.
- Themes being explored.
- Discussions grouped by book.
- Discussions where thinking has changed.

**Backlinks and internal links**

Use links to make relationships discoverable.

**Daily Notes**

Allow informal capture of reading discussions without requiring a separate workflow.

### Optional community plugins

Only introduce plugins when a specific need justifies them.

Potential candidates:

| Plugin | Potential purpose |
|---|---|
| Dataview | Advanced queries and dynamic views |
| Templater | More sophisticated templates |
| QuickAdd | Fast capture workflows |
| Excalidraw | Visual diagrams and relationship maps |
| Obsidian_to_Anki | Anki integration |

Check the existing vault for installed plugins and overlapping functionality first.

The core experience must remain usable without community plugins.

## 8. Existing Anki card design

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

## 9. Future capabilities

Inkling should be designed so that new applications can be added without fundamentally changing its underlying principles.

Potential directions include:

### Reading exploration

- Book discussions.
- Character development.
- Story maps.
- Predictions and mysteries.
- Theme tracking.
- Rereading guides.
- Cross-book comparisons.

### Idea exploration

- Capture interesting ideas from articles, videos, conversations, and experiences.
- Explore alternative interpretations.
- Connect ideas from different domains.
- Preserve questions that remain unanswered.
- Track how an understanding develops.

### Learning and reflection

- Maintain learning journals.
- Track hypotheses and discoveries.
- Revisit important concepts.
- Connect learning across subjects.
- Generate reflection prompts.

### AI-assisted exploration

An AI assistant could answer questions such as:

- What have we discussed about courage?
- How has our opinion of this character changed?
- Which questions have we not revisited?
- What connections exist between these two books?
- What are some alternative interpretations of this idea?
- What would be an interesting question to explore next?

These capabilities should be added incrementally.

## 10. Implementation roadmap

### Phase 0 — Understand the environment

Inspect the existing Obsidian vault.

Determine:
- Existing structure.
- PARA conventions.
- Daily Notes workflow.
- Current templates.
- Installed plugins.
- Existing Bases.
- Git configuration.
- Best place for Inkling.

Produce a design proposal before changing anything.

### Phase 1 — Reading MVP

Implement the first usable version inside Obsidian.

Include:
- Reading area.
- Book template.
- Discussion template.
- Theme template.
- Question template.
- Character template, if justified.
- Reading Dashboard.
- Useful Bases.
- One example book: *Harry Potter and the Chamber of Secrets*.
- A small set of example questions and themes.

The MVP should be usable without any custom application or mandatory community plugins.

### Phase 2 — Improve the experience

After real-world use:
- Refine capture workflows.
- Improve templates.
- Add QuickAdd if valuable.
- Add more useful Bases.
- Integrate with Daily Notes.
- Add optional Anki export.
- Improve navigation and discovery.

### Phase 3 — Broader exploration

Once the reading workflow is proven:
- Generalize the information model.
- Support ideas outside books.
- Add cross-context connections.
- Introduce AI-assisted exploration.
- Explore additional use cases.

Do not build generic functionality speculatively. Let real usage guide expansion.

## 11. Definition of success

Inkling is successful when:

1. It is easy to capture an interesting idea or conversation.
2. It preserves the context in which an idea originated.
3. It captures how interpretations evolve.
4. It makes connections between related ideas discoverable.
5. It encourages curiosity and reflection.
6. It remains lightweight enough to use consistently.
7. It fits naturally into the existing Obsidian vault.
8. It remains portable and understandable as Markdown.
9. It can grow beyond reading without requiring a redesign.
10. It helps people explore ideas together rather than turning exploration into administrative work.

## 12. Instructions for Codex

Treat this document as the project vision and implementation brief.

### First task: Explore and plan

Do not implement immediately.

Inspect the existing Obsidian vault and report:

1. How the vault is currently organized.
2. Where Inkling should fit.
3. Which existing features and plugins can be reused.
4. The smallest useful information model.
5. Which note types are actually necessary.
6. Recommended properties and templates.
7. Recommended Bases and dashboard.
8. Potential conflicts with existing workflows.
9. A phased implementation plan.

### Design constraints

- Do not create a new Obsidian vault.
- Do not reorganize existing PARA folders.
- Do not build a custom application.
- Prefer native Obsidian functionality.
- Keep Markdown as the canonical format.
- Avoid excessive metadata and complex schemas.
- Preserve the existing Anki card design.
- Keep future AI capabilities optional.
- Do not introduce unnecessary dependencies.
- Avoid exposing private family information.
- Respect reading progress and spoiler boundaries.

### Challenge the scope

Do not assume every concept in this document requires a separate note type, folder, or plugin.

Recommend simpler alternatives when possible.

Prioritize actual usability over architectural completeness.

### Implementation approach

Once the design is approved:

1. Implement the Reading MVP.
2. Populate the initial example book.
3. Validate templates and Bases.
4. Demonstrate the capture workflow.
5. Document how to use the system.
6. Identify improvements based on practical use.

Do not implement future phases until the MVP has been validated.

---

## 13. Initial Codex prompt

> I want to build Inkling, a lightweight system for curiosity and exploration, initially focused on reading and discussing books with my children.
>
> The project vision and implementation requirements are in this handoff document.
>
> My existing Obsidian vault is the primary environment. It already uses a modified PARA approach, Daily Notes, People, Projects, and Areas.
>
> Start by inspecting the existing vault and understanding its organization, templates, plugins, and workflows.
>
> Do not modify anything yet.
>
> I want you to propose the smallest practical MVP that fits naturally into my existing Obsidian setup.
>
> Pay particular attention to:
> - Preserving how ideas and interpretations evolve.
> - Connecting discussions, questions, themes, and books.
> - Keeping capture friction very low.
> - Reusing native Obsidian features.
> - Avoiding unnecessary note types, metadata, and plugins.
> - Keeping Markdown as the canonical source of truth.
>
> Challenge the proposed design if you see a simpler way to accomplish the goals.
>
> Once we agree on the architecture, implement the reading MVP using *Harry Potter and the Chamber of Secrets* as the initial example.
>
> Do not implement the broader AI or general-purpose exploration capabilities yet. Design with future expansion in mind, but let actual usage guide that expansion.