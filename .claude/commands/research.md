---
description: Perplexity-driven catalyst + thesis dive on a ticker
argument-hint: <TICKER>
---

Run a fundamentals research pass on `$ARGUMENTS`:

1. Call `scripts/perplexity.sh "Latest earnings, guidance, and analyst actions for $ARGUMENTS in the last 30 days. Include forward P/E vs 5-year median, insider Form 4 activity, and upcoming catalysts."` and capture citations.
2. Evaluate against the 6 buy signals in `memory/trading-strategy.md`. State how many are hit and which.
3. Draft a thesis entry in the `memory/research-log.md` template with a kill-switch.
4. Do not place a trade. Output the thesis and the count of buy signals hit.
