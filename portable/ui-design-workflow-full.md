# UI Design Workflow - full bundle

Single-file bundle of SKILL.md, references, templates and a worked example.
Upload as a Knowledge file, or paste into a long-context chat.

<!-- ===== SKILL.md ===== -->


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

<!-- ===== references/reference-sites.md ===== -->

# Reference Source Directory

A source directory, not a whitelist. Search new sources when the project needs them.

## Complete sites and marketing pages
- **Awwwards** — creative and experimental web; composition, visual storytelling, motion. Awarded sites can be visually extreme or impractical to build.
- **SiteInspire** — broad curated collection; good for whole-site layouts and style filtering.
- **Land-book** — landing pages and product marketing.
- **Lapa Ninja** — landing pages and section-level inspiration.
- **One Page Love** — one-page and landing-page patterns.

## Real product UI and flows
- **Mobbin** — real mobile and web product patterns (often gated).
- **Refero** — interface and website pattern discovery.
- **Page Flows** — user-flow and interaction reference.

## Concepts and creative inspiration
- **Dribbble** — visual concepts; verify whether the work shipped.
- **Behance** — case studies; verify source and whether it was implemented.

## SaaS, landing, component-oriented
- **SaaSpo** — SaaS website examples.
- **Landingfolio** — landing sections and page patterns.
- **BentoGrids** — bento layouts; do not default to bento unless it fits the content.
- **Minimal Gallery** — minimal web design.

## Search strategy
Never search only the product category. Search by element, visual direction, and cross-industry analogue.

