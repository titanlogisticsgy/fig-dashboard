# FIG Dashboard Design

## Role of this file

This file is the visual and interaction source of truth for the Fresh Island Global dashboard. Balsamiq defines approved structure and flows. Figma defines approved high-fidelity layouts and components. This file records the rules implementation must follow.

## Current interface

- Application: Fresh Island Global business dashboard
- Architecture: static HTML, CSS, and vanilla JavaScript
- Data visualization: Chart.js 4.4 via CDN
- Themes: light, dark, and system dark-mode fallback
- Layout: fixed sidebar with a responsive main dashboard area
- Main views: Dashboard, Revenue, Clients, Operations, Marketing, Finance, and Add Entry
- Primary content: KPI cards, charts, recent activity, client rankings, goals, forms, search, alerts, and period controls

## Existing design tokens

The canonical values live in `style.css`.

### Typography

- Display: Cabinet Grotesk
- Body: General Sans
- Monospace data: JetBrains Mono
- Responsive sizes: `--text-xs` through `--text-xl`

### Spacing and shape

- Spacing scale: `--space-1` through `--space-12`
- Radius scale: `--radius-sm` through `--radius-xl`
- Standard transition: `--transition`
- Sidebar width: `--sidebar-w`
- Top-bar height: `--topbar-h`

### Semantic colour roles

Use semantic tokens instead of hard-coded component colours:

- Surfaces: `--bg`, `--surface`, `--surface-2`, `--surface-3`
- Structure: `--border`, `--divider`
- Text: `--text`, `--text-muted`, `--text-faint`
- Actions: `--accent`, `--accent-hover`, `--accent-bg`
- Status: `--success`, `--warning`, `--danger` and their background tokens
- Charts: `--chart-1` through `--chart-6`
- Depth: `--shadow-sm`, `--shadow-md`

## Product-design gates

### Approved flow

- Balsamiq project:
- Balsamiq board:
- Approval date:
- Approved screens:
- Approved states:
- Notes:

Do not treat a blank section as approval. Add a dated record before implementing a new flow.

### Figma handoff

- Figma file:
- Page or frame:
- Approved version/date:
- Responsive variants:
- Component or token changes:
- Notes:

## State requirements

Design every relevant feature with:

- Default
- Hover and active
- Keyboard focus
- Disabled
- Loading
- Empty
- Validation error
- Server or data error
- Permission denied
- Success

Do not use colour alone to communicate meaning.

## Responsive review

Every changed screen must be checked at:

| Width | Expected treatment |
| --- | --- |
| 320 px | Single-column mobile layout with no clipped controls |
| 768 px | Tablet layout with readable charts and forms |
| 1024 px | Compact desktop layout |
| 1440 px | Full dashboard layout without uncontrolled stretching |

## Motion

- Use motion to explain state change or hierarchy.
- Respect `prefers-reduced-motion: reduce`.
- Avoid continuous decorative animation in data-heavy views.
- Keep added transitions aligned with the existing `--transition` token unless Figma specifies a different approved behavior.

## CodeFronts references

Use this section for every adopted pattern.

| Feature | Source URL | Pattern | Adaptations | Licence note |
| --- | --- | --- | --- | --- |
| _None added_ | | | | |

CodeFronts examples are references, not dependencies. Convert them to the repository's existing semantic HTML, scoped CSS, vanilla JavaScript, and design tokens.

## Illustration assets

| Asset | Source | Purpose | Placement | Decorative? | Optimized path |
| --- | --- | --- | --- | --- | --- |
| _None added_ | | | | | |

Use 3dicons only for illustrative content. Keep dashboard controls and navigation in the current line-icon style.

## Accessibility and content

- Use semantic controls and landmarks.
- Provide visible keyboard focus.
- Use clear labels and concise error messages.
- Add alternative text only when an image communicates information. Use empty alt text for decorative art.
- Keep numbers, currency, dates, and statuses readable without relying on animation.
- Use GYD or USD labels wherever currency could be ambiguous.

## Approval record

| Date | Item | Decision | Approved by |
| --- | --- | --- | --- |
| _Pending_ | Workflow integration | Awaiting pull-request review | Patrick |
