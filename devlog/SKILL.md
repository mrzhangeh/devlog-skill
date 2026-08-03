---
name: devlog
description: 项目开发日志。把代码修改/决策/调整追加到项目 docs/devlog.md（只追加：改了什么/为什么/影响三字段），或读取最近修改历史。当用户说"记录一下/记个日志"、完成了一个有意义的开发任务、或询问"最近改了什么/当时为什么这么改"时使用。
---

# Devlog 项目开发日志

唯一文件 `docs/devlog.md`，只追加，永不重写已有内容。不依赖任何脚本。

## 写入（完成任务后 / 用户要求时）
1. 取系统真实时间（Windows: `Get-Date -Format 'yyyy-MM-dd HH:mm'`；Unix: `date '+%Y-%m-%d %H:%M'`）
2. 追加写入，三字段必须齐全（禁止重写全文）：
   ```
   ## <时间> · <feat|fix|refactor|chore|decision>
   - 改了什么：<一句话>
   - 为什么：<一句话>
   - 影响/待办：<一句话，无则写"无">
   ```
3. 文件不存在则先创建：`# Devlog` 头部 + 首条示例
4. 禁止记录密钥、密码、token 等敏感信息
5. 追加后同步：
   - `git add docs/devlog.md && git commit -m "devlog: <一句话>" -- docs/devlog.md`（只提交日志文件，不带入无关改动）
   - 有远程则 `git push`

## 读取
- 默认只读最近 10 条：先 `grep -n '^## ' docs/devlog.md | tail -10` 定位行号，再只读对应行范围
- 用户追问更早历史才扩大范围；永远不要一次性读全文件

## 同步
- 拉取冲突时：保留双方所有条目，按时间重新排序（append-only 下冲突必然可无损合并）
