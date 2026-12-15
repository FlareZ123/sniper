#!/usr/bin/env bash
# Exact selected recovery objects. This is reproduction, not proof acceptance.
set -euo pipefail
root="$(realpath "$1")"
lean_src="$root/recovery/prepared-checkpoints/521375ccbfeb2e227ec8f351d1f175c9f6d68715/problems/chu-minimum-ap-extras/sims/ChuExtra131.lean"
smt_src="$root/recovery/prepared-checkpoints/521375ccbfeb2e227ec8f351d1f175c9f6d68715/problems/chu-minimum-ap-extras/sims/decide_agent131.py"
gauss_src="$root/recovery/prepared-checkpoints/03fd3023c1bba886bf320f972d58e0a4543d7c0e/problems/gaussian-lattice-bernstein/sims/rotated_disc_certificate_agent142.py"
test "$(git -C "$root" rev-parse HEAD)" = "9c1084b009d308dad4d567e95d2a2104e338f3a5"
test "$(git hash-object --no-filters "$lean_src")" = 7c4940a49817fefdcdd01eae19b182f3c6ea24f4
test "$(git hash-object --no-filters "$smt_src")" = 706106ec4686113c6b63ffcfa5320104586d94e2
test "$(git hash-object --no-filters "$gauss_src")" = 94f9e26cf8513f105a0b9608d1433fdbc345aedd
# A131's exact SMT program already passed both solvers in run 49454850827.
# Only add separate strict Lean checking and an A142 rational-certificate replay.
python3 "$gauss_src"
work="$(mktemp -d)"
trap 'rm -rf -- "$work"' EXIT
cp "$lean_src" "$work/ChuExtra131.lean"
cd "$work"
lean --trust=0 -DwarningAsError=true -o ChuExtra131.olean ChuExtra131.lean | tee axioms.txt
python3 - <<'PY'
import re
from pathlib import Path
lines = Path("axioms.txt").read_text().splitlines()
allowed = {"propext", "Classical.choice", "Quot.sound"}
expected = {"witness_sums", "witness_diffs", "conway_no_ap5"}
seen = set()
for line in lines:
    m = re.fullmatch(r"'([^']+)' depends on axioms: \[(.*)\]", line)
    n = re.fullmatch(r"'([^']+)' does not depend on any axioms", line)
    if m:
        name, raw = m.groups()
        deps = {x.strip() for x in raw.split(",") if x.strip()}
        assert deps <= allowed, (name, deps)
    elif n:
        name, deps = n.group(1), set()
    else:
        raise AssertionError(("unexpected Lean output", line))
    assert name in expected and name not in seen, name
    seen.add(name)
    if name == "conway_no_ap5":
        assert not deps
assert seen == expected, seen
print("PASS: three exact finite declarations, standard axioms only")
PY
LEAN_PATH="$PWD" leanchecker --verbose ChuExtra131
echo 'PASS: independent kernel replay; finite endpoints only, not the unbounded theorem'
