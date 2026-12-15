#!/usr/bin/env bash
set -euo pipefail
lean --version
root=problems/metric-dimension-cycle-rank/sims
check() {
  local source="$1" expected="$2" count="$3" namespace="$4" out
  test "$(git hash-object "$source")" = "$expected"
  out="$(mktemp)"
  lean -DwarningAsError=true "$source" | tee "$out"
  python3 - "$out" "$count" "$namespace" <<'PY'
import re, sys
p, count, namespace = sys.argv[1:]
lines = [line for line in open(p) if "depends on axioms:" in line]
assert len(lines) == int(count), lines
allowed = {"propext", "Quot.sound", "Classical.choice"}
seen = set()
for line in lines:
    m = re.fullmatch(r"'([^']+)' depends on axioms: \[(.*?)\]\s*", line)
    assert m, line
    name, raw = m.groups()
    assert name.startswith(namespace + "."), name
    assert name not in seen, name
    seen.add(name)
    axioms = set(raw.split(", ")) if raw else set()
    assert axioms <= allowed, (name, axioms)
print(f"{namespace}: {len(seen)} exact declarations; standard axioms only")
PY
  rm "$out"
}
check "$root/RadiusTwoMultitypeDRS85.lean" 486d254ea8bce2fa1e2d2c38380546dff62cc4e9 5 RadiusTwoMultitypeDRS85
check "$root/RootedLayerDRS35.lean" 83e81c9ed13247d57aa9b4f0438a173483b249ca 11 RootedLayerDRS35
