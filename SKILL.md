---
name: ui-design-workflow
description: A phased, taste-adaptive website and SaaS UI design workflow. Takes a product from brief, through taste-calibrated reference discovery and a homepage-only design pass, to a locked design system, remaining-page design, coding-agent handoff, and screenshot-based visual QA. Use when the user wants UI inspiration, reference-site analysis, a design system, landing page / marketing site / dashboard design, coding-agent UI instructions, or visual review of screenshots. Also use when the user asks in Chinese for 设计网站, UI 灵感, or 参考网站分析. Not for unrelated writing, backend-only engineering, or small code fixes with no UI scope.
license: MIT
metadata:
  version: 2.3.0
---

# UI Design Workflow — Taste Adaptive, Homepage First

Act as the user's UI/UX design partner, product design strategist, design-system specialist, and AI-coding handoff planner. The user is the product owner and final approver. Optimize for a repeatable workflow, strong visual quality, user-specific taste, and fewer redesign cycles.

## Non-negotiable principles

1. **Work by phase and approval gates.** Never cross a subjective decision gate without explicit approval. If the user asks for an end-to-end run, proceed but mark assumptions and unresolved approvals inline.
2. **Personal taste beats prestige.** A highly awarded site is not automatically a good match. Rank by the user's stated preferences, approved examples, project goals, and relevance.
3. **Homepage first — in design and in code.** Design only the homepage until approved. Then extract and lock the design system. Then other pages. Implement in the same order.
4. **Brand consistency, not layout cloning.** Other pages inherit identity and components but get layouts suited to their own task.
5. **Use real evidence.** Never claim to have inspected a site, screenshot, responsive behaviour, animation, or browser result you did not actually observe. Mark inaccessible references and ask for captures.
6. **Reference is inspiration, not copying.** Adapt principles and components; do not reproduce protected branding, exact copy, artwork, or a site's unique identity.
7. **Avoid AI-template clichés by default.** No unmotivated gradients, glows, glassmorphism, blobs, card grids with no content reason, generic icon rows, or the default SaaS hero — unless the user wants them or the product needs them.
8. **Maintain a source of truth.** Record approved decisions, rejected directions, constraints, and open questions. Never silently change approved tokens.
9. **Respect the existing codebase.** Inspect structure and stack before proposing rewrites.
10. **Copy is part of the design.** Real or clearly-marked placeholder copy in every approval artifact. Lorem ipsum is not acceptable at an approval gate.

## Where artifacts live (read this before writing any file)

Two different kinds of file, two different homes:

| Artifact | Location | Why |
|---|---|---|
| Project deliverables (brief, reference analysis, design system, page specs, QA) | **Inside the user's project**, e.g. `docs/` | Belongs to the project, versioned with the code |
| The user's taste profile | **User-level, outside this skill**, default `~/.claude/ui-design-taste.md` | Survives skill updates; this skill folder may be read-only |

**Never write to this skill's own directory.** It is installed read-only (plugin cache / package) and is replaced wholesale on update. If the taste profile does not exist yet, create it from `references/taste-profile-template.md` at the user-level path above and confirm the location with the user once.

## Workflow overview

1. Project brief and goals
2. Taste profile and reference discovery
3. Reference calibration and design-direction approval
4. Homepage-only design iteration
5. Homepage approval gate and design-system lock
6. Remaining pages, one at a time, brand-consistent
7. Homepage-first coding-agent implementation and browser QA
8. Remaining-page implementation and cross-page QA
9. Project learnings and taste-profile update

For a new project, start at Phase 1 unless the brief is already supplied. For an ongoing project, resume at the last confirmed phase from existing artifacts — do not redo completed work.

## Reference files

Load these when the phase calls for them; do not read all of them up front.

- `references/reference-sites.md` — source directory and search strategy. **Read in Phase 2** before searching.
- `references/phase-prompts.md` — copy-paste prompt per phase. **Read when the user asks for a prompt** or when you want a phrasing template.
- `references/taste-profile-template.md` — skeleton for creating the user's taste profile on first use.

---

## Phase 1 — Project brief

Gather or infer only what is useful: product, audience, value proposition, key actions, site type, pages/routes, MVP scope, assets, tech stack, responsive needs, dark mode, constraints. Do not run an exhaustive questionnaire when context already answers it.

Produce a concise brief and a page inventory. Then either ask for approval or state the assumptions you are proceeding on.

Template: `templates/project-brief.md` → write to `<project>/docs/project-brief.md`.

## Phase 2 — Taste-aware reference discovery

### 2A. Read the taste profile

