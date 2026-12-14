#!/usr/bin/env python3
"""Independent literal-support check of A108's word construction.

Written for Agent44 from the manuscript, without reading the author checker.
Only Python's standard library is used.  Rational solutions come from exact
fraction-free elimination of the *full* main-type system, not an inverse or
an author-supplied quotient.  This finite check supplements the all-word proof.
"""

import argparse
from collections import Counter, deque
from fractions import Fraction as F
from hashlib import sha256
from itertools import product
from math import gcd, lcm
import json
import time


def solve_integer_system(matrix, rhs):
    n = len(matrix)
    a = [list(row) + [rhs[i]] for i, row in enumerate(matrix)]
    previous = 1
    for k in range(n - 1):
        pivot = a[k][k]
        assert pivot != 0, ("zero pivot", k)
        for i in range(k + 1, n):
            factor = a[i][k]
            for j in range(k + 1, n + 1):
                numerator = pivot * a[i][j] - factor * a[k][j]
                quotient, remainder = divmod(numerator, previous)
                assert remainder == 0, ("nonexact elimination", k, i, j)
                a[i][j] = quotient
            a[i][k] = 0
        previous = pivot
    solution = [F(0) for _ in range(n)]
    for i in reversed(range(n)):
        solution[i] = (F(a[i][n]) - sum(
            (a[i][j] * solution[j] for j in range(i + 1, n)), F(0)
        )) / a[i][i]
    # Independent substitution into the original, untouched integer system.
    for row, value in zip(matrix, rhs):
        assert sum((c * x for c, x in zip(row, solution)), F(0)) == value
    return solution


def perfect_matching(adjacency, n):
    # Ordinary augmenting paths; no external matching package.
    col_owner = [-1] * n
    row_col = [-1] * n
    for start in range(n):
        todo = deque([start])
        predecessor = {start: None}
        visited_cols = set()
        free = None
        while todo and free is None:
            row = todo.popleft()
            for col in sorted(adjacency[row]):
                if col in visited_cols:
                    continue
                visited_cols.add(col)
                owner = col_owner[col]
                if owner < 0:
                    free = (row, col)
                    break
                if owner not in predecessor:
                    predecessor[owner] = (row, col)
                    todo.append(owner)
        assert free is not None, ("no augmenting path", start)
        row, col = free
        while True:
            col_owner[col], row_col[row] = row, col
            if predecessor[row] is None:
                break
            row, col = predecessor[row]
    assert len(set(row_col)) == n and min(row_col) >= 0
    assert all(c in adjacency[r] for r, c in enumerate(row_col))
    return row_col


def continuants(word):
    a, b = 0, 1
    result = [b]
    for w in word:
        a, b = b, w * b - a
        result.append(b)
        assert b > a > 0 and gcd(a, b) == 1
    return result


def recover(last, previous):
    backward = []
    while previous:
        digit = (last + previous - 1) // previous
        backward.append(digit)
        last, previous = previous, digit * previous - last
    assert last == 1
    return tuple(reversed(backward))


