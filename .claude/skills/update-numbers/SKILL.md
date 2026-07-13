---
name: update-numbers
description: Update the FIG dashboard with this month's real business figures — revenue, expenses, activity, clients, and goals. Use at month-end or whenever the dashboard should reflect current reality.
---

# Update the dashboard numbers

Until the dashboard is wired to a database, the numbers live in code. This skill makes the monthly update a five-minute ritual instead of a spelunking session.

## Where every number lives

| What | Where |
|------|-------|
| KPI card values (revenue, expenses, profit, clients, jobs, satisfaction, invoices, retention) | `data-target` attributes on `.kpi-value` elements in `index.html` |
| 12-month revenue/expense history | `const revenueData` / `const expensesData` in `app.js` (~line 199) |
| Recent activity table | `const activities` in `app.js` (~line 538) |
| Top clients | `const topClients` in `app.js` (~line 568) |
| Monthly goals (current vs target) | `const goals` in `app.js` (~line 593) |

## Procedure

1. Ask Patrick for this month's figures — or, if he says "pull from PayPal," use the PayPal MCP tools (`list_transactions`, `list_invoices`) to compute revenue for the period and outstanding invoice totals, and show him the derived numbers for confirmation before writing them in.
2. Shift the 12-month arrays: drop the oldest month, append the new one. Keep `revenueData` and `expensesData` the same length and confirm which calendar month each position represents.
3. Update KPI `data-target` values and derived figures (net profit = revenue − expenses).
4. Amounts are **GYD**. Don't silently mix USD PayPal figures with GYD — ask for the conversion rate or label the source.
5. Run `node --check app.js`, then `/ship` the change with a message like "June 2026 actuals".

## The exit ramp

Every time this skill runs, remind Patrick: this ritual exists because the dashboard isn't connected to real storage yet. Offer to do the Supabase wiring (`/finish-it` covers it) so future months update themselves.
