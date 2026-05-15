# Setup Guide

This project is markdown-first. You do not need a package manager, database, or server to use the template.

The optional setup below creates a local sandbox, copies templates, and gives you a safe place to experiment before connecting real private tools.

## One-Command Local Setup

```bash
git clone https://github.com/awesomekun/second-brain-ai-os.git
cd second-brain-ai-os
./scripts/bootstrap.sh
```

The bootstrap script will:

- Create `.env` from `.env.example` if `.env` does not already exist.
- Create a local sandbox second brain under `local/second-brain/`.
- Copy markdown templates into `local/second-brain/templates/`.
- Check for useful local tools such as `git`, `rg`, and `gh`.
- Avoid touching your real private second brain.

`local/` and `.env` are ignored by Git.

## Requirements

Required:

- `git`
- `bash`
- A text editor or markdown editor

Recommended:

- `rg` for fast local search
- `gh` for GitHub workflows
- Obsidian, VS Code, or another markdown-first note editor
- Codex or Claude Code for coding workflows
- OpenClaw or another local automation runner

Optional integrations:

- WHOOP developer credentials for health summaries
- A paper trading account for trading research workflows
- Calendar/task data from your private tools

## Manual Setup

If you do not want to run the bootstrap script:

1. Copy `.env.example` to `.env`.
2. Create a private second brain folder outside the public repository.
3. Copy files from `templates/` into your private second brain.
4. Adapt files in `agents/` for your AI tools.
5. Start with `workflows/morning-briefing.md`.

## Suggested Local Folder Shape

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

This `local/` folder is for experimentation only. For real usage, point `.env` to your private second brain.

## Configuration

Edit `.env`:

```text
SECOND_BRAIN_PRIVATE_PATH=/path/to/private/second-brain
OPENCLAW_CONFIG_PATH=/path/to/private/openclaw/config
BROKER_ACCOUNT_MODE=paper
```

Do not commit `.env`.

## First Workflow To Try

Use the morning briefing workflow:

1. Create today's daily note from `templates/daily-note.md`.
2. Add a fake or manually summarized health status.
3. Add one active project.
4. Add one coding agent task.
5. Add one trading research task in paper mode.
6. Run through `workflows/morning-briefing.md` manually or with your automation runner.

## Safety Defaults

The template assumes these defaults:

- Paper trading by default.
- Human approval for live trades.
- Human approval for file deletion, publishing, deployment, credential changes, or external messages.
- Fake data in public examples.
- Real private data outside the repository.

Read [Security and Privacy](./security.md) before connecting real data.