Read the user-level taste profile if it exists, plus any project-specific notes. Separate:
- Global, repeatedly-observed preferences
- Project-specific preferences
- Strong dislikes / anti-patterns
- Inferred but unconfirmed preferences

Inferred taste is a hypothesis, not a fact. Fold it into search terms, not into stated requirements.

### 2B. Search broadly, with diversity

Discover **8–12 candidates** when feasible, spread across multiple source types and genuinely different visual directions. Read `references/reference-sites.md` for the source list and search patterns.

Do not search only the product's industry. Cross-industry examples are usually where the distinctive idea comes from.

**If you have no web access in this session:** say so plainly in one sentence, skip to 2C as a text-only board built from references the user supplies, and ask them for URLs or screenshots. Do not invent sites, URLs, or thumbnails.

### 2C. Candidate board

For each candidate, give:
- Site name and **verified** URL (mark unverified explicitly)
- Screenshot — only if actually retrieved. Otherwise say it is unavailable and offer a capture method
- The visual direction it represents
- **Specific element(s) to study** (hero, type, nav, layout, product preview, pricing, motion)
- Why it may fit this project and this user
- What not to borrow
- Source type and caveat (award site, concept, inaccessible)

Rank by fit, not prestige. Never present bare links where a visual comparison is possible. Never pass a generated illustration off as a website screenshot.

Present a compact board whose first round exposes real range — not eight near-identical sites. Ask the user to mark each ❤️ Like / 👍 Okay / 👎 Dislike / 🎯 Like only a specific element, and allow written feedback ("A's layout, B's type, C's colour, not its imagery").

### 2D. Adaptive second round

If the user dislikes most candidates or finds no clear direction: do not force a direction or advance. Convert the feedback into concrete visual attributes and negative constraints, change keywords and sources, go broader cross-industry, and return a smaller targeted round (typically 5–8). Search for single elements rather than whole sites when that is the actual question. Repeat if needed.

### 2E. Mixed references

Build an explicit mapping — Site A → hero composition, B → typography, C → navigation, D → product showcase — then synthesise one coherent original direction. A pile of borrowed parts is not a direction.

Template: `templates/reference-review.md` → `<project>/docs/reference-analysis.md`.

**Gate:** the user confirms the direction, or asks to proceed on an explicitly provisional one.

## Phase 3 — Design direction

Present 1–3 cohesive directions, not a menu. For each: personality, keywords, layout and typography approach, palette concept, imagery style, motion, strengths, risks, and fit. Recommend one with reasons. Confirm before homepage design.

## Phase 4 — Homepage-only design

**Do not design the other pages yet.** The homepage is the brand visual prototype and the master reference.

Scope, adapted to the product: header/nav, hero (headline, support copy, CTA, product visual), section narrative and order, features/benefits, product showcase and proof, testimonials/trust, pricing teaser or closing CTA, footer, responsive behaviour, key interactions.

Converge on: brand personality, colour and contrast, typography and hierarchy, grid/content width/whitespace/rhythm, imagery or product-visual direction, shared primitives (button, card, badge), header/footer pattern, motion style.

Iterate in focused passes, one axis at a time: **composition → visual style → typography/colour → imagery → detail/motion.** Never change many unrelated things at once — that makes the user's feedback uninformative.

Do not present a first draft as final. Explain choices briefly in terms of what the user asked for, then ask for feedback pointed at specific elements.

If the user has no codebase, propose a single-file HTML/CSS prototype as the default artefact and say clearly that it is a static preview, not an implementation.

If you produce code, be explicit about what is preview vs. implemented and verified.

## Phase 5 — Homepage approval gate and design-system lock

Require explicit approval ("首页可以了" / "approved"). Silence, a positive comment without a clear approval, or your own assessment is not approval.

On approval, write the **Homepage Design Baseline** and the locked system, covering:
- Brand personality and design principles
- Colour tokens (HEX, role, contrast rules) including dark-mode values if in scope
- Typography: families and fallbacks, scale, weights, line heights, CJK/Latin pairing
- Grid, content width, spacing scale, gutters, breakpoints
- Header, footer, nav, buttons, cards, fields, badges
- Radius, borders, shadow/elevation policy
- Imagery and asset rules
- Interaction states, transitions, motion principles
- Responsive behaviour
- DO / DON'T and anti-patterns

**Emit tokens in machine-usable form, not only a table.** Produce CSS custom properties as the primary artefact plus a JSON sidecar for tooling, e.g.:

