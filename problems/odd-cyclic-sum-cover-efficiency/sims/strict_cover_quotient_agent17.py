#!/usr/bin/env python3
"""Finite diagnostics, not a proof of the strict-cover theorem."""
from collections import Counter
from math import gcd, isqrt

def valuation(x, p=3):
    assert x
    v = 0
    while x % p == 0:
        x //= p
        v += 1
    return v

def periodic_dynamics():
    modulus = 3**7
    checks = Counter()
    for c in range(0, 90, 3):
        def F(x):
            return (x*x-c) % modulus
        def P(x):
            return F(F(x))
        for x in range(modulus):
            if x % 3 not in (0, 1):
                continue
            y = P(x)
            if y == x:
                continue
            h = (y-x) % modulus
            v = valuation(h)
            if x % 3 == 0:
                assert (P(y)-y) % (3**(v+1)) == 0
                checks['contracting'] += 1
            elif v <= 5:
                h3 = (P(P(y))-x) % modulus
                assert h3 and valuation(h3) == v+1, (c,x,v,h3)
                checks['lifting'] += 1
    return checks

def divisors(n):
    a = []
    for d in range(1, isqrt(n)+1):
        if n % d == 0:
            a.append(d)
            if d*d != n:
                a.append(n//d)
    return sorted(a)

def ramanujan():
    max_q = 350
    mu = [0]*(max_q+1)
    mu[1] = 1
    for n in range(2, max_q+1):
        mu[n] = -sum(mu[d] for d in divisors(n) if d != n)
    total = 0
    for q in range(1, max_q+1):
        if gcd(q, 6) != 1:
            continue
        sums = 0
        for e in divisors(q):
            vals = [sum(d*mu[e//d] for d in divisors(gcd(e,g))) for g in range(e)]
            phi = sum(gcd(i,e)==1 for i in range(e))
            omega = sum(1 for p in divisors(e)[1:] if len(divisors(p))==2)
            assert sum(map(abs,vals)) == 2**omega*phi
            sums += sum(map(abs, vals))*(q//e)
            total += e
        assert sums <= q*len(divisors(q*q))
    return total

def orbit_orders():
    total = 0
    for q in range(5, 4000, 2):
        if gcd(q,3) != 1:
            continue
        for d in divisors(q):
            if d == 1:
                continue
            orbit = set()
            x = 1
            while x not in orbit:
                orbit.add(x)
                x = 3*x % d
            orbit |= {(-x)%d for x in orbit}
            h = len(orbit)
            assert h >= 4 and h % 2 == 0
            assert d <= (3**(h//2)+1)//2
            total += 1
    for a in range(2,20):
        for b in range(2,20):
            assert ((3**a+1)//2)*((3**b+1)//2) <= (3**(a+b)+1)//2
    return total

if __name__ == '__main__':
    print('period diagnostics:', dict(periodic_dynamics()))
    print('Ramanujan coefficient checks:', ramanujan())
    print('multiplier-order checks:', orbit_orders())
