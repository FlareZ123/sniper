#!/usr/bin/env python3
"""Exact 280-leaf witness for nonpackability of a five-fold cover."""
from quotient_replay import instance
p, n, t, inv, B = instance(5)
assert n == 120 and len(B) == 80
r, s = p.index((1,2,3,4,0)), p.index((0,4,3,2,1))
H = [0]
for a in H:
    for b in (r,s):
        c = t[a][b]
        if c not in H:
            H.append(c)
assert len(H) == 10
cosets = []
seen = set()
for i in range(n):
    if i not in seen:
        q = sorted(t[i][a] for a in H)
        assert len(q) == 10 and not seen.intersection(q)
        seen.update(q)
        cosets.append(q)
assert len(cosets) == 12 and len(seen) == 120
sel = [1124,219,1123,510,216,1093,1097,1126,506,513,220,1103,279,571,
       1120,224,276,574,280,572,1119,223,226,1116,509,1101,505,1098]
indices = {(i//12,j) for i in sel for j in cosets[i%12]}
assert len(indices) == 280
covered = {(t[a][i],t[b][j]) for i,j in indices for a,b in B}
assert len(covered) == 14400
print('PASS: 280 five-fold leaves cover all 14400 normalized placements')
