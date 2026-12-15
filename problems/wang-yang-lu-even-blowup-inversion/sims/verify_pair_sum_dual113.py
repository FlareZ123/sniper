#!/usr/bin/env python3
"""Independent check of the dual-code interpretation of pair-sum membership.

Let M be n x r with full column rank and K=ker(M^T). If G has rows forming
a basis of K, then e_i+e_j is in col(M) iff columns i,j of G are equal.
Thus the pair-sum graph is a disjoint union of cliques on equal G-columns;
the matching obstruction is exactly "no column value occurs three times".
"""
from __future__ import annotations

import random


def rref(rows: list[int], ncols: int) -> tuple[list[int], list[int]]:
    a = [x & ((1 << ncols) - 1) for x in rows]
    pivots: list[int] = []
    p = 0
    for col in range(ncols):
        pivot = next((i for i in range(p, len(a)) if (a[i] >> col) & 1), None)
        if pivot is None:
            continue
        a[p], a[pivot] = a[pivot], a[p]
        for i in range(len(a)):
            if i != p and ((a[i] >> col) & 1):
                a[i] ^= a[p]
        pivots.append(col)
        p += 1
        if p == len(a):
            break
    return a, pivots


def nullspace_basis(rows: list[int], ncols: int) -> list[int]:
    reduced, pivots = rref(rows, ncols)
    free = [j for j in range(ncols) if j not in set(pivots)]
    basis: list[int] = []
    for f in free:
        v = 1 << f
        for row, pivot in zip(reduced, pivots):
            if (row >> f) & 1:
                v |= 1 << pivot
        basis.append(v)
    return basis


def span_of_columns(columns: list[int]) -> set[int]:
    span = {0}
    for c in columns:
        span |= {x ^ c for x in tuple(span)}
    return span


def dual_column_labels(columns: list[int], n: int) -> list[int]:
    # The supplied columns are the rows of M^T.
    basis = nullspace_basis(columns, n)
    assert len(basis) == n - len(columns)
    return [
        sum(((v >> i) & 1) << k for k, v in enumerate(basis))
        for i in range(n)
    ]


def check_matrix(columns: list[int], n: int) -> None:
    assert len(columns) <= n
    assert len(rref(columns, n)[1]) == len(columns), "M must have full column rank"
    span = span_of_columns(columns)
    labels = dual_column_labels(columns, n)
    for i in range(n):
        for j in range(i + 1, n):
            target = (1 << i) ^ (1 << j)
            assert ((target in span) == (labels[i] == labels[j])), (n, i, j)
    # Equal-label classes are precisely the pair-sum cliques.
    counts: dict[int, int] = {}
    for label in labels:
        counts[label] = counts.get(label, 0) + 1
    matching = all(count <= 2 for count in counts.values())
    edges = [(i, j) for i in range(n) for j in range(i + 1, n)
             if labels[i] == labels[j]]
    assert matching == all(
        not (a == c or b == c or a == d or b == d)
        for x, (a, b) in enumerate(edges)
        for c, d in edges[x + 1:]
    )


def main() -> None:
    rng = random.Random(113)
    samples = 0
    for n in (16, 17):
        r = 8
        for _ in range(64):
            while True:
                columns = [rng.getrandbits(n) for _ in range(r)]
                if len(rref(columns, n)[1]) == r:
                    break
            check_matrix(columns, n)
            samples += 1
    print(f"PASS: dual-column equality agrees with direct pair-sum membership on {samples} full-rank matrices")


if __name__ == "__main__":
    main()
