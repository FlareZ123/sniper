#!/usr/bin/env python3
"""Cyclic endpoint phase masks; pure-axis difference compatibility."""
from itertools import product
from functools import lru_cache
from cliques import max_cliques

@lru_cache(None)
def phase_pairs(m):
    classes=[(1<<j)|(1<<(m-j))for j in range(1,m//2+1)]
    return tuple((sum(c for c,t in zip(classes,z)if t==1),sum(c for c,t in zip(classes,z)if t==2)) for z in product(range(3),repeat=len(classes)))

def phase_compat(p,q,m,f,r):
    a=(p[0]-q[0])%m;b=(p[1]-q[1])%m
    if a==b==0:return False
    if (a==0 or f>>a&1) and not f>>b&1:return False
    if (b==0 or r>>b&1) and not r>>a&1:return False
    return True

@lru_cache(None)
def phase_members(m,f,r):
    P=list(product(range(m),repeat=2))
    G=[sum(1<<j for j,q in enumerate(P)if j!=i and not phase_compat(p,q,m,f,r))for i,p in enumerate(P)]
    C=max_cliques(G)
    return tuple(tuple(i for i,c in enumerate(C)if c>>p&1)for p in range(m*m))

@lru_cache(None)
def phase_counts(m,f,r):
    P=list(product(range(m),repeat=2));G=[sum(1<<j for j,q in enumerate(P)if j!=i and phase_compat(p,q,m,f,r))for i,p in enumerate(P)]
    C=max_cliques(G)
    return tuple(max((c&M).bit_count()for c in C)for M in [sum(1<<j for j,(l,r)in enumerate(P)if l+r<=s)for s in range(2*m-1)])

@lru_cache(None)
def phase_universal(m):return tuple(map(max,zip(*(phase_counts(m,f,r)for f,r in phase_pairs(m)))))

if __name__=='__main__':
 for m in range(2,8):print(m,phase_pairs(m),phase_universal(m))
