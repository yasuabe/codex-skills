#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEST_ROOT="${CODEX_HOME:-$HOME/.codex}/skills"

TARGET_SKILL=""
DRY_RUN=0
FORCE=0

usage() {
  cat <<'EOF'
Usage:
  bash install.sh [--skill <name>] [--dry-run] [--force]

Options:
  --skill <name>  Install only the specified skill directory
  --dry-run       Show actions without copying files
  --force         Replace destination directory if it already exists
  -h, --help      Show this help
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --skill)
      [[ $# -ge 2 ]] || { echo "Missing value for --skill" >&2; exit 1; }
      TARGET_SKILL="$2"
      shift 2
      ;;
    --dry-run)
      DRY_RUN=1
      shift
      ;;
    --force)
      FORCE=1
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown argument: $1" >&2
      usage >&2
      exit 1
      ;;
  esac
done

if [[ $DRY_RUN -eq 0 ]]; then
  mkdir -p "$DEST_ROOT"
fi

installed=0
found=0

for dir in "$ROOT_DIR"/*; do
  [[ -d "$dir" ]] || continue
  skill_name="$(basename "$dir")"
  [[ -n "$TARGET_SKILL" && "$skill_name" != "$TARGET_SKILL" ]] && continue
  [[ -f "$dir/SKILL.md" ]] || continue

  found=1
  dest="$DEST_ROOT/$skill_name"

  if [[ -d "$dest" && $FORCE -eq 0 ]]; then
    echo "Skip $skill_name: destination exists ($dest). Use --force to replace."
    continue
  fi

  if [[ $DRY_RUN -eq 1 ]]; then
    echo "[dry-run] Install $skill_name -> $dest"
    installed=$((installed + 1))
    continue
  fi

  if [[ -d "$dest" ]]; then
    rm -rf "$dest"
  fi

  mkdir -p "$dest"
  cp -R "$dir"/. "$dest"/
  echo "Installed $skill_name -> $dest"
  installed=$((installed + 1))
done

if [[ -n "$TARGET_SKILL" && $found -eq 0 ]]; then
  echo "Skill not found: $TARGET_SKILL" >&2
  exit 1
fi

if [[ $installed -eq 0 ]]; then
  echo "No skills were installed."
else
  echo "Done. Restart Codex to pick up installed skills."
fi
