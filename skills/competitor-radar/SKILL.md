---
description: >
  NeuralBeat competitor radar stage. Triggered by /neuralbeat:competitor-radar.
  Maps the competitive landscape for product ideas found in gap_report.json,
  profiles competitors, identifies white space, and produces positioning
  statements and a build/avoid verdict. Requires gap_report.json or runs
  standalone with a product idea. Outputs competitor_radar.json. Use standalone
  or as Stage 3 of /neuralbeat:run-pipeline.
---

# /neuralbeat:competitor-radar

Run the NeuralBeat Competitor Radar skill.

## What this does

Takes gap_report.json product wishes (or a user-provided product idea) and
maps the full competitive landscape. Profiles up to 6 competitors, builds a
feature matrix, identifies white spaces, assesses defensibility, and
produces a go/avoid verdict with positioning statements.

## Instructions

Read and execute the full `skill-neuralbeat-competitor-radar` skill exactly
as defined. Follow all phases: Landscape Discovery → Competitor Profiling →
Landscape Mapping → White Space → Defensibility → Output → Review.

Input: `gap_report.json` from current directory (if present), else ask the
user for a product idea or category.

Save output as `competitor_radar.json` in the current working directory.

After the human review checkpoint, if user confirms, announce:
"competitor_radar.json saved. Run /neuralbeat:startup-launchpad to continue,
or /neuralbeat:run-pipeline to run the full pipeline."
