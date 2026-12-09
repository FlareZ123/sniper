#!/usr/bin/env python3
"""Exact rational check of the near-perfect hole-mass averaging identity.

The weights are the positive unit-degree weights from
problems/additive-permutation-generation/im-results/exact-incidence-spectrum-agent11.md.
No floating-point arithmetic is used.
"""
from collections import defaultdict
from fractions import Fraction
from itertools import combinations
from math import comb


def additive_weights(n):
    assert n >= 5 and n % 2 == 1
    r = (n - 1) // 2
    R = r * (r + 1)
    labels = tuple(range(-r, r + 1))
    edges = {}
    degrees = [{x: Fraction(0) for x in labels} for _ in range(3)]
    for a in labels:
        for b in labels:
            c = -a - b
            if c not in labels:
                continue
            v = max(abs(a), abs(b), abs(c))
            s, t = sorted((abs(a), abs(b), abs(c)))[:2]
            w = s * t
            numerator = (
                2 * R * (r - 1) * (r + 2)
                + 2 * n * (3 * R + 2) * v
                + 21 * R * v * v
                - 6 * n * v**3
                + 6 * (n * v - R) * w
            )
            weight = Fraction(numerator, 12 * n * R * R)
            assert weight > 0
            edges[(a, b, c)] = weight
            degrees[0][a] += weight
            degrees[1][b] += weight
            degrees[2][c] += weight
    assert all(degrees[p][x] == 1 for p in range(3) for x in labels)
    assert sum(edges.values(), Fraction(0)) == n
    return labels, edges


def hole_family(labels, m):
    subsets = [(frozenset(s), sum(s)) for s in combinations(labels, m)]
    by_sum = defaultdict(list)
    for subset, total in subsets:
        by_sum[total].append(subset)
    family = []
    for A, sa in subsets:
        for B, sb in subsets:
            for C in by_sum.get(-sa - sb, ()):
                family.append((A, B, C))
    return family


def lambda_holes(S, edges):
    A, B, C = S
    return sum(
        (weight for (a, b, c), weight in edges.items()
         if a in A and b in B and c in C),
        Fraction(0),
    )


def available_mass(S, edges):
    A, B, C = S
    return sum(
        (weight for (a, b, c), weight in edges.items()
         if a not in A and b not in B and c not in C),
        Fraction(0),
    )


def check(n, m):
    labels, edges = additive_weights(n)
    Hm = hole_family(labels, m)
    Hprev = hole_family(labels, m - 1)
    assert Hm and Hprev

    sum_lambda = sum((lambda_holes(S, edges) for S in Hm), Fraction(0))
    sum_available = sum((available_mass(S, edges) for S in Hprev), Fraction(0))
    assert sum_lambda == sum_available, "double-counting identity failed"

    h_m = Fraction(len(Hm), comb(n, m) ** 3)
    h_prev = Fraction(len(Hprev), comb(n, m - 1) ** 3)
    actual = sum_lambda / len(Hm)
    avg_T = sum_available / len(Hprev)
    corrected = (
        Fraction(m, n - m + 1) ** 3
        * h_prev / h_m
        * avg_T
    )
    claimed_uniform = Fraction(m**3, n**2) * h_prev / h_m
    rho = Fraction(n**2, (n - m + 1) ** 3) * avg_T

    assert actual == corrected, "corrected averaged identity failed"
    if m == 2:
        assert rho == Fraction(3 * n * n, 3 * n * n + 1)
    return {
        "n": n,
        "m": m,
        "|H_m|": len(Hm),
        "|H_(m-1)|": len(Hprev),
        "E_U Lambda": actual,
        "E_Uprev T": avg_T,
        "A1 claimed formula": claimed_uniform,
        "rho": rho,
        "claimed formula exact": actual == claimed_uniform,
        "difference": actual - claimed_uniform,
    }


if __name__ == "__main__":
    for n, m in ((5, 2), (5, 3), (7, 2), (7, 3)):
        print(check(n, m))
