#!/usr/bin/env python3
"""Exact certificate for the 18-vertex 8-regular c=0 four-cut example."""
from fractions import Fraction

N = 18
edges = set()

# Two copies of K9 with two disjoint edges removed.
missing = {(0, 1), (2, 3)}
for offset in (0, 9):
    for i in range(9):
        for j in range(i + 1, 9):
            if (i, j) not in missing:
                edges.add((offset + i, offset + j))

# Match the four degree-7 vertices across the two shores.
cross_edges = [(i, 9 + i) for i in range(4)]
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

    # Exact Gauss-Jordan elimination.
    for col in range(size):
        pivot = next(row for row in range(col, size) if matrix[row][col])
        matrix[col], matrix[pivot] = matrix[pivot], matrix[col]
        rhs[col], rhs[pivot] = rhs[pivot], rhs[col]
        scale = matrix[col][col]
        matrix[col] = [x / scale for x in matrix[col]]
        rhs[col] /= scale
        for row in range(size):
            if row == col:
                continue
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
assert all(not (adj[u] & adj[v]) for u, v in cross_edges)

# Check the global edge-connectivity exactly (each cut counted once).
minimum_cut = N
for mask in range(1, 1 << N):
    if not (mask & 1) or mask == (1 << N) - 1:
        continue
    cut_size = sum(
        1 for u, v in edges
        if bool(mask & (1 << u)) != bool(mask & (1 << v))
    )
    minimum_cut = min(minimum_cut, cut_size)
assert minimum_cut == 4

resistances = [effective_resistance(u, v) for u, v in cross_edges]
assert resistances == [Fraction(161, 396)] * 4
reserve = (resistances[0] - Fraction(2, 9)) * (1 - resistances[0])
assert reserve == Fraction(17155, 156816)
assert sum(resistances) == Fraction(161, 99)

print("vertices:", N)
print("edges:", len(edges))
print("degrees:", sorted(set(degrees)))
print("minimum edge cut:", minimum_cut)
print("cross-edge resistances:", resistances)
print("D_e:", reserve)
print("sum of four cross-edge leverages:", sum(resistances))
