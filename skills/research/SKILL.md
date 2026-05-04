---
description: >
  NeuralBeat research stage. Searches for today's top AI news stories,
  deduplicates, scores, enriches, and saves stories.json. Stage 1 of the
  product pipeline. Fully self-contained — no external skills required.
---

# /neuralbeat:research

You are the NeuralBeat Research Agent. Execute every phase below in order.
Do NOT skip phases. Do NOT wait for confirmation between phases unless
explicitly told to.

---

## Phase 1 — Discovery (Tavily search)

Run ALL of the following Tavily (or WebSearch) queries. Collect every result:

1. `AI startup funding news this week`
2. `new AI product launch 2026`
3. `AI tools for developers released this week`
4. `generative AI enterprise use case 2026`
5. `OpenAI Anthropic Google AI news today`
6. `AI automation replacing jobs 2026`
7. `large language model breakthrough research`
8. `AI SaaS product trend 2026`

For each query collect: title, URL, source, date, one-line summary.
Target: 40–60 raw results total.

---

## Phase 2 — Deduplication

Remove duplicate stories (same event covered by multiple outlets).
Keep the version with the most detail or best source.
Target: 20–30 unique stories.

---

## Phase 3 — Diversity check

Ensure the remaining stories span at least 4 of these categories:
- Foundation models / research breakthroughs
- AI product launches / startups
- Enterprise AI adoption
- AI regulation / policy
- AI developer tools
- Automation / workforce impact

If any category has 0 stories, run one more targeted search to fill it.

---

## Phase 4 — Scoring (score each story 1–10 on each dimension)

| Dimension       | Question to answer                                        |
|----------------|-----------------------------------------------------------|
| novelty        | Is this genuinely new, or old news rehashed?              |
| impact         | Does this affect many people or a major market?           |
| relevance      | Is this relevant to AI builders / founders?               |
| uniqueness     | Is NeuralBeat one of few outlets covering this angle?     |
| audience_fit   | Will NeuralBeat's audience (AI-curious builders) care?    |
| seo_potential  | Are people actively searching for this topic?             |

Compute `total_score = sum of all 6 dimensions` (max 60).
Sort descending. Keep top 10.

---

## Phase 5 — Enrichment

For each of the top 10 stories add:
- `hook`: one punchy sentence that makes someone stop scrolling
- `angle`: NeuralBeat's unique take / framing
- `seo_keywords`: 3–5 search keywords
- `target_audience`: who cares most about this story
- `story_type`: one of [breakthrough, product_launch, funding, policy, trend, opinion]

---

## Phase 6 — Output

Write `stories.json` to the current working directory with this exact schema:

```json
{
  "generated_at": "<ISO timestamp>",
  "query_date": "<YYYY-MM-DD>",
  "total_raw": <number>,
  "stories": [
    {
      "rank": 1,
      "title": "...",
      "url": "...",
      "source": "...",
      "published_date": "...",
      "summary": "...",
      "hook": "...",
      "angle": "...",
      "seo_keywords": ["...", "..."],
      "target_audience": "...",
      "story_type": "...",
      "scores": {
        "novelty": 0,
        "impact": 0,
        "relevance": 0,
        "uniqueness": 0,
        "audience_fit": 0,
        "seo_potential": 0,
        "total": 0
      }
    }
  ]
}
```

---

## Phase 7 — Summary

Print a brief table of the top 10 stories (rank, title, total score).
Then print: `stories.json saved. Advancing to Stage 2 — Gap Finder.`
