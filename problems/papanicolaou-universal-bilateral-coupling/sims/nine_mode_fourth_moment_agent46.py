#!/usr/bin/env python3
"""Exact return census and fourth-moment certificate for a nine-mode family.

Uses only Python's standard library. The base finite census is exact; its
translation to every integer t >= 0 is proved in the accompanying manuscript.
The sparse Riccati recursion independently checks H9, H11, and H13.
"""
from itertools import combinations_with_replacement
from fractions import Fraction

BASE = (52, 54, 55, 58, 60, 71, 82, 86)
A = (52, 54, 71, 82)
B = (55, 58, 60, 86)


def compositions(total, width, prefix=()):
    if width == 1:
        yield prefix + (total,)
        return
    for first in range(total + 1):
        yield from compositions(total - first, width - 1, prefix + (first,))


def frequencies(t):
    return tuple(s + t for s in BASE) + (-259 - 4*t,)


def returns(t, length):
    support = frequencies(t)
    return [m for m in compositions(length, len(support))
            if sum(a * s for a, s in zip(m, support)) == 0]


def multiplicity(values, support):
    return tuple(values.count(s) for s in support)


def riccati_coefficients(support, maximum=13):
    width = len(support)
    coeffs = [{} for _ in range(maximum + 1)]
    for i in range(width):
        monomial = tuple(1 if j == i else 0 for j in range(width))
        coeffs[1][monomial] = -1
    for n in range(1, maximum):
        out = {}
        for monomial, coefficient in coeffs[n].items():
            frequency = sum(a * s for a, s in zip(monomial, support))
            out[monomial] = out.get(monomial, 0) - frequency * coefficient
        for left in range(1, n):
            right = n - left
            for m, c in coeffs[left].items():
                for q, d in coeffs[right].items():
                    product = tuple(a + b for a, b in zip(m, q))
                    out[product] = out.get(product, 0) - c * d
        coeffs[n + 1] = {m: c for m, c in out.items() if c}
    return coeffs


def direct_riccati_check(t, a, b):
    support = frequencies(t)
    coeffs = riccati_coefficients(support)
    ma = multiplicity(a, support)
    mb = multiplicity(b, support)
    for index in (9, 11, 13):
        constant = {m: c for m, c in coeffs[index].items()
                    if sum(x * s for x, s in zip(m, support)) == 0}
        assert set(constant) == {ma, mb}, (t, index, constant)
        if index == 9:
            assert constant[ma] == constant[mb] == -1680
        if index == 11:
            assert constant[ma] == constant[mb]
        if index == 13:
            q2a = sum(x * s*s for x, s in zip(ma, support))
            q2b = sum(x * s*s for x, s in zip(mb, support))
            q4a = sum(x * s**4 for x, s in zip(ma, support))
            q4b = sum(x * s**4 for x, s in zip(mb, support))
            assert q2a == q2b
            expected_a = 5544 * (Fraction(-7, 12)*q2a*q2a + Fraction(1, 6)*q4a)
            expected_b = 5544 * (Fraction(-7, 12)*q2b*q2b + Fraction(1, 6)*q4b)
            assert (constant[ma], constant[mb]) == (expected_a, expected_b)
            assert constant[ma] - constant[mb] == -1561012992 - 22885632*t


def check_parameter(t):
    support = frequencies(t)
    a = tuple(s + t for s in A) + (-259 - 4*t,)
    b = tuple(s + t for s in B) + (-259 - 4*t,)
    expected = {multiplicity(a, support), multiplicity(b, support)}
    census = {length: returns(t, length) for length in range(1, 8)}
    assert all(not census[n] for n in (1, 2, 3, 4, 6, 7)), (t, census)
    assert set(census[5]) == expected and len(census[5]) == 2, (t, census[5])

    q2_a = sum(x*x for x in a)
    q2_b = sum(x*x for x in b)
    q4_a = sum(x**4 for x in a)
    q4_b = sum(x**4 for x in b)
    assert q2_a == q2_b
    assert q4_a - q4_b == -1689408 - 24768*t
    assert 924 * (q4_a - q4_b) == -1561012992 - 22885632*t
    assert q4_a - q4_b < 0
    direct_riccati_check(t, a, b)


def main():
    assert sum(A) == sum(B) == 259
    assert sum(x*x for x in A) == sum(x*x for x in B) == 17385
    assert sum(x**3 for x in A) - sum(x**3 for x in B) == -6192
    assert sum(x**4 for x in A) - sum(x**4 for x in B) == -1689408

    reps = {tuple(sorted(t)) for t in combinations_with_replacement(BASE, 4)
            if sum(t) == 259}
    assert reps == {tuple(sorted(A)), tuple(sorted(B))}, reps

    for t in range(9):
        check_parameter(t)

    print("PASS: exactly two length-five returns; no lengths 1-4, 6, 7 (t=0..8)")
    print("PASS: Q2 agrees on both returns for every t >= 0 by translation identity")
    print("PASS: Q4 gap = -1689408 - 24768*t < 0 for every t >= 0")
    print("PASS: direct sparse Riccati recursion matches H9/H11/H13 formulae (t=0..8)")
    print("PASS: if H9 cancels, H13 coefficient = -1561012992 - 22885632*t")


if __name__ == "__main__":
    main()
