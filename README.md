# devlog-skill · 项目开发日志 Skill

让 AI 编程助手在开发过程中，把「**改了什么 / 为什么 / 影响**」三要素自动追加到项目内的 `docs/devlog.md`（只追加、永不重写），并用 git 提交实现跨设备增量同步。

兼容 **Claude Code** 与 **opencode**，不依赖任何脚本。

## 特性

- **轻量**：一个 `SKILL.md` + 项目内一条规则，无运行时脚本、无依赖
- **只追加**：永不重写已有条目；append-only 设计下 git 冲突必然可无损合并（保留双方条目按时间排序）
- **高效**：AI 读取时只定位最近 10 条，绝不整文件加载；写入一次完成（追加 + 提交 + 推送）
- **可追溯**：每条记录含「改了什么 / 为什么 / 影响」，回答"当时为什么这么改"时直接可查
- **同步**：`git pull/push` 即完成跨设备增量同步，无需任何额外服务

## 目录结构

```
devlog-skill/
├── devlog/SKILL.md          # 技能本体（Claude Code / opencode 通用格式）
├── install.sh               # macOS / Linux 一键安装
├── install.ps1              # Windows 一键安装
├── templates/
│   ├── AGENTS.md            # 项目规则片段（合并到目标项目的 AGENTS.md）
│   ├── CLAUDE.md            # 可选，Claude Code 项目的指路文件
│   └── docs/devlog.md       # 日志文件起始模板
└── README.md
```

## 安装

### 方式一：一键脚本（推荐人类使用）

```bash
# macOS / Linux
git clone https://github.com/mrzhangeh/devlog-skill.git && cd devlog-skill && ./install.sh
```

```powershell
# Windows（PowerShell 7+）
git clone https://github.com/mrzhangeh/devlog-skill.git
cd devlog-skill
pwsh ./install.ps1
```

脚本会把技能复制到 `~/.claude/skills/devlog/SKILL.md` 和 `~/.config/opencode/skills/devlog/SKILL.md`。

### 方式二：手动

把 `devlog/SKILL.md` 复制到以下任意位置（想两个工具都用就都复制）：

| 工具 | 安装位置 |
| --- | --- |
| Claude Code | `~/.claude/skills/devlog/SKILL.md` |
| opencode | `~/.config/opencode/skills/devlog/SKILL.md` |

> Windows 下 `~` 即 `C:\Users\<你的用户名>`。安装后需**重启** Claude Code / opencode 才会生效。

### 方式三：给 AI 的安装指引

如果你是一个 AI 编程助手，正在帮用户安装此技能，请按以下步骤执行：

1. 克隆本仓库：`git clone https://github.com/mrzhangeh/devlog-skill.git`
2. 把 `devlog/SKILL.md` 复制到两个位置（不存在则先建目录）：
   - `~/.claude/skills/devlog/SKILL.md`
   - `~/.config/opencode/skills/devlog/SKILL.md`
3. 在用户的**目标项目**里完成项目内配置（见下节）：合并 `templates/AGENTS.md`，复制 `templates/docs/devlog.md` 为 `docs/devlog.md`
4. 告知用户重启 Claude Code / opencode
5. 验证：读取 `docs/devlog.md` 最近条目，并执行一次「追加 + `git commit -- docs/devlog.md`」
6. 加一条全局触发规则记忆（打开的项目有 git 记录时自动使用 devlog 技能）。

## 项目内配置（每个项目一次）

把 `templates/AGENTS.md` 中的「项目开发日志」一节合并进目标项目的 `AGENTS.md`（没有就整体复制），并把 `templates/docs/devlog.md` 复制为 `docs/devlog.md`。规则要点：

- 开始任务前：只读最近 10 条（`grep -n '^## ' docs/devlog.md | tail -10` 定位行号），禁止全量读取
- 完成一个有意义的任务后：追加一条 `## <时间> · <类型>` + 三字段，然后 `git add docs/devlog.md && git commit -m "devlog: <一句话>" -- docs/devlog.md`，有远程则 `git push`
- 只提交日志文件（`git commit -- <文件>` 语法），不带入无关改动
- 禁止重写已有条目，禁止记录密钥/密码/token

## 使用（AI 触发场景）

用户说以下话时触发本技能：

- "记录一下 / 记个日志"
- "最近改了什么 / 当时为什么这么改"
- 完成了一个有意义的开发任务后（自动追加）

写入格式：

```markdown
## 2026-08-03 14:30 · fix
- 改了什么：修复登录超时问题
- 为什么：连接池被耗尽导致 5xx
- 影响/待办：无
```

## 设计原则

1. **为什么字段不许省略**——"为什么"是日后追溯最值钱的信息，模板强制三字段齐全
2. **只追加不改写**——历史是审计线索；append-only 使跨设备 git 冲突必然可无损合并
3. **不引入脚本依赖**——AI 直接用文件工具追加 + git 提交，任何平台、任何工具都能跑
4. **小文件常读**——每条约 40 字节，150 条也不到 10KB，无需归档

## License
**二次开发请标明出处**

[MIT](LICENSE)
