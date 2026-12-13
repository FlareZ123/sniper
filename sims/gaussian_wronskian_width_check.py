#!/usr/bin/env python3
"""Exact symbolic sanity check for the width-class Wronskian degree bound.

Requires SymPy. Checks one integer projected-mean realization for every
integer partition of m, 2 <= m <= 6. This is evidence, not a proof.
"""

import sympy as sp

T = sp.symbols("t")


def integer_partitions(n, largest=None):
    if n == 0:
        yield []
        return
    if largest is None:
        largest = n
    for k in range(min(n, largest), 0, -1):
        for rest in integer_partitions(n - k, k):
            yield [k, *rest]


def wronskian_polynomial(params):
    columns = []
    for a, b in params:
        current = sp.Integer(1)
        column = []
        for _ in range(len(params)):
            column.append(current)
            current = sp.diff(current, T) + (a + 2 * b * T) * current
        columns.append(column)
    matrix = sp.Matrix(
        len(params), len(params), lambda row, col: columns[col][row]
    )
    return sp.expand(matrix.det())


def main():
    checked = 0
    for m in range(2, 7):
        for sizes in integer_partitions(m):
            params = []
            for group, size in enumerate(sizes):
                for index in range(size):
                    # Distinct projected means inside each covariance class.
                    params.append(
                        (sp.Integer(index + 1 + 10 * group), sp.Integer(group))
                    )
            cross_pairs = sum(
                sizes[i] * sizes[j]
                for i in range(len(sizes))
                for j in range(i + 1, len(sizes))
            )
            determinant = wronskian_polynomial(params)
            if determinant == 0:
                raise AssertionError((sizes, "identically zero Wronskian"))
            degree = sp.Poly(determinant, T).degree()
            if degree > cross_pairs:
                raise AssertionError((sizes, degree, cross_pairs, determinant))
            checked += 1
    print(f"PASS: {checked} covariance multiplicity profiles (m=2..6)")


if __name__ == "__main__":
    main()
