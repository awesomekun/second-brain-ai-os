# WHOOP Integration

## Purpose

WHOOP data gives the system a simple body-state signal for planning work, recovery, and risk.

This template does not include a real WHOOP connector. It defines the data shape and workflows that a connector can feed.

## Suggested Data Shape

```json
{
  "date": "2026-01-15",
  "sleep_performance": 91,
  "recovery_score": 82,
  "strain": 12.4,
  "resting_heart_rate": 48,
  "hrv": 72,
  "stress_minutes": 38,
  "notes": "Mock data for documentation only."
}
```

## How To Use The Data

### Daily Planning

- High recovery: schedule deep coding, strategy research, and hard decisions.
- Medium recovery: keep a balanced schedule.
- Low recovery: favor maintenance, review, documentation, and low-risk work.

### Trading Risk

- Low recovery or poor sleep should increase caution.
- High stress should require stricter review before trade execution.
- Body-state data should never be the only reason for a trading decision.

### Weekly Review

Look for patterns:

- Which work blocks correlate with better output?
- Which days created bad decisions?
- Did poor sleep increase trading mistakes?
- Did high strain reduce coding quality?

## Privacy Rules

- Store raw WHOOP data in a private location.
- Publish only fake data.
- Avoid combining real health data with calendar exports in public repos.
- Do not expose OAuth credentials.
