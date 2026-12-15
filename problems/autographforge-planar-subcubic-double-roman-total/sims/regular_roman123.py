"""Finite diagnostics for the regular double Roman counterexample proof.
The asymptotic existence theorem is analytic, not a sampled graph claim.
"""
from collections import Counter, defaultdict
from itertools import combinations
from fractions import Fraction
from random import Random


def matchings(V):
    if not V:
        yield ()
        return
    u = V[0]
    for i, v in enumerate(V[1:], 1):
        for M in matchings(V[1:i]+V[i+1:]):
            yield ((u,v),)+M


def edge(u,v):
    return (min(u,v),max(u,v))


def neighbors(edges,W):
    N=set()
    for u,v in edges:
        if u in W: N.add(v)
        if v in W: N.add(u)
    return N


def check_symmetry():
    checks=0
    for m in (2,4,6,8,10):
        allmatch=list(matchings(tuple(range(m))))
        for w in range(m//2+1):
            W=set(range(w))
            hist=defaultdict(Counter)
            for M in allmatch:
                T=frozenset(neighbors(M,W)-W)
                hist[len(T)][T]+=1
            for k,counts in hist.items():
                assert len(counts)==len(list(combinations(range(w,m),k)))
                assert len(set(counts.values()))==1
                checks+=1
    return checks


def degrees(E,m):
    out=[0]*m
    for (u,v),k in E.items():
        assert u!=v and k>0
        out[u]+=k; out[v]+=k
    return out


def simplify(E,m,r):
    E=Counter(E)
    initial=sum(k-1 for k in E.values())
    switches=0
    while any(k>1 for k in E.values()):
        u,v=next(e for e,k in E.items() if k>1)
        forbidden={u,v}|neighbors(E,{u,v})
        x,y=next(e for e in E if not (set(e)&forbidden))
        for e in ((u,v),(x,y)):
            E[e]-=1
            if E[e]==0: del E[e]
        for e in (edge(u,x),edge(v,y)):
            assert e not in E
            E[e]=1
        switches+=1
        assert degrees(E,m)==[r]*m
    assert switches<=initial
    return E,switches


def check_switches():
    rng=Random(123)
    checks=0
    for r in (2,3,4,5,8):
        m=4+4*r+2
        for trial in range(50):
            E=Counter()
            for _ in range(r):
                p=list(range(m));rng.shuffle(p)
                E.update(edge(p[i],p[i+1]) for i in range(0,m,2))
            assert degrees(E,m)==[r]*m
            E2,s=simplify(E,m,r)
            assert max(E2.values())==1
            assert degrees(E2,m)==[r]*m
            for _ in range(25):
                W={i for i in range(m) if rng.random()<0.3}
                N=neighbors(E,W);N2=neighbors(E2,W)
                assert len(N2-N)<=4*s
                checks+=1
    return checks


def constants():
    d=2**25; L=2**20; a=(d+1)*L; m=d*a//2; r=d-2
    eps=Fraction(1,6)
    assert d%4==0 and m%2==0 and m>4*r+4
    assert d>=12/eps**2 and d>=24
    # ln(d) < 25 since ln(2)<1; hence the strict exponential gap.
    assert eps**2*d/16384 > Fraction(3,2)*(1+25)+2
    assert eps**2*d*a/4096 > 4*r*r
    # e^(-a/56) <= 56/a; hence the size event has probability > 1/2.
    assert Fraction(56*r,a)<Fraction(1,2)
    # Union failure <=2(2a+1)e^(-2a) < 1/4 via e^(2a) >= (2a)^3/6.
    assert Fraction(2*(2*a+1)*6,(2*a)**3)<Fraction(1,4)
    return d,L,a,m


if __name__=='__main__':
    print('PASS: symmetry classes',check_symmetry())
    print('PASS: switch domination comparisons',check_switches())
    print('PASS: explicit sufficient constants (d,L,a,m)',constants())
