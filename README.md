# Codex /goal 指令细化 Skill

这是一个给 Codex 使用的 skill，用来把一句比较粗略的想法，整理成更适合 `/goal` 的目标指令。

它不会替你直接执行任务。它的作用是先把任务说清楚：要交付什么、边界在哪里、怎么验证完成、什么时候可以停止。

## 适合什么场景

当你只有一句模糊需求时，可以先调用这个 skill。

例如：

- “帮我做个网页”
- “修复这个 bug”
- “整理一下论文引用”
- “优化一下这个项目”
- “把我的想法变成适合 Codex /goal 的指令”

经过细化后，Codex 会拿到更明确的目标，不容易跑偏，也更容易判断任务是否真的完成。

## 安装方式

把 `codex-goal-refiner` 目录复制到你的 Codex skills 目录。

Windows PowerShell 示例：

```powershell
Copy-Item -Recurse .\codex-goal-refiner $env:USERPROFILE\.codex\skills\codex-goal-refiner
```

如果目标目录已经存在，先确认里面没有你想保留的改动，再决定是否覆盖。

安装后重启 Codex，让新 skill 被加载。

## 怎么调用

推荐直接点名调用：

```text
请使用 codex-goal-refiner，把下面这句话细化成适合 Codex /goal 的标准目标：

我想让 Codex 帮我整理项目里的测试，把不稳定的测试修好，但不要乱改业务代码。
```

如果 Codex 没有自动触发，可以说得更明确：

```text
调用 codex-goal-refiner skill，专门帮我细化 /goal 指令，不要开始执行任务。
```

## 输出格式

默认输出会接近下面的结构：

```markdown
/goal
Objective: [一句话说明最终结果]

Context:
- [背景、当前状态、输入材料或运行环境]

Deliverables:
- [需要产出的文件、代码、报告或说明]

Requirements:
- [功能要求、质量要求、边界条件]

Verification:
- [需要运行的命令、人工检查项或完成证据]

Stop Conditions:
- [什么时候可以停止并认为目标完成]
```

如果用户没有明确要使用 `/goal`，skill 会把输出标成 `Goal-ready prompt:`，方便你复制后再决定是否交给 `/goal` 执行。

## 使用建议

先用这个 skill 细化目标，再把细化后的内容交给 `/goal`。

一个常用流程：

1. 写一句原始需求。
2. 让 `codex-goal-refiner` 细化。
3. 检查目标、交付物和验证项是否符合你的真实意图。
4. 把细化后的内容作为 `/goal` 输入。

如果任务涉及删除文件、安装依赖、联网、提交代码、发布内容等高风险动作，最好在原始需求里说明边界，例如“不要删除未跟踪文件”“提交前先让我确认”。

## 示例

原始输入：

```text
帮我把这个粗略需求变成适合 /goal 的指令：我想让 Codex 给我的 React 项目加一个暗色模式，最好别把现有样式搞乱。
```

期望细化方向：

```markdown
/goal
Objective: 为现有 React 项目添加暗色模式，并尽量保持现有样式和交互不被破坏。

Context:
- 项目是已有 React 应用。
- 用户关心现有样式稳定性。

Deliverables:
- 暗色模式的实现代码。
- 必要的样式变量、切换入口或配置说明。

Requirements:
- 保留现有浅色模式表现。
- 避免无关重构。
- 如果需要修改共享样式，说明原因和影响范围。

Verification:
- 运行项目现有测试或构建命令。
- 检查浅色和暗色模式下的主要页面。
- 完成审计：把每项需求对应到具体文件、命令输出或检查结果。

Stop Conditions:
- 暗色模式可用，验证通过，风险和未处理事项已说明。
```

## 仓库结构

```text
.
├── README.md
└── codex-goal-refiner
    ├── SKILL.md
    ├── evals
    │   └── evals.json
    └── .codex-test
        ├── README.md
        └── verify_skill.ps1
```

## 本地验证

可以用随附脚本检查 skill 的基本结构：

```powershell
powershell -ExecutionPolicy Bypass -File .\codex-goal-refiner\.codex-test\verify_skill.ps1
```

看到下面输出说明结构检查通过：

```text
codex-goal-refiner verification passed
```

这个验证脚本会检查：

- `SKILL.md` 是否存在
- frontmatter 是否包含 `name` 和 `description`
- 是否包含 `/goal` 输出模板的关键字段
- `evals/evals.json` 是否可以解析
- eval 用例是否包含 prompt 和 expected output

## 备注

这个 skill 的重点不是把话写得更长，而是把目标写得更可执行、更可验证。好的 `/goal` 输入应该让 Codex 知道：

- 要达成什么结果
- 哪些东西必须交付
- 哪些边界不能越过
- 用什么证据证明已经完成
- 什么情况下应该停下来

