#!/usr/bin/env bash
set -euo pipefail

DRY_RUN=false
REMOVE_LOCAL=false
FORCE=false

log() {
  printf '[opencode-angular-kit] %s\n' "$1"
}

run() {
  if [ "$DRY_RUN" = true ]; then
    printf 'DRY-RUN: %s\n' "$*"
  else
    "$@"
  fi
}

usage() {
  cat <<'EOF'
Usage: uninstall.sh [options]

Options:
  --local      Remove AGENTS.md from current directory too.
  --dry-run    Show actions without executing them.
  --force      Skip confirmation prompt.
  -h, --help   Show this help message.
EOF
}

while [ "$#" -gt 0 ]; do
  case "$1" in
    --local)
      REMOVE_LOCAL=true
      shift
      ;;
    --dry-run)
      DRY_RUN=true
      shift
      ;;
    --force)
      FORCE=true
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      log "Unknown argument: $1"
      usage
      exit 1
      ;;
  esac
done

CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
OPENCODE_DIR="$CONFIG_HOME/opencode"
AGENTS_DIR="$OPENCODE_DIR/agents"
SKILLS_DIR="$OPENCODE_DIR/skills"

if [ "$FORCE" = false ] && [ "$DRY_RUN" = false ]; then
  printf 'This will remove opencode-angular-kit files from %s. Continue? [y/N]: ' "$OPENCODE_DIR"
  read -r answer
  case "$answer" in
    y|Y|yes|YES)
      ;;
    *)
      log "Cancelled."
      exit 0
      ;;
  esac
fi

run rm -f "$OPENCODE_DIR/AGENTS.md"

for file in angular.md angular-component.md angular-service.md angular-debug.md; do
  run rm -f "$AGENTS_DIR/$file"
done

for file in angular-signals.md angular-standalone.md angular-testing.md angular-routing.md angular-forms.md; do
  run rm -f "$SKILLS_DIR/$file"
done

if [ "$REMOVE_LOCAL" = true ]; then
  run rm -f "./AGENTS.md"
fi

if [ "$DRY_RUN" = false ]; then
  rmdir "$AGENTS_DIR" 2>/dev/null || true
  rmdir "$SKILLS_DIR" 2>/dev/null || true
  rmdir "$OPENCODE_DIR" 2>/dev/null || true
fi

log "Uninstall completed."
