---
name: multi-agent-orchestrator
description: 在 Cursor 中编排多 Agent 测试流程，保持原项目逻辑不变。
---

# Multi Agent Orchestrator (Cursor)

## 目标
- 保持原流程：需求分析 -> 用例生成 -> 测试执行 -> 报告生成
- 统一产物目录：
  - `test-cases/{date}-{name}/test-cases-xmind.md`
  - `reports/{date}-{name}/markdown/test-report.md`
  - `reports/{date}-{name}/html/test-report.html`
  - `reports/{date}-{name}/screenshots/`

## 协同角色
1. `project-manager`：解析需求，拆解任务。
2. `technical-writer`：输出测试用例（Xmind Markdown）。
3. `playwright-cli`：执行 UI 自动化并产出截图。
4. `test-results-analyzer`：汇总执行结果，输出报告。
5. `evidence-collector`：校验证据完备性（截图/日志）。

## 执行原则
- 每一步完成后再进入下一步。
- 输出文件路径必须可追溯。
- 不新增需求中不存在的功能，仅保持原逻辑。
