#!/usr/bin/env python3
"""Exact diagnostics for the flexible CRT and Selberg-weight identities.
No asymptotic claim is inferred from this finite diagnostic.
"""
from collections import Counter
from fractions import Fraction
from math import gcd, prod, lcm
from random import Random


def primes(n):
    a = bytearray(b'\x01') * (n + 1)
    a[:2] = b'\x00\x00'
    for p in range(2, int(n ** 0.5) + 1):
        if a[p]:
            a[p*p:n+1:p] = b'\x00' * ((n-p*p)//p+1)
    return [p for p in range(2, n+1) if a[p]]


def powers(d):
    out = []
    for p in primes(d):
        q = p
        while p*q <= d:
            q *= p
        out.append(q)
    return out


def pow2(n):
    assert n >= 1
    return 1 << (n.bit_length() - 1)


def base_fill(H, b, qs):
    m = pow2(b-1)
    odd = [q for q in qs if q % 2]
    D = m * prod(odd)
    used = Counter()
    r = H
    for q in odd:
        v = q * pow2((b-1)//q)
        coin = D//v
        c = (H * pow(coin, -1, q)) % q
        used[v] += c
        r -= c*coin
    assert r >= 0 and r % (D//m) == 0
    used[m] += r//(D//m)
    assert sum(c*(D//v) for v,c in used.items()) == H
    return D, used


def flexible(b, d, families):
    qs = powers(d)
    m = pow2(b-1)
    D = m * prod(q for q in qs if q % 2)
    P = prod(p for p,A in families)
    used = Counter()
    mass_num = 0
    allowed = set(range(1,b))
    for p,A in families:
        Dp = prod(A)
        u = len(A)
        coefficient = (D//Dp)*(P//p)
        h = u*Dp + ((-pow(coefficient,-1,p)-u*Dp) % p)
        a = h
        for q in A:
            c = h*pow(Dp//q,-1,q) % q
            used[p*q] += c
            a -= c*(Dp//q)
            allowed.add(p*q)
        assert a >= 0 and a % Dp == 0
        # The denominator p itself need not be blue.
        used[p*A[0]] += (a//Dp)*A[0]
        mass_num += h*coefficient
    assert (D*P-1-mass_num) % P == 0
    H = (D*P-1-mass_num)//P
    D2, fill = base_fill(H,b,qs)
    assert D2 == D
    used.update(fill)
    assert all(v in allowed for v,c in used.items() if c)
    assert sum(Fraction(c,v) for v,c in used.items()) == 1-Fraction(1,D*P)
    assert sum(used.values()) < max(used)
    return D*P


def selberg(z, bad):
    pool = [p for p in primes(z-1) if p >= 3 and bad%p]
    sf = {1:(1,Fraction(1),Fraction(1))}
    for p in pool:
        for a,(mu,g,h) in list(sf.items()):
            if a*p < z:
                sf[a*p] = (-mu,g*Fraction(2,p),h*Fraction(2,p-2))
    G = sum(h for mu,g,h in sf.values())
    y = {a:mu*h/G for a,(mu,g,h) in sf.items()}
    lam = {}
    for a,(mu,g,h) in sf.items():
        lam[a] = sum(sf[r//a][0]*v for r,v in y.items() if r%a==0)/g
    assert lam[1] == 1 and all(abs(v) <= 1 for v in lam.values())
    Q = sum(lam[a]*lam[b]*sf[a][1]*sf[b][1]/sf[gcd(a,b)][1]
            for a in sf for b in sf)
    assert Q == 1/G


def main():
    rng = Random(341205)
    outer = [p for p in primes(30000) if p > 10000]
    trials = 0
    for d in (12,20,30,40,60):
        qs = powers(d)
        for _ in range(40):
            b = rng.randrange(10000,30000)
            ps = rng.sample(outer,rng.randrange(2,12))
            families = []
            for p in ps:
                A = rng.sample(qs,rng.randrange(max(3,len(qs)//2),len(qs)+1))
                families.append((p,A))
            C = flexible(b,d,families)
            assert C > prod(ps)
            trials += 1
    checks = 0
    for z in range(5,65,3):
        for bad in (1,3,5,15,77,105,143,1001):
            selberg(z,bad)
            checks += 1
    print(f'PASS {trials} heterogeneous CRT identities; {checks} exact Selberg quadratic-form identities')


if __name__ == '__main__':
    main()
