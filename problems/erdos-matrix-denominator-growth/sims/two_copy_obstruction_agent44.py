#!/usr/bin/env python3
"""One exact two-copy counterexample to prefix-determinant divisibility.

This is a bounded route obstruction, not a counterexample to the denominator
counting theorem and not an impossibility theorem for all two-copy methods.
"""

from collections import Counter, defaultdict
from fractions import Fraction as F
from math import gcd, lcm
import json

from construct_check_agent44 import solve_integer_system, perfect_matching


def main():
    a, N, w = 60, 69, (65, 65, 65)
    # Row groups: A1,B1 (size3), A3,B3 (size1), then 60 anchors and reserve.
    # Column groups: A2,B2 (size1), V(size3), then anchors,reserve,3 padding.
    A1, B1, A3, B3 = list(range(3)), list(range(3, 6)), [6], [7]
    A2, B2, V = [0], [1], [2, 3, 4]
    row_anchors, col_anchors = list(range(8, 68)), list(range(5, 65))
    row_reserve, col_reserve = 68, 65
    rows, cols = [set(range(N)) for _ in range(N)], [set(range(N)) for _ in range(N)]

    def remove(r, c):
        assert c in rows[r]
        rows[r].remove(c)
        cols[c].remove(r)

    for r in A1:
        remove(r, B2[0])
    for r in B1:
        remove(r, A2[0])
    remove(A3[0], B2[0])
    remove(B3[0], A2[0])
    for group in (A1, B1):
        for label, r in enumerate(group):
            for other, c in enumerate(V):
                if label != other:
                    remove(r, c)
    # Degrees before anchor deletion are (66,65,68); make all exactly65.
    for r in A1 + B1:
        remove(r, col_anchors[0])
    for r in A3 + B3:
        for c in col_anchors[1:4]:
            remove(r, c)
    assert all(len(rows[r]) == 65 for r in A1 + B1 + A3 + B3)
    assert len(cols[A2[0]]) == len(cols[B2[0]]) == 65
    assert min(min(map(len, rows)), min(map(len, cols))) * 10 >= 9 * N
    loads = [[F(1)] * N, [F(1)] * N]
    for r in A1:
        loads[0][r] = F(2, 3)
    for c in V:
        loads[1][c] = F(2, 3)
    classes = [(0, A1), (0, B1), (1, A2), (1, B2), (0, A3), (0, B3), (1, V)]
    for side, vertices, adjacency in ((0, row_anchors + [row_reserve], rows),
                                      (1, col_anchors + [65, 66, 67, 68], cols)):
        matching = defaultdict(list)
        for vertex in vertices:
            matching[tuple(sorted(adjacency[vertex]))].append(vertex)
        classes.extend((side, members) for _, members in sorted(matching.items()))
    index = [[None] * N, [None] * N]
    for i, (side, vertices) in enumerate(classes):
        for v in vertices:
            assert index[side][v] is None
            index[side][v] = i
    assert all(x is not None for side in index for x in side)
    count = len(classes)
    Q, b3 = [[0] * count for _ in range(count)], []
    for i, (side, vertices) in enumerate(classes):
        adjacency = rows if side == 0 else cols
        counts = Counter(index[1-side][v] for v in adjacency[vertices[0]])
        for vertex in vertices:
            assert counts == Counter(index[1-side][v] for v in adjacency[vertex])
            assert loads[side][vertex] == loads[side][vertices[0]]
        Q[i][i] = len(adjacency[vertices[0]])
        for j, number in counts.items():
            Q[i][j] += number
        b3.append(int(3 * loads[side][vertices[0]]))
    solution = [F(0)] + [x / 3 for x in solve_integer_system([r[1:] for r in Q[1:]], b3[1:])]
    for row, b in zip(Q, b3):
        assert sum((c * u for c, u in zip(row, solution)), F(0)) == F(b, 3)
    minima = [min(solution[i] for i, (side, _) in enumerate(classes) if side == which) for which in (0, 1)]
    shift = (minima[1] - minima[0]) / 2
    solution = [u + (shift if classes[i][0] == 0 else -shift) for i, u in enumerate(solution)]
    u = [solution[index[0][r]] for r in range(N)]
    v = [solution[index[1][c]] for c in range(N)]
    assert min(u) == min(v) > 0
    e = (u[A1[0]] + v[V[0]]) / 3 + F(1, 9)
    row_new, col_new = e - v[V[0]], e - u[A1[0]]
    assert row_new > 0 and col_new > 0
    for r, c in zip(A1, V):
        remove(r, c)
    rows.extend([set() for _ in range(3)])
    cols.extend([set() for _ in range(3)])
    u.extend([row_new] * 3)
    v.extend([col_new] * 3)

    def add(r, c):
        assert c not in rows[r]
        rows[r].add(c)
        cols[c].add(r)

    for r in A1:
        for c in range(N, N + 3):
            add(r, c)
    for r in range(N, N + 3):
        for c in list(range(N, N + 3)) + V:
            add(r, c)
    L, norm = 1, F(0)
    col_sums = [F(0)] * (N + 3)
    for r in range(N + 3):
        total = F(0)
        for c in rows[r]:
            value = u[r] + v[c]
            assert value > 0
            L = lcm(L, value.denominator)
            total += value
            col_sums[c] += value
            norm += value * value
        assert total == 1
    assert all(x == 1 for x in col_sums)
    matching = perfect_matching(rows, N + 3)
    assert norm == sum(u, F(0)) + sum(v, F(0))
    assert norm == sum((u[r] + v[c] for r, c in enumerate(matching)), F(0))
    P1 = 65
    P2 = 65 * P1 - 3
    P3 = 65 * P2 - P1
    endpoint = (u[B3[0]] + v[col_reserve]) - (u[A3[0]] + v[col_reserve])
    assert endpoint == F(1, P3)
    assert L % P3 == 0
    assert L % P2 != 0
    assert gcd(L, P2) == 1
    report = {"status": "PASS", "order": N + 3, "word": w,
              "group_sizes": [3, 1, 1], "P_full": P3, "P_prefix": P2,
              "actual_lcd": str(L), "lcd_mod_prefix": L % P2,
              "gcd_lcd_prefix": gcd(L, P2),
              "endpoint_entry_difference": str(endpoint), "squared_norm": str(norm),
              "minimum_potential": str(min(u + v)),
              "scope": "Exact positive Erdős matrix with P_full dividing actual lcd but P_prefix not dividing it; two-copy prefix-factor extrapolation is false."}
    print(json.dumps(report, indent=2))


if __name__ == "__main__":
    main()
