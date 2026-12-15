#!/usr/bin/env python3
"""All labelled graphs through six vertices, literal product vs component formula.

The C++ executable enumerates every possible ordered factor pair; the Python
side uses target-component isomorphism classes and admissible involutions only.
This is finite corroboration of the general handwritten bijection.
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations, permutations
from math import comb
import subprocess, sys

@lru_cache(None)
def edges(n): return list(combinations(range(n),2))

def graph(n,mask):
    adj=[set() for _ in range(n)]
    for i,(u,v) in enumerate(edges(n)):
        if mask>>i&1: adj[u].add(v); adj[v].add(u)
    return adj

@lru_cache(None)
def connected_type(n,mask):
    # Return canonical mask, number of automorphisms, number of admissible
    # fixed-point-free involutions. The permutation convention is old->new.
    es=edges(n); adj=graph(n,mask); index={e:i for i,e in enumerate(es)}
    autos=admissible=0; canonical=mask
    live=[(u,v) for i,(u,v) in enumerate(es) if mask>>i&1]
    for p in permutations(range(n)):
        image=0
        for u,v in live: image |= 1<<index[tuple(sorted((p[u],p[v]))) ]
        canonical=min(canonical,image)
        if image==mask:
            autos+=1
            if all(p[u]!=u and p[p[u]]==u and p[u] not in adj[u] for u in range(n)):
                admissible+=1
    return canonical,autos,admissible

@lru_cache(None)
def no_isolates(n):
    return sum((-1)**i*comb(n,i)*2**comb(n-i,2) for i in range(n+1))

@lru_cache(None)
def zero_target(n):
    return sum(comb(n,a)*comb(n-a,b)*no_isolates(a)*no_isolates(b)
               for a in range(n+1) for b in range(n-a+1))

def orbit_count(m,u,v):
    a,b=1,u
    if m==0:return a
    for j in range(1,m):a,b=b,u*b+j*v*a
    return b

def count(n,mask):
    adj=graph(n,mask)
    # A C4 need not be induced: two vertices with >=2 common neighbors suffice.
    if any(len(adj[u]&adj[v])>=2 for u,v in edges(n)): return None
    unseen=set(range(n)); isolated=0; types=Counter()
    while unseen:
        u=unseen.pop(); comp={u}; todo=[u]
        while todo:
            for v in adj[todo.pop()]:
                if v in unseen:unseen.remove(v);comp.add(v);todo.append(v)
        k=len(comp)
        if k==1:isolated+=1;continue
        vs=sorted(comp)
        local=sum(1<<i for i,(x,y) in enumerate(edges(k)) if vs[y] in adj[vs[x]])
        canonical,a,s=connected_type(k,local)
        types[(k,canonical,a,s)]+=1
    res=zero_target(isolated)
    for (k,_,a,s),m in types.items():
        res*=orbit_count(m,0 if k==2 else 2*s,a if k==2 else 2*a)
    return res

if __name__=='__main__':
    exe=sys.argv[1] if len(sys.argv)>1 else './mpf_oracle111'
    for n in range(7):
        observed=dict(tuple(map(int,l.split())) for l in subprocess.check_output([exe,str(n)],text=True).splitlines())
        tested=positive=0
        for mask in range(1<<len(edges(n))):
            expected=count(n,mask)
            if expected is None:continue
            assert expected==observed.get(mask,0),(n,mask,expected,observed.get(mask,0))
            tested+=1; positive+=expected>0
        print(f'n={n}: all {tested} C4-free targets agree; {positive} factorable; Z={zero_target(n)}',flush=True)
