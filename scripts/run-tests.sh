#!/usr/bin/env bash
# Runs every #[test] in src/ (optionally only one category or file).
#
#   scripts/run-tests.sh                 # whole repository, via `bit test`
#   scripts/run-tests.sh sorting         # only src/sorting/
#   scripts/run-tests.sh sorting/bubble  # any path fragment works as a filter
#
# Falls back to `h# test <file>` for each file when `bit` is not installed.
set -euo pipefail
cd "$(dirname "$0")/.."
filter="${1:-}"

if command -v bit >/dev/null 2>&1; then
  exec bit test ${filter:+"$filter"}
fi

command -v "h#" >/dev/null 2>&1 || { echo "error: neither 'bit' nor 'h#' found in PATH" >&2; exit 1; }
pass=0; fail=0
while IFS= read -r f; do
  if out="$("h#" test "$f" 2>&1)" && grep -q "test result: ok" <<<"$out"; then
    pass=$((pass + 1))
  else
    fail=$((fail + 1)); echo "FAIL $f"; echo "$out" | head -20
  fi
done < <(grep -rl '#\[test\]' src --include='*.h#' | { if [ -n "$filter" ]; then grep -- "$filter"; else cat; fi; } | LC_ALL=C sort)
echo "files passed: $pass, failed: $fail"
[ "$fail" -eq 0 ]
