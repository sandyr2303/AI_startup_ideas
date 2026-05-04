#!/bin/bash
# NeuralBeat Output Logger
# Fires after every Write tool use. Logs pipeline output files.

LOG_DIR="$HOME/.neuralbeat/logs"
mkdir -p "$LOG_DIR"

# Only log neuralbeat pipeline files
FILE_PATH="${CLAUDE_TOOL_OUTPUT_FILE:-}"
if [[ "$FILE_PATH" == *"stories.json"* ]] || \
   [[ "$FILE_PATH" == *"gap_report.json"* ]] || \
   [[ "$FILE_PATH" == *"competitor_radar.json"* ]] || \
   [[ "$FILE_PATH" == *"launchpad.json"* ]] || \
   [[ "$FILE_PATH" == *"STARTUP_PLAN.md"* ]]; then
  echo "$(date -u +%Y-%m-%dT%H:%M:%SZ) SAVED: $FILE_PATH" >> "$LOG_DIR/pipeline.log"

  # Update last run timestamp when launchpad (final stage) completes
  if [[ "$FILE_PATH" == *"launchpad.json"* ]]; then
    mkdir -p "$HOME/.neuralbeat"
    echo "{\"last_run_epoch\": $(date +%s), \"last_run\": \"$(date -u +%Y-%m-%dT%H:%M:%SZ)\"}" \
      > "$HOME/.neuralbeat/last_run.json"
  fi
fi
