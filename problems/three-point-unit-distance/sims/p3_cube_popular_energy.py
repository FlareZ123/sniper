#!/usr/bin/env python3
"""Exact popular-difference energy profile for the nodal cube construction.

A_r = {-1,0,1}^r in Z^r has |A_r|=3^r, zero-sum triples 7^r,
and additive energy 19^r.  For the Reiher--Schoen threshold
r_{A-A}(d) >= rho |A| with rho=7^r/9^r, this script computes the
fraction of additive energy on popular differences exactly.
"""
from fractions import Fraction
from math import comb, sqrt


def popular_energy(r: int) -> tuple[int, int]:
    total = 19**r
    popular = 0
    for k0 in range(r + 1):
        for k1 in range(r - k0 + 1):
            k2 = r - k0 - k1
            # A one-coordinate difference has representation count
            # 3 (d=0), 2 (d=+/-1), or 1 (d=+/-2).
            count = comb(r, k0) * comb(r - k0, k1) * 2 ** (k1 + k2)
            multiplicity = 3**k0 * 2**k1
            if multiplicity * 3**r >= 7**r:
                popular += count * multiplicity**2
    return popular, total


def main() -> None:
    q = (9 + 8 * sqrt(2 / 3) + 2 * sqrt(1 / 3)) / (19 * sqrt(7 / 9))
    print(f"Chernoff factor q = {q:.12f} < 1")
    print("r | size | zero-sum triples | energy | popular-energy fraction")
    for r in (1, 2, 3, 5, 10, 20, 50, 100):
        p, e = popular_energy(r)
        print(f"{r:3d} | {3**r} | {7**r} | {e} | {Fraction(p, e)}")


if __name__ == "__main__":
    main()
