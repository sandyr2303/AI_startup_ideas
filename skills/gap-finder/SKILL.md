---
description: >
  NeuralBeat gap finder stage. Triggered by /neuralbeat:gap-finder. Mines
  Reddit, Twitter/X, Product Hunt, App Store reviews, and Hacker News for
  real user pain points, unmet needs, and product wishes. Requires
  stories.json from /neuralbeat:research or runs standalone. Outputs
  gap_report.json. Use standalone or as Stage 2 of /neuralbeat:run-pipeline.
---

# /neuralbeat:gap-finder

Run the NeuralBeat Gap Finder skill.

## What this does

Takes stories.json (or a user-provided topic) and mines real user signals
from community platforms to find pain gaps, wish gaps, friction gaps, and
audience gaps. Scores each on signal strength, urgency, buildability, and
monetizability. Produces product wishes ready for competitive analysis.

## Instructions

Read and execute the full `skill-neuralbeat-gap-finder` skill exactly as
defined. Follow all phases: Signal Collection → Clustering → Scoring →
Product Wish Extraction → Output → Review.

Input: `stories.json` from current directory (if present), else ask the user
for a topic.

Save output as `gap_report.json` in the current working directory.

After the human review checkpoint, if user confirms, announce:
"gap_report.json saved. Run /neuralbeat:competitor-radar to continue,
or /neuralbeat:run-pipeline to run the full pipeline."
