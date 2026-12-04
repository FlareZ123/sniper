#!/usr/bin/env python3
"""Exact independent exhaustive check of a 55-vertex counterexample.
No packages or SAT solver. Python >=3.10; do not use -O.
"""
from functools import lru_cache
from collections import Counter

# 0,1,2 form a monochromatic star centered at 0.
# Remaining support is eight monochromatic pairs.
COLORS = (range(0,3),range(3,7),range(7,13),range(13,19))
STARS = ((0,1,2),(3,4),(5,6),(7,8),(9,10),(11,12),
         (13,14),(15,16),(17,18))
TYPES = (
 (0,3,7,15),(0,3,7,16),(0,3,8,15),(0,3,8,16),
 (0,4,9,16),(0,4,10,16),(0,4,11,15),(0,4,12,15),
 (0,5,8,17),(0,5,8,18),(0,6,8,14),
 (1,3,9,16),(1,3,10,16),(1,3,11,15),(1,3,12,15),
 (1,4,9,16),(1,4,10,16),(1,4,11,15),(1,4,12,15),
 (1,5,7,17),(1,5,7,18),(1,5,8,17),(1,5,8,18),
 (1,6,7,13),(1,6,7,14),(1,6,8,13),(1,6,8,14),
 (2,3,7,15),(2,3,7,16),(2,3,8,15),(2,3,8,16),
 (2,4,7,13),(2,4,7,14),(2,4,8,13),(2,4,8,14),
 (2,6,8,13),
)

def mask(xs):
    return sum(1<<x for x in xs)

def replay():
    n=19; full=(1<<n)-1
    assert len(TYPES)==len(set(TYPES))==36
    assert all(len(t)==4 and all(x in COLORS[i] for i,x in enumerate(t)) for t in TYPES)
    assert sorted(x for C in STARS for x in C)==list(range(n))
    assert all(any(all(x in C for x in st) for C in COLORS) for st in STARS)
    # This proves the claimed singleton labeling is a 4RTDF of weight 19:
    # each nonempty vertex has a same-color star neighbor; every empty
    # vertex has four neighbors, one of each color.
    N=[0]*n
    for C in STARS:
        N[C[0]]=mask(C)
        for j in C[1:]:N[j]=mask((C[0],j))
    masks=tuple(mask(t) for t in TYPES)
    inc=[[c for c in masks if c>>i&1] for i in range(n)]
    @lru_cache(None)
    def minleaves(R):
        if not R:return 0
        b=(R&-R).bit_length()-1
        return min((1+minleaves(R&~c) for c in inc[b]),default=n+1)
    tested=Counter(); hit=Counter(); minima=[n+1]*(n+1)
    cov=[0]*(1<<n)
    for S in range(1<<n):
        if S:
            b=S&-S;cov[S]=cov[S^b]|N[b.bit_length()-1]
        k=S.bit_count()
        if k>11:continue
        tested[k]+=1
        R=full&~cov[S]; forced=0
        for c in masks:
            if not c&S:forced+=1;R&=~c
        if not forced:hit[k]+=1
        if k+forced>11:continue
        cost=k+forced+minleaves(R)
        minima[k]=min(minima[k],cost)
        if k<=10:assert cost>=11,(S,forced,R,cost)
    assert sum(tested.values())==430104
    assert [minima[k] for k in range(3,12)]==[11]*9
    assert min(minima)==11
    # Explicit dominating set of size 11: all of color 0, one endpoint
    # in each of the eight other pairs.
    S=mask((0,1,2,3,5,7,9,11,13,15,17))
    assert S.bit_count()==11 and cov[S]==full and all(S&c for c in masks)
    print("order 55, size 153; 4RTDF weight 19, gamma=11")
    print("support choices checked:",sum(tested.values()),"DP states:",minleaves.cache_info().currsize)
    print("minima for support sizes 3..11:",minima[3:12])
    print("PASS: 4*19=76 < 7*11=77")

if __name__=="__main__":
    replay()
