#!/usr/bin/env python3
"""Finite diagnostics for the voltage-cover detection theorem (stdlib only)."""
from itertools import product, combinations
from math import comb, factorial
from functools import lru_cache


def connected(n, edges):
    root=list(range(n))
    def find(u):
        while root[u]!=u:
            u=root[u]
        return u
    for u,v in edges:
        root[find(u)]=find(v)
    return len({find(u) for u in range(n)})==1


def coeff(n, edges):
    return sum((-1)**mask.bit_count() for mask in range(1<<len(edges))
               if connected(n,[e for i,e in enumerate(edges) if mask>>i&1]))


def support_edges(t,L):
    return [(u,t+v) for u in range(t) for v in range(L)]


def voltage_coeff(p,t,L,sets):
    edges=support_edges(t,L)
    n=t+L
    c=coeff(n,edges)
    b=0
    for tail in product(range(p),repeat=n-1):
        phi=(0,)+tail
        E=[(u,v) for (u,v),S in zip(edges,sets) if (phi[v]-phi[u])%p in S]
        b+=coeff(n,E)
    return (c-b)%p


def orbit_coeff(p,q,t,L,shifts):
    # Direct signed enumeration of connected fixed edge-subsets of the actual cover.
    edges=support_edges(t,L)
    orbits=[[(u*q+i,v*q+(i+d)%q) for i in range(q)]
            for (u,v),ds in zip(edges,shifts) for d in ds]
    return sum((-1)**mask.bit_count() for mask in range(1<<len(orbits))
               if connected((t+L)*q,[e for i,O in enumerate(orbits) if mask>>i&1 for e in O]))%p


def average(p,t,L,r):
    edges=support_edges(t,L)
    tree=[i for i,(u,v) in enumerate(edges) if u==0 or v==t]
    free=[i for i in range(len(edges)) if i not in tree]
    choices=list(combinations(range(p),r))
    total=0
    for A in product(choices,repeat=len(free)):
        S=[tuple(range(r)) for _ in edges]
        for i,s in zip(free,A):S[i]=s
        total+=voltage_coeff(p,t,L,S)
    expected=(-1)**(len(edges)+1)*pow(r,t+L-1,p)*pow(comb(p-1,r-1),len(free),p)
    assert total%p==expected%p!=0,(p,t,L,r,total,expected)


@lru_cache(None)
def nosingle(n,r):
    if n==0:return int(r==0)
    if r==0:return 0
    return sum(comb(n-1,b-1)*nosingle(n-b,r-1) for b in range(2,n+1))


def missing_one(p,L,M):
    return sum(comb(p,b)*nosingle(p-b,r-b)*(-1)**(r-1)*factorial(r-1)
               *pow(r,L*(p-b),M)*pow(r-1,L*b,M)
               for r in range(1,p+1) for b in range(r+1))%M


if __name__=='__main__':
    n=0
    for p,q,t,L,shifts in [
        (3,3,2,2,[(0,),(0,),(0,),(1,)]),
        (3,9,2,2,[(0,3),(0,1),(0,1),(1,2)]),
        (3,3,2,2,[(0,1),(0,1),(0,1),(1,2)]),
        (3,3,1,3,[(0,1),(0,1),(0,2)]),
        (5,5,1,2,[(0,1),(0,2)]),
        (3,3,2,3,[(0,),(0,),(1,),(0,),(1,),(2,)])]:
        assert voltage_coeff(p,t,L,[{d%p for d in ds} for ds in shifts])==orbit_coeff(p,q,t,L,shifts)
        n+=1
    print('PASS direct cover orbit comparisons:',n,flush=True)
    for p,t,L,r in [(3,2,2,1),(3,2,2,2),(5,2,2,2),(3,2,3,1),(3,2,3,2)]:
        average(p,t,L,r)
    print('PASS complete voltage-set averages: 5',flush=True)
    for a in range(8):assert missing_one(5,1+5**a,25)==15
    print('PASS missing-one mod 25: 8 powers',flush=True)
