# 保证金管理真实执行测试报告

- 执行时间: 2026/5/7 15:58:39
- 执行方式: Playwright 真实浏览器执行
- 用例来源: test-cases/20260422-保证金管理/test-cases-xmind.md

## 执行结果

| 系统 | 登录尝试 | 命中模块数 | 错误数 | 最终URL |
|------|----------|------------|--------|---------|
| 运营平台 | 是 | 0/4 | 0 | https://admin-pre.nexuscube.cn/home |
| 商家后台 | 是 | 1/5 | 0 | https://merchant-pre.nexuscube.cn/#/ |

## 运营平台

- URL: https://admin-pre.nexuscube.cn
- 页面标题: 平台后台

### 模块检查
- 未命中：配置管理
- 未命中：商家保证金
- 未命中：违规管理
- 未命中：明细查询

### 截图证据
- reports\20260507-20260422-margin-visible-rerun-vpn3\screenshots\运营平台-01-login-page.png
- reports\20260507-20260422-margin-visible-rerun-vpn3\screenshots\运营平台-02-after-login.png

## 商家后台

- URL: https://merchant-pre.nexuscube.cn
- 页面标题: 交子立方商家后台

### 模块检查
- 未命中：账户管理
- 通过：保证金
- 未命中：缴纳
- 未命中：违规管理
- 未命中：明细

### 截图证据
- reports\20260507-20260422-margin-visible-rerun-vpn3\screenshots\商家后台-01-login-page.png
- reports\20260507-20260422-margin-visible-rerun-vpn3\screenshots\商家后台-02-after-login.png
