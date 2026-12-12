#!/usr/bin/env python3
"""Cyclic-four fixed-cardinality support certificates."""
from itertools import product
def supports(counts):
    n=len(counts)
    mask=(1<<n)-1
    p=[1]+[0]*sum(counts)
    j=0
    for a,c in enumerate(counts):
        for _ in range(c):
            j+=1
            for k in range(j,0,-1):
                p[k]|=((p[k-1]<<a)|(p[k-1]>>(n-a)))&mask
    return p
assert supports([1]*4)[1:4]==[15]*3
n=0
for c in product(range(3),repeat=4):
    if sum(c)<5:
        continue
    n+=1
    assert 15 in supports(c),c
assert n==31
print("C4 full-bin counts 1,2,3 and 31 high-weight patterns: PASS")
