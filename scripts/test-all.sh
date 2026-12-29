#!/usr/bin/env bash
# test-all.sh — check, build, and smoke-run every package with HolyPHP 3.0.0.
set -uo pipefail
cd "$(dirname "$0")/.."

HPHP="${HPHP:-../holyphp/hphp}"
if [[ ! -x "$HPHP" ]]; then
  echo "error: compiler not found at $HPHP (set HPHP=/path/to/hphp)" >&2
  exit 1
fi

TMP=$(mktemp -d /tmp/hphp-packages-test.XXXXXX)
trap 'rm -rf "$TMP"' EXIT

pass=0
fail=0
failed_names=()

for d in packages/*/; do
  [[ -d "$d" ]] || continue
  name=$(basename "$d")
  src="$TMP/use_${name}.hphp"
  bin="$TMP/use_${name}"
  cat > "$src" <<EOF
<?php
import "$name";
echo "ok:$name\n";
EOF
  if ! out=$(HPHP_HOME="$TMP/home" HPHP_PATH="$PWD/packages" "$HPHP" check "$src" 2>&1); then
    echo "CHECK-FAIL $name"
    echo "$out" | head -n 4 | sed 's/^/    /'
    fail=$((fail + 1))
    failed_names+=("$name (check)")
    continue
  fi
  if ! out=$(HPHP_HOME="$TMP/home" HPHP_PATH="$PWD/packages" "$HPHP" build "$src" -o "$bin" 2>&1); then
    echo "BUILD-FAIL $name"
    echo "$out" | head -n 4 | sed 's/^/    /'
    fail=$((fail + 1))
    failed_names+=("$name (build)")
    continue
  fi
  if ! rout=$("$bin" 2>&1) || [[ "$rout" != "ok:$name" ]]; then
    echo "RUN-FAIL   $name ($rout)"
    fail=$((fail + 1))
    failed_names+=("$name (run)")
    continue
  fi
  echo "PASS       $name"
  pass=$((pass + 1))
done

echo ""
echo "Summary: $pass passed, $fail failed"
if (( fail > 0 )); then
  echo "Failed: ${failed_names[*]}"
  exit 1
fi
