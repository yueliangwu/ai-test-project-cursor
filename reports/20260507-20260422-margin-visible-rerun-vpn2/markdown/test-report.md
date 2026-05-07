# 保证金管理真实执行测试报告

- 执行时间: 2026/5/7 15:03:25
- 执行方式: Playwright 真实浏览器执行
- 用例来源: test-cases/20260422-保证金管理/test-cases-xmind.md

## 执行结果

| 系统 | 登录尝试 | 命中模块数 | 错误数 | 最终URL |
|------|----------|------------|--------|---------|
| 运营平台 | 否 | 0/0 | 1 | - |
| 商家后台 | 否 | 0/0 | 1 | - |

## 运营平台

- URL: https://admin-pre.nexuscube.cn
- 页面标题: -

### 模块检查

### 错误
- page.goto: net::ERR_CONNECTION_CLOSED at https://admin-pre.nexuscube.cn/
Call log:
  - navigating to "https://admin-pre.nexuscube.cn/", waiting until "domcontentloaded"


### 截图证据

## 商家后台

- URL: https://merchant-pre.nexuscube.cn
- 页面标题: -

### 模块检查

### 错误
- page.goto: net::ERR_CONNECTION_CLOSED at https://merchant-pre.nexuscube.cn/
Call log:
  - navigating to "https://merchant-pre.nexuscube.cn/", waiting until "domcontentloaded"


### 截图证据
