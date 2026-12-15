#!/usr/bin/env python3
"""Exact D=11 exclusion for first-zero-one four-pair threshold cores.

Uses only integer arithmetic. The endpoint enumeration is independently
mirrored by FirstZeroOneD11Agent151.lean.
"""
from fractions import Fraction

D = 11
W = 2 * D + 1


def endpoint_rows():
    rows = []
    for b in range(1, D):
        for h in range(2, D):
            for bp in range(b + 1, D):
                for hp in range(b + 2, h):
                    if h < bp + 2 or b + h > D - 2 or bp + hp > D - 2:
                        continue
                    den = (bp - b) * h * (hp - 1) - b * (bp + 1) * (h - hp)
                    if den <= 0:
                        continue
                    num = 2 * h * hp * (bp - b)
                    if num % den:
                        continue
                    t = num // den
                    if t >= 5:
                        rows.append((b, h, bp, hp, t, den))
    return rows


def q(t, z):
    return 8 * z * z + t * (4 * z - 1)


EXPECTED = [
    (1, 5, 3, 3, 5, 12),
    (1, 6, 2, 3, 12, 3),
    (1, 6, 3, 3, 6, 12),
    (1, 7, 2, 3, 21, 2),
    (1, 7, 3, 3, 7, 12),
    (1, 8, 2, 3, 48, 1),
    (1, 8, 3, 3, 8, 12),
    (2, 6, 3, 4, 24, 2),
    (2, 6, 4, 4, 6, 16),
]


def t_data(row):
    b, h, bp, hp, t, _ = row
    z = t * (b + 1) - hp * (t - 2 - 4 * b)
    numerator = 2 * b * hp * W * W * (t + 2)
    return z, numerator, Fraction(numerator, z)


def positive_solutions(coeffs, target, bounds):
    a, b, c = coeffs
    C, E, G = bounds
    return [
        (x, y, z)
        for x in range(1, C + 1)
        for y in range(1, E + 1)
        for z in range(1, G + 1)
        if a * x + b * y + c * z == target
    ]


def main():
    rows = endpoint_rows()
    assert rows == EXPECTED, (rows, EXPECTED)

    classified = [(row, *t_data(row)) for row in rows]
    integral_positive = [
        (row, value.numerator)
        for row, den, num, value in classified
        if den > 0 and value.denominator == 1 and value > 0
    ]
    assert integral_positive == [
        (EXPECTED[1], 7406),
        (EXPECTED[2], 2116),
        (EXPECTED[6], 3174),
        (EXPECTED[7], 13754),
    ]

    target_A = 7406 - (12 + 2) * D * W
    assert target_A == 3864
    for f in (1, 2, 3):
        coeffs = (q(12, 10) // 4, q(12, f + 6) // 4, q(12, 6) // 4)
        assert coeffs == (317, (179, 221, 267)[f - 1], 141)
        assert positive_solutions(coeffs, target_A // 4, (2, 2, 3)) == []

    target_B = 2116 - (6 + 2) * D * W
    assert target_B == 92 and q(6, 6) == 426 and target_B < 3 * q(6, 6)

    target_C = 3174 - (8 + 2) * D * W
    assert target_C == 644 and q(8, 8) == 760 and target_C < 3 * q(8, 8)

    target_D = 13754 - (24 + 2) * D * W
    assert target_D == 7176 and target_D % 8 == 0
    assert positive_solutions((186, 130, 105), 897, (3, 4, 5)) == []
    assert positive_solutions((186, 157, 105), 897, (3, 3, 5)) == []

    print("D=11 endpoint rows: 9 (exact list matched)")
    print("positive integral T cases: 4; all excluded by the positive-run equation")
    print("all checks use exact integers/Fractions; no floating point")


if __name__ == "__main__":
    main()
