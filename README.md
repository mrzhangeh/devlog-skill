# devlog-skill · 项目开发日志 Skill

让 AI 编程助手在开发过程中，以**任务为单位**把「**改了什么 / 为什么 / 影响与验证**」自动追加到项目内的 `docs/devlog.md`（只追加、永不改写历史、默认不自动提交）。

兼容 **Claude Code**、**OpenCode**、**Antigravity**、**ZCode** 及所有遵循 **Agent Skills（`.agents/skills/`）** 标准的客户端，零脚本依赖。

## 特性

- **轻量零依赖**：单文件 `SKILL.md` + 一段 `AGENTS.md` 规则，不引入运行时脚本与外部服务
- **单写入者 & 任务级记录**：多 Agent 协作时仅主控 Agent 在验收后统一追加 1 条，子 Agent 不直接写日志，避免重复与碎片流水账
- **只追加、不自动提交**：永不改写历史条目；**默认不执行 `git add / commit / push`**，随正常开发提交由用户审核
- **写入前三重自检**：防重（幂等检查）+ 证据约束（不把计划当完成、不把推测当根因）+ 脱敏红线（严禁明文密钥/口令）
- **低成本按需读取**：L0 默认只看最近 3–5 条 → L1 关键词检索 → L2 追问再扩大，优先原生文件搜索工具，同时兼容 Unix 与 Windows PowerShell

## 边界分工

| 机制 | 回答的核心问题 | 存放内容 |
| --- | --- | --- |
| **`docs/devlog.md`** | 项目发生了什么、当时为什么这么改？ | 任务级变更、根因/取舍、验证结果与关联索引（随 Git 走） |
| `CHANGELOG.md` | 新版本对用户有什么变化？ | 面向用户/发版的版本变更说明 |
| 会话交接（handoff） | 当前窗口做到哪、下一步做什么？ | 临时会话进度快照 |
| 长期记忆 / ADR | 以后做事的通用规律 / 重大架构设计？ | 跨会话经验教训、长篇架构决策文档（devlog 用路径引用） |

## 目录结构

```text
devlog-skill/
├── devlog/SKILL.md          # 技能本体（通用 Agent Skills 格式）
├── install.sh               # macOS / Linux 一键安装（支持 --all / --project）
├── install.ps1              # Windows PowerShell 一键安装（支持 -All / -Project）
├── templates/
│   ├── AGENTS.md            # 项目规则片段（合并到目标项目根目录 AGENTS.md）
│   ├── CLAUDE.md            # 可选，Claude Code 项目的指路文件
│   └── docs/devlog.md       # 日志文件起始模板
└── README.md
```

## 安装

### 方式一：一键脚本（推荐）

默认安装到通用目录 `~/.agents/skills/devlog`，并自动同步到本机已检测到的工具配置目录（Claude Code / OpenCode / Antigravity / ZCode）：

```bash
# macOS / Linux
git clone https://github.com/mrzhangeh/devlog-skill.git && cd devlog-skill
./install.sh                  # 安装到通用目录 + 已检测工具
./install.sh --all            # 安装到全部支持的工具目录
./install.sh --project /path  # 安装到指定项目的 .agents/skills/devlog
```

```powershell
# Windows（PowerShell 5.1 / 7+）
git clone https://github.com/mrzhangeh/devlog-skill.git
cd devlog-skill
.\install.ps1                 # 安装到通用目录 + 已检测工具
.\install.ps1 -All            # 安装到全部支持的工具目录
.\install.ps1 -Project C:\repo # 安装到指定项目的 .agents\skills\devlog
```

### 方式二：手动复制

把 `devlog/SKILL.md` 复制到对应客户端的技能目录（或项目根目录的 `.agents/skills/devlog/SKILL.md` 随仓库共享）：

| 工具 / 标准 | 安装位置 |
| --- | --- |
| 通用 Agent Skills（推荐） | `~/.agents/skills/devlog/SKILL.md` 或 `<项目>/.agents/skills/devlog/SKILL.md` |
| Claude Code | `~/.claude/skills/devlog/SKILL.md` |
| OpenCode | `~/.config/opencode/skills/devlog/SKILL.md` |
| Antigravity | `~/.gemini/config/skills/devlog/SKILL.md` |
| ZCode | `~/.zcode/skills/devlog/SKILL.md` |

> Windows 下 `~` 即 `C:\Users\<你的用户名>`。安装或更新后重启客户端生效。

## 项目内配置（每个项目一次）

把 `templates/AGENTS.md` 中的「项目开发日志」一节合并进目标项目根目录的 `AGENTS.md`（没有就整体复制），按需复制 `templates/docs/devlog.md` 为 `docs/devlog.md`：

- 项目为 git 仓库（含 `.git` 且有提交记录）时，完成有意义的任务后自动追加；非 git 仓库仅在明确要求时写入
- 追加后不自动提交，与代码改动一并经用户审核后按项目 Git 流程提交
- 多分支/多设备在文件末尾产生合并冲突时，保留双方全部条目按时间排序即可无损解决

## 日志格式

单条控制在 **150–300 字**（长篇排查/设计文档另存，用「关联」字段引用路径）：

```markdown
## 2026-12-18 16:55 · fix(auth)
- 改了什么：修复 OAuth 回调未校验 `state` 导致的偶发登录失败（`auth/callback.go`）
- 为什么：反向代理重写查询参数顺序时旧解析逻辑丢失 `state`；否掉在网关层重写 URL 的临时方案，统一在服务端规范解析
- 影响/验证：单测 `TestCallbackState` 与本地端到端登录均通过，无破坏性变更
- 关联：commit a213e8c / docs/investigation/oauth-state.md
```

类型单选：`feat | fix | refactor | perf | ops | docs | chore | decision`（可选 `(scope)`）。

## License

**二次开发请标明出处**

[MIT](LICENSE)
