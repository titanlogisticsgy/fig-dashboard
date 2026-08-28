# Repository Instructions

## Scope

These instructions apply to the entire repository. Keep a single `AGENTS.md` at the repository root.

## Project

This repository contains the Fresh Island Global business dashboard. It is a static HTML, CSS, and vanilla JavaScript application using Chart.js from a CDN.

Do not introduce a framework, build system, package manager, backend, database, or new runtime dependency unless Patrick explicitly approves the change.

## Required project files

- `DESIGN.md` is the visual and interaction source of truth.
- `PLANNING.md` records approved scope, technical decisions, and delivery gates.
- `TASKS.md` is the single implementation checklist.
- `THIRD_PARTY_NOTICES.md` records external code and asset sources.

Update the relevant file when a decision or task changes. Do not create competing planning or task documents in subfolders.

## Product and design workflow

1. Define the feature and its success criteria in `PLANNING.md`.
2. Use Balsamiq for low-fidelity structure, user flow, and all screen states.
3. Do not start UI implementation until Patrick approves the feature brief and Balsamiq flow.
4. Use Figma and `DESIGN.md` for approved visual rules, components, responsive behavior, and interaction details.
5. Use CodeFronts only as a reference source. Adapt selected patterns to the existing HTML, CSS, JavaScript, tokens, and naming conventions.
6. Use 3dicons only for illustrative areas such as onboarding, empty states, feature explanations, or marketing panels. Never use them for navigation, buttons, form controls, KPI controls, or dense tables.
7. Implement on a feature branch and open a GitHub pull request.
8. Review a Netlify deploy preview before production.
9. Do not merge, publish, or deploy to production without Patrick's approval.

## Implementation rules

- Preserve the current static architecture unless a change is approved.
- Reuse the CSS custom properties already defined in `style.css`.
- Prefer semantic HTML elements over generic containers.
- Maintain keyboard access, visible focus, readable contrast, and descriptive labels.
- Respect `prefers-reduced-motion` for new animation.
- Keep layouts usable at 320 px, 768 px, 1024 px, and 1440 px.
- Cover normal, loading, empty, validation-error, server-error, permission-denied, and success states when relevant.
- Avoid global CSS from external examples. Scope adapted styles to the component or feature.
- Keep JavaScript changes small and avoid duplicated state or event handlers.
- Never commit API keys, credentials, tokens, customer records, payroll data, or real financial data.

## External references

When using CodeFronts or another external source:

- Add the exact source URL to the pull request.
- Record materially recognizable copied code in `THIRD_PARTY_NOTICES.md`.
- Replace demo copy, colors, spacing, and motion with project-approved values.
- Test touch, keyboard, focus, hover, reduced motion, and narrow widths.

When using 3dicons:

- Keep originals in `public/assets/3dicons/source/`.
- Put optimized WebP or AVIF outputs in `public/assets/3dicons/web/`.
- Use explicit dimensions and correct alt behavior.
- Check the licence shown for the exact asset; premium assets may differ from the CC0 collection.

## Verification

Before marking a task complete:

- Open the dashboard locally and check the browser console.
- Test light and dark themes.
- Test navigation, period controls, forms, charts, search, and responsive layout affected by the change.
- Review all relevant UI states.
- Report tests run and remaining limitations in the pull request.
