---
description: >
  NeuralBeat startup launchpad stage. Triggered by /neuralbeat:startup-launchpad.
  Synthesizes gap_report.json and competitor_radar.json into a concrete,
  prioritized startup action plan with a skip-level task list, founding
  decisions, week-by-week roadmap, and a shareable STARTUP_PLAN.md. Requires
  gap_report.json and competitor_radar.json or runs standalone. Outputs
  launchpad.json and STARTUP_PLAN.md. Use standalone or as Stage 4 of
  /neuralbeat:run-pipeline.
---

# /neuralbeat:startup-launchpad

Run the NeuralBeat Startup Launchpad skill.

## What this does

Takes gap_report.json + competitor_radar.json and produces a concrete
execution plan: founding decisions, ~35 tasks across 6 phases, an 8-week
week-by-week roadmap, kill criteria, and a shareable STARTUP_PLAN.md.

## Instructions

Read and execute the full `skill-neuralbeat-startup-launchpad` skill exactly
as defined. Follow all phases: Synthesis → Founding Decisions → Skip-Level
Task List → Critical Path → Week-by-Week Roadmap → Output → Review.

Inputs:
- `gap_report.json` from current directory
- `competitor_radar.json` from current directory
- `stories.json` from current directory (optional, for market timing)

If inputs are missing, ask the user to provide the product idea and
competitive context directly.

Save outputs as `launchpad.json` and `STARTUP_PLAN.md` in current directory.

After the human review checkpoint, if user confirms, announce:
"STARTUP_PLAN.md is ready. Share it with your co-founder or advisor.
Pipeline complete. All files saved to current directory."
