#!/usr/bin/env python3
"""Exact diagnostics for nested forbidden permutation boards and corner counts."""
from fractions import Fraction
from itertools import combinations_with_replacement, permutations
from math import factorial, sqrt, log, ceil
import random


def count_nested(n, fs):
    z = 1
    for i, f in enumerate(fs):
        z *= max(0, n-i-f)
    return z * factorial(n-len(fs))


def brute(n, fs, perms):
    return sum(all(p[i] >= f for i, f in enumerate(fs)) for p in perms)


def corner(x, hs):
    r = len(hs)
    groups = [x, *hs, x]
    actual = sum(groups[i]*groups[j] for i in range(r+1)
                 for j in range(1, r+2) if i < j)
    h = sum(hs)
    expected = x*x+2*x*h+(h*h-sum(v*v for v in hs))//2
    assert actual == expected
    # Count forbidden individual cells directly using block endpoints.
    b = [i for i, sz in enumerate(groups) for _ in range(sz)]
    assert sum(i < j for i in b[:x+h] for j in b[x:]) == expected
    return expected


def main():
    boards = 0
    for n in range(1, 7):
        perms = list(permutations(range(n)))
        for f0 in combinations_with_replacement(range(n+1), n):
            fs = f0[::-1]
            z = count_nested(n, fs)
            assert z == brute(n, fs, perms), (n, fs, z)
            # Exact product upper bound before applying 1-u <= exp(-u).
            bound = Fraction(1)
            for f in fs:
                bound *= Fraction(n-f, n)
            assert Fraction(z, factorial(n)) <= bound
            boards += 1
    rng = random.Random(29012026)
    for n in (7, 8):
        perms = list(permutations(range(n)))
        for _ in range(64):
            fs = tuple(sorted((rng.randrange(n+1) for _ in range(n)), reverse=True))
            assert count_nested(n, fs) == brute(n, fs, perms)
            boards += 1
    corners = 0
    for r in range(1, 10):
        for x in range(1, 6):
            for _ in range(20):
                hs = [rng.randrange(1, 7) for _ in range(r)]
                corner(x, hs)
                corners += 1
    # Floating diagnostic for the asymptotic threshold (not a proof).
    a = 1/sqrt(2)
    tau = sqrt(2)-1
    beta = 1-a
    s = tau/a
    C = 2+sqrt(2)
    K = 1-log(C)+s*log(a/2)-(beta*log(beta)+tau*log(tau))/a+s
    # Solve y = C_r [log(e d/y) + s log r + H0] by bisection.
    H0 = -(beta*log(beta)+tau*log(tau))/a
    vals = []
    for L in (100, 1000, 10000, 100000):
        r = ceil(a*L/2)
        Cr = C/(1-tau/(2*r))
        lo, hi = 1.0, 10*L
        for _ in range(100):
            y = (lo+hi)/2
            if y > Cr*(1+L-log(y)+s*log(r)+H0): hi = y
            else: lo = y
        vals.append((L, hi/C-L+tau*log(L)))
    assert abs(vals[-1][1]-K) < 0.001
    print(f'{boards} exact nested boards; {corners} exact corner counts')
    print('second-order residuals:', vals, 'limit:', K)


if __name__ == '__main__':
    main()
