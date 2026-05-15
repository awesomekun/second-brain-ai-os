# Trading Risk Check Workflow

## Trigger

Before any live trade, paper trade, or strategy experiment.

## Inputs

- Trade thesis
- Market context
- Strategy rules
- Risk limits
- Current daily loss status
- Body-state summary
- Prior similar trades

## Steps

1. Validate that thesis exists.
2. Validate that invalidation exists.
3. Check max risk per trade.
4. Check max daily loss.
5. Check whether body state suggests caution.
6. Require human approval for live execution.
7. Create or update a trading journal entry.

## Output Format

```yaml
allowed_mode: paper
human_approval_required: true
risk_status: ""
blocking_issues: []
warnings: []
journal_entry: ""
```

## Default

If any required field is missing, default to no live execution.
