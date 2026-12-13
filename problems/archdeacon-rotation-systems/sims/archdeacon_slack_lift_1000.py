#!/usr/bin/env python3
"""Exact extension of the Archdeacon local-slack congruence recurrence to m=1000.

All arithmetic is integer arithmetic; no floating-point values enter the proof.
The recurrence is justified in nine-point-incidence-agent49.md.
"""
from fractions import Fraction
from math import comb, gcd


def next_bound(m: int, previous: int):
    denominator = m - 7
    lower = (m * previous + denominator - 1) // denominator
    coefficient_p = 94 * comb(m - 4, 3)
    coefficient_u = 10 * comb(m - 5, 2)  # T(X)=2u(X)
    modulus = gcd(coefficient_p, coefficient_u)
    residue = (2184 * comb(m, 7)) % modulus
    value = lower + (residue - lower) % modulus
    assert value >= lower
    assert value % modulus == residue
    return value, lower, modulus, residue


def main():
    bounds = {9: 4}
    rows = {}
    for m in range(10, 1001):
        value, lower, modulus, residue = next_bound(m, bounds[m - 1])
        bounds[m] = value
        rows[m] = (lower, modulus, residue)
        # The normalized lower bound is nondecreasing by the deletion step.
        assert value * comb(m - 1, 7) >= bounds[m - 1] * comb(m, 7)

    assert bounds[19] == 12012
    assert bounds[999] == 46711801043959716
    assert bounds[1000] == 47041088664790920
    assert comb(1000, 7) == 194280608456793000
    assert rows[1000] == (47041088664612000, 989030, 0)

    mean_slack = Fraction(bounds[1000], comb(1000, 7))
    assert mean_slack == Fraction(27744997679, 114587378475)
    finite_constant = Fraction(79, 235) + mean_slack / 3290
    assert finite_constant == Fraction(18108769370147, 53856067883250)
    asymptotic_constant = Fraction(8, 3) * finite_constant
    assert asymptotic_constant == Fraction(72435077480588, 80784101824875)
    assert asymptotic_constant > Fraction(13612, 15181)

    print("m=999:", bounds[999])
    print("m=1000 lower/modulus/residue:", rows[1000])
    print("m=1000:", bounds[1000])
    print("C(1000,7):", comb(1000, 7))
    print("mean slack:", mean_slack)
    print("finite constant:", finite_constant)
    print("asymptotic coefficient:", asymptotic_constant)
    print("PASS: exact recurrence and coefficient checks")


if __name__ == "__main__":
    main()
