#!/usr/bin/env bash
# maily-cron.sh - Run Maily to check email and update applications.json.
# Works from cron with any AI CLI via JOBBY_MAILY_CLI or JOBBY_MAILY_CMD.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_FILE="${JOBBY_MAILY_CONFIG:-$HOME/.config/jobby/maily.env}"

if [ -f "$CONFIG_FILE" ]; then
    # shellcheck disable=SC1090
    . "$CONFIG_FILE"
fi

WORKSPACE="${JOBBY_MAILY_WORKSPACE:-$(cd "$SCRIPT_DIR/.." && pwd)}"
STATE_DIR="${XDG_STATE_HOME:-$HOME/.local/state}/jobby"
LOG_FILE="${JOBBY_MAILY_LOG:-$STATE_DIR/maily.log}"
LOCK_FILE="${JOBBY_MAILY_LOCK:-$STATE_DIR/maily.lock}"

# Cron has a small PATH. Add common CLI install locations.
export PATH="${JOBBY_MAILY_PATH:-$HOME/.opencode/bin:$HOME/.local/bin:$HOME/.npm-global/bin:$HOME/.cargo/bin:$HOME/.nvm/versions/node/current/bin:/usr/local/bin:/usr/bin:/bin:$PATH}"

DRY_RUN=0
if [ "${1:-}" = "--dry-run" ]; then
    DRY_RUN=1
fi

cd "$WORKSPACE"

PROMPT='Act as Maily. Read AGENTS.md and .opencode/skills/inbox-watcher/SKILL.md, then scan connected email for new job application updates (confirmations, OAs, interview invites, rejections, recruiter replies). Update applications.json with statuses and deadlines. Keep the reply short and only flag action items that need attention. Do not save passwords, codes, or full email bodies.'

CLI="${JOBBY_MAILY_CLI:-}"
if [ -n "${JOBBY_MAILY_CMD:-}" ]; then
    MODE="custom"
elif [ -n "$CLI" ]; then
    MODE="$CLI"
elif command -v opencode >/dev/null 2>&1; then
    MODE="opencode"
elif command -v claude >/dev/null 2>&1; then
    MODE="claude"
elif command -v codex >/dev/null 2>&1; then
    MODE="codex"
elif command -v gemini >/dev/null 2>&1; then
    MODE="gemini"
elif command -v kiro-cli >/dev/null 2>&1; then
    MODE="kiro"
else
    echo "No supported CLI found. Set JOBBY_MAILY_CMD in $CONFIG_FILE." >&2
    exit 1
fi

if [ "$DRY_RUN" = "1" ]; then
    echo "workspace=$WORKSPACE"
    echo "mode=$MODE"
    echo "log=$LOG_FILE"
    echo "config=$CONFIG_FILE"
    exit 0
fi

mkdir -p "$(dirname "$LOG_FILE")" "$(dirname "$LOCK_FILE")"
chmod 700 "$(dirname "$LOG_FILE")" 2>/dev/null || true

log_line() {
    printf '%s %s\n' "$(date '+%Y-%m-%d %H:%M:%S')" "$1" >> "$LOG_FILE"
}

# Prevent overlapping cron runs.
if command -v flock >/dev/null 2>&1; then
    exec 9>"$LOCK_FILE"
    if ! flock -n 9; then
        log_line "previous Maily run still active; skipping"
        exit 0
    fi
else
    LOCK_DIR="${LOCK_FILE}.d"
    if ! mkdir "$LOCK_DIR" 2>/dev/null; then
        log_line "previous Maily run still active; skipping"
        exit 0
    fi
    trap 'rmdir "$LOCK_DIR" 2>/dev/null || true' EXIT
fi

{
    echo "=== Maily run $(date '+%Y-%m-%d %H:%M:%S') (mode=$MODE) ==="
    case "$MODE" in
        opencode)
            opencode run --agent maily --auto --title "Maily cron check" "$PROMPT"
            ;;
        claude)
            claude -p "$PROMPT"
            ;;
        codex)
            codex exec "$PROMPT"
            ;;
        gemini)
            gemini -p "$PROMPT"
            ;;
        kiro)
            kiro-cli chat --agent maily --no-interactive --trust-all-tools "$PROMPT"
            ;;
        custom)
            JOBBY_MAILY_PROMPT="$PROMPT" bash -lc "$JOBBY_MAILY_CMD"
            ;;
        *)
            echo "Unknown JOBBY_MAILY_CLI: $MODE" >&2
            exit 1
            ;;
    esac
} >> "$LOG_FILE" 2>&1

chmod 600 "$LOG_FILE" 2>/dev/null || true
