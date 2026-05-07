# AI Test Project Cursor - AI智能软件测试平台

基于AI专家库的软件测试工作平台，覆盖测试全生命周期：需求分析 -> 测试用例生成(Xmind) -> 测试执行(Playwright CLI) -> 测试报告生成(HTML)。

---

## 📁 项目结构

```text
ai-test-project/
├── .cursor/
│   ├── agents/                      # Agent角色定义与一对多映射
│   │   ├── agents.yaml              # Agent -> Skills 映射（1:N）
│   │   └── README.md                # 项目经理维护规范
│   └── skills/                      # 技能库（可被多个Agent复用）
├── config/                          # 配置模板与环境配置
├── docs/                            # 测试文档（PRD/需求）
├── test-cases/                      # 测试用例库
├── reports/                         # 测试报告与截图
├── scripts/                         # 工作流与校验脚本
├── PROMPT-HISTORY.md                # 提示词历史记录
└── README.md
```

---

## 🎯 测试工作流（软件测试生命周期）

工作流共 **4 个步骤**，对应脚本中的 `-Step` 参数：

```text
+----------+    +------------+    +-----------+    +----------+
| Step 1   | -> | Step 2     | -> | Step 3    | -> | Step 4   |
| analyze  |    | testcase   |    | execute   |    | report   |
| 需求分析  |    | 测试用例    |    | 测试执行   |    | 报告输出  |
+----------+    +------------+    +-----------+    +----------+
     |                |                |                |
project-manager  technical-writer  playwright-cli  test-results-
agents-          +llm-testing-     (浏览器可视化)    analyzer
orchestrator       expert                          +technical-
                                                    writer
     |                |                |                |
  执行计划         xmind.md        screenshots/    test-report
  workflow-plan   test-cases-     test-report.md  .md / .html
  .md             xmind.md        raw-results.json
```

产物路径：

| 产物 | 路径 |
|------|------|
| 执行计划 | `reports/{日期}-{名称}/markdown/workflow-plan.md` |
| 测试用例 | `test-cases/{日期}-{名称}/test-cases-xmind.md` |
| 测试截图 | `reports/{日期}-{名称}/screenshots/` |
| 测试报告 | `reports/{日期}-{名称}/markdown/test-report.md` |
| HTML报告 | `reports/{日期}-{名称}/html/test-report.html` |
| 学习复盘 | `reports/{日期}-{名称}/markdown/learning-review.md` |

---

## 📐 项目规则（对话触发，与工作流无关）

每次与项目对话时，**始终遵守以下顺序**（不论执行哪个步骤）：

1. `prompt-engineer`：始终优先优化用户提示词  
2. `project-manager` + `agents-orchestrator`：协同拆解任务并编排 Agent  
3. 其他 Agent：按编排结果执行  
4. `self-improving-agent`：复盘错误，沉淀经验

---

## 🤝 Agent 与 Skill 关系

- `agents` 负责角色职责定义与协同编排  
- `skills` 负责能力实现，可被多个 Agent 复用  
- 一对多映射以 `.cursor/agents/agents.yaml` 为准（由 `project-manager` 维护）  
- 每次调整角色或技能后执行：`npm run workflow:check`

---

## 🚀 快速开始

### 1) 安装依赖

```bash
npm install
npx playwright install chromium --with-deps
```

### 2) 结构校验

```bash
npm run workflow:check
```

### 3) 先执行提示词优化（强制）

```bash
npm run prompt:optimize -- -RequirementPath "docs/20260507-示例/PRD文档.md" -ProjectName "保证金管理"
```

### 4) 执行工作流（支持全流程 / 单步）

工作流共 4 个步骤，默认从头到尾全部执行，也可以通过 `-Step` 参数单独执行某一步：

| 步骤 | 名称       | 快捷命令                | 说明                         |
|------|------------|-------------------------|------------------------------|
| 1    | analyze    | `npm run workflow:analyze`  | 需求分析，生成执行计划       |
| 2    | testcase   | `npm run workflow:testcase` | 测试用例生成（或复制现有用例）|
| 3    | execute    | `npm run workflow:execute`  | 可视化浏览器执行测试用例     |
| 4    | report     | `npm run workflow:report`   | 汇总输出测试报告             |

