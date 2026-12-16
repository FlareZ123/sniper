#!/usr/bin/env python3
"""Exact rational diagnostics for the truncated Bernoulli tilt lemma.
The theorem is analytic; these tests check the projection identities using
independent exhaustive sums and exact Poisson-binomial probabilities.
"""
from fractions import Fraction as F
from itertools import product, combinations
from random import Random
from math import prod


def distribution(probs):
    z=[F(1)]
    for p in probs:
        out=[F(0)]*(len(z)+1)
        for j,c in enumerate(z):
            out[j]+=c*(1-p);out[j+1]+=c*p
        z=out
    return z


def verify(p,u,v,w,B,t,exhaustive=True):
    # p*u^2+(1-p)*v^2=1; u=sqrt(1-delta) is common.
    k=len(p); delta=1-u*u
    assert all(p[i]*u*u+(1-p[i])*v[i]*v[i]==1 for i in range(k))
    a=[p[i]*u+(1-p[i])*v[i] for i in range(k)]
    h=[1-x*x for x in a]
    alpha=[p[i]*w[i] for i in range(k)]
    A=sum(alpha); mu=A-B
    dd=distribution(h); ft=sum(dd[:t+1])
    es=(mu-delta*A)*ft
    moments=[]
    cache={}
    for i in range(k):
        key=tuple(h[:i]+h[i+1:])
        if key not in cache:cache[key]=distribution(key)
        others=cache[key]; edge=others[t] if t<len(others) else F(0)
        hit=p[i]*((1-delta)*ft+delta*a[i]*a[i]*edge)
        moments.append(hit); es+=delta*alpha[i]*a[i]*a[i]*edge
    assert es==-B*ft+sum(w[i]*moments[i] for i in range(k))
    assert sum(h)<=2*delta*sum(p)
    if exhaustive:
        en=F(0); eh=[F(0)]*k; eb=F(0)
        subsets=[S for j in range(min(t,k)+1) for S in combinations(range(k),j)]
        for y in product((0,1),repeat=k):
            prob=prod(p[i] if y[i] else 1-p[i] for i in range(k))
            W=F(0)
            for S in subsets:
                ss=set(S)
                W+=prod(((u if y[i] else v[i])-a[i]) if i in ss else a[i] for i in range(k))
            z=prob*W*W;en+=z
            for i in range(k):eh[i]+=z*y[i]
            eb+=z*(-B+sum(w[i]*y[i] for i in range(k)))
        assert (en,eh,eb)==(ft,moments,es)
    return mu, A, es


def main():
    rng=Random(1404891); cases=0
    for _ in range(60):
        k=rng.randrange(1,7); u=F(rng.randrange(0,4),4)
        v=[F(rng.randrange(5,14),4) for _ in range(k)]
        p=[(x*x-1)/(x*x-u*u) for x in v]
        w=[rng.randrange(1,8) for _ in range(k)]
        B=rng.randrange(1,20); t=rng.randrange(0,k+1)
        verify(p,u,v,w,B,t);cases+=1
    # Nontrivial truncations for larger numbers of leaves, all rational.
    for k in (40,80,150):
        # Delta=1, rare p from v close to 1; B chosen so mean is in [0,1).
        u=F(0);v=[F(k+2,k+1)]*k;p=[1-1/v[0]**2]*k;w=[1]*k
        A=sum(p);B=max(1,A.numerator//A.denominator);M=1;t=32*(M+1)
        mu,A,es=verify(p,u,v,w,B,t,False)
        assert mu<=M and A<=2*(M+1) and es<=-F(1,2)
        cases+=1
    print(f'PASS: {cases} exact rational projection / negativity cases')

if __name__=='__main__':main()
