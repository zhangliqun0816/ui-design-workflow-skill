# UI Design Workflow

一个分阶段、按个人审美定制的网站 / SaaS UI 设计工作流。覆盖：项目简报 → 参考站发现与校准 → 首页优先设计 → 锁定设计系统 → 其余页面 → 编码还原 → 截图质检 → 审美档案更新。

**它是一个提示词 / 技能，不是程序。** 核心是 `prompt.md`（约 2.3K 字符）和 `prompt.zh.md`（约 1.1K 字符），短到能塞进任何平台的指令框。

---

## 一键安装（所有平台）

### 1. Claude Code — 插件方式

```bash
claude plugin marketplace add zhangliqun0816/ui-design-workflow-skill
claude plugin install ui-design-workflow@ui-design-workflow
```

### 2. Claude Code — 个人技能（最简单）

```bash
git clone https://github.com/zhangliqun0816/ui-design-workflow-skill.git ~/.claude/skills/ui-design-workflow
```

重启会话即生效。更新：`git -C ~/.claude/skills/ui-design-workflow pull`

### 3. Claude Code — 只给当前项目

```bash
git submodule add https://github.com/zhangliqun0816/ui-design-workflow-skill.git .claude/skills/ui-design-workflow
```

### 4. WorkBuddy — 技能目录

```bash
git clone https://github.com/zhangliqun0816/ui-design-workflow-skill.git ~/.workbuddy/skills/ui-design-workflow
```

只给单个项目用，放到 `<项目>/.workbuddy/skills/ui-design-workflow/`。装完在「我的安装」里确认已启用。

### 5. WorkBuddy — 拖拽

把仓库里的 `SKILL.md` 直接拖进对话框即可，平台会解析 YAML 头部并校验。

### 6. ChatGPT — 自定义 GPT

1. 新建 GPT
2. Instructions 里粘贴 [prompt.md](prompt.md) 全文（约 2.3K 字符，上限 8000，绰绰有余）
3. 想更完整的话，把 [portable/ui-design-workflow-full.md](portable/ui-design-workflow-full.md) 传到 Knowledge
4. 开场说：`Use the UI Design Workflow. Begin at Phase 1.`

### 7. 豆包 / 通义 / Kimi 等中文对话应用

新建对话，把 [prompt.zh.md](prompt.zh.md) 全文作为第一条消息发出去，之后在同一个对话里继续这个项目。想省事也可以直接把文件当附件发。

### 8. 扣子 Coze

新建智能体 →「人设与回复逻辑」粘贴 [prompt.zh.md](prompt.zh.md) 全文 → 完整包作为知识库上传。

### 9. Cursor

把 [prompt.md](prompt.md) 的内容放进 `.cursor/rules/ui-design-workflow.mdc`，或直接写进项目根的 `AGENTS.md`。

### 10. Codex CLI / 其他编码 agent

把 [prompt.md](prompt.md) 的内容写进仓库根的 `AGENTS.md`。需要完整模板时，把 `templates/` 一起放进项目。

### 11. Claude.ai 网页版 / Projects

把 [prompt.md](prompt.md) 放进 Project 的 Custom Instructions，或作为对话第一条消息发出。

### 12. 任意其他 AI

把 [prompt.md](prompt.md) 全文粘贴进它的系统提示 / 人设 / 指令框。没有文件能力的平台，就用精简版对话。

---

## 文件对照表

| 文件 | 大小 | 用途 |
|---|---|---|
| [prompt.md](prompt.md) | ~2.3K 字符 | 压缩版通用提示词（英文），所有平台可用 |
| [prompt.zh.md](prompt.zh.md) | ~1.1K 字符 | 压缩版通用提示词（中文），豆包等中文平台用 |
| [SKILL.md](SKILL.md) | ~15.5K 字符 | 完整版工作流，Claude Code / WorkBuddy 自动读取 |
| [portable/ui-design-workflow-full.md](portable/ui-design-workflow-full.md) | ~31.7K 字符 | 单文件合集：SKILL 正文 + 参考资料 + 模板 + 范例，当知识库用 |
| [references/](references/) | — | 审美档案模板、参考站来源、各阶段提示词 |
| [templates/](templates/) | — | 简报、参考看板、设计系统锁定、页面规格、质检报告 |
| [examples/golden-path.md](examples/golden-path.md) | — | 一轮校准 + 一次锁定的完整示例 |

改完源文件后重新生成合集包：

```bash
./scripts/build-portable.sh
```

---

## 选哪个版本

- **要模板和范例** → 用 `portable/ui-design-workflow-full.md`，当知识库或附件。
- **只要工作流本身** → 用 `prompt.md` / `prompt.zh.md`。
- **Claude Code / WorkBuddy 用户** → 直接装仓库，`SKILL.md` 会按需读取 `references/` 和 `templates/`，不占上下文。

---

## 迁移后会失去的能力

| 能力 | Claude Code / WorkBuddy | 对话类应用 |
|---|---|---|
| 读写审美档案 | 自动写 `~/.claude/ui-design-taste.md` | 无法写文件，阶段结束时给你文本，自己保存 |
| 联网搜参考站 | 有 | 没有时改为让你提供链接或截图，不会编造 |
| 真实浏览器质检 | 有 | 改为基于你上传的截图 |

提示词里已经写明了这些降级路径，换平台后行为不会跑偏。

---

## 九阶段

1. 项目简报
2. 参考发现（8–12 个差异化候选）
3. 参考校准与方向确认
4. 首页单独迭代
5. 首页验收与设计系统锁定
6. 其余页面逐页设计
7. 编码 agent 交接与首页优先实现
8. 视觉质检（P0/P1/P2）
9. 收尾与审美档案更新

节点是真的节点：首页未确认不会往下做，全站实现前必须先通过首页验收。要求跳步时，会说明跳过了什么，得到你明确同意才继续。

也可以只跑其中一步：「分析这几个参考站」是第 2 阶段，「从这张截图做一份设计系统」是第 5 阶段，「看看这个页面有什么问题」是第 8 阶段。

---

## 许可证

MIT，见 [LICENSE](LICENSE)。
