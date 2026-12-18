## 项目开发日志
项目级变更与工程决策记在 `docs/devlog.md`（只追加，永不改写历史；格式与详细规则见 `devlog` skill）。

- **按需读取**：优先用文件搜索/行范围读取工具，默认只看最近 3–5 条（或按模块/关键词检索），禁止默认全量读取。
  - Unix 兜底：`grep -n '^## ' docs/devlog.md | tail -5`
  - PowerShell 兜底：`Select-String -Path docs/devlog.md -Pattern '^## ' | Select-Object -Last 5`
- **主控单写入 & 任务级追加**：仅主控 Agent 在完成有意义的任务并验收后追加 1 条（子 Agent 不直接写日志）；同任务不重复记录；单条控制在 150–300 字。
- **格式**（实跑系统时间，24h 制；类型单选 `feat|fix|refactor|perf|ops|docs|chore|decision`，可选 `(scope)`）：

  ```markdown
  ## <YYYY-MM-DD HH:MM> · <type>[(scope)]
  - 改了什么：<一句话，含关键文件或模块>
  - 为什么：<根因或架构取舍>
  - 影响/验证：<影响范围与实测结果；未验证/待办如实标注，无则写"无">
  - 关联：<可选：commit / 详细文档路径>
  ```

- **红线**：只记已验证事实，不把计划当完成；严禁记录明文密钥/密码/Token；**默认只追加，不自动 `git add / commit / push`**，随正常开发流程由用户审核提交。
