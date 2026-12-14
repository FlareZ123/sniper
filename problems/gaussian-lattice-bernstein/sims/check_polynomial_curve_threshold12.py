#!/usr/bin/env python3
"""Exact arithmetic checks for the degree-m Gaussian lattice curve family."""
from fractions import Fraction
from math import comb, factorial


def check(H: int, m: int) -> None:
    assert H >= 1 and m >= 2
    n = 16 * H * H
    kappa = 16 ** (2 * m) * H ** (2 * m - 1)
    t = [Fraction(j, 16 * n) for j in range(n)]

    # Every sample center lies exactly on kappa^{-1} Z^2.
    for tj in t:
        x = H * tj
        y = H * tj**m
        assert (kappa * x).denominator == 1
        assert (kappa * y).denominator == 1

    # The m-th forward difference is exactly m!/kappa.
    vals = [H * t[j] ** m for j in range(m + 1)]
    delta_m = sum((-1) ** (m - j) * comb(m, j) * vals[j]
                  for j in range(m + 1))
    assert delta_m == Fraction(factorial(m), kappa)

    # e < 3 and 3*(3/5)^16 < 1/1000 imply a remainder < 2/1000.
    assert Fraction(3 * 3**16, 5**16) < Fraction(1, 1000)
    assert Fraction(2, 1000) < Fraction(1, 100)


if __name__ == "__main__":
    for H in range(1, 7):
        for m in range(2, 9):
            check(H, m)
    assert 3 * 3**16 * 1000 < 5**16
    print("PASS: 42 exact lattice/finite-difference families; interpolation bound; rational constant")
