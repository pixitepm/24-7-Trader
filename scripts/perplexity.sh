#!/usr/bin/env bash
# Perplexity search wrapper. All web research flows through here.
#
# Usage:
#   scripts/perplexity.sh "what did NVDA report in Q3 2026?"
#   scripts/perplexity.sh --model sonar-pro "prompt text"
#
# Output: the raw JSON response. Pipe to jq if you want just the answer:
#   scripts/perplexity.sh "..." | jq -r '.choices[0].message.content'

set -euo pipefail

: "${PERPLEXITY_API_KEY:?PERPLEXITY_API_KEY not set}"

model="sonar-pro"
if [[ "${1:-}" == "--model" ]]; then
  model="${2:?model}"
  shift 2
fi

prompt="${1:?prompt}"

payload=$(cat <<JSON
{
  "model": "${model}",
  "messages": [
    {"role": "system", "content": "You are a financial research assistant. Cite sources. Be concise and quantitative. If a claim cannot be sourced, say so."},
    {"role": "user", "content": $(printf '%s' "$prompt" | python3 -c 'import json,sys; print(json.dumps(sys.stdin.read()))')}
  ],
  "return_citations": true
}
JSON
)

curl -fsS https://api.perplexity.ai/chat/completions \
  -H "Authorization: Bearer ${PERPLEXITY_API_KEY}" \
  -H "Content-Type: application/json" \
  -d "$payload"
echo
