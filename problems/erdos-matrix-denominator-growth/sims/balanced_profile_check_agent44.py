#!/usr/bin/env python3
"""Independent exact checker for the anchor-free balanced-profile construction.

Constructs a simple allowed position graph by integral maximum flow, deletes
the corresponding literal 3x3 nonadjacent blocks, and reconstructs potentials
from an independently verified mean quotient plus the two exact weighted
modes. Every final literal row/column margin, actual LCD and endpoint witness
is then checked with integer arithmetic over a common potential denominator.
"""

from collections import Counter, deque
from fractions import Fraction as F
from math import gcd, lcm
from pathlib import Path
import json
import time

from construct_check_agent44 import solve_integer_system, perfect_matching


def allowed_realization(row_degrees, col_degrees):
    K = len(row_degrees)
    assert len(col_degrees) == K and sum(row_degrees) == sum(col_degrees)
    source, sink = 2 * K, 2 * K + 1
    graph = [[] for _ in range(2 * K + 2)]

    def add(u, v, capacity):
        index = len(graph[u])
        graph[u].append([v, len(graph[v]), capacity])
        graph[v].append([u, index, 0])
        return index

    refs = {}
    for i, d in enumerate(row_degrees):
        add(source, i, d)
    for j, d in enumerate(col_degrees):
        add(K + j, sink, d)
    for i in range(K):
        for j in range(K):
            if j not in (i, i + 1):
                refs[i, j] = add(i, K + j, 1)
    total = 0
    while True:
        level = [-1] * len(graph)
        level[source] = 0
        todo = deque([source])
        while todo:
            u = todo.popleft()
            for v, _, capacity in graph[u]:
                if capacity and level[v] < 0:
                    level[v] = level[u] + 1
                    todo.append(v)
        if level[sink] < 0:
            break
        current = [0] * len(graph)

        def dfs(u, amount):
            if u == sink:
                return amount
            while current[u] < len(graph[u]):
                edge = graph[u][current[u]]
                v, reverse, capacity = edge
                if capacity and level[v] == level[u] + 1:
                    sent = dfs(v, min(amount, capacity))
                    if sent:
                        edge[2] -= sent
                        graph[v][reverse][2] += sent
                        return sent
                current[u] += 1
            return 0

        while True:
            sent = dfs(source, sum(row_degrees) - total)
            if not sent:
                break
            total += sent
    assert total == sum(row_degrees), ("flow deficient", total, sum(row_degrees))
    edges = [(i, j) for (i, j), index in refs.items() if graph[i][index][2] == 0]
    assert len(edges) == len(set(edges)) == total
    assert [sum(i == r for i, j in edges) for r in range(K)] == row_degrees
    assert [sum(j == c for i, j in edges) for c in range(K)] == col_degrees
    assert all(j not in (i, i + 1) for i, j in edges)
    return edges


def chain_solution(word, sizes, length, source):
    tail = [0] * (length + 2)
    tail[length] = 1
    for i in range(length - 1, -1, -1):
        tail[i] = word[i] * tail[i + 1]
        if i + 1 < length:
            tail[i] -= sizes[i] * sizes[i + 1] * tail[i + 2]
    determinant = tail[0]
    assert determinant > 0
    result, weight = [], 1
    for i in range(length):
        result.append(source * ((-1) ** i) * weight * tail[i + 1] / determinant)
        weight *= sizes[i]
    for i in range(length):
        value = word[i] * result[i]
        if i:
            value += sizes[i - 1] * result[i - 1]
        if i + 1 < length:
            value += sizes[i + 1] * result[i + 1]
        assert value == (source if i == 0 else 0)
    return result, determinant


