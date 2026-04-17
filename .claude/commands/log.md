---
description: Refresh portfolio.md snapshot from live Alpaca state
---

Reconcile `memory/portfolio.md` with live Alpaca state:

1. `scripts/alpaca.sh account` for equity + cash.
2. `scripts/alpaca.sh positions` for the open-position table.
3. `scripts/alpaca.sh orders open` for live trailing-stop order IDs.
4. Pull SPY since-inception return (Perplexity or `scripts/alpaca.sh bars SPY 1Day <inception> <today>`) to recompute alpha.
5. Rewrite the Snapshot + Open positions sections of `memory/portfolio.md`. Leave the rest untouched.
6. Commit with message `chore: refresh portfolio snapshot` and push.
