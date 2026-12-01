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
