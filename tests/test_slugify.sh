#!/usr/bin/env bash
# Minimal test harness for slugify.
set -euo pipefail

# Load the slugify function from the script one directory up.
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
# shellcheck source=/dev/null
source "$DIR/slugify.sh"

pass=0
fail=0

assert_eq() {
  local desc="$1" expected="$2" actual="$3"
  if [[ "$expected" == "$actual" ]]; then
    pass=$((pass + 1))
    printf 'ok   - %s\n' "$desc"
  else
    fail=$((fail + 1))
    printf 'FAIL - %s\n       expected: %q\n       actual:   %q\n' "$desc" "$expected" "$actual"
  fi
}

assert_eq "lowercases and hyphenates words" "hello-world" "$(slugify 'Hello World')"
assert_eq "collapses runs of separators" "foo-bar" "$(slugify 'Foo   ---  Bar')"
assert_eq "trims leading and trailing hyphens" "special-chars" "$(slugify '  Special!!! Chars  ')"

printf '\n%d passed, %d failed\n' "$pass" "$fail"
[[ "$fail" -eq 0 ]]
