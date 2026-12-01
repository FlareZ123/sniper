#!/usr/bin/env python3
"""Diagnostics for the sharpened Gallai-Edmonds ownership charging bound."""
from itertools import product
import random

def optimum(a,comps,z):
    best=None;owner=None
    for f in product(*(sorted(set(c)) for c in comps)):
        L=[f.count(i)for i in range(a)]
        if min(L,default=1)<1:continue
        cost=sum(x>=2 for x in L)
        if best is None or cost<best:best=cost;owner=f
    if owner is None:return False
    L=[owner.count(i)for i in range(a)]
    k1,k2,k3=(L.count(j)for j in (1,2,3));q=sum((len(c)-3)//2 for c in comps if len(c)>=3)
    E=[]
    for i,c in enumerate(comps):
        cc=list(c);cc.remove(owner[i]);E.extend((owner[i],v)for v in cc)
    A=set(i for i in range(a)if L[i]==2 and any(u==i for u,v in E));S={i for i in range(a)if L[i]==2}-A
    R={};seen=set()
    for x in A:
        reach={x};stack=[x]
        while stack:
            y=stack.pop()
            for u,v in E:
                if u==y and v not in reach:reach.add(v);stack.append(v)
        R[x]=reach-{x};assert R[x] and all(L[y]==1 for y in R[x]);assert not seen&R[x];seen|=R[x]
    W={i for i in range(a)if L[i]==1}-seen
    assert k2<=k1+2*k3+sum(z)+2*q,(a,comps,z,owner,L)
    N=a+sum(5 if len(c)==1 else 1 for c in comps)
    assert N>=11*best,(a,comps,z,owner,L,N)
    if N==11*best:
        assert k1==k3==q==0 and all(len(c)==1 for c in comps) and all(t==1 for t in z)
    return True

def random_case(a,rng):
    slots=[v for v in range(a)for _ in range(3)];rng.shuffle(slots);comps=[];z=[0]*a
    while slots:
        k=rng.choices([0,1,3,5,7],[1,8,3,1,0.2])[0]
        if k==0:z[slots.pop()]+=1;continue
        if len(slots)<k:k=1
        c=slots[:k];del slots[:k];comps.append(c)
    return comps,z

if __name__=='__main__':
    rng=random.Random(13725);ct=0
    for _ in range(3000):
        a=rng.randrange(1,11);c,z=random_case(a,rng)
        ct+=optimum(a,c,z)
    print('PASS',ct,'feasible incidence assignments of 3000 seeded attempts')
