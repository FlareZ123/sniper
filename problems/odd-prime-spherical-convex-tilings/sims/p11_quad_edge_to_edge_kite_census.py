#!/usr/bin/env python3
"""Exact necessary-condition census for edge-to-edge p=11 quadrilaterals.

The side-pairing parity argument forces the four tile side lengths to occur
with even multiplicities. In the adjacent-pair (kite) case, SSS forces one
pair of opposite tile angles equal, so the tile angle multiset is
(alpha, alpha, beta, gamma). This script enumerates all ordinary vertex
row spaces and exact multiplicity vectors for that necessary condition.
It also includes beta=gamma, so the opposite-pair/all-equal subcase is
covered as a special case. A surviving vector would be only a necessary
combinatorial candidate, not a geometric tiling.
"""
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations

P = 11
LOW = F(2, 11)
TARGET = 26
MAXV = 13
K = 3


def compositions(n, k):
    if k == 1:
        yield (n,)
        return
    for a in range(n + 1):
        for tail in compositions(n - a, k - 1):
            yield (a,) + tail


def rref(rows):
    matrix = [list(map(F, row)) for row in rows]
    pivot_row = 0
    for col in range(K):
        pivot = next((i for i in range(pivot_row, len(matrix))
                      if matrix[i][col]), None)
        if pivot is None:
            continue
        matrix[pivot_row], matrix[pivot] = matrix[pivot], matrix[pivot_row]
        scale = matrix[pivot_row][col]
        matrix[pivot_row] = [x / scale for x in matrix[pivot_row]]
        for i in range(len(matrix)):
            if i != pivot_row and matrix[i][col]:
                scale = matrix[i][col]
                matrix[i] = [x - scale * y
                             for x, y in zip(matrix[i], matrix[pivot_row])]
        pivot_row += 1
    if any(row[-1] for row in matrix[pivot_row:]):
        return None
    return tuple(tuple(row) for row in matrix[:pivot_row])


def implied(basis, row):
    residual = list(map(F, row))
    for basis_row in basis:
        pivot = next(i for i in range(K) if basis_row[i])
        scale = residual[pivot]
        residual = [x - scale * y
                    for x, y in zip(residual, basis_row)]
    return not any(residual)


def has_multiplicity(allowed):
    @lru_cache(None)
    def search(remaining, vertices, start):
        if not any(remaining):
            return vertices == MAXV
        if vertices >= MAXV:
            return False
        for j in range(start, len(allowed)):
            row = allowed[j]
            if all(row[i] <= remaining[i] for i in range(K)):
                next_remaining = tuple(remaining[i] - row[i]
                                       for i in range(K))
                if search(next_remaining, vertices + 1, j):
                    return True
        return False

    return search((22, 11, 11), 0, 0)


patterns = tuple(row for degree in range(3, 11)
                 for row in compositions(degree, K))
angle_sum_row = (2, 1, 1, F(26, 11))
seen_bases = set()
survivors = []
rank_counts = {}

# Every actual vertex supplies an ordinary row. One row beyond the tile-angle
# sum spans rank 2; two independent rows span rank 3. The rank-1 case is
# impossible because an integer multiple m of (2,1,1) would require
# 26m/11=2, hence m=11/13.
for extra_count in (1, 2):
    for extra in combinations(patterns, extra_count):
        basis = rref((angle_sum_row,) + tuple(row + (2,) for row in extra))
        if basis is None or basis in seen_bases:
            continue
        seen_bases.add(basis)
        rank_counts[len(basis)] = rank_counts.get(len(basis), 0) + 1

        if len(basis) == K:
            alpha, beta, gamma = (row[-1] for row in basis)
            if not (LOW < alpha < 1 and LOW < beta <= gamma < 1):
                continue

        allowed = tuple(row for row in patterns
                        if implied(basis, row + (2,)))
        if has_multiplicity(allowed):
            survivors.append((basis, allowed))

print(f"ordinary patterns={len(patterns)} unique bases={len(seen_bases)} "
      f"rank counts={rank_counts} survivors={len(survivors)}")
for basis, allowed in survivors:
    print("basis:", basis)
    print("allowed vertex patterns:", allowed)