**全流程执行**（1 → 2 → 3 → 4）：

```powershell
npm run workflow:run -- -ProjectName "保证金管理" -CasePath "test-cases/20260422-保证金管理/test-cases-xmind.md"
```

**单独执行某一步**：

```powershell
# 只跑需求分析
npm run workflow:analyze -- -ProjectName "保证金管理"

# 只跑测试执行（使用已有用例）
npm run workflow:execute -- -ProjectName "保证金管理" -CasePath "test-cases/20260422-保证金管理/test-cases-xmind.md"

# 只跑报告输出
npm run workflow:report -- -ProjectName "保证金管理"
```

**也可以用数字代替步骤名**：

```powershell
npm run workflow:run -- -Step 3 -ProjectName "保证金管理"
```

### 5) 同步 Agent 速查表

```bash
npm run agents:sync
```

---

## 📝 可用Agent速查表

<!-- AGENT_TABLE:START -->
| Agent | Role | Skills |
|-------|------|--------|
| agents-orchestrator | 多Agent协同编排 | multi-agent-orchestrator, workflow-optimizer, project-manager, test-results-analyzer |
| project-manager | 项目结构与任务拆解 | project-manager, technical-writer, jira-workflow-steward |
| project-shepherd | 进度跟踪与跨角色协调 | project-shepherd, workflow-optimizer |
| technical-writer | 用例与报告文档产出 | technical-writer, test-results-analyzer |
| api-tester | API测试执行 | api-tester, evidence-collector |
| accessibility-auditor | 无障碍测试 | accessibility-auditor, evidence-collector |
| embedded-qa-engineer | 嵌入式质量验证 | embedded-qa-engineer, reality-checker |
| performance-benchmarker | 性能压测与指标分析 | performance-benchmarker, test-results-analyzer |
| evidence-collector | 证据与截图采集 | evidence-collector, playwright-cli |
| test-results-analyzer | 测试结果归档与分析 | test-results-analyzer, technical-writer |
| reality-checker | 最终验收与风险兜底 | reality-checker, tool-evaluator |
| code-reviewer | 代码质量审查 | code-reviewer, senior-developer |
| senior-developer | 高复杂度实现支持 | senior-developer, devops-automator |
| workflow-optimizer | 流程优化 | workflow-optimizer, tool-evaluator, self-improving |
| data-engineer | 数据处理与治理 | data-engineer, tool-evaluator |
| jira-workflow-steward | 任务流转与状态管理 | jira-workflow-steward, project-manager |
| devops-automator | 自动化与环境能力 | devops-automator, tool-evaluator |
| prompt-engineer | 提示词优化与规范治理 | prompt-engineer, technical-writer, find-skills |
| self-improving-agent | 自我反思与持续改进 | self-improving, workflow-optimizer |
<!-- AGENT_TABLE:END -->

---

## 🔐 配置管理

配置目录：

```text
config/
├── config.yaml.example
├── accounts.yaml.example
├── workflow.yaml.example
└── environments/
```

快速配置（PowerShell）：

```powershell
Copy-Item config/config.yaml.example config/config.yaml
Copy-Item config/accounts.yaml.example config/accounts.yaml
```

---

## 📋 后续规划

### 1、待实现接入飞书

- [ ] 飞书多维表格BUG管理
- [ ] 飞书消息通知（测试完成自动推送）
- [ ] BUG状态流转（创建 -> 处理中 -> 已解决 -> 已关闭）
- [ ] 飞书群聊机器人通知

### 2、待实现邮件通知

- [ ] SMTP邮件配置
- [ ] 测试报告自动发送
- [ ] 定时任务邮件提醒

---

**项目创建时间**: 2026-04-22  
**最后更新**: 2026-05-07  
**维护者**: AI Testing Team








