#!/usr/bin/env python3
"""Exact small-N checks for the width-group Wronskian degree bound.

This is a sanity check, not a proof.  The analytic proof is in
../workplace/wronskian-width-multiplicity-agent44.md.
Requires SymPy.
"""
from itertools import combinations
import sympy as sp

t = sp.symbols("t")


def integer_partitions(n, minimum=1):
    if n == 0:
        yield ()
        return
    for first in range(minimum, n + 1):
        for rest in integer_partitions(n - first, first):
            yield (first,) + rest


def check_pattern(group_sizes):
    alphas = []
    betas = []
    for group, size in enumerate(group_sizes):
        alpha = 2 * group + 1
        for j in range(size):
            alphas.append(sp.Integer(alpha))
            betas.append(sp.Integer(11 * group + j * j + j + 1))

    n = len(alphas)
    columns = []
    for alpha, beta in zip(alphas, betas):
        p = sp.Integer(1)
        column = [p]
        for _ in range(1, n):
            p = sp.expand(sp.diff(p, t) + (2 * alpha * t + beta) * p)
            column.append(p)
        columns.append(column)

    matrix = sp.Matrix(n, n, lambda row, col: columns[col][row])
    wronskian_factor = sp.Poly(sp.expand(matrix.det(method="domain-ge")), t)
    expected = sum(
        group_sizes[i] * group_sizes[j]
        for i, j in combinations(range(len(group_sizes)), 2)
    )
    degree = wronskian_factor.degree()
    if degree > expected:
        raise AssertionError(
            f"group_sizes={group_sizes}: degree {degree} exceeds {expected}"
        )
    return degree, expected


def main():
    checks = 0
    for n in range(1, 7):
        for groups in integer_partitions(n):
            degree, bound = check_pattern(groups)
            print(f"N={n}, groups={groups}: degree={degree}, bound={bound}")
            checks += 1
    print(f"PASS: {checks} exact Wronskian degree checks")


if __name__ == "__main__":
    main()
