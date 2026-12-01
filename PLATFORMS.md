# Using this skill on other platforms

The workflow is plain Markdown. What differs between platforms is how much text they accept and whether they can read a folder. Pick the row that matches.

| Platform | Method | Files to use |
|---|---|---|
| Claude Code | plugin or clone into `~/.claude/skills/` | whole repo (see README) |
| WorkBuddy | skills directory or drag-in | whole folder, or `SKILL.md` alone |
| ChatGPT | Custom GPT | `portable/chatgpt-instructions.en.md` + full bundle as Knowledge |
| 豆包 / other chat apps | paste or attach | `portable/instructions.zh.md` + full bundle as attachment |
| Codex / Cursor / other coding agents | project rules file | `SKILL.md` body, or the full bundle |

Platform behaviour changes often. Treat the limits below as of December 2026 and check each product's current docs if something does not match.

## Build the single-file bundle

Platforms that cannot read a folder need one file. Generate it:

```bash
./scripts/build-portable.sh
```

This writes `portable/ui-design-workflow-full.md` (about 31,700 characters): the `SKILL.md` body, references, templates, and the worked example, with the frontmatter stripped.

## WorkBuddy

WorkBuddy reads the same `SKILL.md` format.

Global install:

```bash
git clone https://github.com/zhangliqun0816/ui-design-workflow-skill.git ~/.workbuddy/skills/ui-design-workflow
```

Project-only install: put the folder at `<project>/.workbuddy/skills/ui-design-workflow/`.

Or drag `SKILL.md` into the chat input. After installing, check that the skill is enabled under 我的安装.

If an upload fails, check the YAML frontmatter first. Reports say WorkBuddy's parser is strict about spacing after colons and about quotation marks in values. This repo's frontmatter avoids quotes for that reason.

## ChatGPT (Custom GPT)

The Instructions field is capped at 8,000 characters, and `SKILL.md` alone is about 15,500, so it does not fit.

1. Create a GPT.
2. Paste everything below the `---` line in `portable/chatgpt-instructions.en.md` into Instructions. That body is about 5,300 characters.
3. Upload `portable/ui-design-workflow-full.md` under Knowledge. It holds the templates, source list, and worked example the short instructions point to.
4. Start with: `Use the UI Design Workflow. Begin at Phase 1.`

A GPT cannot write to your disk. It will hand you the taste profile and design tokens as text at the end of a phase. Save them yourself and paste the taste profile back at the start of the next project.

## 豆包 and other Chinese chat apps

Reports say 豆包 is withdrawing user-created agents, so do not depend on the agent builder. Use a plain conversation instead.

1. Open a new chat and attach `portable/ui-design-workflow-full.md` if the app accepts file attachments.
2. Send the contents of `portable/instructions.zh.md` below its `---` line as the first message.
3. Continue the project in that same conversation. Keep one project per conversation so the approval gates stay clear.

If you want a persistent agent on a platform that still has one (Coze is the closest match), paste the same Chinese body into its persona field and upload the full bundle as a knowledge file. Check the field's own character counter first; this repo has not verified Coze's limit.

## Codex, Cursor, and other coding agents

Copy the `SKILL.md` body, without the frontmatter, into whatever the tool reads as standing instructions, for example `AGENTS.md` or a rules file. Keep the `references/` and `templates/` folders in the repo so the instructions can point at them. File names and locations differ by tool, so confirm in its docs.

## What does not transfer

- **Persistent taste profile.** On Claude Code and WorkBuddy the agent can read and write `~/.claude/ui-design-taste.md`. Chat apps cannot, so the profile has to travel through you as pasted text.
- **Web search and screenshots.** Phase 2 needs browsing. Without it, the workflow falls back to links and captures that you supply; it will not invent them.
- **Real browser QA.** Phase 8 works from screenshots you upload when the platform cannot open a page.
