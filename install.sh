#!/usr/bin/env bash
set -euo pipefail

VERSION="1.0.0"
DEFAULT_REPO="Gudiii05/opencode-angular-kit"
REPO="${OPENCODE_ANGULAR_KIT_REPO:-$DEFAULT_REPO}"
BRANCH="${OPENCODE_ANGULAR_KIT_BRANCH:-main}"
DRY_RUN=false
INSTALL_LOCAL=false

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
Usage: install.sh [options]

Options:
  --local              Copy AGENTS.md into the current directory.
  --dry-run            Show actions without executing them.
  --repo OWNER/REPO    GitHub repository to download from.
  --branch BRANCH      Git branch to download from (default: main).
  -h, --help           Show this help message.

Environment variables:
  OPENCODE_ANGULAR_KIT_REPO
  OPENCODE_ANGULAR_KIT_BRANCH
EOF
}

while [ "$#" -gt 0 ]; do
  case "$1" in
    --local)
      INSTALL_LOCAL=true
      shift
      ;;
    --dry-run)
      DRY_RUN=true
      shift
      ;;
    --repo)
      if [ "$#" -lt 2 ]; then
        log "Missing value for --repo"
        exit 1
      fi
      REPO="$2"
      shift 2
      ;;
    --branch)
      if [ "$#" -lt 2 ]; then
        log "Missing value for --branch"
        exit 1
      fi
      BRANCH="$2"
      shift 2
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

OS="unsupported"
case "$(uname -s)" in
  Darwin)
    OS="macos"
    ;;
  Linux)
    if grep -qi microsoft /proc/version 2>/dev/null || uname -r | grep -qi microsoft; then
      OS="wsl"
    else
      OS="linux"
    fi
    ;;
esac

if [ "$OS" = "unsupported" ]; then
  log "Unsupported OS. This installer supports macOS, Linux, and Windows WSL2."
  exit 1
fi

if ! command -v curl >/dev/null 2>&1 && [ "$DRY_RUN" = false ]; then
  log "curl is required but not installed."
  exit 1
fi

CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
OPENCODE_DIR="$CONFIG_HOME/opencode"
AGENTS_DIR="$OPENCODE_DIR/agents"
SKILLS_DIR="$OPENCODE_DIR/skills"
BASE_URL="https://raw.githubusercontent.com/${REPO}/${BRANCH}"
TMP_DIR="$(mktemp -d)"

cleanup() {
  if [ -d "$TMP_DIR" ] && [ "$DRY_RUN" = false ]; then
    rm -rf "$TMP_DIR"
  fi
}
trap cleanup EXIT

download_to() {
  local remote_path="$1"
  local target_path="$2"
  local url="${BASE_URL}/${remote_path}"

  if [ "$DRY_RUN" = true ]; then
    printf 'DRY-RUN: curl -fsSL %s -o %s\n' "$url" "$target_path"
  else
    curl -fsSL "$url" -o "$target_path"
  fi
}

log "Installer version: $VERSION"
log "Detected environment: $OS"
log "Source repository: $REPO ($BRANCH)"

run mkdir -p "$OPENCODE_DIR" "$AGENTS_DIR" "$SKILLS_DIR"

download_to "AGENTS.md" "$OPENCODE_DIR/AGENTS.md"

for file in angular.md angular-component.md angular-service.md angular-debug.md; do
  download_to "agents/$file" "$AGENTS_DIR/$file"
done

for file in angular-signals.md angular-standalone.md angular-testing.md angular-routing.md angular-forms.md; do
  download_to "skills/$file" "$SKILLS_DIR/$file"
done

if [ "$INSTALL_LOCAL" = true ]; then
  run cp "$OPENCODE_DIR/AGENTS.md" "./AGENTS.md"
  log "Copied AGENTS.md to current directory."
fi

log "Installation completed successfully."
printf '\nNext steps:\n'
printf '1) Use @angular for general Angular tasks.\n'
printf '2) Use @angular-component, @angular-service, or @angular-debug for focused work.\n'
printf '3) Keep project-specific overrides in local AGENTS.md.\n'
