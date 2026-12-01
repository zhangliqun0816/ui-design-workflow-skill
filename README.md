# UI Design Workflow — a Skill for Claude Code

A phased, taste-adaptive website and SaaS UI design workflow. It runs from project brief through reference calibration, homepage-only design, a locked design system, remaining pages, coding-agent handoff, and screenshot-based visual QA.

It is a **skill**, not an app. It teaches the agent *how* to run a design engagement with you: what to ask, what to gate on, what to write down, and what to refuse to skip.

## Why this exists

Most AI-generated UI looks the same because the model optimises for the average of the internet. This workflow replaces the average with *your* taste:

- **Taste profile over awards.** Reference candidates come from your confirmed preferences and a broad, cross-industry search — ranked by fit, not by prestige.
- **Homepage first.** One page is designed until you explicitly approve it. Only then is the design system extracted and other pages built. No half-finished 12-page site.
- **A locked design system, in code.** Approved tokens are written as CSS custom properties plus a JSON sidecar — not a table a coding agent has to re-translate.
- **Honest evidence.** The agent must not claim to have seen a screenshot, a browser result, or responsive behaviour it did not actually observe.
- **An accessibility floor.** Contrast, focus states, target sizes, alt text, labels, and `prefers-reduced-motion` are checked on every review, browser or not.

## Install

### Claude Code — as a plugin (recommended)

```bash
claude plugin marketplace add zhangliqun0816/ui-design-workflow-skill
claude plugin install ui-design-workflow@ui-design-workflow
```

Then start a new session and ask for what you want — "帮我设计一个 SaaS 落地页", "分析这几个参考网站", "给我出个设计系统".

### Claude Code — as a personal skill

```bash
git clone https://github.com/zhangliqun0816/ui-design-workflow-skill.git ~/.claude/skills/ui-design-workflow
```

Restart the session. The skill is discovered from `~/.claude/skills/*/SKILL.md`.

To update later:

```bash
git -C ~/.claude/skills/ui-design-workflow pull
```

### Project-scoped (one repository only)

```bash
git submodule add https://github.com/zhangliqun0816/ui-design-workflow-skill.git .claude/skills/ui-design-workflow
```

### WorkBuddy

```bash
git clone https://github.com/zhangliqun0816/ui-design-workflow-skill.git ~/.workbuddy/skills/ui-design-workflow
```

### ChatGPT, 豆包, Codex, Cursor and others

These platforms cannot read a skill folder, and some cap instruction length (a ChatGPT Custom GPT allows 8,000 characters; `SKILL.md` is about 15,500). Ready-made compact versions are in `portable/`:

| File | Use |
|---|---|
| `portable/chatgpt-instructions.en.md` | English, about 5,300 characters. Paste into Custom GPT Instructions |
| `portable/instructions.zh.md` | 中文精简版，适合豆包等中文平台 |
| `portable/ui-design-workflow-full.md` | Everything in one file. Upload as Knowledge or attach to a chat |

Step-by-step per platform, and what does not transfer, is in [PLATFORMS.md](PLATFORMS.md). Regenerate the full bundle after editing any source file with `./scripts/build-portable.sh`.

## What is in here

```
SKILL.md                              the workflow itself — this is the skill
references/
  taste-profile-template.md           skeleton for your personal taste profile
  reference-sites.md                  source directory + search strategy
  phase-prompts.md                    copy-paste prompt per phase
templates/
  project-brief.md
  reference-review.md
  homepage-approval-and-design-lock.md
  page-specification.md
  visual-qa.md
examples/
  golden-path.md                      worked example of one calibration round and one lock
portable/                             compact and single-file versions for other platforms
scripts/
  build-portable.sh                   regenerates portable/ui-design-workflow-full.md
PLATFORMS.md                          per-platform install notes
.claude-plugin/
  marketplace.json                    makes `claude plugin marketplace add` work
  plugin.json
```

## Where your data goes

Nothing you produce is stored inside this repository, and the skill must never try to write here — an installed plugin lives in a read-only cache that is replaced on every update.

| What | Where |
|---|---|
| Project deliverables | `<your project>/docs/` |
| Design tokens | `<your project>/docs/design-tokens.css` and `.json` |
| Reference captures | `<your project>/design-references/` |
| Your taste profile | `~/.claude/ui-design-taste.md` |

The taste profile is created from `references/taste-profile-template.md` on first use, at the user-level path above, so it survives skill updates.

## The nine phases

1. Project brief
2. Taste profile and reference discovery (8–12 diverse candidates)
3. Reference calibration and design-direction approval
4. Homepage-only design iteration
5. Homepage approval gate and design-system lock
6. Remaining pages, one at a time
7. Homepage-first coding-agent implementation
8. Visual QA with P0/P1/P2 triage
9. Learnings and taste-profile update

Gates are real: the agent will not advance past homepage design or into site-wide implementation without your explicit approval. If you ask it to skip ahead, it will say what it is skipping and proceed only if you confirm.

## Using a sub-step on its own

You do not have to run all nine phases. "分析这几个参考网站" gives you Phase 2. "从这张截图做一份设计系统" gives you Phase 5. "帮我看看这个页面有什么问题" gives you Phase 8.

## License

MIT — see [LICENSE](LICENSE).
