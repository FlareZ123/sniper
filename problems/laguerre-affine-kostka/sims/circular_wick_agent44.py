#!/usr/bin/env python3
"""Exact diagnostics for the two-by-two Wick contraction graph (Agent44).
The analytic proof does not depend on these bounded checks.
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations, product
from math import comb, factorial

edges = [(0,2),(1,2),(1,3),(0,3),(2,4),(1,5),(3,6),(0,7)]
centers = [0,2,4,6,1,3,5,7]
radii = [6,6,6,6,3,3,3,3]  # coordinates scaled by five
for i,j in combinations(range(8),2):
    dist = min(abs(centers[i]-centers[j]),8-abs(centers[i]-centers[j]))*5
    adjacent = bool(set(edges[i]) & set(edges[j]))
    assert adjacent == (dist < radii[i]+radii[j])
    assert dist > abs(radii[i]-radii[j])

match_poly = [Counter() for _ in range(5)]
for mask in range(1<<8):
    I=[i for i in range(8) if mask>>i&1]
    used=[v for i in I for v in edges[i]]
    if len(set(used))!=len(used): continue
    state=tuple(int(i in used) for i in range(4))+(sum(i<4 for i in I),)
    match_poly[len(I)][state]+=1

wick_poly=[Counter() for _ in range(5)]
for state4 in product(range(2),repeat=4):
    a,b=sum(state4[:2]),sum(state4[2:])
    for k in range(min(a,b)+1):
        wick_poly[a+b-k][state4+(k,)]+=comb(a,k)*comb(b,k)*factorial(k)
assert match_poly==wick_poly

@lru_cache(None)
def partitions(n, cap=None):
    if not n: return ((),)
    cap=n if cap is None else min(n,cap)
    return tuple((a,)+p for a in range(cap,0,-1) for p in partitions(n-a,a))

def conjugate(p):
    return tuple(sum(a>=j for a in p) for j in range(1,(p[0] if p else 0)+1))

@lru_cache(None)
def allocation(mu, cols):
    """Fixed labeled row sums mu, labeled column sums cols; grouped DP."""
    if sum(mu)!=sum(cols):return 0
    if not cols:return int(not mu)
    if not mu or cols[0]>len(mu):return 0
    cnt=Counter(mu);groups=tuple(cnt.items());total=0
    for take in product(*(range(v+1) for _,v in groups)):
        if sum(take)!=cols[0]:continue
        res=[];weight=1
        for (x,v),q in zip(groups,take):
            weight*=comb(v,q)
            res.extend([x]*(v-q))
            if x>1:res.extend([x-1]*q)
        total+=weight*allocation(tuple(sorted(res,reverse=True)),cols[1:])
    return total

@lru_cache(None)
def local_product(mu):
    if not mu:return Counter({(0,0,0,0,0):1})
    if mu[0]>4:return Counter()
    out=Counter()
    for a,av in match_poly[mu[0]].items():
        for b,bv in local_product(mu[1:]).items():
            c=tuple(x+y for x,y in zip(a,b))
            if max(c[:4])<=3:out[c]+=av*bv
    return out

cases=slots=0
for n in range(13):
    ps=partitions(n)
    profiles=[]
    for p in product(range(4),repeat=4):
        if p[0]<p[1] or p[2]<p[3] or p[:2]<p[2:]:continue
        k=sum(p)-n
        if 0<=k<=min(sum(p[:2]),sum(p[2:])):profiles.append(p+(k,))
    for profile in profiles:
        v=[local_product(mu).get(profile,0) for mu in ps]
        for i,mu in enumerate(ps):
            c=v[i]
            assert c>=0,(profile,mu,c)
            if c:
                cols=conjugate(mu)
                assert allocation(mu,cols)==1
                for j in range(i+1,len(ps)):
                    v[j]-=c*allocation(ps[j],cols)
        cases+=1;slots+=len(ps)
print(f'PASS: 28 exact graph adjacency/containment pairs; all local matching/derivative coefficients; {cases} contraction profiles, {slots} stable elementary coefficients.')
