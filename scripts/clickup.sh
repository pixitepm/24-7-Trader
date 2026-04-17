#!/usr/bin/env bash
# ClickUp notifier. Creates a task in the configured list.
#
# Usage:
#   scripts/clickup.sh "<title>" "<markdown body>"
#   scripts/clickup.sh --priority 2 "<title>" "<markdown body>"

set -euo pipefail

: "${CLICKUP_API_TOKEN:?CLICKUP_API_TOKEN not set}"
: "${CLICKUP_LIST_ID:?CLICKUP_LIST_ID not set}"

priority=3
if [[ "${1:-}" == "--priority" ]]; then
  priority="${2:?priority}"
  shift 2
fi

title="${1:?title}"
body="${2:?body}"

payload=$(python3 - "$title" "$body" "$priority" <<'PY'
import json, sys
title, body, priority = sys.argv[1], sys.argv[2], int(sys.argv[3])
print(json.dumps({
    "name": title,
    "markdown_content": body,
    "priority": priority,
}))
PY
)

curl -fsS "https://api.clickup.com/api/v2/list/${CLICKUP_LIST_ID}/task" \
  -H "Authorization: ${CLICKUP_API_TOKEN}" \
  -H "Content-Type: application/json" \
  -d "$payload"
echo
