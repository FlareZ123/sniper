#!/usr/bin/env python3
"""Exhaustive checks of the max-two unequal-margin feasibility lemma, n=3,4,5."""
from itertools import product


def exceptional(seq):
    return sorted(seq) == [0] * (len(seq) - 2) + [2, 2]


def is_graphical(seq):
    n = len(seq)
    target = tuple(sorted(seq))
    for mask in range(1 << (n * (n - 1) // 2)):
        deg = [0] * n
        bit = 0
        for u in range(n):
            for v in range(u + 1, n):
                if (mask >> bit) & 1:
                    deg[u] += 1
                    deg[v] += 1
                bit += 1
        if tuple(sorted(deg)) == target:
            return True
    return False


for n in (3, 4, 5):
    arcs = [(u, v) for u in range(n) for v in range(n) if u != v]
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
        row_bad = not is_graphical(row)
        col_bad = not is_graphical(col)
        assert row_bad == exceptional(row)
        assert col_bad == exceptional(col)
        if row_bad:
            bad_rows += 1
        if col_bad:
            bad_cols += 1
        if row_bad and col_bad:
            both_bad += 1
            X = {u for u, d in enumerate(row) if d}
            Y = {v for v, d in enumerate(col) if d}
            assert not (X & Y)
            assert set(chosen) == {(u, v) for u in X for v in Y}
    print(f"n={n}: checked={checked}, bad_rows={bad_rows}, "
          f"bad_cols={bad_cols}, both_bad_K22={both_bad}")
