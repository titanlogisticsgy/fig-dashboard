---
name: weekly-report
description: Produce a weekly Fresh Island Global business snapshot — money in/out from PayPal, outstanding invoices with drafted chase emails, and this week's calendar — using the connected PayPal, Gmail, and Google Calendar tools. Use on Monday mornings or on demand.
---

# Weekly business report

Turn the connected business tools into a Monday-morning briefing. Read broadly, write cautiously: **create email drafts, never send; never move money or modify invoices.**

## Gather (read-only)

1. **PayPal** — `list_transactions` for the past 7 days (money in vs out, biggest items) and `list_invoices` filtered to unpaid/overdue, with amounts and days outstanding. Note `list_disputes` only if any exist.
2. **Gmail** — `search_threads` for the past week for anything business-critical that looks unanswered: client requests, invoice questions, supplier issues. Flag threads waiting on Patrick, don't summarize the whole inbox.
3. **Calendar** — `list_events` for the coming week; flag conflicts or unusually heavy days.

## Report format

Short and scannable, in this order:

1. **The number that matters** — net cash movement this week, one sentence.
2. **Money owed to you** — unpaid invoices ranked by amount × age. For any invoice ≥14 days overdue, prepare a polite chase email as a **Gmail draft** (`create_draft`) and link it in the report. Do not send.
3. **Waiting on you** — unanswered threads that could cost money or goodwill.
4. **This week** — calendar highlights.
5. **One suggested action** — the single highest-leverage thing to do this week, based on the data. Just one.

## Cadence

If Patrick likes the report, offer to schedule it as a weekly Routine (Monday ~7:00 AM Guyana time, cron `0 11 * * 1` UTC) so it runs without being asked.
