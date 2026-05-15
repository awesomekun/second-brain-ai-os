#!/usr/bin/env bash
set -eu

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
LOCAL_DIR="$ROOT_DIR/local"
PRIVATE_BRAIN_DIR="$LOCAL_DIR/second-brain"

info() {
  printf '%s\n' "$1"
}

check_command() {
  if command -v "$1" >/dev/null 2>&1; then
    printf '  OK   %s\n' "$1"
  else
    printf '  MISS %s\n' "$1"
  fi
}

info "Second Brain AI OS bootstrap"
info ""
info "Repository: $ROOT_DIR"
info ""

info "Checking useful local tools:"
check_command git
check_command bash
check_command rg
check_command gh
info ""

if [ ! -f "$ROOT_DIR/.env" ]; then
  cp "$ROOT_DIR/.env.example" "$ROOT_DIR/.env"
  info "Created .env from .env.example"
else
  info ".env already exists; left it unchanged"
fi

mkdir -p "$PRIVATE_BRAIN_DIR"/daily
mkdir -p "$PRIVATE_BRAIN_DIR"/projects
mkdir -p "$PRIVATE_BRAIN_DIR"/decisions
mkdir -p "$PRIVATE_BRAIN_DIR"/health
mkdir -p "$PRIVATE_BRAIN_DIR"/trading
mkdir -p "$PRIVATE_BRAIN_DIR"/tasks
mkdir -p "$PRIVATE_BRAIN_DIR"/agent-logs
mkdir -p "$PRIVATE_BRAIN_DIR"/approval-queue
mkdir -p "$PRIVATE_BRAIN_DIR"/templates

cp "$ROOT_DIR"/templates/*.md "$PRIVATE_BRAIN_DIR"/templates/

info "Created local sandbox second brain:"
info "  $PRIVATE_BRAIN_DIR"
info ""
info "Copied templates into:"
info "  $PRIVATE_BRAIN_DIR/templates"
info ""
info "Next steps:"
info "  1. Edit .env with private local paths and API credentials."
info "  2. Open local/second-brain/templates/daily-note.md and create today's note."
info "  3. Read docs/setup.md for optional Codex, Claude Code, OpenClaw, WHOOP, and trading setup."
info ""
info "Safety note:"
info "  local/ and .env are ignored by Git. Do not commit real health, trading, or private second brain data."
