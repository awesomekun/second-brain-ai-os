# Second Brain AI OS

![Second Brain AI OS cover](./assets/cover.png)

A public-safe template for building a personal AI operating system around a second brain, coding agents, local automation, health data, and trading research.

This repository is not a backup of a real second brain. It is a reusable framework: markdown templates, agent instructions, workflow specs, mock data, and safety rules that you can fork and adapt.

## What This Connects

- **Second Brain**: long-term memory, project context, decisions, reviews, and task state.
- **Codex / Claude Code**: coding interfaces for reading repositories, changing code, fixing bugs, and writing docs.
- **OpenClaw**: local automation and orchestration layer for syncing context and running workflows.
- **WHOOP Hookup**: health data input for sleep, recovery, strain, and stress-aware planning.
- **AI Trading Agent**: research, risk checks, paper trading, and trading journal workflows.

## Core Idea

Most personal AI workflows fail because each tool has its own isolated context. This template treats the second brain as the shared memory layer:

```mermaid
flowchart LR
  User["You / Daily Work"] --> Brain["Second Brain"]
  Whoop["WHOOP Data"] --> Brain
  Brain <--> Code["Codex / Claude Code"]
  Brain <--> Trading["AI Trading Agent"]
  OpenClaw["OpenClaw Orchestrator"] --> Brain
  OpenClaw --> Code
  OpenClaw --> Trading
  Code --> Output["Code / Docs / PRs"]
  Trading --> Review["Trading Logs / Risk Reviews"]
  Review --> Brain
```

## Architecture Flow

The system is designed as a loop: collect context, route it into the second brain, let agents act with scoped context, require approval for high-risk actions, and write useful results back into memory.

```mermaid
flowchart TD
  Start["Daily Inputs"] --> Inputs["Health Data<br/>Project Notes<br/>Tasks<br/>Market Watchlist<br/>Agent Logs"]
  Inputs --> Router["Second Brain Router"]
  Router --> Brain["Second Brain<br/>Shared Memory Layer"]

  Brain --> Planning["Morning Briefing<br/>Priority Planning"]
  Planning --> AgentTasks["Agent Task Queue"]

  AgentTasks --> CodeAgents["Codex / Claude Code<br/>Code, Tests, Docs"]
  AgentTasks --> OpenClaw["OpenClaw<br/>Automation Orchestration"]
  AgentTasks --> TradingAgent["AI Trading Agent<br/>Research, Risk, Journal"]
  AgentTasks --> HealthAgent["Health Agent<br/>Work Mode, Recovery Context"]

  CodeAgents --> CodeOutput["Code Changes<br/>Docs<br/>Follow-up Tasks"]
  OpenClaw --> AutomationOutput["Sync Jobs<br/>Workflow Logs<br/>Failure Inbox"]
  TradingAgent --> TradingOutput["Trade Thesis<br/>Risk Check<br/>Paper Trade Review"]
  HealthAgent --> HealthOutput["Energy Plan<br/>Risk Adjustment"]

  TradingOutput --> Approval{"Human Approval<br/>Required?"}
  Approval -->|Yes| ApprovalQueue["Approval Queue"]
  Approval -->|No| MemoryUpdate["Memory Update"]
  ApprovalQueue --> MemoryUpdate

  CodeOutput --> MemoryUpdate
  AutomationOutput --> MemoryUpdate
  HealthOutput --> MemoryUpdate
  MemoryUpdate --> Brain
  Brain --> WeeklyReview["Weekly Review<br/>Patterns, Decisions, Improvements"]
  WeeklyReview --> Brain
```

## Repository Structure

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

## Quick Start

Run the local bootstrap:

```bash
git clone https://github.com/awesomekun/second-brain-ai-os.git && cd second-brain-ai-os && ./scripts/bootstrap.sh
```

Then:

1. Edit `.env` with your private local paths and credentials.
2. Copy or adapt the files in `templates/` into your private second brain.
3. Edit the agent instructions in `agents/` to match your tools.
4. Use `workflows/morning-briefing.md` as your first automated workflow.
5. Keep your real private data outside this public repository.

See the full [Setup Guide](./docs/setup.md).

## Suggested First Workflow

Start with the morning briefing:

1. Pull yesterday's daily note.
2. Pull current project state.
3. Import a WHOOP summary or mock health status.
4. Generate today's top priorities.
5. Create agent tasks for coding, automation, health review, and trading research.

See [Morning Briefing Workflow](./workflows/morning-briefing.md).

## Safety Model

This template assumes that AI agents should be useful but bounded.

Human approval should be required for:

- Live trading
- Sending emails or messages
- Deleting files
- Deploying code
- Publishing public content
- Updating credentials or secrets

See [Security and Privacy](./docs/security.md).

Before publishing, run through [Publication Checklist](./docs/publication-checklist.md).

## What Not To Put Here

Do not commit:

- Real health data
- Real trading account data
- Brokerage credentials
- API keys
- Private journal entries
- Private calendar exports
- Real second brain vault contents

Use mock data in `examples/fake-data/`.

## Status

This is a v0.1 template. It is intentionally simple and markdown-first.

The next useful extensions are:

- A local dashboard
- Automated daily and weekly reviews
- Connector examples for real data sources
- Versioned prompt and strategy experiments
- Safer approval queues for high-risk actions

## Disclaimer

This project is for personal workflow design and research. It is not financial advice, medical advice, or a production trading system.
