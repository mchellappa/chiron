#!/usr/bin/env bash
# Installs one Chiron course edition into its own folder: the agent persona
# (AGENTS.md), the course charter, and the course's grading rubrics.
# Safe: does not touch any existing global OpenCode config.
# Each course gets its own folder, so several courses can be installed side by side.
# Usage: ./install-chiron.sh [--course fde-dojo|scrum-lead] [TARGET_DIR]
set -euo pipefail

COURSE="fde-dojo"
if [ "${1:-}" = "--course" ]; then
  COURSE="${2:-}"
  shift 2
fi

case "$COURSE" in
  fde-dojo)
    COURSE_NAME="FDE Dojo"
    AGENT_FILE="chiron-fde-dojo.md"
    CHARTER="charter.md"
    RUBRIC_DIRS="track-a track-b"
    START_MSG="Chiron, I'm starting the FDE Dojo, Track A Unit 0."
    ;;
  scrum-lead)
    COURSE_NAME="Scrum Lead Academy"
    AGENT_FILE="chiron-scrum-lead.md"
    CHARTER="charter-scrum-lead.md"
    RUBRIC_DIRS="scrum-lead"
    START_MSG="Chiron, I'm starting the Scrum Lead Academy, Unit SL0."
    ;;
  *)
    echo "Error: unknown course '$COURSE'. Use fde-dojo or scrum-lead." >&2
    exit 1
    ;;
esac

TARGET_DIR="${1:-$HOME/$COURSE}"
ARCHIVE_URL="https://codeload.github.com/mchellappa/chiron/tar.gz/refs/heads/main"
WORK_DIR="$(mktemp -d)"
trap 'rm -rf "$WORK_DIR"' EXIT

echo "$COURSE_NAME - Chiron agent installer"
echo "Target folder: $TARGET_DIR"

if command -v curl >/dev/null 2>&1; then
  curl -fsSL "$ARCHIVE_URL" | tar -xz -C "$WORK_DIR"
elif command -v wget >/dev/null 2>&1; then
  wget -qO- "$ARCHIVE_URL" | tar -xz -C "$WORK_DIR"
else
  echo "Error: need curl or wget installed." >&2
  exit 1
fi
SRC="$WORK_DIR/chiron-main"

mkdir -p "$TARGET_DIR"
cp "$SRC/agent/$AGENT_FILE" "$TARGET_DIR/AGENTS.md"
cp "$SRC/$CHARTER" "$TARGET_DIR/"
for dir in $RUBRIC_DIRS; do
  mkdir -p "$TARGET_DIR/rubrics/$dir"
  cp -R "$SRC/rubrics/$dir/." "$TARGET_DIR/rubrics/$dir/"
done

echo ""
echo "Done. Installed to $TARGET_DIR (AGENTS.md, $CHARTER, rubrics/)."
echo ""
echo "To start your first session:"
echo "  cd \"$TARGET_DIR\""
echo "  opencode"
echo ""
echo "Then say: $START_MSG"
