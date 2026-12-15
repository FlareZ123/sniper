#!/usr/bin/env python3
"""Exact replay of the odd four-block 2-adic obstruction.

The manuscript proves the unbounded reductions analytically. This script
independently checks the quotient determinant formula on a finite parameter
box, the substituted coefficient congruences, and the five split quartic
coefficient patterns over F_2. The finite checks supplement, not replace, the
integer proof.
"""
from itertools import permutations, product


def poly_mul(left, right):
    out = [0] * (len(left) + len(right) - 1)
    for i, x in enumerate(left):
        for j, y in enumerate(right):
            out[i + j] += x * y
    return out


def det_charpoly(a, b, c, d):
    matrix = [
        [2*a - 1, b, 2*c, d],
        [a, b, 2*c, d],
        [2*a, 2*b, 2*c - 1, d],
        [a, b, c, d],
    ]
    total = [0]
    for perm in permutations(range(4)):
        inversions = sum(perm[i] > perm[j]
                         for i in range(4) for j in range(i + 1, 4))
        term = [-1 if inversions % 2 else 1]
        for i, j in enumerate(perm):
            factor = [-matrix[i][j], 1] if i == j else [-matrix[i][j]]
            term = poly_mul(term, factor)
        if len(total) < len(term):
            total.extend([0] * (len(term) - len(total)))
        for i, value in enumerate(term):
            total[i] += value
    while len(total) > 1 and total[-1] == 0:
        total.pop()
    return total


def formula_charpoly(a, b, c, d):
    e1 = 2*a + b + 2*c + d - 2
    e2 = a*b + a*d + c*d - 2*a - 2*b*c - 2*b - 2*c - 2*d + 1
    x_coeff = 2*a*b*c + a*b + a*d + b*c*d - 2*b*c - b + c*d - d
    e4 = -b*c*d*(a - 1)
    return [e4, x_coeff, e2, -e1, 1]


def elementary_mod2(roots):
    r1, r2, r3, r4 = roots
    return (
        sum(roots) % 2,
        (r1*r2 + r1*r3 + r1*r4 + r2*r3 + r2*r4 + r3*r4) % 2,
        (r1*r2*r3 + r1*r2*r4 + r1*r3*r4 + r2*r3*r4) % 2,
        (r1*r2*r3*r4) % 2,
    )


def main():
    determinant_checks = 0
    for a, b, c, d in product(range(1, 6), repeat=4):
        assert det_charpoly(a, b, c, d) == formula_charpoly(a, b, c, d), (a, b, c, d)
        determinant_checks += 1

    split_f2 = {elementary_mod2(r) for r in product(range(2), repeat=4)}
    expected_split_f2 = {
        (0, 0, 0, 0), (1, 0, 0, 0), (0, 1, 0, 0),
        (1, 1, 1, 0), (0, 0, 0, 1),
    }
    assert split_f2 == expected_split_f2

    expected_parameters = {
        (1, 0, 1, 0), (0, 0, 1, 0), (1, 1, 1, 0),
        (0, 1, 0, 0), (1, 0, 1, 1),
    }
    actual_parameters = set()
    for k, ell, m, q in product(range(2), repeat=4):
        coeffs = ((q + 1) % 2, m, (ell + 1) % 2, k)
        if coeffs in split_f2:
            actual_parameters.add((q, m, ell, k))
    assert actual_parameters == expected_parameters

    coefficient_checks = 0
    for k, ell, m, q in product(range(4), repeat=4):
        a, b, c, d = 1 + 16*k, 7 + 8*ell, 1 + 4*m, 1 + 2*q
        e1 = 2*a + b + 2*c + d - 2
        e2 = a*b + a*d + c*d - 2*a - 2*b*c - 2*b - 2*c - 2*d + 1
        e3 = -(2*a*b*c + a*b + a*d + b*c*d - 2*b*c - b + c*d - d)
        e4 = -b*c*d*(a - 1)
        assert e1 % 2 == e2 % 4 == e3 % 8 == e4 % 16 == 0
        assert ((e1 // 2) % 2, (e2 // 4) % 2,
                (e3 // 8) % 2, (e4 // 16) % 2) == (
                    (q + 1) % 2, m % 2, (ell + 1) % 2, k % 2)
        coefficient_checks += 1

    print(f"PASS: general 4x4 quotient determinant checked on {determinant_checks} parameter quadruples")
    print(f"PASS: exactly {len(split_f2)} split coefficient patterns over F_2")
    print(f"PASS: exactly {len(actual_parameters)} allowed (k,ell,m,q) parity patterns")
    print(f"PASS: rescaled coefficient congruences checked on {coefficient_checks} parameter quadruples")


if __name__ == "__main__":
    main()
