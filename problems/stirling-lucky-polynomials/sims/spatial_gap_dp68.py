#!/usr/bin/env python3
"""Polynomial (for fixed large-word length) exact same-type gap profiles."""
from collections import Counter
from functools import lru_cache
from math import comb,prod
from spatial_gap_profile68 import intervals,small_profile,exact_layouts
from spatial_large_word68 import allA,states,large_orders

def profile_dp(A,layout,d):
    ep,left=intervals(A);S=tuple(b for b,(j,x) in ep.items() if x==d);m=len(layout)
    low={b:max([0]+[k+1 for k,c in enumerate(layout) if left[c]<=b<c]) for b in S}
    high={b:min([m]+[k for k,c in enumerate(layout) if left[b]<=c<b]) for b in S}
    forbid={b:set() for b in S}
    for b in S:
        j=ep[b][0];mate=next((k for k,c in enumerate(layout) if ep[c][0]==j),None)
        if mate is not None:
            low[b]=max(low[b],mate+1)
            high[b]=min([high[b]]+[k for k,c in enumerate(layout) if k>mate and ep[c][0]<j])
        for k,c in enumerate(layout):
            if ep[c][0]<=j:continue
            for h in range(k+1,len(layout)):
                if ep[layout[h]][0]==ep[c][0]:forbid[b].update(range(k+1,h+1))
    children={b:[] for b in S};roots=[]
    for b in S:
        par=min((c for c in S if left[c]<=b<c),default=None)
        if par is None:roots.append(b)
        else:children[par].append(b)
    zero=(0,)*(m+1)
    def merge(X,Y):
        Z=Counter()
        for x,a in X.items():
            for y,b in Y.items():
                z=tuple(i+j for i,j in zip(x,y));Z[z]+=a*b*prod(comb(k,i) for k,i in zip(z,x))
        return Z
    @lru_cache(None)
    def tree(b,atleast):
        R=Counter()
        for g in range(max(low[b],atleast),high[b]+1):
            if g in forbid[b]:continue
            T=Counter({zero:1})
            for c in children[b]:T=merge(T,tree(c,g))
            for x,a in T.items():
                z=list(x);z[g]+=1;R[tuple(z)]+=a
        return R
    R=Counter({zero:1})
    for b in roots:R=merge(R,tree(b,0))
    return R

if __name__=='__main__':
    import random
    rng=random.Random(6804168);checks=0
    for _ in range(600):
        t=rng.randrange(1,7);e=rng.randrange(t+1);js=rng.choice(list(states(t,e)));A=rng.choice(list(allA(js)))
        w,O=large_orders(A);words=list(O)
        if not words:continue
        word=rng.choice(words)
        for l in exact_layouts(A,word):
            for d in (0,1):assert profile_dp(A,l,d)==small_profile(A,l,d);checks+=1
    js=(0,1,2,4,7,8,9);key=(0,0,0,0,0,1,1,1,1,1,3,4,5,12);word=(12,5,4,3)
    for A in allA(js):
        if tuple(sorted(d for j,o,e in A for d in (o,e)))==key:
            for l in exact_layouts(A,word):
                for d in (0,1):assert profile_dp(A,l,d)==small_profile(A,l,d);checks+=1
    print('PASS profile DP comparisons',checks)
