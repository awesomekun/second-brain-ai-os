# OpenClaw Orchestration

## Purpose

OpenClaw is the orchestration layer that connects the second brain, coding agents, health data, and trading research.

This template keeps OpenClaw integration as markdown-first workflow specs. Real commands and connectors should live in your private environment until they are safe to publish.

## Suggested Responsibilities

- Run scheduled workflows.
- Pull health summaries.
- Create daily notes.
- Sync coding agent summaries.
- Route trading research through risk checks.
- Maintain an approval queue for high-risk actions.
- Log failures into a reviewable inbox.

## Workflow Pattern

```yaml
name: morning-briefing
trigger: daily
inputs:
  - daily_note_previous
  - active_projects
  - whoop_summary
  - task_list
  - trading_watchlist
steps:
  - summarize_health
  - identify_priorities
  - assign_agent_tasks
  - flag_approval_items
outputs:
  - daily_note
  - approval_queue
  - agent_task_list
```

## Approval Queue

OpenClaw should not execute high-risk actions directly. It should write them into an approval queue.

Required approval examples:

- Live trade
- Delete files
- Publish content
- Deploy code
- Send messages
- Change credentials

## Failure Inbox

Every failed automation should produce a short entry:

```yaml
workflow: ""
time: ""
status: failed
error: ""
safe_to_retry: false
human_action_needed: ""
```

This keeps automation failures visible instead of letting them silently disappear.
