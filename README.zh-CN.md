# Second Brain AI OS

这是一个公开安全的个人 AI 工作流模板，用来连接 Second Brain、Codex / Claude Code、OpenClaw、WHOOP 数据和 AI Trading Agent。

这个仓库不是你的真实 Second Brain 备份。它只是一套可复用的框架：Markdown 模板、agent 指令、workflow 说明、mock data 和安全边界。

English version: [README.md](./README.md)

## 这套系统连接什么

- **Second Brain**：长期记忆、项目上下文、决策记录、复盘和任务状态。
- **Codex / Claude Code**：读仓库、写代码、修 bug、写文档的编程界面。
- **OpenClaw**：本地自动化和 agent 编排中枢。
- **WHOOP Hookup**：睡眠、恢复、压力、训练等健康数据输入。
- **AI Trading Agent**：市场研究、风控、paper trading 和交易复盘。

## 核心思路

很多个人 AI 工作流的问题是：每个工具都有自己的上下文，互相不共享记忆。

这套模板把 Second Brain 当成共享记忆层：

```mermaid
flowchart LR
  User["我 / Daily Work"] --> Brain["Second Brain"]
  Whoop["WHOOP 数据"] --> Brain
  Brain <--> Code["Codex / Claude Code"]
  Brain <--> Trading["AI Trading Agent"]
  OpenClaw["OpenClaw Orchestrator"] --> Brain
  OpenClaw --> Code
  OpenClaw --> Trading
  Code --> Output["代码 / 文档 / PR"]
  Trading --> Review["交易日志 / 风控复盘"]
  Review --> Brain
```

## 目录结构

```text
second-brain-ai-os/
  README.md
  README.zh-CN.md
  docs/
    architecture.md
    setup.md
    setup.zh-CN.md
    security.md
    publication-checklist.md
    openclaw-orchestration.md
    whoop-integration.md
    trading-agent.md
    codex-claude-workflow.md
  templates/
    daily-note.md
    project.md
    decision-log.md
    health-review.md
    trading-review.md
    weekly-review.md
  agents/
    second-brain-router.md
    code-agent.md
    health-agent.md
    trading-research-agent.md
    openclaw-orchestrator.md
  workflows/
    morning-briefing.md
    weekly-review.md
    code-context-sync.md
    trading-risk-check.md
  examples/
    fake-data/
      fake-whoop-summary.json
      fake-trading-log.csv
      fake-daily-note.md
  scripts/
    bootstrap.sh
  .env.example
  .gitignore
  LICENSE
```

## 快速开始

运行本地初始化：

```bash
git clone https://github.com/awesomekun/second-brain-ai-os.git && cd second-brain-ai-os && ./scripts/bootstrap.sh
```

然后：

1. 编辑 `.env`，填入你的私有路径和 credentials。
2. 把 `templates/` 里的模板复制或改造成你的私有 Second Brain 结构。
3. 根据自己的工具修改 `agents/` 里的 agent 指令。
4. 先从 `workflows/morning-briefing.md` 开始跑每日 briefing。
5. 真实私人数据不要放进这个公开仓库。

完整说明见 [中文 Setup Guide](./docs/setup.zh-CN.md)。

## 第一版建议先跑什么

建议先跑 morning briefing：

1. 读取昨天的 daily note。
2. 读取当前项目状态。
3. 导入 WHOOP summary 或 mock health status。
4. 生成今天的 top priorities。
5. 创建 coding、automation、health review、trading research 的 agent tasks。

见 [Morning Briefing Workflow](./workflows/morning-briefing.md)。

## 安全边界

AI agent 应该有用，但必须有边界。

以下动作必须人工确认：

- 真实交易
- 发邮件或发消息
- 删除文件
- 部署代码
- 发布公开内容
- 修改 credentials 或 secrets

见 [Security and Privacy](./docs/security.md)。

发布前建议过一遍 [Publication Checklist](./docs/publication-checklist.md)。

## 不要提交什么

不要提交：

- 真实健康数据
- 真实交易账户数据
- 券商账号信息
- API key
- 私人日记
- 私人日程导出
- 真实 Second Brain vault 内容

示例数据请放在 `examples/fake-data/`。

## 状态

这是 v0.1 模板，故意保持简单，优先 markdown-first。

后续可以扩展：

- 本地 dashboard
- 自动 daily / weekly review
- 真实 connector 示例
- prompt 和策略版本管理
- 高风险动作的 approval queue

## 免责声明

这个项目用于个人工作流设计和研究，不构成金融建议、医疗建议，也不是生产级交易系统。
