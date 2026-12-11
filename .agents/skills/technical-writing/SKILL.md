---
name: technical-writing
description: Experimental skill for writing and editing concise, unambiguous technical documentation in Simplified Technical Russian (УТР, GOST R 58049-2017 Section 8.2) with mandatory Table of Contents. Use when drafting or polishing wiki docs, runbooks, or instructions.
---

# Skill `technical-writing` - Simplified Technical Russian (GOST R 58049-2017)

## Core Rules (GOST R 58049-2017, Section 8.2)

1. **One Term = One Concept:** Use canonical terms from `agentic-os/wiki/glossary.md`. Never substitute synonyms for the same technical object or action.
2. **Direct Word Order:** Subject -> Verb -> Object. Replace nested participial/adverbial clauses with short, direct sentences.
3. **One Topic per Paragraph:** Keep paragraphs focused (max 5-6 sentences). Avoid single-sentence paragraphs except for short transitions.
4. **Actionable Instructions:** Start every instruction step with a clear imperative verb (e.g., *«Запустите...»*, *«Проверьте...»*). Avoid vague modal phrasing.
5. **No Ambiguity & No Filler:** Remove introductory fluff, metaphors, and em-dashes (use ` - ` instead).
6. **Table of Contents (ToC):** Add a `## Table of Contents` at the top of any document >80 lines or inside `agentic-os/wiki/`.

## Quick Checklist Before Returning Text
- Are all terms consistent with `glossary.md`?
- Can any sentence be split or shortened without losing meaning?
- Does the file have a `Table of Contents` if >80 lines?
