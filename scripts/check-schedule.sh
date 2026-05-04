#!/bin/bash
# NeuralBeat Schedule Checker
# Runs on SessionStart. Checks if a scheduled pipeline run is due.
# Schedule config lives in ~/.neuralbeat/schedule.json

SCHEDULE_FILE="$HOME/.neuralbeat/schedule.json"
STATE_FILE="$HOME/.neuralbeat/last_run.json"

# If no schedule configured, exit silently
if [ ! -f "$SCHEDULE_FILE" ]; then
  exit 0
fi

# Read schedule config
PIPELINE=$(jq -r '.pipeline // "product"' "$SCHEDULE_FILE" 2>/dev/null)
SCHEDULE=$(jq -r '.schedule // "daily"' "$SCHEDULE_FILE" 2>/dev/null)
ENABLED=$(jq -r '.enabled // true' "$SCHEDULE_FILE" 2>/dev/null)

if [ "$ENABLED" != "true" ]; then
  exit 0
fi

# Read last run time
LAST_RUN=0
if [ -f "$STATE_FILE" ]; then
  LAST_RUN=$(jq -r '.last_run_epoch // 0' "$STATE_FILE" 2>/dev/null)
fi

NOW=$(date +%s)
ELAPSED=$((NOW - LAST_RUN))

# Determine if run is due based on schedule
DUE=false
case "$SCHEDULE" in
  "daily")
    # Due if more than 23 hours have passed
    if [ "$ELAPSED" -gt 82800 ]; then DUE=true; fi
    ;;
  "weekdays")
    DAY=$(date +%u)  # 1=Mon, 7=Sun
    if [ "$ELAPSED" -gt 82800 ] && [ "$DAY" -le 5 ]; then DUE=true; fi
    ;;
  "weekly")
    if [ "$ELAPSED" -gt 604800 ]; then DUE=true; fi
    ;;
  "manual")
    exit 0
    ;;
esac

if [ "$DUE" = "true" ]; then
  echo ""
  echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  echo "⏰ NEURALBEAT SCHEDULED RUN DUE"
  echo "   Pipeline: $PIPELINE"
  echo "   Schedule: $SCHEDULE"
  echo "   Last run: $(date -r $LAST_RUN '+%Y-%m-%d %H:%M' 2>/dev/null || echo 'never')"
  echo ""
  echo "   Run /neuralbeat:run-pipeline --$PIPELINE to start."
  echo "   Or set schedule to manual: /neuralbeat:schedule --disable"
  echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  echo ""
fi
