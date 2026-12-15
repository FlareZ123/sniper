#!/usr/bin/env python3
"""Exact diagnostics for unrestricted R_Q(2^b p^a)=2^b+p^a-1.
No external libraries. Finite tests are not the all-parameter proof.
"""
from fractions import Fraction as Q
from itertools import product
import random


def prime_power_support(a, p):
    """Count exact Fourier support by cyclotomic irreducibility and averaging."""
    m = len(a)
    r = int(sum(a) != 0)
    e = 1
    while e < m:
        d = e * p
        assert m % d == 0
        s = [sum(a[j::d]) for j in range(d)]
        if any(s[j + k*e] != s[j] for j in range(e) for k in range(1, p)):
            r += d - e
        e = d
    assert e == m
    return r


def mixed_checks():
    """Exhaustive ternary pairs at 3,5,7 and exact descending averages."""
    tested = 0
    shifted = 0
    descents = 0
    for p in (3, 5, 7):
        vals = list(product((-1, 0, 1), repeat=p))
        info = [(a, prime_power_support(a, p), len(set(a)) > 1) for a in vals]
        for u, ru, _ in info:
            for v, rv, vary in info:
                h0 = 2*u[0]*v[0]
                h1 = u[1]*v[-1] + v[1]*u[-1]
                if h0 == h1 or h0+(p-1)*h1 == 0:
                    continue
                if any(u[j]*v[-j]+v[j]*u[-j] != h1 for j in range(2, (p+1)//2)):
                    continue
                for t in (1, 2, 4, 8, 16, 33):
                    assert ru+t*rv >= p+t
                    if vary:
                        assert ru+t*rv >= p+2*t-1
                    tested += 1
                shifted += int(h1 != 0)
    # Build many p-power mixed-delta-plus-constant identities by lifting a
    # constant nonzero factor. The average descents are exact rational lists.
    for p, exponent in ((3, 2), (3, 3), (3, 4), (5, 2), (7, 2)):
        m = p**exponent
        for alpha, beta, c in product((-3, -1, 1, 2), (-2, -1, 0, 1, 2), (-2, -1, 1, 3)):
            if alpha+m*beta == 0:
                continue
            for swap in (False, True):
                u = [Q(beta, 2*c) for _ in range(m)]
                u[0] += Q(alpha, 2*c)
                v = [Q(c)]*m
                if swap:
                    u, v = v, u
                a, b = Q(alpha), Q(beta)
                while len(u) > 1:
                    n = len(u)
                    assert all(u[j]*v[-j]+v[j]*u[-j] == (a if j == 0 else 0)+b for j in range(n))
                    assert a/n+b != 0
                    ru, rv = prime_power_support(u, p), prime_power_support(v, p)
                    vary = len(set(v)) > 1
                    for t in (1, 2, 4, 8, 33):
                        assert ru+t*rv >= n+t
                        assert not vary or ru+t*rv >= n+2*t-1
                        tested += 1
                    d = n//p
                    ub = [sum(u[j::d])/p for j in range(d)]
                    vb = [sum(v[j::d])/p for j in range(d)]
                    assert ru-prime_power_support(ub, p) in (0, n-d)
                    assert rv-prime_power_support(vb, p) in (0, n-d)
                    u, v, a = ub, vb, a/p
                    descents += 1
                assert 2*u[0]*v[0] == a+b != 0
    return tested, shifted, descents


def divisors(n):
    return [d for d in range(1, n+1) if n%d == 0]


def divide_exact(a, b):
    a = a[:]
    assert b[-1] == 1
    out = [0]*(len(a)-len(b)+1)
    for k in range(len(out)-1, -1, -1):
        c = a[k+len(b)-1]
        out[k] = c
        for j, v in enumerate(b):
            a[k+j] -= c*v
    assert all(v == 0 for v in a)
    return out


def cyclotomic_polys(n):
    phi = {}
    for d in divisors(n):
        a = [-1]+[0]*(d-1)+[1]
        for e, p in phi.items():
            if d%e == 0:
                a = divide_exact(a, p)
        phi[d] = a
    return phi


def exact_rank(a, phi):
    r = 0
    n = len(a)
    for d, p in phi.items():
        s = [sum(a[j::d]) for j in range(d)]
        for k in range(d-1, len(p)-2, -1):
            c = s[k]
            if c:
                off = k-len(p)+1
                for j, v in enumerate(p):
                    s[off+j] -= c*v
        if any(s):
            r += len(p)-1
    return r


def fooling(a):
    return a[0] == 1 and all(a[j]*a[-j] == 0 for j in range(1, len(a)))


def rank_checks():
    exhaustive = 0
    samples = 0
    folds = 0
    rng = random.Random(130)
    # Complete signed-value census at 6 and 12; arbitrary rational values
    # are handled by the proof, not by this bounded census.
    for n, q, m in ((6, 2, 3), (12, 4, 3)):
        phi = cyclotomic_polys(n)
        best = n
        for seq in product(((0,0),(1,0),(-1,0),(0,1),(0,-1)), repeat=n//2-1):
            a = [1]+[0]*(n-1)
            for j, (u, v) in enumerate(seq, 1):
                a[j], a[-j] = u, v
            assert fooling(a)
            r = exact_rank(a, phi)
            assert r >= q+m-1
            best = min(best, r)
            exhaustive += 1
        assert best == q+m-1
    # Independent random general signed matrices, and explicit CRT equality
    # constructions with arbitrary orientation at every odd inverse pair.
    for q, m in ((2, 9),(4, 9),(8, 3),(16, 3),(32, 3),(64, 3),
                 (8, 5),(16, 5),(32, 5),(16, 9),(32, 9),(16, 27)):
        n = q*m
        phi = cyclotomic_polys(n)
        for k in range(8):
            a = [1]+[0]*(n-1)
            for j in range(1, n//2):
                if rng.randrange(2):
                    a[j] = rng.randrange(-4, 5)
                else:
                    a[-j] = rng.randrange(-4, 5)
            assert fooling(a)
            assert exact_rank(a, phi) >= q+m-1
            samples += 1
            h = [0]*m
            for j in range(1, (m+1)//2):
                h[j] = rng.randrange(2)
                h[-j] = 1-h[j]
            a = [int(j%q == 0)-h[j%m] for j in range(n)]
            assert fooling(a)
            assert exact_rank(a, phi) == q+m-1
            samples += 1
            table = [[int(x == 0)-h[y] for y in range(m)] for x in range(q)]
            d = q
            while d > 1:
                z = d//2
                f0 = [sum(Q(table[x][y]) for x in range(0,q,d))/(q//d) for y in range(m)]
                fz = [sum(Q(table[x][y]) for x in range(z,q,d))/(q//d) for y in range(m)]
                alpha = Q(d,q)
                assert f0 == [alpha-v for v in h]
                assert fz == [-Q(v) for v in h]
                u = [a+b for a,b in zip(f0,fz)]
                v = [a-b for a,b in zip(f0,fz)]
                assert set(v) == {alpha}
                for y in range(m):
                    rhs = 2*alpha*(int(y==0)+alpha-1)
                    assert u[y]*v[-y]+v[y]*u[-y] == rhs
                if d < q:
                    assert 2*alpha/m+2*alpha*(alpha-1) < 0
                d //= 2
                folds += 1
    return exhaustive, samples, folds


if __name__ == '__main__':
    a,b,c = mixed_checks()
    d,e,f = rank_checks()
    print(f'PASS: {a} weighted mixed identities; {b} nonzero shifts; {c} quotient descents; '
          f'{d} exhaustive signed matrices; {e} exact rank samples; {f} binary folds')
