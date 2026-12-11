# Wiki & Knowledge Index

> **Single Point of Truth** for `<PROJECT_NAME>`.
> Every file inside `agentic-os/wiki/` starts with a **Table of Contents**.

## Table of Contents
- [1. Project Overview & Goals](#1-project-overview--goals)
- [2. Knowledge Map (`agentic-os/`)](#2-knowledge-map-agentic-os)
- [3. Intake & Routing Rules](#3-intake--routing-rules)
- [4. Wiki Hygiene Rules](#4-wiki-hygiene-rules)

---

## 1. Project Overview & Goals

`<Short summary of the product, target users, and evolution strategy. Populated by init-sdlc.>`

---

## 2. Knowledge Map (`agentic-os/`)

| Zone | Purpose | Key Files |
|---|---|---|
| **`wiki/`** | Current verified truth of the project | [decisions.md](./decisions.md), [glossary.md](./glossary.md) |
| **`backlog/`** | Unnumbered queue (`0001_<slug>.md`) | [index.md](../backlog/index.md), `now/`, `next/`, `later/` |
| **`tasks/`** | Active and completed tickets (`00001..000XX`) | [00000_TASKS_INDEX.md](../tasks/00000_TASKS_INDEX.md) |
| **`raw/`** | Raw inputs, references, transcripts | `raw/` |

---

## 3. Intake & Routing Rules

1. **Raw input** (article, talk transcript, rough notes) -> `agentic-os/raw/`.
2. **New feature idea or improvement** -> standalone file `000X_<slug>.md` inside `agentic-os/backlog/{now,next,later}/`.
3. **Verified decision or architecture change** -> update `agentic-os/wiki/decisions.md` and affected `wiki/` files.
4. **Task taken into execution** -> create `agentic-os/tasks/0000X_<slug>/` + register in `00000_TASKS_INDEX.md`.

---

## 4. Wiki Hygiene Rules

- **Table of Contents (ToC):** every file in `wiki/` and any document >80 lines MUST start with a ToC.
- **Contradiction Check:** when updating `wiki/`, check and fix stale statements immediately.
