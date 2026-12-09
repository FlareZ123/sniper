#!/usr/bin/env python3
"""Independent exact small-plane diagnostic for Agent29 Theorem 1 (not its proof)."""
from itertools import product
from functools import lru_cache
from math import isqrt


def plane(q):
    assert q in (2,3,4,5)
    def add(a,b): return a^b if q==4 else (a+b)%q
    def mul(a,b):
        if q!=4: return a*b%q
        z=0
        while b:
            if b&1: z^=a
            a <<= 1
            if a&4: a^=7  # x^2+x+1
            b >>= 1
        return z
    reps=[]
    for first in range(3):
        for tail in product(range(q),repeat=2-first):
            reps.append((0,)*first+(1,)+tail)
    def dot(u,v):
        a=0
        for x,y in zip(u,v): a=add(a,mul(x,y))
        return a
    return tuple(sum((1<<j) for j,v in enumerate(reps) if dot(u,v)==0) for u in reps)


def verify(q, exhaustive):
    masks=plane(q); N=q*q+q+1
    assert len(masks)==N
    assert all(m.bit_count()==q+1 for m in masks)
    assert all((masks[i]&masks[j]).bit_count()==1 for i in range(N) for j in range(i))
    full=(1<<N)-1
    m_bound=isqrt(q*(q+1)**2)-q
    k_bound=2*m_bound+1
    if exhaustive:
        @lru_cache(None)
        def longest(cov):
            return max((1+longest(cov|m) for m in masks if m&~cov),default=0)
        k=longest(0)
        assert k<=k_bound
        # All incidence-free rectangles, taking the full set of available lines
        # for each selected point subset; smaller line sets only decrease LHS.
        union=[0]*(1<<N)
        maxsquare=0
        for s in range(1,1<<N):
            b=s&-s
            union[s]=union[s^b]|masks[b.bit_length()-1]
            a=s.bit_count(); c=N-union[s].bit_count()
            assert a*c+q*(a+c)<=q*N
            maxsquare=max(maxsquare,min(a,c))
        assert maxsquare<=m_bound
        print(f'q={q}, N={N}, exact one-side maximum {k}, total {2*k}, bound {2*k_bound}, rectangle {maxsquare}, states {longest.cache_info().currsize}')
    else:
        print(f'q={q}, N={N}, all incidence identities pass, theoretical total bound {2*k_bound}')


if __name__=='__main__':
    for q in (2,3,4,5): verify(q,q<=4)
