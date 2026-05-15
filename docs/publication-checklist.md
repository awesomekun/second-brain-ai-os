# Publication Checklist

Use this checklist before pushing the repository to GitHub.

## Repository Boundary

- This repository is separate from the private second brain.
- No private vault is copied into this repository.
- No symlink points to private notes, health data, or trading data.
- `.env` is ignored.
- Only `.env.example` is committed.

## Content Safety

- All examples use fake data.
- No real WHOOP exports are included.
- No real trading logs are included.
- No brokerage credentials are included.
- No private calendar, email, or journal data is included.
- No local private paths are included.

## Scan Commands

Run from the repository root:

```bash
rg -n '\bsk-[A-Za-z0-9]{20,}|ghp_[A-Za-z0-9]{20,}|xox[baprs]-|[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}|/Users/' .
```

Also search for broad sensitive terms:

```bash
rg -n 'token|secret|password|credential|private|broker|whoop|account' .
```

Broad matches are expected in docs and `.env.example`; inspect them manually.

## GitHub Setup

Suggested settings:

- Public repository only after the checklist passes.
- Require pull request review if other people contribute.
- Enable secret scanning if available.
- Add a clear disclaimer for trading and health workflows.
- Keep issues focused on templates, docs, and safe mock integrations.

## First Release

For `v0.1`, include:

- README
- Chinese README
- Architecture doc
- Security doc
- Templates
- Agent instructions
- Workflow specs
- Fake data examples
- License
