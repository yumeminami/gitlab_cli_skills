#!/usr/bin/env bash
# install.sh — Install glab CLI Skills for Claude Code
#
# Usage:
#   ./install.sh               # install all skills
#   ./install.sh --dry-run     # preview without copying
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_SRC="$REPO_DIR/skills"
DEST="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"

# ── helpers ───────────────────────────────────────────────────────────────────
info()    { printf '\033[0;34m[info]\033[0m  %s\n' "$*"; }
success() { printf '\033[0;32m[ ok ]\033[0m  %s\n' "$*"; }
warn()    { printf '\033[0;33m[warn]\033[0m  %s\n' "$*"; }
skip()    { printf '\033[0;90m[skip]\033[0m  %s\n' "$*"; }
error()   { printf '\033[0;31m[err ]\033[0m  %s\n' "$*" >&2; exit 1; }

# ── args ──────────────────────────────────────────────────────────────────────
DRY_RUN=false
for arg in "$@"; do
  case "$arg" in
    --dry-run) DRY_RUN=true ;;
    -h|--help) grep '^#' "$0" | sed 's/^# \?//'; exit 0 ;;
    *) error "Unknown argument: $arg" ;;
  esac
done

# ── checks ────────────────────────────────────────────────────────────────────
[[ -d "$SKILLS_SRC" ]] || error "skills/ directory not found: $SKILLS_SRC"

if ! command -v glab &>/dev/null; then
  warn "glab not found in PATH — install from https://gitlab.com/gitlab-org/cli"
fi

$DRY_RUN && warn "Dry-run mode — nothing will be written."
echo ""
info "Destination: $DEST"
echo ""

# ── install ───────────────────────────────────────────────────────────────────
installed=0; updated=0; skipped=0

for skill_dir in "$SKILLS_SRC"/glab-*/; do
  name="$(basename "$skill_dir")"
  target="$DEST/$name"

  if $DRY_RUN; then
    info "  $name → $target"
    continue
  fi

  mkdir -p "$DEST"

  if [[ -d "$target" ]] && diff -rq "$skill_dir" "$target" &>/dev/null; then
    skip "  $name"
    skipped=$((skipped + 1))
  elif [[ -d "$target" ]]; then
    cp -r "$skill_dir" "$DEST/"
    success "  $name  (updated)"
    updated=$((updated + 1))
  else
    cp -r "$skill_dir" "$DEST/"
    success "  $name  (installed)"
    installed=$((installed + 1))
  fi
done

# ── summary ───────────────────────────────────────────────────────────────────
if ! $DRY_RUN; then
  echo ""
  printf '  installed : %d\n' $installed
  printf '  updated   : %d\n' $updated
  printf '  skipped   : %d\n' $skipped
  echo ""
  info "Run /reload-plugins in Claude Code to activate."
fi
