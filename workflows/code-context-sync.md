# Code Context Sync Workflow

## Trigger

After a coding agent finishes a meaningful task.

## Inputs

- Agent final summary
- Changed files
- Test results
- Decisions made during implementation
- Follow-up tasks

## Steps

1. Extract the project name.
2. Extract changed behavior.
3. Extract decisions and trade-offs.
4. Extract follow-up tasks.
5. Update the project note.
6. Update the decision log if needed.
7. Add a short entry to the daily note.

## Output Format

```yaml
project_update: ""
decision_updates: []
tasks_created: []
daily_note_entry: ""
privacy_level: private
```

## Rule

Do not sync secrets, private logs, or raw terminal output unless explicitly needed and safe.
