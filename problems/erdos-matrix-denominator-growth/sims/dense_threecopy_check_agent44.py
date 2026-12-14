#!/usr/bin/env python3
"""Independent literal-graph audit of Agent108's frozen 2/3 construction.

Reconstructed from manuscript 98bda31b4c0254c1b1a4e0542422aa6406144a43.
The author checker was not read. All arithmetic is exact Python Fraction.
Literal support is constructed first. An equitable partition is then verified
vertex by vertex and used only to solve the rational potential equations.
Every final row/column margin and both actual-entry witnesses are checked.
"""

import argparse
from collections import Counter, defaultdict, deque
from fractions import Fraction as F
from itertools import product
from math import lcm
import json
import time

from construct_check_agent44 import solve_integer_system, perfect_matching


def weighted_continuants(word, sizes):
    P = [1, word[0]]
    assert P[1] > 4 * P[0]
    for i in range(1, len(word)):
        coefficient = sizes[i - 1] * sizes[i]
        assert 1 <= coefficient <= 4
        P.append(word[i] * P[-1] - coefficient * P[-2])
        assert P[-1] > 4 * P[-2] > 0
    return P


def recover(last, previous, sizes):
    reversed_digits = []
    for i in range(len(sizes) - 1, 0, -1):
        digit = (last + previous - 1) // previous
        coefficient = sizes[i - 1] * sizes[i]
        numerator = digit * previous - last
        quotient, remainder = divmod(numerator, coefficient)
        assert remainder == 0 and 0 < numerator < previous
        reversed_digits.append(digit)
        last, previous = previous, quotient
    assert previous == 1
    return tuple([last] + list(reversed(reversed_digits)))


def make_graph(m, a, word, extra_pairs=0):
    assert m >= 5 and a >= 1 and len(word) == m
    assert 0 <= extra_pairs <= 3
    sizes = [3] + [1] * (m - 3) + [2, 2]
    assert len(sizes) == m
    side_nodes = [[], []]
    groups, positions = {}, []
    for i in range(m):
        side = i % 2  # zero is row, one is column
        this_position = []
        for copy in ("A", "B", "C") if i < m - 1 else ("A", "B"):
            indices = []
            for label in range(sizes[i]):
                index = len(side_nodes[side])
                side_nodes[side].append(("chain", i, copy, label))
                indices.append(index)
                this_position.append(index)
            groups[(i, copy)] = (side, indices)
        positions.append((side, this_position))
    V = list(range(len(side_nodes[1]), len(side_nodes[1]) + 3))
    side_nodes[1].extend(("V", label) for label in range(3))
    ordinary, reserve = [], []
    for side in (0, 1):
        ordinary.append(list(range(len(side_nodes[side]), len(side_nodes[side]) + a)))
        side_nodes[side].extend(("anchor", label) for label in range(a))
        reserve.append(len(side_nodes[side]))
        side_nodes[side].append(("reserve",))
    original_counts = list(map(len, side_nodes))
    base_N = max(original_counts)
    assert base_N == (3 * m) // 2 + a + 10
    assert original_counts[0] - original_counts[1] == (4 if m % 2 else 5)
    for side in (0, 1):
        side_nodes[side].extend(("padding", j) for j in range(base_N - len(side_nodes[side])))
        side_nodes[side].extend(("universal", j) for j in range(extra_pairs))
    N = base_N + extra_pairs
    row_neighbors = [set(range(N)) for _ in range(N)]
    col_neighbors = [set(range(N)) for _ in range(N)]

    def remove(side, u, v):
        row, col = (u, v) if side == 0 else (v, u)
        assert col in row_neighbors[row] and row in col_neighbors[col]
        row_neighbors[row].remove(col)
        col_neighbors[col].remove(row)

    for i in range(m - 2):
        for left in ("A", "B", "C"):
            for right in ("A", "B", "C"):
                if left == right:
                    continue
                side, us = groups[(i, left)]
                _, vs = groups[(i + 1, right)]
                for u in us:
                    for v in vs:
                        remove(side, u, v)
    # The nonuniform terminal wiring is checked literally by labels.
    for left in ("A", "B", "C"):
        for right in ("A", "B"):
            side, us = groups[(m - 2, left)]
            _, vs = groups[(m - 1, right)]
            for label_u, u in enumerate(us):
                for label_v, v in enumerate(vs):
                    retained = (left == right) or (left == "C" and label_u == label_v)
                    if not retained:
                        remove(side, u, v)
    for copy in ("A", "B", "C"):
        _, us = groups[(0, copy)]
        for label_u, u in enumerate(us):
            for label_v, v in enumerate(V):
                if label_u != label_v:
                    remove(0, u, v)
    assert all(len(col_neighbors[c]) == N - 6 for c in V)
    deletion, cursors, anchor_position_uses = [], [0, 0], [[0] * a, [0] * a]
    q = a // 200
    assert q >= 1
    assert all(N - q - 20 <= w <= N - 21 for w in word)
    for i, (side, vertices) in enumerate(positions):
        neighbors = row_neighbors if side == 0 else col_neighbors
        degree_set = {len(neighbors[v]) for v in vertices}
        assert len(degree_set) == 1
        degree = next(iter(degree_set))
        delta = N - degree
        assert 0 <= delta <= 8
        k = degree - word[i]
        assert 0 <= k <= q + 20 and k < a
        opposite = 1 - side
        labels = [(cursors[opposite] + j) % a for j in range(k)]
        assert len(set(labels)) == k
        for label in labels:
            anchor_position_uses[opposite][label] += 1
            anchor = ordinary[opposite][label]
            for vertex in vertices:
                remove(side, vertex, anchor)
        cursors[opposite] = (cursors[opposite] + k) % a
        assert all(len(neighbors[v]) == word[i] for v in vertices)
        deletion.append({"position": i + 1, "delta": delta, "k": k})
    position_bound = (m * (q + 20) + a - 1) // a
    assert max(max(x) for x in anchor_position_uses) <= position_bound
    minimum_degree = min(min(map(len, row_neighbors)), min(map(len, col_neighbors)))
    assert 10 * minimum_degree >= 9 * N
    for side, neighbors in ((0, row_neighbors), (1, col_neighbors)):
        assert len(neighbors[reserve[side]]) == N
        assert all(N - len(neighbors[v]) <= 9 * position_bound for v in ordinary[side])
    return {"N": N, "q": q, "sizes": sizes, "nodes": side_nodes, "groups": groups,
            "positions": positions, "V": V, "ordinary": ordinary, "reserve": reserve,
            "rows": row_neighbors, "cols": col_neighbors,
            "minimum_degree": minimum_degree, "deletions": deletion}


