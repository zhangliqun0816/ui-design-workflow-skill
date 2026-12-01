# Worked example — one calibration round and one lock

A compressed illustration of the shape of the output, not a template to copy. Names and values are invented.

## Phase 2C — candidate board (excerpt)

| ID | Site | Direction | What to study | Fit | Risk |
|---|---|---|---|---|---|
| R1 | example-analytics.com | Dense editorial, mono labels | Data-table typography, label rhythm | Strong — user liked "Swiss grid" | Marketing-heavy; app patterns need deriving |
| R2 | fictional-studio.io | Oversized serif, near-empty hero | Hero restraint, single focal element | Medium — user rejected big type last project | May read as a portfolio, not a product |
| R3 | imaginary-ledger.app | Product screenshots as the hero image | How the product visual carries the page | Strong — user's last pick was "show the tool, don't describe it" | Screenshot quality depends on their app |

**User feedback:** "R1's table type. R3's hero idea. Not R2's big serif — I said no to that before."

## Phase 2E — mixed mapping

| Reference | Borrow | Adapt |
|---|---|---|
| R1 | mono label style, 12px uppercase with 0.08em tracking | Applied to section eyebrows and table headers only |
| R3 | product screenshot as hero focal point | Instead of a static image, a real UI fragment rendered at 1.4× with a subtle perspective |

Resulting direction: a quiet, high-contrast analytical interface with one loud product visual — not a collage of two sites.

## Phase 5 — lock excerpt

`docs/design-tokens.css`

```css
:root {
  /* colour */
  --color-bg: #0A0A0B;
  --color-surface: #141416;
  --color-fg: #F2F2F2;
  --color-fg-muted: #8A8A90;
  --color-border: #26262A;
  --color-accent: #B8FF3C;
  --color-accent-fg: #0A0A0B;

  /* type */
  --font-sans: "Inter", system-ui, -apple-system, sans-serif;
  --font-mono: "JetBrains Mono", ui-monospace, monospace;
  --text-xs: 0.75rem;   --leading-xs: 1.4;
  --text-base: 1rem;    --leading-base: 1.6;
  --text-2xl: 2rem;     --leading-2xl: 1.2;
  --text-5xl: 3.5rem;   --leading-5xl: 1.02;

  /* space — 4px base */
  --space-1: 0.25rem; --space-2: 0.5rem;  --space-3: 0.75rem;
  --space-4: 1rem;    --space-6: 1.5rem;  --space-8: 2rem;
  --space-12: 3rem;   --space-16: 4rem;   --space-24: 6rem;

  /* shape */
  --radius-sm: 4px; --radius-md: 8px; --radius-lg: 14px;
  --border-hairline: 1px solid var(--color-border);

  /* layout */
  --width-content: 1120px;
  --width-prose: 68ch;
}
```

Contrast check recorded in `docs/design-system.md`: `--color-fg` on `--color-bg` = 17.4:1; `--color-accent` on `--color-bg` = 13.1:1; `--color-fg-muted` on `--color-surface` = 5.6:1 (passes for body).

Amendment log entry:

| Date | Token | Change | Reason | Approved |
|---|---|---|---|---|
| 2026-03-14 | `--color-accent` | `#B8FF3C` → `#A6F02E` | Felt harsh on the pricing page | User, in review |

## Phase 8 — one finding

> **P1 — `/pricing`, plan comparison table, 390px**
> Third plan column is clipped; the table has `min-width: 720px` with no scroll container.
> Users on phones cannot see the most expensive plan's limits before signing up.
> Fix: wrap the table in `overflow-x: auto` with a right-edge fade, and freeze the feature column at `position: sticky; left: 0`.