def check(K, row_degrees, col_degrees, extra_pairs=0):
    assert 0 <= extra_pairs <= 2
    m = 2 * K + 3
    sizes = [3] + [1] * (m - 3) + [2, 2]
    position_edges = allowed_realization(row_degrees, col_degrees)
    vertices = [[], []]
    named, positions = {}, []
    for i in range(m):
        side, at_position = i % 2, []
        for copy in ("A", "B", "C") if i < m - 1 else ("A", "B"):
            group = []
            for label in range(sizes[i]):
                node = len(vertices[side])
                vertices[side].append(("chain", i, copy, label))
                group.append(node)
                at_position.append(node)
            named[i, copy] = (side, group)
        positions.append((side, at_position))
    V = list(range(len(vertices[1]), len(vertices[1]) + 3))
    vertices[1].extend(("V", label) for label in range(3))
    reserve = []
    for side in (0, 1):
        reserve.append(len(vertices[side]))
        vertices[side].append(("reserve",))
    assert len(vertices[0]) - len(vertices[1]) == 4
    base_order = len(vertices[0])
    assert base_order == 3 * K + 14
    vertices[1].extend(("padding", i) for i in range(4))
    for side in (0, 1):
        vertices[side].extend(("universal", i) for i in range(extra_pairs))
    N = base_order + extra_pairs
    assert list(map(len, vertices)) == [N, N]
    rows, cols = [set(range(N)) for _ in range(N)], [set(range(N)) for _ in range(N)]

    def remove(side, u, v):
        r, c = (u, v) if side == 0 else (v, u)
        assert c in rows[r] and r in cols[c]
        rows[r].remove(c)
        cols[c].remove(r)

    for i in range(m - 2):
        for left in ("A", "B", "C"):
            for right in ("A", "B", "C"):
                if left == right:
                    continue
                side, us = named[i, left]
                _, vs = named[i + 1, right]
                for u in us:
                    for v in vs:
                        remove(side, u, v)
    for left in ("A", "B", "C"):
        for right in ("A", "B"):
            side, us = named[m - 2, left]
            _, vs = named[m - 1, right]
            for lu, u in enumerate(us):
                for lv, v in enumerate(vs):
                    if not (left == right or (left == "C" and lu == lv)):
                        remove(side, u, v)
    for copy in ("A", "B", "C"):
        _, us = named[0, copy]
        for lu, u in enumerate(us):
            for lv, v in enumerate(V):
                if lu != lv:
                    remove(0, u, v)
    initial_degree = []
    for side, nodes in positions:
        adjacent = rows if side == 0 else cols
        ds = {len(adjacent[node]) for node in nodes}
        assert len(ds) == 1
        initial_degree.append(next(iter(ds)))
    assert max(N - d for d in initial_degree) == 8
    for i, j in position_edges:
        row_position, col_position = 2 * i + 2, 2 * j + 1
        assert abs(row_position - col_position) != 1
        assert positions[row_position][0] == 0 and positions[col_position][0] == 1
        rs, cs = positions[row_position][1], positions[col_position][1]
        assert len(rs) == len(cs) == 3
        for r in rs:
            for c in cs:
                remove(0, r, c)
    word = []
    for i, (side, nodes) in enumerate(positions):
        adjacent = rows if side == 0 else cols
        ds = {len(adjacent[node]) for node in nodes}
        assert len(ds) == 1
        d = next(iter(ds))
        if 1 <= i <= 2 * K:
            profile_d = row_degrees[(i - 2) // 2] if side == 0 else col_degrees[(i - 1) // 2]
            assert d == initial_degree[i] - 3 * profile_d
        else:
            assert d == initial_degree[i]
        word.append(d)
    minimum_degree = min(min(map(len, rows)), min(map(len, cols)))
    assert 10 * minimum_degree >= 9 * N

    # Position-mean quotient. It is an equitable partition of the graph; its
    # loads are the arithmetic averages of the actual loads in each position.
    classes = list(positions) + [(1, V)]
    for side in (0, 1):
        classes.append((side, [i for i, label in enumerate(vertices[side])
                               if label[0] in ("reserve", "padding", "universal")]))
    count = len(classes)
    assert count == m + 3
    index = [[None] * N, [None] * N]
    for k, (side, nodes) in enumerate(classes):
        for vertex in nodes:
            assert index[side][vertex] is None
            index[side][vertex] = k
    assert all(x is not None for side in index for x in side)
    Q, rhs9 = [[0] * count for _ in range(count)], [9] * count
    rhs9[0], rhs9[m] = 8, 6
    for k, (side, nodes) in enumerate(classes):
        adjacent = rows if side == 0 else cols
        row_counts = Counter(index[1-side][v] for v in adjacent[nodes[0]])
        for vertex in nodes:
            assert row_counts == Counter(index[1-side][v] for v in adjacent[vertex])
        Q[k][k] += len(adjacent[nodes[0]])
        for j, multiplicity in row_counts.items():
            Q[k][j] += multiplicity
    mean = [F(0)] + [x / 9 for x in solve_integer_system([r[1:] for r in Q[1:]], rhs9[1:])]
    for row, b9 in zip(Q, rhs9):
        assert sum((coefficient * value for coefficient, value in zip(row, mean)), F(0)) == F(b9, 9)
    x, Pm = chain_solution(word, sizes, m, F(1, 3))
    y, Pprefix = chain_solution(word, sizes, m - 1, F(-1, 3))
    potential = [[mean[index[side][i]] for i in range(N)] for side in (0, 1)]
    for i in range(m):
        if i < m - 1:
            corrections = {"A": y[i] / 6 - x[i] / 2,
                           "B": y[i] / 6 + x[i] / 2, "C": -y[i] / 3}
        else:
            corrections = {"A": -x[i] / 2, "B": x[i] / 2}
        for copy, correction in corrections.items():
            side, nodes = named[i, copy]
            for vertex in nodes:
                potential[side][vertex] += correction
    shift = (min(potential[1]) - min(potential[0])) / 2
    u, v = [x + shift for x in potential[0]], [x - shift for x in potential[1]]
    assert min(u) == min(v) >= F(1, 18 * N)
    assert max(u + v) <= F(10, 9 * N)
    # Verify the full literal reduced equations over a common integer denominator.
    D0 = lcm(*(value.denominator for value in u + v))
    U0, V0 = [int(value * D0) for value in u], [int(value * D0) for value in v]
    deficient_rows, deficient_cols = set(named[0, "A"][1]), set(V)
    for r in range(N):
        margin = len(rows[r]) * U0[r] + sum(V0[c] for c in rows[r])
        assert 3 * margin == (2 if r in deficient_rows else 3) * D0
    for c in range(N):
        margin = len(cols[c]) * V0[c] + sum(U0[r] for r in cols[c])
        assert 3 * margin == (2 if c in deficient_cols else 3) * D0

    old_A = named[0, "A"][1]
    e = (u[old_A[0]] + v[V[0]]) / 3 + F(1, 9)
    new_row, new_col = e - v[V[0]], e - u[old_A[0]]
    assert new_row > 0 and new_col > 0
    for r, c in zip(old_A, V):
        remove(0, r, c)
    rows.extend([set() for _ in range(3)])
    cols.extend([set() for _ in range(3)])
    u.extend([new_row] * 3)
    v.extend([new_col] * 3)

    def add(r, c):
        assert c not in rows[r]
        rows[r].add(c)
        cols[c].add(r)

    for r in old_A:
        for c in range(N, N + 3):
            add(r, c)
    for r in range(N, N + 3):
        for c in list(range(N, N + 3)) + V:
            add(r, c)
    n = N + 3
    assert n == 3 * K + 17 + extra_pairs
    D = lcm(*(value.denominator for value in u + v))
    U, W = [int(value * D) for value in u], [int(value * D) for value in v]
    assert min(U + W) > 0
    for r in range(n):
        assert len(rows[r]) * U[r] + sum(W[c] for c in rows[r]) == D
    for c in range(n):
        assert len(cols[c]) * W[c] + sum(U[r] for r in cols[c]) == D
    denominator_gcd = D
    for r in range(n):
        for c in rows[r]:
            if denominator_gcd > 1:
                denominator_gcd = gcd(denominator_gcd, U[r] + W[c])
    L = D // denominator_gcd
    # Expand the exact sum of squares by distributivity, using literal neighbor sums.
    norm_numerator = sum(len(rows[r]) * U[r] ** 2
                         + 2 * U[r] * sum(W[c] for c in rows[r]) for r in range(n))
    norm_numerator += sum(len(cols[c]) * W[c] ** 2 for c in range(n))
    assert norm_numerator == D * (sum(U) + sum(W))
    matching = perfect_matching(rows, n)
    assert sum(U[r] + W[c] for r, c in enumerate(matching)) == sum(U) + sum(W)
    seen, todo = {0}, deque([0])
    while todo:
        node = todo.popleft()
        adjacent = ({n + c for c in rows[node]} if node < n else cols[node - n])
        for other in adjacent - seen:
            seen.add(other)
            todo.append(other)
    assert len(seen) == 2 * n

    def actual_entry(position, copy):
        side, nodes = named[position, copy]
        vertex, anchor = nodes[0], reserve[1-side]
        if side == 0:
            assert anchor in rows[vertex]
            return u[vertex] + v[anchor]
        assert vertex in rows[anchor]
        return u[anchor] + v[vertex]

    endx = actual_entry(m - 1, "B") - actual_entry(m - 1, "A")
    endy = actual_entry(m - 2, "A") + actual_entry(m - 2, "B") - 2 * actual_entry(m - 2, "C")
    assert endx == F(2 * (-1) ** (m - 1), Pm)
    assert endy == F((-1) ** (m - 1), Pprefix)
    assert 2 * L % Pm == 0 and L % Pprefix == 0
    # Recover the entire degree word from the two integer factors.
    last, previous, back = Pm, Pprefix, []
    for i in range(m - 1, 0, -1):
        digit = (last + previous - 1) // previous
        rem = digit * previous - last
        coefficient = sizes[i - 1] * sizes[i]
        assert rem % coefficient == 0 and 0 < rem < previous
        back.append(digit)
        last, previous = previous, rem // coefficient
    assert previous == 1 and tuple([last] + list(reversed(back))) == tuple(word)
    recovered_rows = [(initial_degree[2 * i + 2] - word[2 * i + 2]) // 3 for i in range(K)]
    recovered_cols = [(initial_degree[2 * j + 1] - word[2 * j + 1]) // 3 for j in range(K)]
    assert recovered_rows == row_degrees and recovered_cols == col_degrees
    assert L <= n ** (2 * n)
    return {"status": "PASS", "K": K, "m": m, "extra_pairs": extra_pairs,
            "final_order": n, "main_order": N, "minimum_main_degree": minimum_degree,
            "position_edges": position_edges, "row_profile": row_degrees, "column_profile": col_degrees,
            "word": word, "mean_system_size": count, "literal_main_vertices": 2 * N,
            "lcd": str(L), "P_m": str(Pm), "P_prefix": str(Pprefix),
            "minimum_main_potential": str(min(U0 + V0)) + "/" + str(D0),
            "support_edges": sum(map(len, rows)), "actual_lcd_digits": len(str(L))}


def main():
    records, start = [], time.monotonic()
    for K in (40, 100):
        ds = [1] * K if K == 40 else [1 + i % 5 for i in range(K)]
        es = list(reversed(ds))
        for extra in (0, 1, 2):
            record = check(K, ds, es, extra)
            records.append(record)
            print(json.dumps({"status": "PASS", "K": K, "order": record["final_order"],
                              "extra": extra, "lcd_digits": record["actual_lcd_digits"],
                              "mean_system_size": record["mean_system_size"]}), flush=True)
    result = {"status": "PASS", "cases": len(records), "seconds": time.monotonic() - start,
              "records": records,
              "scope": "Independent exact literal replay; balanced profile count and all-profile realizability are proved analytically."}
    path = Path(__file__).with_name("balanced_profile_results_agent44.json")
    path.write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps({k: v for k, v in result.items() if k != "records"}, indent=2))


if __name__ == "__main__":
    main()
