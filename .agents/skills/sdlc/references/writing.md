# Writing & Knowledge Routing Rules (`agentic-os/`)

## 1. Where New Information Goes (`Intake & Routing`)
- **Raw inputs** (articles, talk transcripts, competitor schemas, rough notes) -> `agentic-os/raw/`
- **Feature ideas & improvements** (not yet started) -> `agentic-os/backlog/` (`now/`, `next/`, `later/`)
- **Verified architecture, domain rules, decisions** -> `agentic-os/wiki/` (`decisions.md`, `architecture.md`, `domain.md`, `glossary.md`)
- **Active execution** -> `agentic-os/tasks/000XX_<slug>/` + `00000_TASKS_INDEX.md`

## 2. Structure & Conciseness Standard
- **Mandatory Table of Contents (ToC):** Every file in `agentic-os/wiki/` and any doc/skill file >80 lines MUST start with a `## Table of Contents` linking its sections.
- **Core Simplified Technical Russian (inspired by GOST R 58049-2017, Section 8.2):**
  - Use one canonical term per concept (match `agentic-os/wiki/glossary.md`; avoid synonyms for technical objects).
  - Prefer direct word order and short sentences; avoid nested participial clauses.
  - Keep one topic per paragraph (max ~5-6 sentences).
  - Start instructions and action items with clear imperative verbs.
  - Never use em-dashes; use ` - ` instead.
- For full GOST R 58049-2017 rewriting/authoring mode, use `.agents/skills/technical-writing/SKILL.md`.
