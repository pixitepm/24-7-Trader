# Trading Strategy

## Mode

`mode: paper`  <!-- flip to `live` only after deliberate user approval -->

## Thesis

Beat the S&P 500 over 30–90 day windows with fundamentals-driven swing trades in US equities. We are optimizing for Opus 4.7's strength: digesting filings, earnings, and macro context into a coherent thesis. We are not optimizing for chart patterns or intraday scalping.

## Capital allocation

- Starting equity: **$10,000** (paper)
- Position sizing: **max 5%** of portfolio per position on entry
- Cash reserve: keep **≥ 10%** in cash at all times
- Max concurrent positions: **12**
- New positions per week: **≤ 3**

## Buy signals (need ≥ 3 to open)

1. Recent earnings beat with raised guidance
2. Analyst upgrade from a top-tier firm within the last 10 days
3. Sector tailwind confirmed by the pre-market catalyst scan
4. Insider buying (Form 4) within the last 30 days
5. Forward P/E below 5-year median for the name
6. Product/contract catalyst in the next 30 days (not already priced in)

## Sell signals (any one triggers review)

1. Position down **-7%** from entry → cut unless thesis is intact and re-documented
2. 10% trailing stop tripped → sell, no override
3. Thesis invalidated (guidance cut, fraud, management exit, regulatory hit)
4. Up **+25%** → trim 50%, raise trailing stop to 5%
5. Held **> 90 days** with flat performance → sell, redeploy

## Daily guardrails

- Daily loss cap: **-2%** of portfolio → halt trading for the rest of the day
- No trading in the first 15 minutes after the open
- No new entries after 14:30 CT
- Never average down on a loser

## Forbidden

- Options, crypto, leverage, shorting, penny stocks (< $5), OTC, SPACs pre-deal

## Benchmark

Compare portfolio % return vs SPY over the same window at every `market-close` and `weekly-review`. The only number that matters is **alpha over SPY**.
