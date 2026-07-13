# Claude Code Playbook — Patrick / Fresh Island Global

Written July 2026 from an audit of the titanlogisticsgy GitHub account, this repo, and the tools connected to Claude Code. This is the review document: lessons first, then the new setup, then habits to build and drop.

## An honest note about /insights

The `/insights` report ran in a cloud session, which starts from a fresh container — it found **zero recorded sessions** because your real usage history lives on the machine(s) where you normally run Claude Code. **To get the real report, run `/insights` in Claude Code on your own computer.** Everything below is instead derived from the durable evidence: your repos, commit history, this project's code, and the integrations you've connected.

## What the evidence shows

**Eight repos, one pattern.** hello-world and haikus-for-codespaces (Sep 2025, tutorials), My-Learning-Repo-PK (Sep 2025), two blog-post generators in the same week (Nov 2025), Fresh-Island-Biz (last touched Dec 2025), comments_intel (May 2026), and this dashboard. Six of eight haven't been touched in 6+ months. Each represents a burst of energy that ended at the demo stage.

**This dashboard is the pattern in miniature.** It's genuinely polished — 8 KPI cards, 5 charts, dark mode, animations. And every single number is fake. The Add Entry forms post to a serverless function that `console.log`s the data and throws it away. The comment in `save-entry.js` literally says *"Here you'd save to a database (Supabase, Firebase, etc.)"* — and you have Supabase already connected to Claude Code. The last step was never taken.

**No safety habits.** Zero pull requests have ever been opened on this repo. Commits go straight to `main`, and the first commit is "Add files via upload" — drag-and-drop through the GitHub website. There was no CLAUDE.md, no skills, no hooks anywhere, meaning every session started from zero, re-explaining what FIG is and what the project does.

**Tool-hopping.** This dashboard was built by Perplexity Computer, uploaded by hand, and is now being worked on in Claude Code. Each tool switch resets context and momentum. Pick one place where projects live and accumulate memory — that's what the files in `.claude/` are for.

## The three lessons

1. **"Demo" is not "done." Finish the last 10% or archive it.** The distance between this dashboard and a real business tool is one database table and two small functions — a single session of work. The habit to build: before starting anything new, either finish or consciously archive the last thing. `/finish-it` automates the audit and forces the decision.

2. **Stop doing things by hand that Claude can own end-to-end.** Uploading files through the GitHub web UI, hand-editing data arrays each month, mentally tracking unpaid invoices — these are all delegable. The rule of thumb: if you've done it twice, tell Claude to do it; if Claude has done it twice, turn it into a skill; if it should happen on a schedule, make it a Routine.

3. **Give every project a memory.** A `CLAUDE.md` per repo (what this is, what's real vs fake, what the conventions are) means you never re-explain context, and Claude never confidently presents demo numbers as real revenue. This repo now has one — copy the pattern to comments_intel and Fresh-Island-Biz.

## What's now in this repo (for your review)

| File | What it does |
|------|--------------|
| `CLAUDE.md` | Project memory: what's real vs fake, conventions, guardrails |
| `.claude/skills/ship` | `/ship` — branch, commit, push, PR. Replaces pushing to main and web uploads |
| `.claude/skills/finish-it` | `/finish-it` — audits any project for fake data and stubs, proposes the smallest real version, forces finish-or-archive |
| `.claude/skills/update-numbers` | `/update-numbers` — month-end dashboard update, optionally pulling real figures from PayPal |
| `.claude/skills/weekly-report` | `/weekly-report` — Monday briefing: PayPal cash flow, overdue invoices with drafted (never sent) chase emails, unanswered business email, week's calendar |
| `.claude/hooks/check-js.sh` + `.claude/settings.json` | Hook that syntax-checks any `.js` file Claude edits — the only automated guard in a repo with no tests |

## For your own machine (can't be set up from a cloud session)

- Run `/insights` locally for the real usage report.
- Copy `ship` and `finish-it` to `~/.claude/skills/` so they work in every project, not just this one.
- Add a short `~/.claude/CLAUDE.md`: who you are, that amounts are GYD, that you want plain-language explanations, and that nothing gets sent/paid/deleted without your confirmation.
- Consider a global Stop hook or the `/fewer-permission-prompts` skill once you notice repeated friction locally.

## Habit checklist

**Build:** work on branches and merge via PR (`/ship`) · start sessions by stating the goal and the definition of "actually working" · ask Claude to verify end-to-end (submit the real form, read the real row back) before calling anything done · one project finished before the next one starts.

**Drop:** uploading code through the GitHub website · letting polished demos sit unwired for months · re-explaining project context every session · treating connected tools (Supabase, PayPal, Gmail) as decoration.
