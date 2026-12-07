#!/usr/bin/env python3
"""Exhaust abstract corner-chain possibilities after the first two exchanges."""
from itertools import product
def comps(d,k):
    if k==1:
        yield (d,)
    else:
        for i in range(d+1):
            for t in comps(d-i,k-1):
                yield (i,)+t
def adjacent(a,b):
    # Include omitted dominant coordinate, difference = -sum transverse.
    delta=[x-y for x,y in zip(a,b)]
    return sum(map(abs,delta))+abs(sum(delta))==2
def exchanges(u,j):
    k=len(u)
    for h in range(-1,k):
        if h==j: continue
        v=list(u); v[j]-=1
        if h>=0: v[h]+=1
        yield tuple(v)
def viable(u,old,images):
    if u in old or any(adjacent(u,v) for v in old): return False
    options=[set(exchanges(u,j))&images for j,x in enumerate(u) if x]
    if not options: return True
    return any(len(set(t))==len(t) for t in product(*options))
for p in (3,5,7,11,13,17,19):
    k=p-1; zero=(0,)*k
    e=(1,)+(0,)*(k-1); u=(2,)+(0,)*(k-1)
    m=(2,1)+(0,)*(k-2)
    first=[v for d in range(1,3) for v in comps(d,k) if viable(v,[zero],{e})]
    assert first==[u],(p,first)
    second=[]
    for d in range(2,5):
        second.extend(v for v in comps(d,k)
                      if viable(v,[zero,u],{e,m}))
    assert not second,(p,second)
    print(p,"first extension unique, no third addition")
