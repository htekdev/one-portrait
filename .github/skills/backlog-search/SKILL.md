---
name: backlog-search
description: List and search backlog items in plan/backlog (F-###, US-###, SPIKE-###) by ID, title, or content using the repo script. Use when you need to quickly find user stories/features/spikes, extract titles, or generate a backlog report.
---

# Backlog Search

Use the repo script [plan/scripts/search-backlog.mjs](../../../plan/scripts/search-backlog.mjs) to deterministically pull backlog item IDs/titles and search their contents.

## Backlog file convention

Backlog item files live in `plan/backlog/` and should start with a heading like:

- `# US-001: Repo scaffolding and conventions`
- `# F-001: Dev-only platform foundation (Azure + TypeScript)`
- `# SPIKE-001: Confirm TypeScript SDK support and integration approach`

The script falls back to the filename (without `.md`) if the heading is missing.

## Commands

Show help:

- `node plan/scripts/search-backlog.mjs --help`

List all items:

- `node plan/scripts/search-backlog.mjs`

Find a specific item by ID:

- `node plan/scripts/search-backlog.mjs US-001`
- `node plan/scripts/search-backlog.mjs --id SPIKE-005`

Search by title/content:

- `node plan/scripts/search-backlog.mjs --q "Durable"`
- `node plan/scripts/search-backlog.mjs --q "CORS" --type US`
- `node plan/scripts/search-backlog.mjs --q "Definition of Done" --field content`

Machine-readable output:

- `node plan/scripts/search-backlog.mjs --q "Static Web Apps" --format json`

Markdown output (for pasting into issues/PRs):

- `node plan/scripts/search-backlog.mjs --type SPIKE --format md`

## Suggested workflow

- Use `--format json` when generating automated summaries or when you need stable parsing.
- Use `--type US` (or `F`, `SPIKE`) to narrow results fast.
- If results are noisy, switch to `--field title` first, then broaden to `all`.
