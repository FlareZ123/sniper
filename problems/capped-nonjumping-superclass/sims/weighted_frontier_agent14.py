#!/usr/bin/env python3
"""Exact arithmetic diagnostics for the weighted crossover, not a geometry test."""
from random import Random


def icbrt(x):
    lo, hi = 0, 1 << ((x.bit_length()+2)//3)
    while lo < hi:
        m = (lo+hi+1)//2
        if m**3 <= x: lo = m
        else: hi = m-1
    return lo


def ceildiv(a,b):
    return (a+b-1)//b


def cbrt_floor_ratio(a,b):
    return icbrt(a//b)


def cbrt_ceil_ratio(a,b):
    k = cbrt_floor_ratio(a,b)
    return k if b*k**3 == a else k+1


def check(p,q,m,n,g,a):
    assert 1 <= q <= p and 1 <= m <= p and 1 <= n <= q
    B2 = min(m,n*n)
    W, M = p*p*q*n, p*q*q*m
    I = min(W,M)
    if q*q*B2 <= p*p:
        assert I <= p**3
        return 0
    assert p**3 <= I
    assert p**4*q*q*B2 <= I*I <= p*p*q**4*B2**2
    # E/q < b, equivalently (E/q)^6 < b^6.
    assert I*I < q**6*B2**3
    # Direct star schedule, a is a positive integer proportional to
    # L(t+1)^(1/3). The following inequalities need only a>=1.
    r = max(1,cbrt_floor_ratio(I,(q*a*a)**3))
    s = cbrt_ceil_ratio(I*a**3,p**3)
    assert 1 <= r <= n and r*r <= m and s >= 1
    assert I <= (2*r*q*a*a)**3
    assert p**3*s**3 >= I*a**3
    assert p**3*s**3 <= 8*I*a**3
    A = min(p*n,q*m)
    assert A**3 <= (2*r*s*a)**3 * I
    assert (q*r)**3 <= I+q**3
    # Recursive schedule needs t/g>=2. Otherwise the bounded-t analytic
    # fallback applies when g=ceil(L(t+1)). No real logs are approximated.
    if I < (2*p*g)**3:
        return 1
    r = cbrt_floor_ratio(I,(q*g)**3)
    s = cbrt_floor_ratio(I,(p*g)**3)
    assert 1 <= s <= r < n and r*r <= m
    assert (q*g*r)**3 <= I <= (2*q*g*r)**3
    assert (p*g*s)**3 <= I <= (2*p*g*s)**3
    if W <= M:
        assert ceildiv(ceildiv(n,r),s*s) <= 8*g**3
        return 2
    assert ceildiv(ceildiv(m,r*r),s) <= 8*g**3
    return 3


def main():
    counts=[0]*4
    for p in range(1,26):
        for q in range(1,p+1):
            for m in range(1,p+1):
                for n in range(1,q+1):
                    for g,a in ((1,1),(2,2),(4,3)):
                        counts[check(p,q,m,n,g,a)]+=1
    rng=Random(1406)
    for _ in range(250000):
        p=rng.randrange(1,10**24)
        q=rng.randrange(1,p+1)
        if rng.randrange(3)==0: q=max(1,q//10**rng.randrange(24))
        m=rng.randrange(1,p+1)
        n=rng.randrange(1,q+1)
        if rng.randrange(2): m=max(1,m//10**rng.randrange(24))
        if rng.randrange(2): n=max(1,n//10**rng.randrange(24))
        g=rng.randrange(1,50); a=rng.randrange(1,20)
        counts[check(p,q,m,n,g,a)]+=1
    print('PASS terminal, small-scale, wire-cap, mark-cap:', counts, 'total:',sum(counts))

if __name__=='__main__': main()
