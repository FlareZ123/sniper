#!/usr/bin/env python3
"""Exact construction and small finite diagnostics; general proof is analytic."""
from itertools import product, combinations

def graph(k):
    prefixes = [p for d in range(k) for p in product((0,1), repeat=d)]
    leaves = list(product((0,1), repeat=k))
    V = [(p,b) for p in prefixes for b in (0,1)] + [(x,None) for x in leaves]
    E = {((p,0),(p,1)) for p in prefixes}
    E.update(((x[:d],x[d]), (x,None)) for x in leaves for d in range(k))
    N = {v:set() for v in V}
    for a,b in E:
        N[a].add(b); N[b].add(a)
    f = {v:({len(v[0])+1} if v[1] is not None else set()) for v in V}
    assert len(V)==3*2**k-2 and len(E)==(k+1)*2**k-1
    assert all((not f[v] and set().union(*(f[u] for u in N[v]))==set(range(1,k+1))) or
               (len(f[v])==1 and any(f[v]<=f[u] for u in N[v])) for v in V)
    assert sum(map(len,f.values()))==2**(k+1)-2
    D={(p,0) for p in prefixes}|{((),1)}
    assert len(D)==2**k and all(v in D or N[v]&D for v in V)
    return prefixes,leaves,V,N

def branch_count(prefixes, leaves):
    for r in range(1,len(leaves)+1):
        for C in combinations(leaves,r):
            branch = sum(any(x[:len(p)+1]==p+(0,) for x in C) and
                         any(x[:len(p)+1]==p+(1,) for x in C) for p in prefixes)
            assert branch==r-1

def dom_exhaustive(V,N,d):
    ix={v:i for i,v in enumerate(V)}
    masks=[sum(1<<ix[u] for u in N[v]|{v}) for v in V]
    allv=(1<<len(V))-1
    for D in combinations(masks,d):
        covered=0
        for m in D: covered |=m
        assert covered != allv

if __name__=='__main__':
    for k in range(2,11):
        p,l,V,N=graph(k)
        if k<=4: branch_count(p,l)
        if k<=3: dom_exhaustive(V,N,2**k-1)
        print(f'k={k}: n={len(V)}, edges={sum(map(len,N.values()))//2}, proposed gamma={2**k}, proposed gamma_krt={2**(k+1)-2} PASS')