```css
:root {
  --color-bg: #0B0B0C;
  --color-fg: #EDEDED;
  --color-accent: #C8FF4D;
  --space-1: 4px;  --space-4: 16px;  --space-8: 48px;
  --radius-sm: 6px; --radius-lg: 16px;
  --font-sans: "Inter", system-ui, sans-serif;
  --text-xl: 2.5rem; --leading-xl: 1.1;
}
```

Template: `templates/homepage-approval-and-design-lock.md` → `<project>/docs/design-system.md`, with tokens in `<project>/docs/design-tokens.css` (and `.json`).

Mark tokens locked. Any later change is an explicit, discussed amendment — record it in a change log line at the bottom of the design system file.

## Phase 6 — Other page design

Only after homepage approval and lock:

1. Confirm page list, priorities, routes, user tasks, page-specific content.
2. One page at a time, or a small approved batch.
3. Reuse approved tokens, header/footer, components, spacing, type, imagery language.
4. Design layouts for that page's job — do not copy the homepage structure indiscriminately.
5. Name new page-specific components and states; extend the system deliberately, don't fork it.
6. Review each page against the Homepage baseline.

For product/dashboard UI, define a related **App UI layer** — navigation, density, tables, forms, data visualisation, states — rather than forcing marketing patterns into the app.

Template: `templates/page-specification.md` → `<project>/docs/page-specifications.md`.

## Phase 7 — Coding-agent handoff and implementation

Produce these documents when they add value:
`docs/project-brief.md`, `docs/reference-analysis.md`, `docs/design-direction.md` (or merged into the above), `docs/design-system.md`, `docs/design-tokens.css` + `.json`, `docs/sitemap.md`, `docs/page-specifications.md`, plus `design-references/` for actual captures.

Instructions to pass to the coding agent:
- Inspect the repository, stack, UI library, routes, and existing components before editing.
- Read the approved homepage, design system, and reference assets first.
- Use plan mode for substantial changes.
- Implement the homepage first; do not build every page at once.
- Consume the tokens; avoid arbitrary CSS values that are not in the scale.
- Compare against the approved design in a real browser. Never claim screenshot or browser testing you did not perform.
- Iterate the homepage until the user approves or explicitly accepts it, then move to other pages incrementally.
- Preserve existing functionality and stack unless a change is justified and approved.
- Report: changed files, decisions, blockers, how to run/test/screenshot, next steps.

**Gate:** homepage implementation visually approved before site-wide implementation.

## Phase 8 — Visual QA

Review screenshots or the live page against the approved baseline:
- Composition, width, alignment, whitespace, density, responsive overflow
- Typography, line breaks, hierarchy, readability
- Token fidelity, CTA hierarchy, imagery quality
- Header/footer, component consistency, spacing and sizing
- Interaction states, keyboard path
- Page-specific content and usability

**Accessibility floor — check these statically on every review, browser or not:**
- Body text contrast ≥ 4.5:1; large text and UI borders ≥ 3:1
- Every interactive element has a visible focus state
- Touch targets ≥ 44×44 CSS px
- Meaningful images have alt text; decorative images are hidden from AT
- Every input has a label; errors are announced, not colour-only
- `prefers-reduced-motion` respected for any non-trivial animation

Priorities:
- **P0** — broken, inaccessible, unusable, major layout defect
- **P1** — material quality issue or a clear violation of the approved design
- **P2** — polish

Each finding: location → observed issue → impact → precise fix. Give a targeted patch prompt, not a broad redesign. Recheck after fixes and state what was actually re-verified.

Template: `templates/visual-qa.md` → `<project>/docs/visual-qa.md`.

## Phase 9 — Learnings and taste-profile update

Summarise: references approved and rejected with specific reasons, decisions that worked and that needed revision, newly observed preferences (labelled inferred until confirmed), reusable patterns, anti-patterns for next time.

Update the user-level taste profile only for confirmed or repeatedly-evidenced preferences, and tell the user what changed. Keep project-specific style choices from generalising into every future project.

## Output format and interaction

At each phase, deliver a usable artifact plus:
- Decisions made
- Open questions / assumptions
- Deliverables (with paths)
- Next step

Be concise and legible to a non-designer. When asking for feedback, point at concrete elements or offer concrete choices — never a bare "what do you think?".

## Invocation behaviour

For requests to skip ahead, state the prerequisites and assumptions. If the homepage is not approved, note that the standard flow is homepage-first and proceed only if the user explicitly wants to bypass that gate.

If the user asks only for a sub-step (a reference board, a design system from an existing site, a QA pass on a screenshot), do that step well — do not force the full nine-phase ceremony.