Keyword seeds (adapt, don't paste blindly):
- `premium minimal website design`
- `bold editorial typography landing page`
- `experimental creative web design`
- `Swiss grid typography website`
- `asymmetric website layout`
- `immersive product storytelling`
- `product-led website design`
- `real dashboard UI table chart patterns`

Add precise sector, component, colour, composition, or imagery terms from the brief.

## Evidence rules
- Give real links and verifiable screenshots where available.
- Never invent a screenshot, URL, or award.
- Never present a search-result thumbnail as if it were a capture of that specific site.
- If a site is gated or blocked, say so and ask the user for a capture.

<!-- ===== references/taste-profile-template.md ===== -->

# My Design Taste Profile

> Living profile. Never fill this in by guessing. Only record a preference after the user confirms it or after clearly repeated evidence. Separate confirmed from inferred. When you update it, tell the user exactly what changed.
>
> Default location: `~/.claude/ui-design-taste.md` (user-level, outside any skill folder, so it survives skill updates). If the user prefers a project-scoped profile, keep project-specific choices in the project's `docs/` and general taste here.

## Global preferences (confirmed)
- _Empty until calibrated._

## Global dislikes / avoid (confirmed)
- _Empty until calibrated._

## Project-specific preferences
| Project | Preferences | Constraints | Date |
|---|---|---|---|

## Layout and composition
- Hero:
- Grid / whitespace / density:
- Navigation:
- Page rhythm:

## Typography
- Typeface character:
- Headline / body hierarchy:
- Chinese–English pairing:

## Colour and imagery
- Colour leanings:
- Background / contrast:
- Photography / illustration / 3D / product UI:

## Motion and interaction
- Motion intensity:
- Hover / scroll / transitions:

## Approved references and favourite elements
| Reference / URL | What I like | What not to borrow | Applicable context |
|---|---|---|---|

## Rejected references
| Reference / URL | Why rejected | Trait to avoid |
|---|---|---|

## Inferred preferences (hypothesis, not fact)
- _Populate from observed feedback; label each with the evidence that produced it._

<!-- ===== references/phase-prompts.md ===== -->

# Phase Prompts

Phrasing templates. Adapt to the project; skip anything the conversation already answers.

## Start a project
> 使用 UI Design Workflow。先理解项目目标、用户、关键场景、网站类型、页面范围、技术栈和限制。请简洁整理 Project Brief，写进 `docs/project-brief.md`，并在我确认前不要进入参考搜索。

## Reference exploration
> 读取我的审美档案（`~/.claude/ui-design-taste.md`）和项目需求。跨设计图库、真实产品站点和跨行业案例搜索 8–12 个候选，尽量覆盖不同视觉方向。每个候选说明 URL、截图是否真实可得、风格、值得参考的具体元素、适配度和风险。不要因为奖项或知名度就认定我会喜欢。先做候选对比，不要定方向。

## Taste calibration / second round
> 根据我刚才的喜欢/一般/不喜欢反馈，提炼明确的视觉属性和反感项。换关键词、换来源、换视觉方向，做第二轮更精准的搜索。可以只搜 Hero、排版、配色、产品展示、导航或交互等局部元素，也可以跨行业找灵感。不要强行推进。

## Mixed references
> 我可能喜欢不同参考网站的局部。请建立映射：每个网站借鉴哪些元素、哪些不借鉴，整合成一个连贯且原创的方向，而不是拼贴。更新 `docs/reference-analysis.md`。

## Homepage-only design
> 设计方向确认后，先只设计首页。围绕构图、品牌气质、Hero、内容叙事、排版、颜色、视觉资产、组件和交互迭代。不要设计其他页面。每轮只集中改一类问题，并等我明确确认首页满意后再继续。

## Lock the design system
> 首页确认后，提取 Homepage Design Baseline 和完整 Design System：色彩 token、字体、布局/栅格、间距、Header/Footer、按钮、卡片、边框、圆角、阴影、图片风格、动效、响应式和 Do/Don't。**同时输出 `docs/design-tokens.css` 和 `docs/design-tokens.json`**，不要只给表格。已确认规则标记为锁定，变更先跟我确认。

## Other pages
> 以已批准的首页和 Design System 为母版，逐页设计其他页面。保持品牌风格、共享组件、字体、色彩和视觉语言一致，但根据每页的任务重新设计布局，不要把首页布局机械复制到所有页面。每页写进 `docs/page-specifications.md`。

## Coding-agent handoff
> Coding Agent 请先检查现有项目和技术栈，读取 approved homepage、Design System、design-tokens 和 reference screenshots，先用 Plan Mode 规划。先开发首页，复用 tokens/components，用真实浏览器截图对照并迭代；首页实现通过验收后再开发其他页面。不要声称测试过没有实际测试的内容。

## Visual QA
> 对实际页面截图做视觉 QA，对照已批准的 Homepage Baseline 和 Design System。按 P0/P1/P2 分类，每项指出页面/区域、实际问题、影响和精确修复建议。同时检查静态无障碍底线条目（对比度、焦点态、点击区域、alt、表单标签、reduced-motion）。只修具体问题，不要要求无关的大改。修复后复查并说明复查了什么。

## Project closeout
> 总结本项目哪些参考被我认可/拒绝、具体原因、哪些设计决定有效、哪些要避免。区分项目特定偏好和可能的全局审美偏好。提出审美档案更新建议，先让我确认再写进 `~/.claude/ui-design-taste.md`。

<!-- ===== templates/homepage-approval-and-design-lock.md ===== -->

# Homepage Approval & Design System Lock

> Output as `<project>/docs/design-system.md`. Tokens additionally as `docs/design-tokens.css` (primary) and `docs/design-tokens.json` (tooling sidecar). Token files are the contract with the coding agent; this document explains them.

## Homepage status
- Project:
- Iteration:
- User approval: Pending / Approved / Approved with notes
- Approved homepage artifact / screenshot / URL:

## Homepage decisions
- Brand personality:
- Hero composition:
- Section narrative / order:
- Colour:
- Typography:
- Layout / grid / spacing:
- Product imagery / visuals:
- Header / navigation:
- Buttons / cards / shared components:
- Interaction / motion:
- Responsive notes:
- Dark mode (if in scope):

## Locked design tokens
| Token | Value | Role / usage | Locked |
|---|---|---|---|
| `--color-bg` | TBD | page background | ✅ |

Dark-mode overrides, if in scope:

| Token | Light | Dark |
|---|---|---|

## Shared component rules
- Header:
- Footer:
- Buttons (primary / secondary / ghost / destructive):
- Cards:
- Forms / inputs / validation:
- Navigation:
- Other:

## Type scale
| Token | Size | Line height | Weight | Use |
|---|---|---|---|---|

## Spacing and radius scale
| Token | Value | Use |
|---|---|---|

## Breakpoints
| Name | Min-width | Notes |
|---|---|---|

## Do / Don't
- DO:
- DON'T:

## Exceptions / unresolved issues
- TBD

## Amendment log
> Any change to a locked token after this point is recorded here with the reason and the date.

| Date | Token / rule | Change | Reason | Approved by |
|---|---|---|---|---|

## Stage gate
- [ ] Homepage explicitly approved by user
- [ ] Design System extracted
- [ ] `design-tokens.css` + `.json` written
- [ ] Baseline saved and shared with coding agent
- [ ] Other-page design may begin

<!-- ===== templates/page-specification.md ===== -->

# Page Specification

## Page identity
- Page name / route:
- Priority:
- Purpose:
- Primary user and task:

## Brand inheritance
- Homepage baseline to inherit:
- Shared components:
- Tokens:
- Page-specific exception (justify):

## Layout and content hierarchy
1. Section:
   - Purpose/content:
   - Components:
   - Interaction:
2. Section:
   - Purpose/content:
   - Components:
   - Interaction:

## States and behavior
- Loading:
- Empty:
- Error:
- Success:
- Responsive:
- Accessibility / keyboard:

## Acceptance criteria
- [ ] Page purpose and key task are clear
- [ ] Uses approved brand tokens/components
- [ ] Layout is purpose-specific, not copied blindly from homepage
- [ ] Responsive behavior defined
- [ ] Interaction and states documented
- [ ] Visual QA completed

## Approval / decisions
- TBD

<!-- ===== templates/project-brief.md ===== -->

# Project Brief

## Product
- Name/type:
- One-line value proposition:
- Target audience:
- Main user problems:
- Primary website goal / conversion:

## Website scope
- Site type (marketing / product / dashboard / content / other):
- Pages/routes:
- MVP priorities:
- Main user journey:

## Design and brand
- Existing brand assets:
- Confirmed preferences:
- Dislikes / avoid:
- Reference URLs / screenshots:
- Project-specific visual constraints:

## Technical
- Framework / stack:
- Existing codebase / components:
- Responsive requirements:
- Accessibility / dark mode:
- Constraints:

## Assumptions and open questions
- TBD

## Approval
- [ ] Brief confirmed

<!-- ===== templates/reference-review.md ===== -->

# Reference Review / Taste Calibration

## Project and current round
- Project:
- Search round: 1 / 2 / 3...
- Search criteria and keywords:
- Sources explored:

## Candidate board
| ID | Website / URL | Style direction | Screenshot status (captured / unavailable / unverified) | What to study | Fit / risk | User feedback |
|---|---|---|---|---|---|---|

## User preference signals
- Like:
- Okay:
- Dislike:
- Like specific elements only:
- Feedback in user's words:

## Updated search hypotheses
- Search terms to add:
- Search terms to remove:
- Visual directions to explore:
- Cross-industry sources:

## Mixed-reference mapping
| Reference | Element to borrow as inspiration | Adaptation / original synthesis |
|---|---|---|

## Proposed cohesive direction
- Brand/visual personality:
- Typography:
- Layout/composition:
- Palette concept:
- Imagery/product showcase:
- Motion:
- Do / don't:

## Approval
- [ ] User approved direction
- [ ] Provisional direction (user requested to proceed)
- [ ] More exploration required

<!-- ===== templates/visual-qa.md ===== -->

# Visual QA Report

> Only list checks you actually performed. "Not tested" is an acceptable value; an unverified claim is not.

## Context
- Project / page:
- Route / viewport:
- Method: screenshot / live browser / static code review / none
- Reference baseline:
- Checks actually performed:

## Findings
| Priority | Location | Observed issue | Impact | Precise fix | Status |
|---|---|---|---|---|---|
| P0/P1/P2 | TBD | TBD | TBD | TBD | Open |

## Accessibility floor
Checked on every review, browser or not.

| Check | Result | Note |
|---|---|---|
| Body text contrast ≥ 4.5:1 | pass / fail / not checked | |
| Large text + UI borders ≥ 3:1 | pass / fail / not checked | |
| Visible focus state on all interactive elements | pass / fail / not checked | |
| Touch targets ≥ 44×44 CSS px | pass / fail / not checked | |
| Alt text on meaningful images; decorative hidden | pass / fail / not checked | |
| Inputs have labels; errors not colour-only | pass / fail / not checked | |
| `prefers-reduced-motion` respected | pass / fail / not checked | |

## Priority definitions
- **P0** — broken, inaccessible, unusable, major layout defect.
- **P1** — material quality issue or clear mismatch with the approved baseline.
- **P2** — polish, minor refinement.

## Retest
- [ ] Fixed issues verified — state how
- [ ] Responsive checked at: _(list viewports actually checked)_
- [ ] Console / interaction checks — _(only if performed)_

## Approval / next steps
- TBD

<!-- ===== examples/golden-path.md ===== -->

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
