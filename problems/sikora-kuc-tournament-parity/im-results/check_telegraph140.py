#!/usr/bin/env python3
"""Independent checks of the A140 Poissonized exterior polynomial bridge.
Exact rational enumeration of realized arcs at small sizes, then numerical
Poisson sums with explicit absolute truncation bounds. Stdlib only.
"""
from fractions import Fraction as F
from itertools import product, combinations
from math import comb, exp, cosh, sinh, sqrt, factorial, fsum
import random


def exact_bridge():
    rng = random.Random(1401512)
    tests = 0
    for rep in range(8):
        d = 2 + rep % 2
        p = [F(i + 1, d * (d + 1) // 2) for i in range(d)]
        s = [[F(0) for _ in range(d)] for _ in range(d)]
        for i, j in combinations(range(d), 2):
            s[i][j] = rng.choice([F(-1), F(-1, 2), F(0), F(1, 3), F(1)])
            s[j][i] = -s[i][j]
        for n in range(5):
            edges = list(combinations(range(n), 2))
            q = F(rep % 4, 3)
            masks = [(k, S) for k in range(0, n + 1, 2) for S in combinations(range(n), k)]
            direct = {(k,c): F(0) for k in range(0,n+1,2) for c in (0,1)}
            for labels in product(range(d), repeat=n):
                wt = F(1)
                for x in labels: wt *= p[x]
                for bits in product((0, 1), repeat=len(edges)):
                    arc = [[0] * n for _ in range(n)]
                    prob = wt
                    for (i,j), b in zip(edges,bits):
                        prob *= (1 + (1-2*b)*s[labels[i]][labels[j]])/2
                        arc[i][j],arc[j][i] = b,1-b
                    if not prob: continue
                    for k,S in masks:
                        ns = set(S)
                        j0 = sum(sum(arc[i][j] for i in S)%2 for j in range(n) if j not in ns)
                        direct[k,0] += prob*q**j0
                        direct[k,1] += prob*q**(n-k-j0)
            for k in range(0,n+1,2):
                for c in (0,1):
                    rhs = F(0)
                    for X in product(range(d), repeat=k):
                        prob = F(1)
                        for x in X: prob *= p[x]
                        beta = F(0)
                        for y in range(d):
                            v = p[y]
                            for x in X: v *= s[x][y]
                            beta += v
                        a = (1+(-1)**c*beta)/2
                        rhs += prob*(a+q*(1-a))**(n-k)
                    assert direct[k,c] == comb(n,k)*rhs, (rep,n,k,c,direct[k,c],rhs)
                    tests += 1
    return tests


def compositions(n,d):
    if d == 1:
        yield (n,)
    else:
        for j in range(n+1):
            for r in compositions(n-j,d-1): yield (j,)+r


def poisson_cutoff(lam,t):
    # Tail cosh(t R) <= exp(|t|). The Poisson tail is bounded by the
    # first omitted term times a geometric series; no asymptotic estimate.
    n = max(25,int(lam+abs(t))+5)
    while True:
        first = exp(-lam)*lam**(n+1)/factorial(n+1)
        tail = exp(abs(t))*first/(1-lam/(n+2))
        if tail < 1e-13: return n,tail
        n += 1


def atomic_poisson(p,s,u,lam,t):
    d = len(p)
    nmax, tail = poisson_cutoff(lam,t)
    weights = [[exp(-lam*pi)*(lam*pi)**j/factorial(j) for j in range(nmax+1)] for pi in p]
    all_terms,even_terms = [],[]
    for n in range(nmax+1):
        for ns in compositions(n,d):
            wt = 1.
            for i,k in enumerate(ns): wt *= weights[i][k]
            R = 0.
            for i in range(d):
                v = p[i]*u[i]
                for j,k in enumerate(ns): v *= s[i][j]**k
                R += v
            term=wt*cosh(t*R)
            all_terms.append(term)
            if n%2==0: even_terms.append(term)
    return fsum(all_terms),fsum(even_terms),tail


def transitive_poisson(lam,t):
    nmax,tail=poisson_cutoff(lam,t)
    full,even=[],[]
    for n in range(nmax+1):
        # Dirichlet spacings of ordered iid uniforms: after symmetrization,
        # the fraction with positive sign is Beta(b,b), b=ceil(n/2).
        # b=0 corresponds to the two endpoints. Even moments follow by beta integration.
        b=(n+1)//2
        term=1.
        mgf=1.
        for j in range(200):
            term *= t*t/((2*j+2)*(2*b+2*j+1))
            mgf += term
            if term<1e-17*mgf: break
        else: raise AssertionError('series did not converge')
        x=exp(-lam)*lam**n/factorial(n)*mgf
        full.append(x)
        if n%2==0: even.append(x)
    return fsum(full),fsum(even),tail


def envelopes(lam,t):
    r=sqrt(lam*lam+t*t)
    return exp(-lam)*(cosh(r)+lam/r*sinh(r)),exp(-lam)*cosh(r)


def check_envelopes():
    rng=random.Random(5081140)
    tests=0
    for lam in (.25,1.,2.,4.,8.):
        for ratio in (0.,.2,.9,1.,1.5,2.5):
            t=ratio*lam
            a,b,tail=transitive_poisson(lam,t)
            A,B=envelopes(lam,t)
            assert abs(a-A)<=2e-12*max(1.,A)+tail, (lam,t,a,A)
            assert abs(b-B)<=2e-12*max(1.,B)+tail, (lam,t,b,B)
            tests+=2
    for rep in range(24):
        d=2+rep%3
        pp=[rng.randrange(1,9) for _ in range(d)]
        p=[x/sum(pp) for x in pp]
        s=[[0.]*d for _ in range(d)]
        for i,j in combinations(range(d),2):
            s[i][j]=rng.choice([-1.,-.7,-.3,0.,.2,.6,1.]);s[j][i]=-s[i][j]
        u=[rng.choice([-1.,-.5,0.,.3,1.]) for _ in range(d)]
        lam=(.25,1.,2.,4.)[rep%4]
        for ratio in (.7,1.,2.2):
            t=ratio*lam
            a,b,tail=atomic_poisson(p,s,u,lam,t)
            A,B=envelopes(lam,t)
            tol=2e-12*max(1.,A,B)+tail
            assert b<=B+tol, (rep,lam,t,b,B)
            assert a<=2*B+tol
            if t<=lam: assert a<=A+tol, (rep,lam,t,a,A)
            tests+=3
    return tests


if __name__=='__main__':
    exact=exact_bridge();numeric=check_envelopes()
    print(f'PASS exact exterior/Poisson coefficient identities={exact}; numerical envelopes/equality checks={numeric}; Poisson tail <1e-13')
