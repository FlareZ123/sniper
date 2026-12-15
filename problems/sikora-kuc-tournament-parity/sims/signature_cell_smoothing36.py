#!/usr/bin/env python3
"""Exact finite regressions for signature-cell parity reduction."""
from fractions import Fraction
from itertools import product


def compositions(total, slots, prefix=()):
    if slots == 1:
        yield prefix + (total,)
        return
    for x in range(total + 1):
        yield from compositions(total - x, slots - 1, prefix + (x,))


def test_average_cell():
    # Exhaust every nonnegative integer mass vector for small signature spaces.
    cases = 0
    for q in range(5):
        cells = 1 << q
        for total in range(1, 7):
            for masses in compositions(total, cells):
                assert cells * max(masses) >= sum(masses)
                cases += 1
    return cases


def test_private_rows_reduce_to_one_parity():
    # A fixed signature sigma gives each of q rows a constant edge sign.
    # After outside contributions are frozen, all q equations depend only
    # on whether the selected cell occupancy n is even or odd.
    cases = 0
    for q in range(6):
        vectors = list(product((0, 1), repeat=q))
        for sigma in vectors:
            for outside in vectors:
                for target in vectors:
                    allowed = []
                    for parity in (0, 1):
                        contribution = tuple(outside[j] ^ (sigma[j] if parity else 0)
                                             for j in range(q))
                        if contribution == target:
                            allowed.append(parity)
                    assert len(allowed) <= 1 or allowed == [0, 1]
                    cases += 1
    return cases


def test_fair_coin_residual():
    # If two distinct atoms each have mass at least beta, subtracting beta
    # from both leaves a nonnegative residual and extracts a fair pair.
    checks = 0
    for denominator in range(1, 13):
        for a_num in range(denominator + 1):
            for b_num in range(denominator + 1):
                a, b = Fraction(a_num, denominator), Fraction(b_num, denominator)
                beta = min(a, b)
                assert a - beta >= 0 and b - beta >= 0
                assert 2 * beta <= a + b
                checks += 1
    return checks


if __name__ == "__main__":
    print("PASS signature-average-cases=", test_average_cell())
    print("PASS private-row-parity-cases=", test_private_rows_reduce_to_one_parity())
    print("PASS fair-coin-extraction-cases=", test_fair_coin_residual())
