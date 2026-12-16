"""Exact coefficient checks for the R3.2 primitive and its stretch.
All identities proved analytically for arbitrary distinct complex nodes.
This program independently checks real/integer/rational specializations.
"""
from fractions import Fraction as Q
from itertools import combinations
from math import prod
import random


def subs(n,m): return list(combinations(range(n),m))

def coeffs(t,m):
    n=len(t); pp=[prod(t[i]-t[j] for j in range(n) if j!=i) for i in range(n)]
    return {I:prod((t[i]-t[j])**2 for i,j in combinations(I,2))/prod(pp[i] for i in I) for I in subs(n,m)}

def lower(p,t,m):
    n=len(t)
    return {I:sum(t[j]*p[tuple(sorted(I+(j,)))] for j in range(n) if j not in I) for I in subs(n,m-1)}

def raise_(p,t,m):
    return {I:sum(t[j]*p[tuple(x for x in I if x!=j)] for j in I) for I in subs(len(t),m+1)}

def verify(t,m):
    n=len(t); e=[Q(1)]*n
    p=coeffs(t,m)
    assert all(p.values())
    assert not any(lower(p,e,m).values())
    assert not any(lower(p,t,m).values())
    ep=raise_(p,e,m)
    assert all(ep[J]==(-1)**m*p[tuple(i for i in range(n) if i not in J)] for J in subs(n,m+1))
    if 0 not in t:
        q={I:v/prod(t[i] for i in I) for I,v in p.items()}
        fq=lower(q,e,m)
        assert not any(lower(fq,e,m-1).values())
        P0=prod(-x for x in t)
        deriv=[prod(t[i]-t[j] for j in range(n) if j!=i) for i in range(n)]
        for J,z in fq.items():
            v=-prod((t[i]-t[j])**2 for i,j in combinations(J,2))*prod(t[i]/deriv[i] for i in J)/P0
            assert z==v
        efq=raise_(fq,e,m-1)
        total=sum(t)
        assert all(efq[I]/v==1+prod(t[i] for i in I)**2/prod(t)*(2*sum(t[i] for i in I)-total) for I,v in q.items())
        assert any(efq[I]!=3*v for I,v in q.items())
    else:
        z=t.index(0); rem=[i for i in range(n) if i!=z]
        q={I:p[tuple(sorted(tuple(rem[i] for i in I)+(z,)))]/prod(t[rem[i]] for i in I) for I in subs(n-1,m-1)}
        assert all(q.values())
        assert not any(lower(q,[Q(1)]*(n-1),m-1).values())
    return len(p)

rng=random.Random(30132); ncases=0; ncoeff=0
for m in range(2,7):
    n=2*m+1
    for _ in range(12):
        t=list(map(Q,rng.sample(range(-80,81),n)))
        ncoeff+=verify(t,m); ncases+=1
        if 0 not in t:
            t[rng.randrange(n)]=Q(0)
            ncoeff+=verify(t,m); ncases+=1
print(f'checked {ncases} exact rational node configurations, {ncoeff} primitive coefficients, m=2..6')
