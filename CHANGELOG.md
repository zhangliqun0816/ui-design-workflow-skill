# Changelog

## 2.3.0

### Added
- `prompt.md` (2,635 characters) and `prompt.zh.md` (1,056 characters): one compressed, platform-neutral prompt that fits any instruction field. Replaces the two longer per-platform variants.
- README now lists install steps for every supported platform in one place: Claude Code (plugin, personal skill, project scope), WorkBuddy (directory and drag-in), ChatGPT, 豆包 and other Chinese chat apps, Coze, Cursor, Codex CLI, Claude.ai Projects, and a generic paste-anywhere row.

### Changed
- README rewritten in Chinese for the primary audience, with a file-comparison table and an explicit "what you lose when you switch platforms" table.
- `portable/ui-design-workflow-full.md` regenerated from the current sources (29,771 characters).

### Removed
- `PLATFORMS.md`, `portable/chatgpt-instructions.en.md` and `portable/instructions.zh.md`. Their content is now either in the README or superseded by `prompt.md` / `prompt.zh.md`.

## 2.2.0

### Added
- `portable/` with a compact English version, a compact Chinese version, and a generated single-file full bundle.
- `scripts/build-portable.sh` to regenerate the full bundle from the sources.

### Changed
- `SKILL.md` frontmatter: removed quotation marks from the `description` value, because WorkBuddy's YAML parser is reported to reject quoted values.

## 2.1.0

Fixes to the v2.0 package that would have caused data loss or a broken install.

### Fixed
- **Taste profile moved out of the skill package.** v2.0 told the agent to write preferences into `references/my-design-taste.md` — inside the skill folder. An installed plugin lives in a read-only cache that is replaced on update, so accumulated taste data would be lost. The profile now lives at `~/.claude/ui-design-taste.md`, created from `references/taste-profile-template.md`.
- **Orphaned reference files are now wired up.** `references/reference-sites.md` and `references/phase-prompts.md` were shipped but never referenced from `SKILL.md`, so the agent had no reason to load them. `SKILL.md` now says when to read each one.
- **Design tokens are machine-usable.** The lock phase previously produced only a Markdown table. It now also emits `design-tokens.css` (primary) and `design-tokens.json`, which is what a coding agent can actually consume.

### Added
- `.claude-plugin/marketplace.json` and `plugin.json`, so the skill installs with `claude plugin marketplace add` instead of a manual clone.
- An **Artifact location** section stating that project deliverables go in the project and nothing is written into the skill folder.
- An explicit **no-web-access branch** in Phase 2: say so, fall back to a text board from user-supplied links, never invent URLs or screenshots.
- A **static accessibility floor** in Phase 8 (4.5:1 / 3:1 contrast, visible focus, 44×44 targets, alt text, input labels, `prefers-reduced-motion`) — checked on every review, browser or not.
- **Copy is part of the design** principle: real or clearly-marked placeholder copy, never lorem ipsum at an approval gate.
- **Single-file HTML prototype fallback** when the user has no codebase.
- An **amendment log** in the design-system template, so post-lock token changes are recorded rather than made silently.
- Dark-mode and type-scale rows in the design-system template.
- `LICENSE` (MIT), this changelog, and `.gitignore`.

### Changed
- `SKILL.md` tightened and restructured: a file-location table up front, per-phase output paths, and an instruction not to force the full nine-phase ceremony when the user asked for one sub-step.
- Frontmatter gains `license` and `metadata.version`; `description` rewritten to trigger on both English and Chinese phrasings.
- Phase 4 now names a fixed iteration order (composition → style → type/colour → imagery → detail) to keep feedback interpretable.

## 2.0.0

- Taste profile with confirmed / project-specific / inferred separation.
- Broader reference pool, fit over prestige, multi-round calibration, mixed-reference synthesis.
- Homepage-first design and design-system lock before other pages.
- Homepage-first implementation and screenshot QA.
- Cautious taste-profile updates at closeout.

## 1.0.0

Initial workflow.
