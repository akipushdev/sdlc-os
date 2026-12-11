# Backlog

> Feature queue and initiatives. Each item lives as a standalone file inside its horizon folder (`now/`, `next/`, `later/`).

## Table of Contents
- [1. Planning Horizons](#1-planning-horizons)
- [2. Naming & Promotion Rules](#2-naming--promotion-rules)

---

## 1. Planning Horizons

| Folder | Horizon | Purpose |
|---|---|---|
| **`now/`** | `NOW` | Immediate tasks for the next 1 - 2 sessions |
| **`next/`** | `NEXT` | Next product or technical wave |
| **`later/`** | `LATER` | Future ideas and scaling stage |
| **`refs/`** | `REFS` | Engineering references linked to backlog cards |

---

## 2. Naming & Promotion Rules

1. Every new card gets a 4-digit creation order prefix inside its folder: `0001_<slug>.md`, `0002_<slug>.md` (use `.agents/scripts/next_id.sh backlog <now|next|later>`).
2. When promoting between horizons, move the card to the target folder with the next free `000X_` prefix.
3. When taken into execution, assign a 5-digit ticket ID in `agentic-os/tasks/0000X_<slug>/` and record it in `00000_TASKS_INDEX.md`.
