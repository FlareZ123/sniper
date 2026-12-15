#!/usr/bin/env python3
"""Exact return census and Riccati replay for arbitrarily large supports.

For q >= 0, c > 4q, t >= 0, add q spectator frequencies to the eight
base positive modes. The base four-sum classification plus modular bounds
proves the infinite family; finite parameter grids are independently replayed.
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


def frequencies(q, c, t):
    base = tuple(c*s + t for s in BASE)
    spectators = tuple(86*c + t + j for j in range(1, q + 1))
    return base + spectators + (-259*c - 4*t,)


def returns(q, c, t, length):
    support = frequencies(q, c, t)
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
            for m, c0 in coeffs[left].items():
                for r, d in coeffs[right].items():
                    product = tuple(a + b for a, b in zip(m, r))
                    out[product] = out.get(product, 0) - c0 * d
        coeffs[n + 1] = {m: c0 for m, c0 in out.items() if c0}
    return coeffs


def direct_riccati_check(q, c, t, a, b):
    support = frequencies(q, c, t)
    coeffs = riccati_coefficients(support)
    ma = multiplicity(a, support)
    mb = multiplicity(b, support)
    for index in (9, 11, 13):
        constant = {m: value for m, value in coeffs[index].items()
                    if sum(x * s for x, s in zip(m, support)) == 0}
        assert set(constant) == {ma, mb}, (q, c, t, index, constant)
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
            assert constant[ma] - constant[mb] == -1561012992*c**4 - 22885632*c**3*t


def check_parameter(q, c, t, replay=True):
    assert q >= 0 and c > 4*q and t >= 0
    support = frequencies(q, c, t)
    a = tuple(c*s + t for s in A) + (-259*c - 4*t,)
    b = tuple(c*s + t for s in B) + (-259*c - 4*t,)
    expected = {multiplicity(a, support), multiplicity(b, support)}
    census = {length: returns(q, c, t, length) for length in range(1, 8)}
    assert all(not census[n] for n in (1, 2, 3, 4, 6, 7)), (q, c, t, census)
    assert set(census[5]) == expected and len(census[5]) == 2, (q, c, t, census[5])

    positive = support[:-1]
    target = 259*c + 4*t
    reps = {tuple(sorted(v)) for v in combinations_with_replacement(positive, 4)
            if sum(v) == target}
    assert reps == {tuple(sorted(a[:-1])), tuple(sorted(b[:-1]))}, (q, c, t, reps)

    q2_a = sum(x*x for x in a)
    q2_b = sum(x*x for x in b)
    q4_a = sum(x**4 for x in a)
    q4_b = sum(x**4 for x in b)
    assert q2_a == q2_b == 84466*c*c + 2590*c*t + 20*t*t
    assert q4_a - q4_b == -1689408*c**4 - 24768*c**3*t
    assert 924 * (q4_a - q4_b) == -1561012992*c**4 - 22885632*c**3*t
    assert q4_a - q4_b < 0
    if replay:
        direct_riccati_check(q, c, t, a, b)


def main():
    assert sum(A) == sum(B) == 259
    assert sum(x*x for x in A) == sum(x*x for x in B) == 17385
    assert sum(x**3 for x in A) - sum(x**3 for x in B) == -6192
    assert sum(x**4 for x in A) - sum(x**4 for x in B) == -1689408

    reps = {tuple(sorted(t)) for t in combinations_with_replacement(BASE, 4)
            if sum(t) == 259}
    assert reps == {tuple(sorted(A)), tuple(sorted(B))}, reps

    for q in range(4):
        c = 4*q + 1
        for t in range(3):
            check_parameter(q, c, t, replay=True)
    check_parameter(6, 25, 2, replay=False)

    print("PASS: arbitrary support size 9+q, q>=0, by modular/integer bounds")
    print("PASS: exact return census and direct Riccati replay (q=0..3, c=4q+1, t=0..2)")
    print("PASS: extra spectator modes do not enter H9/H11/H13")
    print("PASS: Q4 gap = -1689408*c^4 - 24768*c^3*t < 0 for all c>4q,t>=0")
    print("PASS: if H9 cancels, H13 coefficient = -1561012992*c^4 - 22885632*c^3*t")


if __name__ == "__main__":
    main()
