#!/usr/bin/env python3
"""Exact scalar replay; geometric premises are established in the manuscript."""
from itertools import product

# (total branch multiplicity, base multiplicity, exceptional branches)
corrections = [(3,1,1),(4,1,0),(3,3,0),(4,3,1)]
assert [-b-(3-2*m+2*eps) for m,b,eps in corrections] == [0,4,0,0]

# All bounds here are implied by e*c + 2*s <= 3.
lifts = {(e,c,s) for e,c,s in product((1,3),range(1,4),range(2))
         if e*c+2*s <= 3 and not (e==1 and s==0 and c%3)}
assert lifts == {(3,1,0),(1,3,0),(1,1,1)}

# Constant-only lane cost: r cannot exceed 17 by the total excess budget.
for r in range(2,18):
    cost = 2*(r-1)-4*(r%3==1)+4*(r%3==2)
    assert cost >= 2 and (cost <= 3) == (r==4)
for d in range(2,8):
    assert 2*(4*d-6) > d*(d-1)

lanes = []
for d,l in product(range(17),range(25)):
    w = l+2*d-16
    if w<0: continue
    if d and (w<2 or (w==2 and (d,l)!=(3,12)) or (w==3 and l<=8 and d<8)):
        continue
    lanes.append((d,l,w))

smooth = singular = 0
for d1,l1,w1 in lanes:
    for d2,l2,w2 in lanes:
        if d1+d2>16 or l1+l2>24: continue
        for d3,l3,w3 in lanes:
            if d1+d2+d3>16 or l1+l2+l3>24: continue
            smooth += 1
            assert d1+d2+d3==16
            singular += l1+l2+l3<=18
assert smooth>0 and singular==0
print(f'PASS canonical cases=4 lift types={len(lifts)} smooth relaxed ordered triples={smooth} singular={singular}')
