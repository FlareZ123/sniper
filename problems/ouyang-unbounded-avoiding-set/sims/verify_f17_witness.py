#!/usr/bin/env python3
"""Independent standard-library checker for a profile_b3_f17_milp witness."""
import json
import sys

path = sys.argv[1] if len(sys.argv) > 1 else "profile_b3_f17_witness.json"
with open(path, encoding="utf-8") as handle:
    witness = json.load(handle)
p = witness["p"]
assert p == 17
A = {tuple(x) for x in witness["A_left"]}
D = {tuple(x) for x in witness["D_right"]}
S = {tuple(x) for x in witness["targets"]}
assert S == {(0, 0), (1, 0), (0, 1)}
assert len(A) + len(D) == 325
for a in A:
    degree = sum(((a[0] - d[0]) % p, (a[1] - d[1]) % p) in S for d in D)
    assert degree <= 1, ("left degree", a, degree)
for d in D:
    degree = sum(((a[0] - d[0]) % p, (a[1] - d[1]) % p) in S for a in A)
    assert degree <= 1, ("right degree", d, degree)
print(f"INDEPENDENTLY_VERIFIED occupancy={len(A)+len(D)} |A|={len(A)} |D|={len(D)}")
