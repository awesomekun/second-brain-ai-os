# Codex / Claude Code Workflow

## Purpose

Codex and Claude Code are coding interfaces. This system makes them more useful by giving them clean project context and requiring structured output back into the second brain.

## Before Coding

The coding agent should read:

- Project brief
- Current task
- Relevant decision logs
- Repo README
- Test instructions
- Known constraints

## During Coding

Expected behavior:

- Inspect before editing.
- Keep changes scoped.
- Follow the repository's existing patterns.
- Run relevant tests when feasible.
- Avoid rewriting unrelated code.
- Ask for approval before high-risk actions.

## After Coding

The agent should return:

```yaml
summary: ""
changed_files: []
tests_run: []
decisions_made: []
follow_up_tasks: []
open_questions: []
second_brain_updates: []
```

## Second Brain Sync

Useful outputs should be copied into:

- Project notes
- Decision logs
- Daily notes
- Task lists
- Agent logs

The goal is that future agents can understand not only what changed, but why.
