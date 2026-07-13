---
name: finish-it
description: Audit a project for demo data, stubbed functions, TODOs, and dead ends, then lay out (and optionally execute) the smallest path to make it genuinely usable. Use when a project feels "done" but isn't actually being used, or to decide whether to finish or archive it.
---

# Finish it — from demo to actually used

Patrick's recurring pattern is projects that reach a polished demo and stop before real use. This skill closes that gap.

## Step 1: Audit for fakeness

Search the project for the demo-vs-real boundary:

- Hardcoded data arrays, `data-target` attributes, mock/sample/placeholder values
- Stub functions: handlers that `console.log` and return success without persisting anything, comments like "Here you'd save to a database", "For now, return mock data", `TODO`, `FIXME`
- Configured-but-unused integrations (env vars never read, API keys for services never called)
- Forms/buttons whose output goes nowhere

## Step 2: Produce the gap report

A short table: **Feature → Looks like it works → Actually does → What's missing.** Be blunt. "The Add Entry form animates nicely and saves nothing" is the correct tone.

## Step 3: The smallest real version

Propose the minimum change that makes the project genuinely usable for one real task this week — not the full vision. One persisted record beats eight planned KPI integrations. Prefer boring solutions (one Supabase table, one fetch call) over new architecture.

## Step 4: Finish or archive — force the decision

If the gap report shows the project isn't worth finishing, say so and recommend archiving the repo. A conscious archive is a win; a fifth stalled demo is not. If it is worth finishing, ask for the go-ahead, implement the smallest real version, verify it end-to-end (actually submit the form, actually read the row back), and `/ship` it.
