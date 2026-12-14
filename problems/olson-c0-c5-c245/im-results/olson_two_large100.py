#!/usr/bin/env python3
"""Exact short-direction width certificates in F_5^2; no dependencies."""
from itertools import product

OPTIONS = [(a, b) for a in range(4) for b in range(4-a)]
INDEX = {p: i for i, p in enumerate(OPTIONS)}
SPLITS = [[(INDEX[x,y], INDEX[a-x,b-y])
           for x in range(a+1) for y in range(b+1)] for a,b in OPTIONS]
STRIDE = (1, 10, 100, 1000)
# Directions (1,j), j=1,2,3,4; scalars 1 and 2 after sign flips.
LINE = [[{((x+2*y)%5, (j*(x+2*y))%5)
          for x in range(a+1) for y in range(b+1)}
         for a,b in OPTIONS] for j in range(1,5)]
PROJ = [None]*10000
DP = [None]*10000
counts = [0]*13
min_all = [100]*13
min_some = [100]*13
for s in range(10000):
    ds = tuple((s//p)%10 for p in STRIDE)
    r = sum(sum(OPTIONS[d]) for d in ds)
    # Literal set Minkowski addition, independent of the width recurrence.
    P = {(0,0)}
    for i,d in enumerate(ds):
        P = {((x+u)%5,(y+v)%5) for x,y in P for u,v in LINE[i][d]}
    PROJ[s] = P
    w = [-100]*5
    for y in range(5):
        X = {x for x,v in P if v==y}
        if X:
            w[y] = min(d for d in range(5) if any(
                X <= {(a+j)%5 for j in range(d+1)} for a in range(5)))
    # Every proper nonempty split uses already-computed smaller profiles.
    for pairs in product(*(SPLITS[d] for d in ds)):
        a = sum(p*x[0] for p,x in zip(STRIDE,pairs))
        b = sum(p*x[1] for p,x in zip(STRIDE,pairs))
        if not a or not b:
            continue
        assert a<s and b<s
        for y,u in enumerate(DP[a]):
            if u<0: continue
            for z,v in enumerate(DP[b]):
                if v>=0 and u+v>w[(y+z)%5]:
                    w[(y+z)%5]=u+v
    DP[s]=w
    counts[r]+=1
    min_all[r]=min(min_all[r],min(w))
    min_some[r]=min(min_some[r],max(w))

assert sum(counts)==10000
assert counts == [1,8,36,120,310,648,1124,1608,1905,1840,1376,768,256]
assert min_all[4:] == [0,0,1,2,3,4,5,6,8]
assert min_some[4:] == [1,2,3,4,5,6,7,8,9]
for r in range(4,13):
    print(r, counts[r], min_all[r], min_some[r])
    assert min_all[r]>=r-5 and min_some[r]>=r-4
