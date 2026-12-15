#!/usr/bin/env python3
"""Exact finite integer certificates for the per-target incidence bound.
The analytic low-P tight-pair/triangle argument is in the companion note.
"""
from itertools import combinations_with_replacement, product
from collections import Counter

def feasible(c, vals):
    p=[v for v,k in zip(vals,c) for _ in range(k)]
    if len(p)>=2 and p[0]+p[1]<2:return False
    if len(p)>=3 and sum(p[:3])<6:return False
    return p.count(2)<=3

def row_groups(p):
    z=Counter(p); vals=sorted(z); m=tuple(z[v] for v in vals)
    rows=[c for c in product(*(range(k+1) for k in m)) if feasible(c,vals)]
    groups=[tuple(c for c in rows if c[j]<m[j]) for j in range(len(m))]
    groups.append(tuple(rows))
    return m,groups

def upper(m, groups, K, w, spectators):
    assert len(w)==len(m) and all(0<=x<=K for x in w)
    weights=tuple(K-x for x in w)
    # Complete maxima over all feasible row vectors, no optimization oracle.
    maxima=[max(sum(x*y for x,y in zip(c,weights)) for c in group)
            for group in groups]
    return (5*sum(x*y for x,y in zip(m,w))+
            sum(x*y for x,y in zip(m,maxima))+spectators*maxima[-1])

def certify(n, C, high):
    count=0; fallback=0; min_slack=10**9
    for p in combinations_with_replacement(range(7),n):
        P=sum(p)
        if not (4<=P<high):continue
        count+=1
        m,groups=row_groups(p)
        found=None
        for w in product(range(3),repeat=len(m)):
            U=upper(m,groups,2,w,7-n)
            if 2*(U//2)<=3*P+C:
                found=(2,w,U);break
        if found is None:
            assert n==7 and p==(0,2,2,2,3,3,3),(n,p)
            w=(0,3,5);K=6
            U=upper(m,groups,K,w,7-n)
            assert U==192
            found=(K,w,U);fallback+=1
        K,w,U=found
        slack=3*P+C-2*(U//K)
        assert slack>=0,(n,p,w,U)
        min_slack=min(min_slack,slack)
    expected=217 if n==6 else 451
    assert count==expected,(n,count,expected)
    assert fallback==(0 if n==6 else 1),(n,fallback)
    # The other P values are bounded by the analytic low-P lemma or 5n.
    for P,cap in enumerate((7,7,12,12)):
        assert 2*cap<=3*P+C
    assert 10*n<=3*high+C
    print("PASS n=",n,"vectors=",count,"fallback=",fallback,"min_slack=",min_slack)

if __name__=="__main__":
    certify(6,18,14)
    certify(7,20,17)
    assert 3*49+7*18+20==293
    assert 2*147>293
    print("SEVEN_WORLD_CAPACITY_CERTIFICATE PASS")
