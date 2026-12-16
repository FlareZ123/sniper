#!/usr/bin/env bash
set -euo pipefail
src="$(cd "$(dirname "$0")" && pwd)"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
cd "$work"
export LEAN_PATH=.
lean --version
for module in SevaInteger134 SevaCombinatorial134 SevaDiscrete134 SevaExact134 SevaSharp134; do
  gzip -dc "$src/$module.lean.gz" > "$module.lean"
  lean -o "$module.olean" "$module.lean" > "$module.log" 2>&1 || { cat "$module.log"; exit 1; }
  grep -E 'depends on axioms|does not depend on any axioms' "$module.log"
done
if grep -E 'sorryAx|declaration uses `sorry`|error:' *.log; then
  echo 'FAIL: incomplete or invalid proof' >&2
  exit 1
fi
echo 'PASS: literal integer extremal theorem and all progression equality instances'
