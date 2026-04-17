#!/usr/bin/env bash
# Thin wrapper around the Alpaca REST API.
# All credentials come from the environment. Never read .env.
#
# Usage:
#   scripts/alpaca.sh account
#   scripts/alpaca.sh positions
#   scripts/alpaca.sh position <SYMBOL>
#   scripts/alpaca.sh orders [status=open|closed|all]
#   scripts/alpaca.sh buy  <SYMBOL> <QTY> [market|limit] [limit_price]
#   scripts/alpaca.sh sell <SYMBOL> <QTY> [market|limit] [limit_price]
#   scripts/alpaca.sh trailing_stop <SYMBOL> <QTY> <TRAIL_PERCENT>
#   scripts/alpaca.sh close <SYMBOL>
#   scripts/alpaca.sh cancel <ORDER_ID>
#   scripts/alpaca.sh clock
#   scripts/alpaca.sh bars <SYMBOL> <TIMEFRAME> <START_ISO> <END_ISO>

set -euo pipefail

: "${ALPACA_API_KEY:?ALPACA_API_KEY not set}"
: "${ALPACA_SECRET_KEY:?ALPACA_SECRET_KEY not set}"
BASE="${ALPACA_BASE_URL:-https://paper-api.alpaca.markets}"
DATA_BASE="${ALPACA_DATA_URL:-https://data.alpaca.markets}"

auth=(-H "APCA-API-KEY-ID: ${ALPACA_API_KEY}" -H "APCA-API-SECRET-KEY: ${ALPACA_SECRET_KEY}")

cmd="${1:?missing command}"; shift || true

case "$cmd" in
  account)
    curl -fsS "${auth[@]}" "${BASE}/v2/account"
    ;;
  positions)
    curl -fsS "${auth[@]}" "${BASE}/v2/positions"
    ;;
  position)
    sym="${1:?symbol}"
    curl -fsS "${auth[@]}" "${BASE}/v2/positions/${sym}"
    ;;
  orders)
    status="${1:-open}"
    curl -fsS "${auth[@]}" "${BASE}/v2/orders?status=${status}&limit=100&direction=desc"
    ;;
  buy|sell)
    side="$cmd"
    sym="${1:?symbol}"; qty="${2:?qty}"; type="${3:-market}"; limit_price="${4:-}"
    payload="{\"symbol\":\"${sym}\",\"qty\":\"${qty}\",\"side\":\"${side}\",\"type\":\"${type}\",\"time_in_force\":\"day\""
    if [[ "$type" == "limit" ]]; then payload+=",\"limit_price\":\"${limit_price:?limit_price}\""; fi
    payload+="}"
    curl -fsS "${auth[@]}" -H "Content-Type: application/json" -X POST -d "$payload" "${BASE}/v2/orders"
    ;;
  trailing_stop)
    sym="${1:?symbol}"; qty="${2:?qty}"; trail="${3:?trail_percent}"
    payload="{\"symbol\":\"${sym}\",\"qty\":\"${qty}\",\"side\":\"sell\",\"type\":\"trailing_stop\",\"time_in_force\":\"gtc\",\"trail_percent\":\"${trail}\"}"
    curl -fsS "${auth[@]}" -H "Content-Type: application/json" -X POST -d "$payload" "${BASE}/v2/orders"
    ;;
  close)
    sym="${1:?symbol}"
    curl -fsS "${auth[@]}" -X DELETE "${BASE}/v2/positions/${sym}"
    ;;
  cancel)
    oid="${1:?order_id}"
    curl -fsS "${auth[@]}" -X DELETE "${BASE}/v2/orders/${oid}"
    ;;
  clock)
    curl -fsS "${auth[@]}" "${BASE}/v2/clock"
    ;;
  bars)
    sym="${1:?symbol}"; tf="${2:?timeframe}"; start="${3:?start}"; end="${4:?end}"
    curl -fsS "${auth[@]}" "${DATA_BASE}/v2/stocks/${sym}/bars?timeframe=${tf}&start=${start}&end=${end}&limit=1000&adjustment=all"
    ;;
  *)
    echo "unknown command: $cmd" >&2; exit 2
    ;;
esac
echo
