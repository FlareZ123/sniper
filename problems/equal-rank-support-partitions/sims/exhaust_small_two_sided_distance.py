#!/usr/bin/env python3
"""Exhaustively search small ranks for a two-sided Hamming-distance obstruction.

A rank-r binary matrix is represented by a spanning set C of distinct nonzero
binary column vectors in R^r and a set F of linear functionals that take only
0/1 values on C. Every possible row type belongs to F(C).
"""
from fractions import Fraction
from itertools import combinations, product
import sys


def rank(rows):
    if not rows:
        return 0
    a = [[Fraction(x) for x in row] for row in rows]
    nr, nc = len(a), len(a[0])
    piv = 0
    for col in range(nc):
        p = next((i for i in range(piv, nr) if a[i][col]), None)
        if p is None:
            continue
        a[piv], a[p] = a[p], a[piv]
        q = a[piv][col]
        a[piv] = [x / q for x in a[piv]]
        for i in range(nr):
            if i != piv and a[i][col]:
                q = a[i][col]
                a[i] = [x - q * y for x, y in zip(a[i], a[piv])]
        piv += 1
        if piv == nr:
            break
    return piv


def inverse(a):
    n = len(a)
    z = [[Fraction(x) for x in row] + [Fraction(i == j) for j in range(n)] for i, row in enumerate(a)]
    for col in range(n):
        p = next((i for i in range(col, n) if z[i][col]), None)
        if p is None:
            return None
        z[col], z[p] = z[p], z[col]
        q = z[col][col]
        z[col] = [x / q for x in z[col]]
        for i in range(n):
            if i != col and z[i][col]:
                q = z[i][col]
                z[i] = [x - q * y for x, y in zip(z[i], z[col])]
    return [row[n:] for row in z]


def matvec(a, v):
    return tuple(sum(a[i][j] * v[j] for j in range(len(v))) for i in range(len(a)))


def min_distance_at_least(words, d):
    return all(
        sum(x != y for x, y in zip(words[i], words[j])) >= d
        for i, j in combinations(range(len(words)), 2)
    )


def has_spanning_code_subset(words, d, r):
    n = len(words)
    for mask in range(1, 1 << n):
        if mask.bit_count() < 2 * r - 1:
            continue
        chosen = [words[i] for i in range(n) if (mask >> i) & 1]
        if rank(chosen) == r and min_distance_at_least(chosen, d):
            selected_columns = [tuple(row[j] for row in chosen) for j in range(len(chosen[0]))]
            if min_distance_at_least(selected_columns, d):
                return chosen
    return None


def search(r):
    cube = [tuple((x >> i) & 1 for i in range(r)) for x in range(1, 1 << r)]
    checked = 0
    for mask in range(1, 1 << len(cube)):
        if mask.bit_count() < 2 * r - 1:
            continue
        columns = [cube[i] for i in range(len(cube)) if (mask >> i) & 1]
        if rank(columns) != r:
            continue

        inv_bt = None
        for inds in combinations(range(len(columns)), r):
            # B has the selected column vectors as columns.
            basis_matrix = [[columns[inds[j]][i] for j in range(r)] for i in range(r)]
            inv_bt = inverse([[basis_matrix[j][i] for j in range(r)] for i in range(r)])
            if inv_bt is not None:
                break
        if inv_bt is None:
            continue

        row_types = []
        for values in product((0, 1), repeat=r):
            functional = matvec(inv_bt, values)
            evaluations = [sum(functional[i] * c[i] for i in range(r)) for c in columns]
            if all(value in (0, 1) for value in evaluations):
                row_types.append(tuple(int(value) for value in evaluations))

        if len(row_types) < 2 * r - 1 or rank(row_types) != r:
            continue

        # A close column pair on all compatible rows stays close in every
        # subset of rows, so this C cannot support a counterexample.
        column_words = [tuple(row[j] for row in row_types) for j in range(len(columns))]
        if not min_distance_at_least(column_words, r):
            continue

        checked += 1
        selected = has_spanning_code_subset(row_types, r, r)
        if selected is not None:
            print("COUNTEREXAMPLE", r, "columns=", columns, "rows=", selected)
            return False

    assert checked > 0, f"no viable candidate column sets reached for rank {r}"
    print("NO COUNTEREXAMPLE", r, "candidate column sets checked=", checked)
    return True


for dimension in map(int, sys.argv[1:]):
    if not search(dimension):
        sys.exit(1)
