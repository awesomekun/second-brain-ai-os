# Security and Privacy

This repository should be safe to publish. It must not contain private second brain content, health data, trading account data, credentials, or personal logs.

## Never Commit

- API keys
- OAuth tokens
- WHOOP access tokens
- Brokerage credentials
- Real trading account data
- Private health records
- Private calendar exports
- Personal journal entries
- Private email exports
- Real second brain vault contents
- Local machine paths that reveal sensitive structure

## Use Fake Data

All public examples should use fake data in `examples/fake-data/`.

Good:

```json
{
  "date": "2026-01-15",
  "recovery_score": 82,
  "sleep_performance": 91
}
```

Bad:

```json
{
  "access_token": "real-token",
  "user_identifier": "real-private-identifier"
}
```

## Environment Variables

Use `.env.example` to document required configuration. Keep real `.env` files out of Git.

Recommended pattern:

```text
WHOOP_CLIENT_ID=replace_me
WHOOP_CLIENT_SECRET=replace_me
BROKER_API_KEY=replace_me
OPENAI_API_KEY=replace_me
```

## Human Approval Required

Require explicit human approval for:

- Live trading
- Sending emails or messages
- Deleting files
- Deploying code
- Publishing public content
- Changing credentials
- Moving money
- Updating production systems

## Trading Safety

The trading agent should default to research and paper trading.

Minimum controls:

- No live execution without approval
- Maximum risk per trade
- Maximum daily loss
- Kill switch
- Required thesis and invalidation
- Required trade journal entry
- Required post-trade review

## Health Data Safety

WHOOP data should be used as personal planning context only. It should not be treated as medical diagnosis.

Do not publish:

- Raw health exports
- Exact sleep and recovery history
- Personal health notes
- Correlated calendar and health logs

## Pre-Publish Checklist

Before pushing this repository publicly:

- Run a secret scan.
- Search for `token`, `secret`, `password`, `api_key`, and `private`.
- Confirm all example data is fake.
- Confirm `.env` is ignored.
- Confirm no private second brain folder is copied or symlinked.
- Confirm no real trading or health logs are included.
