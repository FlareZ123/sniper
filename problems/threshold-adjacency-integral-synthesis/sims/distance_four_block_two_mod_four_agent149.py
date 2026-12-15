#!/usr/bin/env python3
"""Exact regression for Agent 149's four-block distance 2-adic obstruction.

This checks the quotient characteristic-polynomial formula by an independent
24-permutation determinant expansion, then checks the coefficient congruences
used in the all-integer Vieta obstruction.  It is a regression, not the proof
of the universal theorem (the accompanying Lean file checks the Vieta core).
"""
from itertools import permutations, product


def add(p, q):
    out = [0] * max(len(p), len(q))
    for i, x in enumerate(p):
        out[i] += x
    for i, x in enumerate(q):
        out[i] += x
    return out


def mul(p, q):
    out = [0] * (len(p) + len(q) - 1)
    for i, x in enumerate(p):
        for j, y in enumerate(q):
            out[i + j] += x * y
    return out


def sign_of_permutation(p):
    inversions = sum(p[i] > p[j] for i in range(4) for j in range(i + 1, 4))
    return -1 if inversions % 2 else 1


def determinant_polynomial(a, b, c, d):
    m = [
        [2 * a - 1, b, 2 * c, d],
        [a, b, 2 * c, d],
        [2 * a, 2 * b, 2 * c - 1, d],
        [a, b, c, d],
    ]
    total = [0]
    for p in permutations(range(4)):
        term = [sign_of_permutation(p)]
        for i in range(4):
            entry = [-m[i][p[i]], 1] if i == p[i] else [-m[i][p[i]]]
            term = mul(term, entry)
        total = add(total, term)
    return total


def closed_coefficients(a, b, c, d):
    return [
        b * c * d * (1 - a),
        2 * a * b * c + a * b + a * d + b * c * d
        - 2 * b * c - b + c * d - d,
        1 + a * b + a * d + c * d
        - 2 * a - 2 * b - 2 * c - 2 * d - 2 * b * c,
        2 - 2 * a - b - 2 * c - d,
        1,
    ]


def main():
    determinant_checks = 0
    for a, b, c, d in product(range(1, 9), repeat=4):
        got = determinant_polynomial(a, b, c, d)
        expected = closed_coefficients(a, b, c, d)
        if got != expected:
            raise AssertionError((a, b, c, d, got, expected))
        determinant_checks += 1

    congruence_checks = 0
    for a_half in range(-3, 5):
        for b_half, c_half, d_half in product((-5, -3, -1, 1, 3, 5), repeat=3):
            e2 = (
                1 + 4 * a_half * b_half + 4 * a_half * d_half
                + 4 * c_half * d_half - 4 * a_half - 4 * b_half
                - 4 * c_half - 4 * d_half - 8 * b_half * c_half
            )
            e3neg = (
                16 * a_half * b_half * c_half + 4 * a_half * b_half
                + 4 * a_half * d_half + 8 * b_half * c_half * d_half
                - 8 * b_half * c_half - 2 * b_half
                + 4 * c_half * d_half - 2 * d_half
            )
            e4 = 8 * b_half * c_half * d_half * (1 - 2 * a_half)
            assert e2 % 4 == 1
            assert e3neg % 4 == 0
            assert e4 % 8 == 0 and (e4 // 8) % 2 == 1
            congruence_checks += 1

    parity_checks = 0
    for u, v in product(range(-8, 9), repeat=2):
        if (u + v) % 2 == 0:
            assert (u * v) % 4 != 2
        parity_checks += 1

    print(
        "PASS: determinant coefficients",
        determinant_checks,
        "| Vieta congruences",
        congruence_checks,
        "| same-parity product cases",
        parity_checks,
    )


if __name__ == "__main__":
    main()
