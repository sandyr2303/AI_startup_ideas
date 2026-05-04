# NeuralBeat Plugin for Claude Code

Full pipeline orchestration for NeuralBeat — AI news research, market gap
analysis, competitive intelligence, and startup planning — all from a single
slash command.

---

## Installation

```bash
# Install from local directory (development)
claude plugin add ./neuralbeat-plugin

# After installing, reload plugins
/reload-plugins
```

---

## Slash Commands

| Command | What it does |
|---|---|
| `/neuralbeat:run-pipeline` | Run the full product pipeline (default) |
| `/neuralbeat:run-pipeline --content` | Run the content pipeline (research → publish) |
| `/neuralbeat:run-pipeline --product` | Run the product pipeline (research → startup plan) |
| `/neuralbeat:run-pipeline --full` | Run both pipelines sequentially |
| `/neuralbeat:research` | Run research only → stories.json |
| `/neuralbeat:gap-finder` | Run gap analysis → gap_report.json |
| `/neuralbeat:competitor-radar` | Run competitive analysis → competitor_radar.json |
| `/neuralbeat:startup-launchpad` | Run startup plan → STARTUP_PLAN.md |
| `/neuralbeat:schedule --daily` | Set daily pipeline reminder |
| `/neuralbeat:schedule --weekdays` | Set Mon–Fri reminder |
| `/neuralbeat:schedule --weekly` | Set weekly reminder |
| `/neuralbeat:schedule --disable` | Turn off reminders |
| `/neuralbeat:schedule --status` | Show current schedule |

---

## Pipeline Flow

### Product Pipeline (default)
```
/neuralbeat:run-pipeline --product

Stage 1: Research          →  stories.json
Stage 2: Gap Finder        →  gap_report.json
Stage 3: Competitor Radar  →  competitor_radar.json
Stage 4: Startup Launchpad →  launchpad.json + STARTUP_PLAN.md
```

### Content Pipeline
```
/neuralbeat:run-pipeline --content

Stage 1: Research       →  stories.json
Stage 2: Script Writer  →  script.md
Stage 3: Article Writer →  article.md
Stage 4: SEO & Metadata →  metadata_pack.md
Stage 5: Publisher      →  social_kit.md
```

---

## Scheduling

### Session-start reminders (local)
```bash
/neuralbeat:schedule --daily --pipeline product
```
Every time you open Claude Code, if a run is due, you'll see a reminder.

### Fully automated cloud runs (runs without your machine)
1. Go to https://claude.ai/code/routines
2. Create a routine with prompt:
   `Run /neuralbeat:run-pipeline --product`
3. Set schedule: Daily at your preferred time
4. Add Tavily MCP connector
5. Done — runs on Anthropic cloud on schedule

---

## Output Files

All outputs are saved to your current working directory:

| File | Stage | Contents |
|---|---|---|
| `stories.json` | Research | Ranked AI news stories with scores, hooks, angles |
| `gap_report.json` | Gap Finder | Consumer pain gaps with product wishes |
| `competitor_radar.json` | Competitor Radar | Market map, white spaces, positioning |
| `launchpad.json` | Startup Launchpad | Full task list, critical path, roadmap |
| `STARTUP_PLAN.md` | Startup Launchpad | Shareable startup plan document |
| `neuralbeat_pipeline_state.json` | Orchestrator | Live pipeline progress tracker |

---

## Requirements

- Claude Code v2.1.72+
- Tavily MCP connected (for web search in research and gap stages)
- NeuralBeat skills installed:
  - skill-01-neuralbeat-research
  - skill-neuralbeat-gap-finder
  - skill-neuralbeat-competitor-radar
  - skill-neuralbeat-startup-launchpad

---

## Pipeline Tips

- Each stage pauses for your review — say **"go"** to advance
- Say **"skip"** to skip a stage
- Say **"stop"** to halt and save state
- Run stages individually if you want to iterate on just one
- `neuralbeat_pipeline_state.json` shows live progress at any time
