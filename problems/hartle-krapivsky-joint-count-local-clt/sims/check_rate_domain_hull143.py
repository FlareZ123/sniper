#!/usr/bin/env python3
"""Exact-rational audit of the unlisted-type convex-hull decomposition.
This is a finite diagnostic for Section 6 of exact-rate-domain-agent21.md,
not a replacement for its arbitrary-parameter proof.
"""
from fractions import Fraction as F
from random import Random


def floor_q(x):
    return x.numerator // x.denominator


def convex_hull_decomposition(K, r, ell):
    assert K >= 1 and r >= 1 and ell >= 0 and r + ell >= K + 1
    r0 = max(F(1), F(K + 1) - ell)
    r0 = min(r0, r, F(K + 1))
    ell0 = F(K + 1) - r0
    assert F(1) <= r0 <= min(r, F(K + 1))
    assert F(0) <= ell0 <= ell

    theta = (r0 - 1) / K
    boundary = [(F(1), F(K), 1 - theta),
                (F(K + 1), F(0), theta)]

    u, v = r - r0, ell - ell0
    uf, vf = floor_q(u), floor_q(v)
    a, b = u - uf, v - vf
    increments = [
        (uf, vf, (1-a)*(1-b)),
        (uf+1, vf, a*(1-b)),
        (uf, vf+1, (1-a)*b),
        (uf+1, vf+1, a*b),
    ]
    support = [(x+i, y+j, p*q)
               for x, y, p in boundary
               for i, j, q in increments]
    assert sum(w for _, _, w in support) == 1
    assert sum(x*w for x, _, w in support) == r
    assert sum(y*w for _, y, w in support) == ell
    assert all(x >= 1 and y >= 0 and x+y >= K+1
               for x, y, w in support)


def main():
    rng = Random(20261213)
    for _ in range(10_000):
        K = rng.randrange(1, 11)
        H = F(rng.randrange(1, 30), rng.randrange(1, 12))
        A = F(rng.randrange(0, 60), rng.randrange(1, 12))
        B = H + F(rng.randrange(0, 80), rng.randrange(1, 12))
        if A + B < (K+1)*H:
            A = (K+1)*H - B
        r, ell = B/H, A/H
        convex_hull_decomposition(K, r, ell)

        if A > 0:
            e = min(H, A/F(K+1))/2
            H2, A2, B2 = H-e, A-K*e, B-e
            assert H2 > 0 and A2 >= 0 and B2 >= H2
            assert A2+B2 >= (K+1)*H2
            convex_hull_decomposition(K, B2/H2, A2/H2)
    print("PASS 10000 exact-rational hull and reserved-mass decompositions")


if __name__ == "__main__":
    main()
