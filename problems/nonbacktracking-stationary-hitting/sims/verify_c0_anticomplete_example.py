#!/usr/bin/env python3
"""Exact Fraction certificate for a 19-vertex anticomplete c=0 four-cut edge."""
from fractions import Fraction

N = 19
edges = set()

# S = K9 minus disjoint edges (0,1) and (2,3).
for i in range(9):
    for j in range(i + 1, 9):
        if (i, j) not in {(0, 1), (2, 3)}:
            edges.add((i, j))

# T = K10 minus a 4-cycle on ports 9,10,12,11 and a matching on 13..18.
missing_t = {(0, 1), (1, 3), (3, 2), (2, 0), (4, 5), (6, 7), (8, 9)}
for i in range(10):
    for j in range(i + 1, 10):
        if (i, j) not in missing_t:
            edges.add((9 + i, 9 + j))

# Four cross edges: (u,v), (p,b0), (q,b1), (a0,r).
cross_edges = [(0, 9), (2, 10), (3, 11), (1, 12)]
edges.update(cross_edges)


def effective_resistance(source, sink):
    vertices = [v for v in range(N) if v != sink]
    index = {v: i for i, v in enumerate(vertices)}
    size = N - 1
    matrix = [[Fraction(0) for _ in range(size)] for _ in range(size)]
    rhs = [Fraction(0) for _ in range(size)]
    rhs[index[source]] = Fraction(1)

    for u, v in edges:
        if u != sink:
            matrix[index[u]][index[u]] += 1
        if v != sink:
            matrix[index[v]][index[v]] += 1
        if u != sink and v != sink:
            matrix[index[u]][index[v]] -= 1
            matrix[index[v]][index[u]] -= 1

    for col in range(size):
        pivot = next(row for row in range(col, size) if matrix[row][col])
        matrix[col], matrix[pivot] = matrix[pivot], matrix[col]
        rhs[col], rhs[pivot] = rhs[pivot], rhs[col]
        scale = matrix[col][col]
        matrix[col] = [x / scale for x in matrix[col]]
        rhs[col] /= scale
        for row in range(size):
            if row != col:
                factor = matrix[row][col]
                if factor:
                    matrix[row] = [
                        matrix[row][j] - factor * matrix[col][j]
                        for j in range(size)
                    ]
                    rhs[row] -= factor * rhs[col]

    return rhs[index[source]]


degrees = [0] * N
adj = [set() for _ in range(N)]
for u, v in edges:
    degrees[u] += 1
    degrees[v] += 1
    adj[u].add(v)
    adj[v].add(u)
assert degrees == [8] * N

u, v = 0, 9
X = adj[u] - {v}
Y = adj[v] - {u}
assert len(X) == len(Y) == 7
assert not (X & Y)
assert not any(y in adj[x] for x in X for y in Y)

minimum_cut = N
for mask in range(1, 1 << N):
    if not (mask & 1) or mask == (1 << N) - 1:
        continue
    cut_size = sum(
        1 for a, b in edges
        if bool(mask & (1 << a)) != bool(mask & (1 << b))
    )
    minimum_cut = min(minimum_cut, cut_size)
assert minimum_cut == 4

resistance = effective_resistance(u, v)
assert resistance == Fraction(1339, 3266)
reserve = (resistance - Fraction(2, 9)) * (1 - resistance)
assert reserve == Fraction(10635113, 96000804)

print("vertices:", N)
print("edges:", len(edges))
print("minimum edge cut:", minimum_cut)
print("X and Y anticomplete:", True)
print("R_eff(u,v):", resistance)
print("D_e:", reserve)
