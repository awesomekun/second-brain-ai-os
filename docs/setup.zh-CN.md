# 安装与配置指南

这个项目是 markdown-first 模板。你不需要 package manager、数据库或服务器就能开始使用。

下面的初始化脚本会创建一个本地 sandbox，把模板复制进去，让你在连接真实私人工具前先安全试跑。

## 一行本地初始化

```bash
git clone https://github.com/awesomekun/second-brain-ai-os.git && cd second-brain-ai-os && ./scripts/bootstrap.sh
```

这个脚本会：

- 如果 `.env` 不存在，就从 `.env.example` 创建 `.env`。
- 在 `local/second-brain/` 下创建一个本地 sandbox second brain。
- 把 markdown 模板复制到 `local/second-brain/templates/`。
- 检查 `git`、`rg`、`gh` 等常用本地工具是否存在。
- 不触碰你的真实私有 Second Brain。

`local/` 和 `.env` 都已经被 Git 忽略。

## 必需工具

必需：

- `git`
- `bash`
- 文本编辑器或 markdown 编辑器

推荐：

- `rg`：快速本地搜索
- `gh`：GitHub CLI
- Obsidian、VS Code 或其他 markdown-first 笔记工具
- Codex 或 Claude Code
- OpenClaw 或其他本地自动化 runner

可选集成：

- WHOOP developer credentials，用于健康数据 summary
- paper trading account，用于交易研究 workflow
- 私有日程和任务数据

## 手动配置

如果你不想运行脚本：

1. 复制 `.env.example` 为 `.env`。
2. 在公开仓库之外创建你的私有 Second Brain 文件夹。
3. 把 `templates/` 里的文件复制到你的私有 Second Brain。
4. 按你的工具改造 `agents/` 里的 agent 指令。
5. 先从 `workflows/morning-briefing.md` 开始。

## 推荐本地目录结构

```text
local/
  second-brain/
    daily/
    projects/
    decisions/
    health/
    trading/
    tasks/
    agent-logs/
    approval-queue/
    templates/
```

`local/` 只是实验用目录。正式使用时，把 `.env` 指向你的私有 Second Brain。

## 配置项

编辑 `.env`：

```text
SECOND_BRAIN_PRIVATE_PATH=/path/to/private/second-brain
OPENCLAW_CONFIG_PATH=/path/to/private/openclaw/config
BROKER_ACCOUNT_MODE=paper
```

不要提交 `.env`。

## 第一个 workflow

建议先跑 morning briefing：

1. 用 `templates/daily-note.md` 创建今天的 daily note。
2. 加一个假的或手动总结的健康状态。
3. 加一个 active project。
4. 加一个 coding agent task。
5. 加一个 paper mode 的 trading research task。
6. 手动或通过自动化 runner 跑 `workflows/morning-briefing.md`。

## 安全默认值

默认原则：

- 默认 paper trading。
- 真实交易必须人工确认。
- 删除文件、发布内容、部署代码、修改 credentials、发送外部消息都需要人工确认。
- 公开示例只使用 fake data。
- 真实私人数据放在 repo 外。

连接真实数据前，先读 [Security and Privacy](./security.md)。
