#!/usr/bin/env python3
"""Exact diagnostics for Desai Q17.4. No finite check is used as a proof."""
from fractions import Fraction as F
from itertools import combinations, permutations
from math import comb, log, sqrt, exp


def overlap(n, k):
    den = comb(n, k)
    return [(m, F(comb(k, m) * comb(n-k, k-m), den))
            for m in range(max(0, 2*k-n), k+1)]


def p2(m):
    assert m >= 2
    return F(1, 2) - F(1+(-1)**m, (m-1)*(m+2))


def xi(k, m):
    if m == 0:
        return 2*k*(k-1)
    a = k-m
    p = p2(m) if m >= 2 else F(0)
    return (m*(m-1)*p + F(2*a*(a-1), m+1)*(2+(m-1)*p)
            + F(2*a*(m+k), m)*(1+(m-1)*p))


def coeff(k, m):
    a = k-m
    return (m*(m-1) + F(2*a*(a-1)*(m-1), m+1)
            + F(2*a*(m+k)*(m-1), m))


def w(m):
    return F(4*m+2, m*(m+1)*(m+2))


def W(k, m):
    return F(m, m+2) + k*(k-m)*w(m)


def S(n, k):
    return sum(((-1)**m * p * W(k, m) for m, p in overlap(n,k) if m >= 2), F(0))


def kernel(n,k,s):
    return sum((p*(-s)**m for m,p in overlap(n,k)), F(0))


def order_cycle(n, support, order):
    result=list(range(n)); cycle=(support[0],)+order
    for a,b in zip(cycle,cycle[1:]+cycle[:1]): result[a]=b
    return result


def ordered_same_pairs(perm):
    seen=[False]*len(perm); value=0
    for v in range(len(perm)):
        if seen[v]: continue
        j=v; length=0
        while not seen[j]:
            seen[j]=True; length+=1; j=perm[j]
        value+=length*(length-1)
    return value


def direct_cycles(max_n=9):
    cases=cycles=0
    for n in range(2,max_n+1):
        for k in range(2,n+1):
            first=order_cycle(n,tuple(range(k)),tuple(range(1,k)))
            sums={}; counts={}
            for support in combinations(range(n),k):
                m=sum(v<k for v in support)
                for order in permutations(support[1:]):
                    second=order_cycle(n,support,order)
                    perm=[first[x] for x in second]
                    sums[m]=sums.get(m,0)+ordered_same_pairs(perm)
                    counts[m]=counts.get(m,0)+1
            for m,p in overlap(n,k):
                assert F(sums[m],counts[m]) == xi(k,m), (n,k,m)
                assert F(counts[m],sum(counts.values()))==p
                cases+=1
            cycles+=sum(counts.values())
    return cases,cycles


def algebra(max_n=64):
    cases=terms=0
    for n in range(2,max_n+1):
        for k in range(2,n+1):
            law=overlap(n,k); c=n-k; d=max(0,2*k-n)
            mu=F(k*k,n); V=F(k*k*c*c,n*n*(n-1))
            assert sum(p for m,p in law)==1
            assert sum(m*p for m,p in law)==mu
            assert sum((m-mu)**2*p for m,p in law)==V
            if k>n//2:
                assert law==[(d+m,p) for m,p in overlap(n,c)]
            ans=S(n,k)
            original=sum(((-1)**m*p*coeff(k,m)/((m-1)*(m+2))
                          for m,p in law if m>=2),F(0))
            partial=sum(((-1)**m*p*(1+F(k*k,m)+F(2*k*(k+1),m+1)
                     -F(3*k*k+6*k+2,m+2)) for m,p in law if m>=2),F(0))
            assert ans==original==partial
            for m,p in law:
                if m<2: continue
                assert W(k,m)==coeff(k,m)/((m-1)*(m+2))
                assert w(m)==F(1,m)+F(2,m+1)-F(3,m+2)
                assert W(k,m)>0
                terms+=1
            # Exact rational consequence of exp(-x) <= 1/(1+x).
            for s in (F(0),F(1,3),F(2,3),F(1)):
                value=kernel(n,k,s)
                assert value*value*(1+2*(1+s)*V)<=s**(2*d)
            cases+=1
    return cases,terms


def illustrative_windows():
    # Exact rational S, displayed as floats only for illustration.
    for n in (1000,10000,100000):
        k=max(2,round(n**(1/3))); c=round(sqrt(n)); h=round(sqrt(n*(log(n)+2*log(log(n)))))
        values=[float(S(n,k)),float(S(n,h)),float((-1)**n*S(n,n-c))]
        print(f'n={n}: cube-root {values[0]:.9g}; log-window {values[1]:.9g}; upper {values[2]:.9g}')
    print('Limits at chosen centers: 5/24, 1, exp(-2)=',exp(-2))


if __name__=='__main__':
    print('direct fixed-first cycle tests:',direct_cycles())
    print('exact overlap/weight/variance envelope tests:',algebra())
    illustrative_windows()
    print('PASS; examples and diagnostics only, analytic proof handles all n.')
