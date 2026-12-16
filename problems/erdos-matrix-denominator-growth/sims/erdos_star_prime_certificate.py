#!/usr/bin/env python3
"""Finite exact sanity checks for the star-forest prime construction.
The asymptotic theorem uses Matomaki--Shao and the short-interval PNT;
these finite checks are not evidence for the analytic estimates themselves.
"""
from fractions import Fraction as F
from math import gcd, isqrt, prod, factorial
from itertools import combinations


def prime_trial(p):
    if p < 2:
        return False
    if p % 2 == 0:
        return p == 2
    return all(p % q for q in range(3, isqrt(p) + 1, 2))


def params(r):
    L = factorial(r - 2)
    k = tuple(1 + j * L for j in range(r - 1))
    c = tuple(j + 1 for j in k)
    Q = L * prod(k)
    # n = 0 modulo prod(k); n = 3 modulo L.
    a = prod(k)
    residue = (a * ((3 * pow(a, -1, L)) % L)) % Q
    return k, c, Q, residue


def recover(n, k, p):
    d = tuple(n - j - 1 for j in k)
    assert min(d) > 0
    assert all(gcd(x, y) == 1 for x, y in combinations(d, 2))
    P = prod(d)
    K = tuple(k[j] * prod(d[i] for i in range(len(d)) if i != j) for j in range(len(d)))
    assert all(gcd(K[j], d[j]) == 1 for j in range(len(d)))
    m = tuple((p * pow(K[j], -1, d[j])) % d[j] for j in range(len(d)))
    return d, P, m


def arithmetic(n, k, m):
    d = tuple(n - j - 1 for j in k)
    P = prod(d)
    s = sum((F(kj * mj, dj) for kj, mj, dj in zip(k, m, d)), F(0))
    q = n * P + sum(kj * mj * (P // dj) for kj, mj, dj in zip(k, m, d))
    assert F(q, P) == n + s
    assert sum(m) <= n and sum(kj * mj for kj, mj in zip(k, m)) <= n
    assert recover(n, k, q) == (d, P, m)
    # Exact margin numerators: every center loses k_j entries of n/d_j;
    # every leaf loses one entry of n/d_j. Other rows/columns lose none.
    for kj, dj in zip(k, d):
        assert 1 + F(kj + 1, dj) == F(n, dj)
        assert n * (1 + F(kj, dj)) + s - F(n * kj, dj) == n + s
        assert n * (1 + F(1, dj)) + s - F(n, dj) == n + s
    return q, s


def main():
    # Concrete degree-four prime denominator with a full finite trial-division check.
    k, c, Q, residue = params(4)
    assert (k, Q, residue) == ((1, 3, 5), 30, 15)
    n = 75
    delta = F(1, 8 * sum(k[1:]))
    d = tuple(n - j - 1 for j in k)
    assert all(F(1, dj) < delta for dj in d[1:])
    hit = None
    for m0 in range(1, d[0]):
        m = (m0, 1, 1)
        q, s = arithmetic(n, k, m)
        if F(1, 4) < s < F(1, 2) and prime_trial(q):
            hit = (n, k, m, q, s)
            break
    assert hit is not None
    print('degree-4 prime witness:', hit)
    # Further exact CRT and margin checks in degrees 4..8. These are not
    # prime-distribution experiments; q is allowed to be composite.
    for r in range(4, 9):
        k, c, Q, residue = params(r)
        n = residue + Q
        while n <= 16 * sum(k):
            n += Q
        d = tuple(n - j - 1 for j in k)
        delta = F(1, 8 * sum(k[1:]))
        m = (d[0] // 3,) + tuple(max(1, int(delta * dj / 2)) for dj in d[1:])
        q, s = arithmetic(n, k, m)
        assert F(1, 4) < s < F(1, 2)
        assert all(0 < F(mj, dj) < delta for mj, dj in zip(m[1:], d[1:]))
        print('degree', r, 'exact CRT/margin PASS; n=', n, 'digits(q)=', len(str(q)))
    print('PASS: all exact finite checks')


if __name__ == '__main__':
    main()
