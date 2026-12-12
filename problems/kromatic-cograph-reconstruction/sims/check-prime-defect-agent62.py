#!/usr/bin/env python3
"""Exact mod-p^2 highest-defect and p-family checks."""
from math import comb, gcd
from fractions import Fraction
from random import Random


def mulmod(a,b,m):
    out=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b):
                if y:out[i+j]=(out[i+j]+x*y)%m
    return out


def shifted_power_product(p,counts):
    a=[1]
    for k,n in enumerate(counts):
        e=p**k
        b=[comb(e,i)*(-1)**(e-i)%(p*p) for i in range(e+1)]
        b[0]=(b[0]+1)%(p*p)
        for _ in range(n):a=mulmod(a,b,p*p)
    return a


def check(p,counts):
    P=shifted_power_product(p,counts)
    E=sum(n*p**k for k,n in enumerate(counts))
    assert len(P)==E+1 and P[-1]==1 and all(x%p==0 for x in P[:-1])
    nz=[i for i,x in enumerate(P[:-1]) if x]
    k0=next((k for k,n in enumerate(counts) if k>=1 and n%p),None)
    if k0 is None:assert not nz
    else:assert max(nz)==E-p**(k0-1)


if __name__=='__main__':
    rng=Random(62)
    for p in (3,5,7,11):
        for _ in range(40):
            check(p,[rng.randrange(1,p+1),rng.randrange(p+1),rng.randrange(p+1)])
        # p copies of one type and one copy of the other; both densities tied.
        a,b=2*p,2*p-1
        c,d=2*p*(2*p-1),p
        assert c+d==p*(a+b)
        assert Fraction(a*b,a+b)==Fraction(c*d,c+d)
        E=2*p; A=p*a+c; s=p
        K=p*(a+b)+c+d; M=p*a*b+c*d
        assert gcd(E,s,A-s)==p
        assert gcd(gcd(K+s,M+s*K),gcd(s*M,A))%p==0
        assert (p+1)%(E//p)==(p-1)%(E//p)==0
        check(p,[p,1])
    print('160 mod-p^2 products and four exact prime families passed.')