def check(word, padding=0):
    m = len(word)
    assert m >= 3
    anchors = 26 * m
    assert all(25 * m + 2 <= x <= 26 * m + 1 for x in word)
    blocks, cursor = [], anchors
    for length in (m, m, m - 1, m - 1):
        blocks.append(list(range(cursor, cursor + length)))
        cursor += length
    t = cursor
    assert t == 30 * m - 2
    A, B, C, D = blocks
    neighbors = [set(range(anchors)) if i < anchors else set() for i in range(t)]
    for block in blocks:
        for i, vertex in enumerate(block):
            for j in (i - 1, i + 1):
                if 0 <= j < len(block):
                    neighbors[vertex].add(block[j])
            path_degree = len(neighbors[vertex])
            for anchor in range(word[i] - path_degree):
                neighbors[vertex].add(anchor)
                neighbors[anchor].add(vertex)
    degree = list(map(len, neighbors))
    assert all(neighbors[i] == {j for j in range(t) if i in neighbors[j]} for i in range(t))
    assert all(set(range(25 * m)) <= row for row in neighbors)
    assert all(25 * m <= d <= 30 * m for d in degree)
    for block in blocks:
        assert [degree[i] for i in block] == list(word[:len(block)])
    marked = {(A[0], 0), (0, A[0]), (C[0], 1), (1, C[0])}
    source_count = Counter(i for i, j in marked)
    target_count = Counter(j for i, j in marked)
    assert source_count == target_count and set(source_count.values()) == {1}
    q = [[int(j in neighbors[i]) + (degree[i] if i == j else 0)
          for j in range(t)] for i in range(t)]
    assert 0 <= padding <= 89
    pad_anchors = list(range(6, 6 + padding))
    assert all(j < anchors for j in pad_anchors)
    assert not (set(pad_anchors) & set(source_count))
    three_b = [3 - source_count[i] - int(i in pad_anchors) for i in range(t)]
    main = [x / 3 for x in solve_integer_system(q, three_b)]
    assert min(main) >= F(1, 2250 * m)
    assert max(main) <= F(1, 25 * m)
    rows = [main[i] for i in range(t) for _ in range(3)]
    cols = list(rows)
    support = [set() for _ in rows]
    for i in range(t):
        for j in neighbors[i]:
            for layer in range(3):
                support[3 * i + layer].add(3 * j + layer)
    for i, j in sorted(marked):
        old_row = [3 * i + layer for layer in range(3)]
        old_col = [3 * j + layer for layer in range(3)]
        for r, c in zip(old_row, old_col):
            support[r].remove(c)
        new_rows = list(range(len(rows), len(rows) + 3))
        new_cols = list(range(len(cols), len(cols) + 3))
        e = (main[i] + main[j]) / 3 + F(1, 9)
        rows.extend([e - main[j]] * 3)
        cols.extend([e - main[i]] * 3)
        support.extend([set() for _ in range(3)])
        for r in old_row:
            support[r].update(new_cols)
        for r in new_rows:
            support[r].update(new_cols)
            support[r].update(old_col)
    for anchor in pad_anchors:
        new_index = len(rows)
        rows.append(F(1, 3) - main[anchor])
        cols.append(F(1, 3) - main[anchor])
        support.append(set(3 * anchor + layer for layer in range(3)))
        for layer in range(3):
            support[3 * anchor + layer].add(new_index)
    n = len(rows)
    assert n == len(cols) == 90 * m + 6 + padding
    assert min(rows) > 0 and min(cols) > 0
    col_sums = [F(0) for _ in range(n)]
    col_rows = [set() for _ in range(n)]
    values = Counter()
    L = 1
    for r, adjacent in enumerate(support):
        row_sum = F(0)
        for c in adjacent:
            e = rows[r] + cols[c]
            assert e > 0
            row_sum += e
            col_sums[c] += e
            col_rows[c].add(r)
            values[e] += 1
            L = lcm(L, e.denominator)
        assert row_sum == 1
    assert all(s == 1 for s in col_sums)
    # Literal connectedness of the 2n-vertex support graph.
    seen, todo = {0}, deque([0])
    while todo:
        vertex = todo.popleft()
        adjacent = ({n + c for c in support[vertex]} if vertex < n
                    else col_rows[vertex - n])
        for other in adjacent - seen:
            seen.add(other)
            todo.append(other)
    assert len(seen) == 2 * n
    matching = perfect_matching(support, n)
    square_norm = sum((mult * e * e for e, mult in values.items()), F(0))
    potential_total = sum(rows, F(0)) + sum(cols, F(0))
    matching_sum = sum((rows[r] + cols[c] for r, c in enumerate(matching)), F(0))
    assert square_norm == potential_total == matching_sum
    # Every off-support additive extension is positive because all potentials are.
    # Hence every permutation sum <= potential_total; the matching witnesses equality.
    K = continuants(word)
    anchor_col = 3 * 2
    for left, right, power, sign in ((A[-1], B[-1], K[-1], (-1) ** (m-1)),
                                    (C[-1], D[-1], K[-2], (-1) ** (m-2))):
        r1, r2 = 3 * left, 3 * right
        assert anchor_col in support[r1] and anchor_col in support[r2]
        difference = (rows[r2] + cols[anchor_col]) - (rows[r1] + cols[anchor_col])
        assert difference == F(sign, 3 * power)
        assert L % (3 * power) == 0
    assert L % (3 * K[-1] * K[-2]) == 0
    assert recover(K[-1], K[-2]) == tuple(word)
    assert L <= n ** (2 * n)
    return {
        "word": list(word), "padding": padding, "order": n, "edges": sum(map(len, support)),
        "least_denominator": str(L), "continuants": [str(K[-1]), str(K[-2])],
        "min_main_potential": str(min(main)), "max_main_potential": str(max(main)),
        "square_norm": str(square_norm), "status": "PASS"
    }


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--all-m3", action="store_true")
    parser.add_argument("--output")
    args = parser.parse_args()
    words = list(product(range(77, 80), repeat=3)) if args.all_m3 else [(77, 78, 79)]
    for m in (4, 5, 6):
        lo, hi = 25 * m + 2, 26 * m + 1
        words.extend([tuple([lo] * m), tuple([hi] * m),
                      tuple(lo if i % 2 == 0 else hi for i in range(m))])
    started = time.monotonic()
    records = []
    for word in words:
        record = check(word)
        records.append(record)
        print(json.dumps({"word": word, "order": record["order"],
                          "lcd_digits": len(record["least_denominator"]), "status": "PASS"}), flush=True)
    by_order = {}
    for n in sorted({r["order"] for r in records}):
        selected = [r for r in records if r["order"] == n]
        by_order[str(n)] = {"tested": len(selected),
                            "distinct_lcd": len({r["least_denominator"] for r in selected}),
                            "distinct_pairs": len({tuple(r["continuants"]) for r in selected})}
    payload = {"checker": "independent Agent44 full-type Bareiss / literal support",
               "status": "PASS", "cases": len(records), "by_order": by_order,
               "seconds": time.monotonic() - started, "records": records}
    if args.output:
        with open(args.output, "w") as f:
            json.dump(payload, f, indent=2)
            f.write("\n")
    print(json.dumps({k: v for k, v in payload.items() if k != "records"}, indent=2))


if __name__ == "__main__":
    main()
