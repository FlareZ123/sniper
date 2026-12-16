#!/usr/bin/env python3
"""Exact finite certificate for the unique top-socle inside-target theorem.

Uses the pinned noncyclic_inside81.py arithmetic/character routines.
The analytic proof handles all nonlisted profiles and all invariant types.
"""
from collections import Counter
from itertools import product
import random
from noncyclic_inside81 import C, low, coeff, char_contrast, add, neg, prime_carry, unit_triangle


def sieve(p, s, r):
    if p == 3 or r in (0, p - 2, p - 1):
        return True
    if r in (1, p - 3):
        return s % p in (0, p - 1)
    return False


def high(p, h, H, E, s, r):
    n, P, k = p * h, p ** E, p * s + r
    mu = n // P
    e = min(E - 1, H + 1 - E)
    J = sum(mu * p ** (j - 1) * sum(coeff(n, p ** j, k - u * p ** (j - 1))
                                    for u in range(1, p)) for j in range(2, e + 1))
    Cg = sum(coeff(n, P, k - i) for i in range(1, min(k, P - 1) + 1) if i % p)
    return J, Cg


def profiles():
    for p in (3, 5, 7, 11):
        H, h = 2, p ** 2
        while h < 2048:
            for E in range(2, H + 1):
                for s in range(max(p, p ** (E - 2)), (h - 1) // 2 + 1):
                    if (p >= 5 and h >= 140 and s >= 10) or (p == 3 and h >= 243 and s >= 12):
                        continue
                    for r in range(p):
                        if sieve(p, s, r) and p * s + r <= (p * h - 3) // 2:
                            yield p, h, H, E, s, r
            H, h = H + 1, h * p


def finite_margins():
    counts = Counter()
    fails = []
    for p, h, H, E, s, r in profiles():
        V = abs(low(p, h, s, r))
        J, Cg = high(p, h, H, E, s, r)
        if V <= J + 2 * Cg:
            fails.append((p, h, E, s, r))
        counts[p, h, E] += 1
    assert sum(counts.values()) == 1262, counts
    assert fails == [(3, 9, 2, 3, 1), (3, 9, 2, 3, 2), (3, 9, 2, 4, 0)], fails
    print('finite margins', sum(counts.values()), 'remaining', fails)


def raw(p, q, k, x, y, a):
    return sum((t * y + (k - t - 2 * j) * a - x) % q == 0
               for t in range(1, k + 1) for j in range(k - t + 1))


def Ares(p, r, X):
    return {(X - r + 2 * j) % p for j in range(r + 1)}


def A0(p, r, X, Z):
    return raw(p, p, r, X, Z, 1)


def CY(p, s, r, X, Y):
    A = Ares(p, r, X)
    return sum((u * Y) % p in A for u in range(1, s + 1))


def tot(p, s, r):
    return p * (p - 1) * s * s // 2 + (p - 1) * (r + 1) * s + r * (r + 1) // 2


def slice_checks():
    rng = random.Random(8127)
    raw_checks = shift_checks = low_checks = 0
    for p in (3, 5, 7, 11, 13, 17):
        zs = [z for z in range(p) if z not in (1, p - 1)]
        for _ in range(200):
            s, r, X = rng.randrange(0, 5 * p + 1), rng.randrange(p), rng.randrange(p)
            Z, Y = rng.choice(zs), rng.randrange(1, p)
            k = p * s + r
            small = s * (p * s + 2 * r + 1) // 2 + A0(p, r, X, Z)
            big = s * (s - 1) // 2 + CY(p, s, r, X, Y)
            assert raw(p, p, k, X, Z, 1) == small
            assert raw(p, p * p, k, p * X, Y, p) == big
            raw_checks += 2
            shift = rng.randrange(s // p + 1)
            assert CY(p, s, r, X, Y) - CY(p, s - p * shift, r, X, Y) == shift * (r + 1)
            shift_checks += 1
            h = p ** 3
            if s <= (h - 1) // 2:
                W = sum((-1) ** l * C(h, l) * tot(p, s - l, r) for l in range(s + 1))
                assert W == (-1) ** s * low(p, h, s, r)
                low_checks += 1
    print('literal slice raw', raw_checks, 'period shifts', shift_checks, 'signed low moments', low_checks)


def literal_c9_c3():
    p, es, mods, n = 3, (2, 1), (9, 3), 27
    a, zero = (3, 0), (0, 0)
    G = list(product(range(9), range(3)))
    index = {x: j for j, x in enumerate(G)}
    allowed = [y for y in G if y not in (a, (6, 0))]
    maxk = (n - 3) // 2
    dp = [[0] * n for _ in range(maxk + 1)]
    dp[0][index[zero]] = 1
    for y in allowed:
        shift = [index[add(x, neg(y, mods), mods)] for x in G]
        for k in range(maxk, 0, -1):
            for j, jj in enumerate(shift):
                dp[k][j] += dp[k - 1][jj]
    assert all(sum(dp[k]) == C(n - 2, k) for k in range(maxk + 1))
    incidence = {}
    for y in allowed:
        shift = [index[add(x, neg(y, mods), mods)] for x in G]
        rem = [[0] * n for _ in range(maxk)]
        rem[0][index[zero]] = 1
        for k in range(1, maxk):
            rem[k] = [dp[k][j] - rem[k - 1][jj] for j, jj in enumerate(shift)]
            assert min(rem[k]) >= 0
        incidence[y] = {(k, X): rem[k - 1][shift[index[(3 * X, 0)]]]
                        for k in range(2, maxk + 1) for X in range(3)}
    checks = count = 0
    for k in range(2, maxk + 1):
        for X in range(3):
            x = (3 * X, 0)
            vals = [incidence[y][k, X] for y in allowed]
            assert sum(vals) == k * dp[k][index[x]]
            assert min(vals) < max(vals), (k, X, vals)
            f0 = char_contrast(p, es, k, a, x, zero)
            assert any(char_contrast(p, es, k, a, x, y) != f0 for y in ((1, 0), (0, 1)))
            for y in allowed:
                assert char_contrast(p, es, k, a, x, y) - f0 == n * (-1) ** (k - 1) * (incidence[y][k, X] - incidence[zero][k, X])
                checks += 1
            count += 1
    assert count == 33 and checks == 825
    print('literal C9 x C3', count, 'nonuniform profiles,', checks, 'exact DP/character contrasts')


if __name__ == '__main__':
    finite_margins()
    slice_checks()
    literal_c9_c3()
