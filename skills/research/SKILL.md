---
description: >
  NeuralBeat research stage. Triggered by /neuralbeat:research. Runs the AI
  news research and story discovery workflow, scoring and curating the top
  stories of the day. Outputs stories.json. Use standalone or as Stage 1 of
  /neuralbeat:run-pipeline.
---

# /neuralbeat:research

Run the NeuralBeat Research skill (Skill 01).

## What this does

Searches for today's top AI news stories across 8 Tavily queries,
deduplicates, scores on 6 dimensions, enriches with hooks/angles/SEO,
and outputs a ranked `stories.json` ready for all downstream skills.

## Instructions

Read and execute the full NeuralBeat Research skill exactly as defined in
the installed skill `skill-01-neuralbeat-research`. Follow all phases:
Discovery → Deduplication → Diversity → Scoring → Enrichment → Output → Review.

Save output as `stories.json` in the current working directory.

After the human review checkpoint, if the user confirms, announce:
"stories.json saved. Run /neuralbeat:gap-finder to continue,
or /neuralbeat:run-pipeline to run the full pipeline."
