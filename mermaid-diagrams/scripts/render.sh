#!/usr/bin/env bash
# Render a Mermaid file to PNG and SVG alongside the source.
set -euo pipefail

if [[ $# -ne 1 ]]; then
  echo "Usage: $0 path/to/diagram.mmd" >&2
  exit 1
fi

INPUT="$1"
if [[ ! -f "$INPUT" ]]; then
  echo "Input file not found: $INPUT" >&2
  exit 1
fi

BASE="${INPUT%.*}"

render_with_cli() {
  if ! command -v npx >/dev/null 2>&1; then
    return 1
  fi
  if npx -y @mermaid-js/mermaid-cli -i "$INPUT" -o "${BASE}.png" && \
     npx -y @mermaid-js/mermaid-cli -i "$INPUT" -o "${BASE}.svg"; then
    echo "Rendered with mermaid-cli to ${BASE}.png and ${BASE}.svg"
    return 0
  fi
  return 1
}

render_with_kroki() {
  echo "Falling back to kroki.io mermaid service..." >&2
  curl -s -X POST -H "Content-Type: text/plain" --data-binary @"$INPUT" \
    https://kroki.io/mermaid/png -o "${BASE}.png"
  curl -s -X POST -H "Content-Type: text/plain" --data-binary @"$INPUT" \
    https://kroki.io/mermaid/svg -o "${BASE}.svg"
  echo "Rendered via kroki.io to ${BASE}.png and ${BASE}.svg"
}

if ! render_with_cli; then
  render_with_kroki
fi
