#!/usr/bin/env python3
"""Finite diagnostics for the analytic periodic Euler-product theorem.
No external dependencies. Exact integer mock-theta dissections, exact rational
orbit collapse, independent truncated product comparison in finite fields.
The transcendence proof is not a finite-prefix inference.
"""
from fractions import Fraction
from random import Random
from math import gcd, lcm


def mul_factor(a, d, exponent, mod=None):
    n = len(a)-1
    if exponent >= 0:
        for _ in range(exponent):
            for i in range(n, d-1, -1):
                a[i] -= a[i-d]
                if mod: a[i] %= mod
    else:
        for _ in range(-exponent):
            for i in range(d,n+1):
                a[i] += a[i-d]
                if mod: a[i] %= mod


def product(n, e, mod=None):
    a=[1]+[0]*n
    for d in range(1,n+1): mul_factor(a,d,e(d),mod)
    return a


def orbit_weight(r,p,e):
    M=len(e); seen={}; xs=[]; r%=M
    while r not in seen:
        seen[r]=len(xs); xs.append(e[r]); r=r*p%M
    s=seen[r]; h=len(xs)-s
    return (sum(p**i*xs[i] for i in range(s)) +
            Fraction(p**s*sum(p**i*xs[s+i] for i in range(h)),1-p**h))


def collapsed(n,p,e):
    a=[1]+[0]*n
    for d in range(1,n+1):
        if d%p==0: continue
        E=orbit_weight(d,p,e)
        # Only low digits whose factor degree <= n can contribute.
        z=d; k=0
        while z<=n: z*=p; k+=1
        m=p**k
        digit_value=(E.numerator*pow(E.denominator,-1,m))%m
        z=d
        while z<=n:
            mul_factor(a,z,digit_value%p,p)
            digit_value//=p; z*=p
    return a


def mock(n,omega=True):
    # Independent literal Eulerian sums; exact integer coefficients.
    a=[0]*(n+1); den=[1]+[0]*n
    j=0
    while True:
        shift=(2 if omega else 1)*j*(j+1)+(1 if omega else 0)
        if shift>n: break
        d=2*j+1
        if omega: mul_factor(den,d,-2)
        else:
            # nu(-q) = sum q^(j(j+1))/(q;q^2)_(j+1).
            mul_factor(den,d,-1)
        for i in range(n+1-shift): a[i+shift]+=den[i]
        j+=1
    return a


def eta_quotient(n,exponents):
    return product(n, lambda d:sum(e for j,e in exponents.items() if d%j==0))


def main():
    rng=Random(63261209); N=128; ncases=zero=0
    for p in (2,3,5,7,11):
        for M in range(1,21):
            for _ in range(5):
                e=[rng.randrange(-5,6) for _ in range(M)]
                a=product(N,lambda d:e[d%M],p)
                b=collapsed(N,p,e)
                assert a==b,(p,M,e)
                ncases+=1
            # Construct a genuinely cancelling periodic pattern via Frobenius.
            b=[rng.randrange(-3,4) for _ in range(M)]
            e=[p*b[d%M]-(b[(d//p)%M] if d%p==0 else 0) for d in range(p*M)]
            assert all(orbit_weight(d,p,e)==0 for d in range(1,lcm(p,len(e))+1) if d%p)
            assert product(N,lambda d:e[d%len(e)],p)==[1]+[0]*N
            assert collapsed(N,p,e)==[1]+[0]*N
            zero+=1
    k=512; o=mock(4*k+2); v=mock(2*k+1,False)
    a=eta_quotient(k,{1:-6,2:9,4:-2})
    b=eta_quotient(k,{1:-4,2:3,4:2})
    c=eta_quotient(k,{1:-2,2:3})
    assert o[1::4]==a
    assert o[2::4]==[2*x for x in b]
    assert v[::2]==c
    # nu(-q) odd coefficient at 2m+1 is omega(q) coefficient m,
    # equivalently q*omega(q) coefficient m+1.
    assert v[1::2]==o[1:k+2]
    print(f'PASS: {ncases} random periodic exponent collapses; {zero} exact zero-orbit identities; {4*(k+1)} exact dissection coefficient checks')

if __name__=='__main__': main()
