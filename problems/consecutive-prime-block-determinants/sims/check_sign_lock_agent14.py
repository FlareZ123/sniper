#!/usr/bin/env python3
"""Exact residue-class check for the opposite-sign quadratic-character lemma."""
def chi2(n):
    r=n%8
    if r in (1,7): return 1
    if r in (3,5): return -1
    raise AssertionError(r)
survivors=[]
for e4 in (1,3):
    for k4 in range(4):
        p8=(1+2*e4*k4)%8
        q8=(1+2*e4*(k4+1))%8
        for t in (-1,1):
            ep,eq=((1,-1 if (k4+1)%2 else 1) if t==-1 else (-1 if k4%2 else 1,1))
            if (chi2(p8),chi2(q8))==(ep,eq):
                survivors.append((t,e4,k4,p8,q8))
expected=[(-1,1,0,1,3),(-1,1,3,7,1),(1,3,0,1,7),(1,3,3,3,1)]
assert survivors==expected,(survivors,expected)
print("PASS: all 16 cases; four survivors")
for row in survivors: print(row)
