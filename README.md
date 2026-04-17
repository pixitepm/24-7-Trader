# 24-7-Trader

A 24/7 AI trading agent ("Bull") built on Claude Code routines + Opus 4.7. Runs on a weekday cron against the Alpaca API, researches via Perplexity, and posts end-of-day summaries to ClickUp. Target: beat the S&P 500 with a fundamentals-driven swing strategy.

## Architecture

```
CLAUDE.md              # Bull's personality, rules, guardrails
memory/                # Persistent state — read first, write last
  trading-strategy.md
  portfolio.md
  trade-log.md
  research-log.md
  weekly-review.md
  key-learnings.md
routines/              # One prompt per cron trigger
  pre-market.md        # 06:00 CT Mon–Fri
  market-open.md       # 08:30 CT Mon–Fri
  midday.md            # 12:00 CT Mon–Fri
  market-close.md      # 15:00 CT Mon–Fri
  weekly-review.md     # 16:00 CT Fri
scripts/               # Thin shell wrappers around APIs
  alpaca.sh
  perplexity.sh
  clickup.sh
.claude/commands/      # Slash commands Bull invokes inside a routine
```

## Routine setup (Claude Desktop → Routines → New → Remote)

1. Create a cloud environment named `trading` with full network access.
2. Add env vars: `ALPACA_API_KEY`, `ALPACA_SECRET_KEY`, `ALPACA_BASE_URL`, `PERPLEXITY_API_KEY`, `CLICKUP_API_TOKEN`, `CLICKUP_LIST_ID`.
3. Point the routine at this repo, model = `claude-opus-4-7`, environment = `trading`.
4. Paste the contents of the matching file in `routines/` as the prompt.
5. Under **Permissions**, enable *Allow unrestricted branch pushes* so Bull can push memory updates back to `main`.
6. Paper-trade first. Flip `mode: live` in `memory/trading-strategy.md` only when you're satisfied.

## Cron schedule (America/Chicago)

| Routine        | Cron          | Purpose                                     |
|----------------|---------------|---------------------------------------------|
| pre-market     | `0 6 * * 1-5` | Research, catalysts, draft trade ideas      |
| market-open    | `30 8 * * 1-5`| Execute planned trades, set trailing stops  |
| midday         | `0 12 * * 1-5`| Cut -7% losers, tighten stops on winners    |
| market-close   | `0 15 * * 1-5`| End-of-day summary → ClickUp                |
| weekly-review  | `0 16 * * 5`  | Weekly grade + reflection → ClickUp         |

## Not financial advice

This is an experiment. Start on paper. Don't bet money you can't lose.
