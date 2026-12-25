#!/usr/bin/env bash
# install-maily-cron.sh - Install or update the Maily cron entry for this workspace.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WORKSPACE="${JOBBY_MAILY_WORKSPACE:-$(cd "$SCRIPT_DIR/.." && pwd)}"
RUN_SCRIPT="$WORKSPACE/scripts/maily-cron.sh"
SCHEDULE="${JOBBY_MAILY_SCHEDULE:-0 9,17 * * 1-5}"
MARKER="# jobby-maily-cron"
CRON_LINE="$SCHEDULE cd \"$WORKSPACE\" && \"$RUN_SCRIPT\" >/dev/null 2>&1 $MARKER"

if [ ! -f "$RUN_SCRIPT" ]; then
    echo "Missing $RUN_SCRIPT" >&2
    exit 1
fi

if [ "${1:-}" = "--dry-run" ]; then
    echo "$CRON_LINE"
    exit 0
fi

if ! command -v crontab >/dev/null 2>&1; then
    echo "crontab is not installed. Add this line to your scheduler manually:" >&2
    echo "$CRON_LINE" >&2
    exit 1
fi

CURRENT="$(crontab -l 2>/dev/null || true)"
FILTERED="$(printf '%s\n' "$CURRENT" | grep -v "$MARKER" || true)"

if [ -n "$FILTERED" ]; then
    printf '%s\n%s\n' "$FILTERED" "$CRON_LINE" | crontab -
else
    printf '%s\n' "$CRON_LINE" | crontab -
fi

echo "Installed Maily cron entry:"
echo "  $CRON_LINE"
echo "Log file: ${JOBBY_MAILY_LOG:-${XDG_STATE_HOME:-$HOME/.local/state}/jobby/maily.log}"
echo "Limit to one schedule per workspace. Change it with JOBBY_MAILY_SCHEDULE."
