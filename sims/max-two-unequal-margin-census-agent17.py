#!/usr/bin/env python3
"""Exhaustive checks of the max-two unequal-margin feasibility lemma, n=3,4,5."""


def graphical_sequences(n):
    from itertools import combinations
    edges = list(combinations(range(n), 2))
    result = set()
    for mask in range(1 << len(edges)):
        deg = [0] * n
        for j, (u, v) in enumerate(edges):
            if (mask >> j) & 1:
                deg[u] += 1
                deg[v] += 1
        result.add(tuple(sorted(deg)))
    return result


for n in (3, 4, 5):
    arcs = [(u, v) for u in range(n) for v in range(n) if u != v]
    graphical = graphical_sequences(n)
    exceptional = {
        (0,) * (n - 1) + (2,),
        (0,) * (n - 2) + (2, 2),
    }
    checked = bad_rows = bad_cols = both_bad = 0
    for bits in range(1 << len(arcs)):
        row = [0] * n
        col = [0] * n
        chosen = []
        for j, (u, v) in enumerate(arcs):
            if (bits >> j) & 1:
                row[u] += 1
                col[v] += 1
                chosen.append((u, v))
        if max(row) > 2 or max(col) > 2 or sum(row) % 2:
            continue
        checked += 1
        row_bad = tuple(sorted(row)) not in graphical
        col_bad = tuple(sorted(col)) not in graphical
        assert row_bad == (tuple(sorted(row)) in exceptional)
        assert col_bad == (tuple(sorted(col)) in exceptional)
        bad_rows += row_bad
        bad_cols += col_bad
        if row_bad and col_bad:
            both_bad += 1
            X = {u for u, d in enumerate(row) if d}
            Y = {v for v, d in enumerate(col) if d}
            assert len(X) == len(Y) == 2 and not (X & Y)
            assert set(chosen) == {(u, v) for u in X for v in Y}
    print(f"n={n}: checked={checked}, bad_rows={bad_rows}, "
          f"bad_cols={bad_cols}, both_bad_K22={both_bad}")
