---
description: Execute a sized buy or sell with guardrails
argument-hint: buy|sell <TICKER> [<PCT_OF_EQUITY>]
---

Execute a trade for `$ARGUMENTS` subject to every guardrail in `memory/trading-strategy.md`.

Steps:
1. Parse side, ticker, and optional % of equity (default 5% for buys).
2. Verify market open via `scripts/alpaca.sh clock`. Abort if closed.
3. For a buy: confirm a thesis exists in `memory/research-log.md`, ≥ 3 buy signals hit, max 5% size, ≥ 10% cash reserve, ≤ 3 new positions this week, ≤ 12 total positions, no daily loss cap breach.
4. Compute qty from latest Alpaca quote and the sizing %.
5. Place the order via `scripts/alpaca.sh buy|sell`. On a buy, immediately attach a 10% trailing stop via `scripts/alpaca.sh trailing_stop`.
6. Append the fill to `memory/trade-log.md` with the thesis ref and update `memory/portfolio.md`.
7. Commit and push. Report the order IDs.
