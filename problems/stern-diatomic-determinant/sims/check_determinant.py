#!/usr/bin/env python3
"""Exact diagnostics for the literal MO414963 matrix; Python standard library only.

Run without arguments for sizes r=0,...,32. The proof in the manuscript is
unbounded; these finite checks test the matrix translation and formulas.
"""
from __future__ import annotations

import argparse
import json
from math import comb
from pathlib import Path


def choose(n: int, k: int) -> int:
    return comb(n, k) if 0 <= k <= n else 0


def source_matrix(r: int) -> list[list[int]]:
    return [
        [
            choose(i, j) + choose(2 * r - i, j - i)
            + choose(2 * r - i, j)
            - (choose(2 * r - i, r) if j == r else 0)
            for j in range(r + 1)
        ]
        for i in range(r + 1)
    ]


def polynomial_action_transpose(r: int) -> list[list[int]]:
    """Expand Phi on b_i=x^(2r-i)y^i+x^i y^(2r-i), including b_r=2q_r."""
    n = 2 * r
    rows = []
    for i in range(r + 1):
        coefficients = [0] * (n + 1)
        # Both summands are retained when i=r, giving the required double.
        for exponent_y in (i, n - i):
            exponent_x = n - exponent_y
            # (x+y)^exponent_x * y^exponent_y
            for k in range(exponent_x + 1):
                coefficients[exponent_y + k] += comb(exponent_x, k)
            # x^exponent_x * (x+y)^exponent_y
            for k in range(exponent_y + 1):
                coefficients[k] += comb(exponent_y, k)
        assert coefficients == coefficients[::-1]
        assert coefficients[r] % 2 == 0
        rows.append(coefficients[:r] + [coefficients[r] // 2])
    return rows


def determinant_bareiss(matrix: list[list[int]]) -> int:
    """Fraction-free elimination, including exact divisibility and row swaps."""
    a = [row[:] for row in matrix]
    n = len(a)
    denominator = 1
    sign = 1
    for k in range(n - 1):
        if a[k][k] == 0:
            pivot_row = next((i for i in range(k + 1, n) if a[i][k]), None)
            if pivot_row is None:
                return 0
            a[k], a[pivot_row] = a[pivot_row], a[k]
            sign *= -1
        pivot = a[k][k]
        for i in range(k + 1, n):
            for j in range(k + 1, n):
                numerator = pivot * a[i][j] - a[i][k] * a[k][j]
                quotient, remainder = divmod(numerator, denominator)
                assert remainder == 0
                a[i][j] = quotient
        for i in range(k + 1, n):
            a[i][k] = 0
        denominator = pivot
    return sign * a[-1][-1]


def rank_mod_two(matrix: list[list[int]]) -> int:
    rows = [sum((value & 1) << j for j, value in enumerate(row)) for row in matrix]
    rank = 0
    for j in range(len(matrix)):
        p = next((i for i in range(rank, len(rows)) if (rows[i] >> j) & 1), None)
        if p is None:
            continue
        rows[rank], rows[p] = rows[p], rows[rank]
        for i in range(len(rows)):
            if i != rank and ((rows[i] >> j) & 1):
                rows[i] ^= rows[rank]
        rank += 1
    return rank


def verify(cap: int) -> dict:
    examples = []
    inverse_entry_checks = 0
    translation_entry_checks = 0
    for r in range(cap + 1):
        m = source_matrix(r)
        assert m == polynomial_action_transpose(r), ("translation", r)
        translation_entry_checks += (r + 1) ** 2
        power = r // 3 + 1
        exponent = (r + 1) // 2 + r - r // 3
        expected = (-1) ** exponent * 2 ** power
        actual = determinant_bareiss(m)
        assert actual == expected, ("determinant", r, actual, expected)
        # N=DMD-D is integral, and the theorem says MN=2I.
        twice_inverse = [
            [(-1) ** (i + j) * m[i][j] - ((-1) ** i if i == j else 0)
             for j in range(r + 1)] for i in range(r + 1)
        ]
        for i in range(r + 1):
            for j in range(r + 1):
                product = sum(m[i][k] * twice_inverse[k][j] for k in range(r + 1))
                assert product == (2 if i == j else 0), ("inverse", r, i, j)
                inverse_entry_checks += 1
        assert rank_mod_two(m) == r + 1 - power, ("mod_two_rank", r)
        if r <= 12 or r == cap:
            examples.append({"r": r, "determinant": str(actual),
                             "smith_ones": r + 1 - power, "smith_twos": power})
    sign_pattern = [(((r + 1) // 2 + r - r // 3) % 2) for r in range(1, 13)]
    assert sign_pattern == [0, 1, 0, 1, 1, 1, 1, 0, 1, 0, 0, 0]
    for r in range(1000):
        f = lambda n: (n + 1) // 2 + n - n // 3
        assert f(r + 12) - f(r) == 14
    return {"status": "PASS", "arithmetic": "exact Python integers; no external dependencies",
            "r_min": 0, "r_max": cap, "matrix_count": cap + 1,
            "translation_entry_checks": translation_entry_checks,
            "inverse_entry_checks": inverse_entry_checks,
            "determinant_checks": cap + 1, "mod_two_rank_checks": cap + 1,
            "sign_pattern_r_1_through_12": sign_pattern, "examples": examples,
            "scope": "Finite diagnostics only; manuscript proves every r analytically."}


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--cap", type=int, default=32)
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    if args.cap < 0:
        parser.error("--cap must be nonnegative")
    output = json.dumps(verify(args.cap), indent=2) + "\n"
    if args.output:
        args.output.write_text(output, encoding="utf-8")
    print(output, end="")


if __name__ == "__main__":
    main()
