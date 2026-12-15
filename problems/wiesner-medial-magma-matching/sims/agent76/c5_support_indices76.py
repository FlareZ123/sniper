#!/usr/bin/env python3
"""Enumerate the C5 active-star slice of the established M=309 residual support set."""
import json
import sys

C2 = lambda n: n * (n - 1) // 2
special = {322, 327, 354, 356}
rows = [list(map(int, line.split())) for line in open(sys.argv[1]) if line.strip()]
indices = []
for i, s in enumerate(rows):
    if i < 640 and i not in special:
        continue
    assert len(s) == 8, (i, len(s))
    e = [x.bit_count() - 1 for x in s]
    if e[0] != 4:
        continue
    L = [sum(1 for b in range(8) if b != z and ((s[b] >> z) & 1)) for z in range(8)]
    if L[0] != 1:
        continue
    Q = sum(C2(x) for x in L)
    assert 6 <= Q <= 9, (i, Q, L)
    indices.append(i)
assert indices, "empty C5 active-star residual support set"
print(json.dumps(indices))
