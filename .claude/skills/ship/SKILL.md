---
name: ship
description: Safely commit, push, and open a PR for the current work. Use whenever changes are ready to go out, instead of pushing straight to main or uploading files through the GitHub web UI.
---

# Ship the current changes

Take the working tree from "edited" to "safely on GitHub" without ever touching `main` directly.

1. Run `git status` and `git diff` to see what changed. Summarize the changes in one plain-language sentence for Patrick before proceeding.
2. Sanity check: run `node --check` on any changed `.js` file. If the dashboard's HTML changed, open it with `npx serve .` mentally in mind — flag anything that looks like it would break the page (missing element IDs referenced in `app.js`, unclosed tags).
3. If currently on `main`, create a branch named for the change (e.g. `feature/real-data-entry`, `fix/chart-colors`). Never commit to `main`.
4. Stage and commit with a message that says what the change does for the business, not just the code (good: "Save Add Entry form submissions to Supabase so revenue entries persist"; bad: "update save-entry.js").
5. Push with `git push -u origin <branch>`.
6. Open a PR against `main` with a short body: what changed, how to verify it (what to click on the live site), and anything that still doesn't work.
7. Give Patrick the PR link and a one-line "what to check before merging."

Never force-push, never delete branches, never merge the PR yourself unless explicitly told to.
