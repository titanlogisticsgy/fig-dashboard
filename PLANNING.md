# FIG Dashboard Planning

## Product goal

Give Fresh Island Global one dependable view of revenue, expenses, profit, clients, jobs, invoices, retention, cash flow, and monthly goals.

## Current technical baseline

- Static `index.html`, `style.css`, and `app.js`
- Chart.js loaded from a CDN
- No build step
- Netlify deployment
- Sample data currently stored in the frontend

## Current guardrails

- Keep the static architecture until a backend or framework migration receives approval.
- Do not place real customer, payroll, contract, invoice, or banking information in frontend source files.
- No automated workflow may merge or deploy to production without Patrick's approval.
- Use one root `AGENTS.md`, this `PLANNING.md`, one `TASKS.md`, and `DESIGN.md`.
- Plan and test changes with sample or redacted data.

## Design-to-release process

1. Write the feature brief and acceptance criteria here.
2. Create the low-fidelity flow and states in Balsamiq.
3. Obtain Patrick's approval.
4. Produce or update the high-fidelity Figma design.
5. Record the handoff in `DESIGN.md`.
6. Select any CodeFronts reference or 3dicons asset only after the design is approved.
7. Implement on a feature branch.
8. Open a GitHub pull request with screenshots, tests, sources, and licence notes.
9. Review the Netlify deploy preview.
10. Merge and deploy only after Patrick approves.

## Initial pilot

Apply the workflow to one contained dashboard feature before expanding it.

Recommended pilot: **Add Entry form states**

Scope:

- Default form
- Required-field validation
- Submission-in-progress state
- Submission success state
- Submission failure and retry state
- Keyboard and mobile behavior

The pilot must not connect real business data or publish automatically.

## Planned FIG Procurement flow

When procurement features enter this dashboard, wireframe these steps first:

1. Sourcing request
2. Validation and attachments
3. Submission confirmation
4. Internal review
5. Quote status
6. Completion or cancellation

## Decision log

| Date | Decision | Reason |
| --- | --- | --- |
| 2026-08-28 | Add Balsamiq before Figma and implementation | Settle structure and states before visual work |
| 2026-08-28 | Use CodeFronts only as a reviewed reference source | Avoid unreviewed paste-in code and new dependencies |
| 2026-08-28 | Limit 3dicons to illustrative surfaces | Keep operational controls consistent and readable |
| 2026-08-28 | Require GitHub PR and Netlify preview review | Keep production changes behind Patrick's approval |
