# Agent 管理规范（项目经理维护）

本目录用于定义项目中的角色（Agent）以及其可调用技能（Skills）。

## 关系模型
- 一个 Agent 可以绑定多个 Skill（1:N）
- 一个 Skill 也可以被多个 Agent 复用（N:N）
- 主映射文件：`agents.yaml`

## 维护责任
- 负责人：`project-manager`
- 变更原则：
  - 新增 Agent 时必须同步补充 `skills` 列表
  - 删除 Skill 前必须先检查是否被 Agent 依赖
  - 变更后执行 `npm run workflow:check`

## 多 Agent 协同基线
1. `project-manager` 任务拆解
2. `technical-writer` 用例生成
3. `playwright-cli` 执行与截图
4. `test-results-analyzer` 汇总报告
5. `agents-orchestrator` 全流程编排与质量门禁
