---
title: Main Goal (read me first)
section: Meta
order: 0
description: The north-star for this whole notes system — why it exists, how it works, and the daily routine. If we ever drift, this note pulls us back.
---

# Main Goal

This is **LearnerGear** — a personal notes system for learning things from scratch.

## Why this exists

I'm learning new stuff every day. Instead of losing it in chat logs, I want it
turned into **clean, detailed, well-organized notes** I can re-read anytime.

## How it works

- Every note is a plain **`.md` (markdown)** file living in the `notes/` folder.
- A single **`index.html`** reads those files and shows them **beautified** —
  headings, tables, code blocks, lists, everything rendered nicely.
- The look is **white theme + bright lime green (#81F32B)** accents.
- The **left panel** lists all notes, grouped into sections, with search.
- The **right panel** shows the selected note's content, with its description at the top.
- It runs on a tiny **Python server** (started by `open-notes.sh`) so file loading is
  100% reliable and the folder **auto-syncs** — new `.md` files just appear.

## The daily routine

1. I learn something and tell Claude what I learned (paste the chat / notes / topic).
2. Claude writes a detailed, neat `.md` note into the `notes/` folder.
3. Each note starts with a short **description**, then the real content.
4. I refresh the page and read it, beautified.

## Note format (the recipe every note follows)

Every `.md` note begins with a small **frontmatter** block, then the content:

```markdown
---
title: The title shown in the left panel
section: Which group it belongs to (e.g. Python, Linux, Web)
order: 10
keywords: comma, separated, search terms, synonyms, key concepts
description: A one-line summary shown at the top of the note.
---

# Real content starts here
...
```

**`keywords:` is the search fuel.** Every note must list its important terms,
synonyms, and key concepts — the advanced search weights these heavily. When a note
grows, its keywords grow too.

## What "good notes" means here

- Detailed and thorough, not just bullet stubs.
- Explains the *why*, not only the *what*.
- Uses examples, tables, and code blocks generously.
- Beginner-friendly — written so future-me understands it cold.

## How notes are organized (rules Claude must follow)

These decide **what a note is based on** — a note is built around a **topic/concept**,
not around a chat or a single message.

1. **Not one note per chat, not one note per topic-mention.** Decide by *meaning*.
   Ask: "Does this belong with something I already have, or is it genuinely new?"
2. **Prefer growing an existing note.** If new material extends a topic that already
   has a note, **append to that note** instead of creating a duplicate.
3. **When an existing note is reused for a new chat, its `description` also grows** —
   update the one-line summary so it reflects the note's new, wider scope.
4. **Create a new note only for a genuinely distinct topic/concept.**
5. **Use folders and subfolders** to group related notes as a subject grows
   (e.g. `notes/python/`, `notes/python/oop.md`, `notes/web/html.md`).
   Folder name is used as the section if no `section:` is set in frontmatter.
6. **Reordering is part of the job, not an afterthought.** Keep a logical *learning
   sequence*: adjust `order:` values, rename/renumber files, and regroup notes so a
   beginner could read them top-to-bottom and progress naturally.
7. **No orphan clutter.** Consolidate small fragments into the note they belong to.

> In short: **organize by concept, grow existing notes, keep the order sensible, use
> folders freely, and expand descriptions when a note's scope widens.**

---

> **Rule of thumb:** if a note wouldn't teach me the topic from zero, it's not done yet.
