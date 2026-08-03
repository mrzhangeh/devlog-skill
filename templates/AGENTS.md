## 项目开发日志
修改历史记在 `docs/devlog.md`（只追加，永不重写已有内容，格式见文件首条示例）。

- 开始任务前：先只读最近 10 条——`grep -n '^## ' docs/devlog.md | tail -10` 定位行号，再读对应行范围；禁止一次性读全文件
- 完成一个有意义的任务后，追加一条（类型：feat|fix|refactor|chore|decision）：

  ```
  ## <时间> · <类型>
  - 改了什么：<一句话>
  - 为什么：<一句话>
  - 影响/待办：<一句话，无则写"无">
  ```

  时间取系统真实时间（Windows: `Get-Date -Format 'yyyy-MM-dd HH:mm'`，Unix: `date '+%Y-%m-%d %H:%M'`），然后提交（只提交日志文件，不带入无关改动）：
  `git add docs/devlog.md && git commit -m "devlog: <一句话>" -- docs/devlog.md`，有远程则 `git push`
- 禁止重写已有条目，禁止记录密钥/密码/token
- 同步：git pull/push 即完成跨设备增量同步；冲突时保留双方条目按时间排序（append-only 下可无损合并）
