# Architecture

## Goal

Create a personal AI operating system where tools share context through a second brain instead of working as isolated assistants.

The system should help answer:

- What should I focus on today?
- What context do my coding agents need?
- What did my agents do?
- How does my body state affect work and risk?
- What trading ideas, risks, and outcomes should be logged?

## High-Level Design

```mermaid
flowchart TD
  Human["Human Operator"] --> Daily["Daily Note"]
  Daily --> Brain["Second Brain"]

  Whoop["WHOOP Hookup"] --> Health["Health Review"]
  Health --> Brain

  Brain --> Router["Second Brain Router Agent"]
  Router --> Projects["Projects"]
  Router --> Decisions["Decision Logs"]
  Router --> Tasks["Tasks"]
  Router --> Reviews["Reviews"]

  Brain <--> Codex["Codex"]
  Brain <--> Claude["Claude Code"]
  Brain <--> Trading["AI Trading Agent"]

  OpenClaw["OpenClaw"] --> Brain
  OpenClaw --> Codex
  OpenClaw --> Claude
  OpenClaw --> Trading

  Codex --> CodeOutput["Code / Docs / Tests"]
  Claude --> CodeOutput
  Trading --> TradingReview["Trading Review"]
  TradingReview --> Brain
```

## Modules

### Second Brain

The second brain is the durable memory layer. It stores:

- Daily notes
- Project context
- Decisions
- Task state
- Health summaries
- Trading reviews
- Agent logs

### Codex / Claude Code

Coding agents operate on repositories, but they should read project context first and write useful summaries back after work.

Expected outputs:

- Changed files
- Test results
- Design decisions
- Follow-up tasks
- Open questions

### OpenClaw

OpenClaw acts as the local orchestrator. It coordinates workflows across tools, runs scheduled reviews, syncs context, and routes high-risk actions into approval queues.

### WHOOP Hookup

WHOOP data is treated as planning context, not as medical truth. It helps decide how aggressive or conservative the day should be.

Example use:

- Low recovery: reduce high-risk decisions and deep refactors.
- Good sleep and recovery: schedule demanding coding or research work.
- High stress: delay live trading decisions or require stricter review.

### AI Trading Agent

The trading agent is a research and risk assistant first. It should produce structured trade ideas, risk notes, and journal entries. Live execution should require explicit human approval.

## Data Flow

1. Health, project, and task data enter the second brain.
2. The router agent normalizes and files new context.
3. Coding agents read scoped context before changing code.
4. OpenClaw runs scheduled workflows and sync jobs.
5. Trading research produces thesis, invalidation, risk, and review entries.
6. Agent outputs return to the second brain for review and future context.

## Design Principles

- Markdown-first: easy to inspect, diff, and fork.
- Private data stays private: public examples use fake data only.
- Human approval for high-risk actions.
- Agents must log reasoning and results.
- Workflows should be replayable.
- Templates should stay simple enough to actually use.