def check(m, a, word, extra_pairs=0):
    graph = make_graph(m, a, word, extra_pairs)
    N, sizes = graph["N"], graph["sizes"]
    row_neighbors, col_neighbors = graph["rows"], graph["cols"]
    groups, V = graph["groups"], graph["V"]
    row_b, col_b = [F(1)] * N, [F(1)] * N
    for r in groups[(0, "A")][1]:
        row_b[r] = F(2, 3)
    for c in V:
        col_b[c] = F(2, 3)
    assert sum(row_b, F(0)) == sum(col_b, F(0)) == N - 1

    # Initial mathematical symmetry classes, then exact equitable-partition check.
    classes = []
    for key in sorted(groups):
        side, vertices = groups[key]
        classes.append((side, list(vertices)))
    classes.append((1, list(V)))
    for side in (0, 1):
        nodes = graph["nodes"][side]
        neighbors = row_neighbors if side == 0 else col_neighbors
        equal = defaultdict(list)
        for v, label in enumerate(nodes):
            if label[0] in ("anchor", "reserve", "padding", "universal"):
                equal[tuple(sorted(neighbors[v]))].append(v)
        classes.extend((side, vertices) for _, vertices in sorted(equal.items()))
    group_index = [[None] * N, [None] * N]
    for index, (side, vertices) in enumerate(classes):
        for vertex in vertices:
            assert group_index[side][vertex] is None
            group_index[side][vertex] = index
    assert all(x is not None for side in group_index for x in side)
    count = len(classes)
    matrix, rhs3 = [[0] * count for _ in range(count)], []
    for index, (side, vertices) in enumerate(classes):
        neighbors = row_neighbors if side == 0 else col_neighbors
        loads = row_b if side == 0 else col_b
        expected = None
        for vertex in vertices:
            counts = Counter(group_index[1 - side][other] for other in neighbors[vertex])
            if expected is None:
                expected = counts
            assert counts == expected
            assert loads[vertex] == loads[vertices[0]]
        matrix[index][index] += len(neighbors[vertices[0]])
        for other, multiplicity in expected.items():
            matrix[index][other] += multiplicity
        rhs3.append(int(3 * loads[vertices[0]]))
    # Fix one group potential to zero; then verify the omitted equation too.
    reduced = [row[1:] for row in matrix[1:]]
    raw = [F(0)] + [x / 3 for x in solve_integer_system(reduced, rhs3[1:])]
    for row, b3 in zip(matrix, rhs3):
        assert sum((coefficient * value for coefficient, value in zip(row, raw)), F(0)) == F(b3, 3)
    mins = [min(raw[i] for i, (side, _) in enumerate(classes) if side == wanted) for wanted in (0, 1)]
    shift = (mins[1] - mins[0]) / 2
    values = [value + (shift if classes[i][0] == 0 else -shift) for i, value in enumerate(raw)]
    row_pot = [values[group_index[0][i]] for i in range(N)]
    col_pot = [values[group_index[1][i]] for i in range(N)]
    assert min(row_pot) == min(col_pot) >= F(1, 18 * N)
    assert max(row_pot + col_pot) <= F(10, 9 * N)
    assert max(row_pot) - min(row_pot) <= F(5, 9 * N)
    assert max(col_pot) - min(col_pot) <= F(5, 9 * N)

    old_A = groups[(0, "A")][1]
    u, v = row_pot[old_A[0]], col_pot[V[0]]
    assert all(row_pot[r] == u for r in old_A)
    assert all(col_pot[c] == v for c in V)
    e = (u + v) / 3 + F(1, 9)
    new_row, new_col = e - v, e - u
    assert new_row > 0 and new_col > 0
    for r, c in zip(old_A, V):
        assert c in row_neighbors[r]
        row_neighbors[r].remove(c)
        col_neighbors[c].remove(r)
    row_neighbors.extend([set() for _ in range(3)])
    col_neighbors.extend([set() for _ in range(3)])
    row_pot.extend([new_row] * 3)
    col_pot.extend([new_col] * 3)
    new_indices = list(range(N, N + 3))

    def add(r, c):
        assert c not in row_neighbors[r]
        row_neighbors[r].add(c)
        col_neighbors[c].add(r)

    for r in old_A:
        for c in new_indices:
            add(r, c)
    for r in new_indices:
        for c in new_indices + V:
            add(r, c)
    n = N + 3
    assert n == (3 * m) // 2 + a + 13 + extra_pairs
    # A value-index partition is safe here: it is used only to add identical
    # Fractions faster, never to infer or solve any equation.
    unique_row = {x: j for j, x in enumerate(sorted(set(row_pot)))}
    unique_col = {x: j for j, x in enumerate(sorted(set(col_pot)))}
    row_value = list(sorted(set(row_pot)))
    col_value = list(sorted(set(col_pot)))
    row_index = [unique_row[x] for x in row_pot]
    col_index = [unique_col[x] for x in col_pot]
    pair_counts = Counter()
    for r, adjacent in enumerate(row_neighbors):
        counts = Counter(col_index[c] for c in adjacent)
        assert sum((number * (row_pot[r] + col_value[j]) for j, number in counts.items()), F(0)) == 1
        for j, number in counts.items():
            pair_counts[(row_index[r], j)] += number
    for c, adjacent in enumerate(col_neighbors):
        counts = Counter(row_index[r] for r in adjacent)
        assert sum((number * (col_pot[c] + row_value[j]) for j, number in counts.items()), F(0)) == 1
    assert min(row_pot) > 0 and min(col_pot) > 0
    L, norm = 1, F(0)
    for (r, c), multiplicity in pair_counts.items():
        value = row_value[r] + col_value[c]
        assert value > 0
        L = lcm(L, value.denominator)
        norm += multiplicity * value * value
    assert norm == sum(row_pot, F(0)) + sum(col_pot, F(0))
    matching = perfect_matching(row_neighbors, n)
    assert sum((row_pot[r] + col_pot[c] for r, c in enumerate(matching)), F(0)) == norm
    seen, todo = {0}, deque([0])
    while todo:
        vertex = todo.popleft()
        others = ({n + c for c in row_neighbors[vertex]} if vertex < n else col_neighbors[vertex - n])
        for other in others - seen:
            seen.add(other)
            todo.append(other)
    assert len(seen) == 2 * n

    def actual_entry(position, copy):
        side, vertices = groups[(position, copy)]
        vertex = vertices[0]
        anchor = graph["reserve"][1 - side]
        if side == 0:
            assert anchor in row_neighbors[vertex]
            return row_pot[vertex] + col_pot[anchor]
        assert vertex in row_neighbors[anchor]
        return row_pot[anchor] + col_pot[vertex]

    P = weighted_continuants(word, sizes)
    x = actual_entry(m - 1, "B") - actual_entry(m - 1, "A")
    y = (actual_entry(m - 2, "A") + actual_entry(m - 2, "B")
         - 2 * actual_entry(m - 2, "C"))
    assert x == F(2 * (-1) ** (m - 1), P[-1])
    assert y == F((-1) ** (m - 1), P[-2])
    assert 2 * L % P[-1] == 0 and L % P[-2] == 0
    assert recover(P[-1], P[-2], sizes) == tuple(word)
    assert L <= n ** (2 * n)
    return {"m": m, "a": a, "extra_universal_pairs": extra_pairs,
            "alphabet_size": graph["q"], "word": list(word),
            "main_order": N, "final_order": n, "status": "PASS",
            "minimum_main_degree": graph["minimum_degree"],
            "main_group_system_size": count, "main_total_vertices": 2 * N,
            "minimum_main_potential": str(min(values)),
            "maximum_main_potential": str(max(values)),
            "P_m": str(P[-1]), "P_prefix": str(P[-2]),
            "endpoint_x": str(x), "endpoint_y": str(y),
            "lcd": str(L), "squared_norm": str(norm),
            "support_edges": sum(map(len, row_neighbors)), "deletions": graph["deletions"]}


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--all-m5", action="store_true")
    parser.add_argument("--output")
    args = parser.parse_args()
    if args.all_m5:
        cases = [(5, 400, word, 0) for word in product((395, 396), repeat=5)]
    else:
        cases = [(5, 400, (395,) * 5, 0), (5, 400, (396,) * 5, 0),
                 (5, 400, (395, 396, 395, 396, 395), 0)]
    for m, a in ((6, 400), (7, 600)):
        N = (3 * m) // 2 + a + 10
        low, high = N - a // 200 - 20, N - 21
        cases += [(m, a, (low,) * m, 0), (m, a, (high,) * m, 0),
                  (m, a, tuple(low if i % 2 == 0 else high for i in range(m)), 0)]
    for m in (5, 6):
        for extra in (1, 2, 3):
            N = (3 * m) // 2 + 400 + 10 + extra
            low, high = N - 22, N - 21
            cases.append((m, 400, tuple(low if i % 2 == 0 else high for i in range(m)), extra))
    started, records = time.monotonic(), []
    for m, a, word, extra in cases:
        record = check(m, a, word, extra)
        records.append(record)
        print(json.dumps({"m": m, "order": record["final_order"], "extra": extra,
                          "lcd_digits": len(record["lcd"]), "status": "PASS"}), flush=True)
    by_order = {}
    for n in sorted({r["final_order"] for r in records}):
        chosen = [r for r in records if r["final_order"] == n]
        by_order[str(n)] = {"cases": len(chosen), "distinct_lcd": len({r["lcd"] for r in chosen}),
                            "distinct_pairs": len({(r["P_m"], r["P_prefix"]) for r in chosen})}
    payload = {"status": "PASS", "cases": len(records), "by_order": by_order,
               "seconds": time.monotonic() - started, "records": records,
               "scope": "Exact literal construction with enlarged anchor pools; not a finite substitute for the asymptotic all-word proof."}
    if args.output:
        with open(args.output, "w") as f:
            json.dump(payload, f, indent=2)
            f.write("\n")
    print(json.dumps({k: v for k, v in payload.items() if k != "records"}, indent=2))


if __name__ == "__main__":
    main()
