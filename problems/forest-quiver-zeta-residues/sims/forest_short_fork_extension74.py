#!/usr/bin/env python3
"""Exact diagnostics for new all-field cases, not a proof by enumeration."""
from collections import Counter
from fractions import Fraction as F
from itertools import accumulate
from random import Random
from forest_two_source_agent74 import literal, fac, mul, add, shift, leading_degree


def short_terms(a,A,b,r,c):
    """H terms as (monomial degree, sign, numerator exponents, denominator)."""
    C=A[-1]+c; d=r+b; M=C+d; S=sum(A)
    yield S,(-1)**(len(A)+1),[M+r],[d,M-b,M-r]+[M+i for i in a]+A
    for j,i in enumerate(a):
        if i==r:continue
        v=sum(i-h for h in a[:j]); sg=(-1)**j
        e=d+v
        if i<r:e-=r-i;sg=-sg
        yield e,sg,[2*M,abs(i-r)],[d,M-r,M-i,i+b,M+i]+[M+i-k for k in A]+[abs(i-h) for h in a if h!=i]


def numerator(terms):
    """Clear all unit factors exactly; retain no floating-point arithmetic."""
    ts=list(terms);d0=min(t[0] for t in ts);common=Counter()
    for e,s,num,den in ts:common|=Counter(den)
    return add(*(shift(fac(num+list((common-Counter(den)).elements())),e-d0,s) for e,s,num,den in ts))


def eval_terms(terms,x):
    def p(es):
        q=F(1)
        for k in es:q*=1-x**k
        return q
    return sum(s*x**e*p(n)/p(d) for e,s,n,d in terms)


def positive_c(a,A,b,r,g):
    return 1+(-(A[-1]+b+r+1))%g


def main():
    rng=Random(7412);counts=Counter()
    for _ in range(160):
        l=rng.randrange(1,6);p=rng.randrange(1,6)
        a=list(accumulate(rng.choices(range(1,5),k=l)))
        A=list(accumulate(rng.choices(range(1,5),k=p),initial=a[-1]))[1:]
        b,r,c=rng.choices(range(1,7),k=3);x=rng.choice([F(3,2),F(2),F(4,3)])
        assert eval_terms(short_terms(a,A,b,r,c),x)==literal(a,A,[b],[b+r],c,x)
        counts['transfer']+=1
    for _ in range(120):
        # L>=2, P odd, r<a, S=r+b, x^(a-r)=2.
        a=list(accumulate([rng.randrange(2,7)]+rng.choices(range(1,6),k=rng.randrange(1,5))))
        A=list(accumulate(rng.choices(range(1,6),k=rng.choice([1,3,5])),initial=a[-1]))[1:]
        r=rng.randrange(1,a[0]);b=sum(A)-r;g=a[0]-r;c=positive_c(a,A,b,r,g)
        assert leading_degree(numerator(short_terms(a,A,b,r,c)),g)==a[1]-r
        counts['light critical']+=1
        # L>=2, P even, a<r<A2, S=a+b, x^(r-a)=2.
        a=list(accumulate([rng.randrange(1,6),rng.randrange(2,7)]+rng.choices(range(1,6),k=rng.randrange(0,4))))
        A=list(accumulate(rng.choices(range(1,6),k=rng.choice([2,4,6])),initial=a[-1]))[1:]
        g=rng.randrange(1,a[1]-a[0]);r=a[0]+g;b=sum(A)-a[0];c=positive_c(a,A,b,r,g)
        assert leading_degree(numerator(short_terms(a,A,b,r,c)),g)==a[1]-a[0]
        counts['heavy below gap critical']+=1
        # L=2, P even, r>A2, S=a+b, x^(A2-a)=2: real ratio proof.
        a=list(accumulate(rng.choices(range(1,7),k=2)))
        A=list(accumulate(rng.choices(range(1,6),k=rng.choice([2,4,6])),initial=a[-1]))[1:]
        g=a[1]-a[0];r=a[1]+rng.randrange(1,7);b=sum(A)-a[0];c=positive_c(a,A,b,r,g)
        assert leading_degree(numerator(short_terms(a,A,b,r,c)),g)>=0
        counts['two outer critical']+=1
        # Single outer arms, S=D<T, right inner length one; exact sign.
        a0=rng.randrange(1,6);A=list(accumulate(rng.choices(range(1,6),k=rng.randrange(2,7)),initial=a0))[1:]
        b=sum(A)-a0;r=a0+rng.randrange(1,7);c=rng.randrange(1,7)
        # W has sign (-1)^P; F_L has sign (-1)^(P+1), F_R positive.
        for x in (F(4,3),F(3,2),F(2)):
            h=literal([a0],A,[b],[b+r],c,x)
            assert h>0
            counts['single outer real sign']+=1
    print(dict(counts))

if __name__=='__main__':main()
