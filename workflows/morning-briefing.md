# Morning Briefing Workflow

## Trigger

Every morning.

## Inputs

- Yesterday's daily note
- Active project notes
- Open tasks
- WHOOP sleep and recovery summary
- Calendar summary
- Trading watchlist
- Agent logs from the previous day

## Steps

1. Pull health summary.
2. Read active projects.
3. Read open tasks.
4. Review yesterday's stuck points.
5. Check trading watchlist.
6. Generate top three priorities.
7. Create agent tasks.
8. Flag high-risk actions that require approval.

## Output

Create or update today's daily note with:

- Body state
- Work mode
- Top priorities
- Agent tasks
- Trading watch
- Risks
- Recovery actions

## Example Output

```yaml
date: "2026-01-15"
work_mode: "deep work allowed"
top_priorities:
  - "Ship project documentation v0.1"
  - "Review trading risk rules"
  - "Sync code agent output into project notes"
approval_required:
  - "Any live trade"
```
