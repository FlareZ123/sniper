#!/usr/bin/env python3
"""Exact diagnostics for the pairwise deletion theorem (not premises of proof)."""
from fractions import Fraction as F
from math import comb, factorial
from functools import lru_cache
from random import Random

@lru_cache(None)
def comps(n, r):
    if r == 1:
        return ((n,),)
    return tuple((i,) + a for i in range(n + 1) for a in comps(n - i, r - 1))

@lru_cache(None)
def split_polynomial(N):
    return tuple(comb(N, i) * comb(N + 2, i + 1) for i in range(N + 1))

def conv(a, b):
    c = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            c[i+j] += x*y
    return tuple(c)

def coefficient(a, i):
    return a[i] if 0 <= i < len(a) else 0

def moments(n, u, a):
    Z = E = Q = F12 = F11 = F22 = F(0)
    for m in comps(n, len(u)):
        alpha = tuple(x + 1 for x in m)
        w = F(1)
        for x, v in zip(m, u):
            w *= v**x / (factorial(x) * factorial(x+1))
        S = sum(x*y for x, y in zip(alpha, a))
        Z += w
        E += w*S
        Q += w*(S*S - sum(x*y*y for x, y in zip(alpha, a)))
        F12 += w*alpha[0]*alpha[1]
        F11 += w*alpha[0]*(alpha[0]-1)
        F22 += w*alpha[1]*(alpha[1]-1)
    return Z, E/Z, Q/Z, F12/Z, F11/Z, F22/Z

def main():
    ratio_checks = 0
    for L in range(65):
        for A in range(L+1):
            g = conv(split_polynomial(A), split_polynomial(L-A))
            for l in range(1, L//2+1):
                assert g[l-1]*(L-l+1)*(L-l+2) >= g[l]*l*(l+1)
                ratio_checks += 1
    coefficient_checks = 0
    for r in range(2, 6):
        for n in range(1, 7):
            for N in comps(2*n, r):
                g = (1,)
                p = (1,)
                for i, x in enumerate(N):
                    h = split_polynomial(x)
                    g = conv(g, h)
                    p = conv(p, tuple((j+1)*v for j, v in enumerate(h)) if i < 2 else h)
                assert coefficient(p, n) - coefficient(p, n+1) <= coefficient(g, n)
                coefficient_checks += 1
    rng = Random(351234)
    moment_checks = 0
    for r in range(2, 5):
        for n in range(1, 9):
            for _ in range(20):
                u = tuple(F(rng.randrange(1, 12), rng.randrange(1, 8)) for i in range(r))
                a = tuple(F(rng.randrange(0, 9), rng.randrange(1, 6)) for i in range(r))
                z0 = moments(n-1, u, a)[0]
                z, e, q, p, d1, d2 = moments(n, u, a)
                z1, _, q1, p1, d11, d22 = moments(n+1, u, a)
                R = z0*z1/(z*z)
                A, h = sum(a), max(a)
                assert R >= F(n, n+2) and q1 >= q
                assert R*p1 >= p-1 and R*d11 == d1 and R*d22 == d2
                assert R*q1 >= (e-A)*(e+A-h)
                if h and (n*h*h >= 2*A*(A-h) or e >= h+A*(A-h)/h):
                    assert R*q1 >= (e-h)**2
                moment_checks += 1
    # Rank-five one-sided aggregate obstruction: constant positive a; one b=1,
    # all other b=0; r=t=5, k=6, gamma=(2,1,1,1,1); u=(1,0,0,0,0)
    # R=1/3, E=k, Lambda^2=k(k+1)/3; G=2-sqrt(14/15)>1.
    # Strict failure persists at small positive u by continuity, and is only
    # an obstruction to the aggregate payment, not a counterexample to ID.
    k = 6
    assert F(k*(k+1),3)*F(2,k*(k-1)) == F(14,15) < 1
    print(f'PASS {ratio_checks} exact pair-split ratios; {coefficient_checks} marked convolution coefficients; {moment_checks} rational moment checks; exact rank-five obstruction 14/15.')

if __name__ == '__main__':
    main()
