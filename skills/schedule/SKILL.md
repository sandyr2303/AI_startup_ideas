---
description: >
  NeuralBeat schedule manager. Triggered by /neuralbeat:schedule. Configure
  when the pipeline runs automatically. Supports --daily, --weekdays, --weekly,
  --disable, and --status flags. Schedule config is saved to
  ~/.neuralbeat/schedule.json and checked on every Claude Code session start.
  For cloud-based scheduling that runs without your machine, use
  /neuralbeat:routine to set up a Claude Code Routine.
---

# /neuralbeat:schedule

Configure when the NeuralBeat pipeline runs automatically.

## Usage

```
/neuralbeat:schedule --daily              → remind to run every day
/neuralbeat:schedule --weekdays           → remind Mon–Fri only
/neuralbeat:schedule --weekly             → remind once per week
/neuralbeat:schedule --disable            → turn off reminders
/neuralbeat:schedule --status             → show current schedule config
/neuralbeat:schedule --pipeline product   → set which pipeline to run (default: product)
/neuralbeat:schedule --pipeline content   → schedule the content pipeline instead
/neuralbeat:schedule --pipeline full      → schedule the full pipeline
```

## What to do when this command is invoked

1. Parse the flag(s) provided
2. Read current config from `~/.neuralbeat/schedule.json` if it exists
3. Apply the change
4. Write the updated config to `~/.neuralbeat/schedule.json`
5. Show confirmation

## Schedule config format

```json
{
  "enabled": true,
  "schedule": "daily | weekdays | weekly | manual",
  "pipeline": "product | content | full",
  "created_at": "ISO timestamp",
  "updated_at": "ISO timestamp"
}
```

## How scheduling works

- On every Claude Code `SessionStart`, the `check-schedule.sh` hook runs
- It checks if a run is due based on `schedule` and the last run timestamp
- If due, it prints a reminder in the terminal prompting you to run the pipeline
- It does NOT auto-run the pipeline — it reminds you so you stay in control
- The last run time is updated automatically when `launchpad.json` is written

## For fully automated (unattended) runs — Claude Code Routines

For runs that happen automatically without opening Claude Code:

1. Go to claude.ai/code/routines
2. Create a new routine with this prompt:
   `Run /neuralbeat:run-pipeline --product and save all outputs to the project directory`
3. Set trigger: Schedule → Daily at [your preferred time] (minimum 1 hour interval)
4. Add your repository if outputs should be committed
5. Add Tavily MCP connector for web search access

This runs on Anthropic cloud infrastructure even when your machine is off.

## Confirmation output format

```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
✅ NEURALBEAT SCHEDULE UPDATED
   Schedule:  [daily | weekdays | weekly | disabled]
   Pipeline:  [product | content | full]
   Status:    [enabled | disabled]

   You'll see a reminder at session start when a run is due.
   Last run:  [timestamp or "never"]

   For automated cloud runs: claude.ai/code/routines
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```
