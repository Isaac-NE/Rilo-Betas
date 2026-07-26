#!/usr/bin/env bash
# slugify - convert arbitrary text into a clean URL slug.
set -euo pipefail

slugify() {
  local input="$1"
  printf '%s' "$input" \
    | tr '[:upper:]' '[:lower:]' \
    | sed -E 's/[^a-z0-9]+/-/g' \
    | sed -E 's/^-+//; s/-+$//'
}

# When run directly (not sourced), slugify the first argument.
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
  slugify "${1:-}"
  printf '\n'
fi
