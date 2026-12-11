#!/usr/bin/env python3
"""Exact small-order audit of the bipartisan-support interval proof.

Exhaustively checks every tournament and every two-colouring through order 5.
This is corroborating finite evidence, not a proof of the all-order theorem.
"""
from fractions import Fraction
from itertools import combinations, product
from math import comb


def tournament_matrix(n, code):
    a = [[0] * n for _ in range(n)]
    bit = 0
    for i in range(n):
        for j in range(i + 1, n):
            a[i][j] = 1 if (code >> bit) & 1 else -1
            a[j][i] = -a[i][j]
            bit += 1
    return a


def solve_square(matrix, rhs):
    """Solve an invertible rational system by exact Gauss-Jordan elimination."""
    n = len(matrix)
    rows = [list(map(Fraction, matrix[i])) + [Fraction(rhs[i])] for i in range(n)]
    for col in range(n):
        pivot = next((r for r in range(col, n) if rows[r][col]), None)
        if pivot is None:
            return None
        rows[col], rows[pivot] = rows[pivot], rows[col]
        scale = rows[col][col]
        rows[col] = [x / scale for x in rows[col]]
        for r in range(n):
            if r == col:
                continue
            scale = rows[r][col]
            if scale:
                rows[r] = [rows[r][j] - scale * rows[col][j] for j in range(n + 1)]
    return [rows[i][-1] for i in range(n)]


def positive_kernel_probability(a, subset):
    """Return the normalized positive kernel vector, or None."""
    k = len(subset)
    if k % 2 == 0:
        return None
    if k == 1:
        return (Fraction(1),)
    block = [[a[i][j] for j in subset] for i in subset]
    head = solve_square(
        [row[:-1] for row in block[:-1]],
        [-row[-1] for row in block[:-1]],
    )
    if head is None:
        return None
    vector = head + [Fraction(1)]
    if all(x < 0 for x in vector):
        vector = [-x for x in vector]
    if not all(x > 0 for x in vector):
        return None
    total = sum(vector)
    return tuple(x / total for x in vector)


def support_intervals(a):
    n = len(a)
    intervals = []
    for k in range(1, n + 1, 2):
        for subset in combinations(range(n), k):
            p = positive_kernel_probability(a, subset)
            if p is None:
                continue
            support = frozenset(subset)
            external_payoff = {
                j: sum(Fraction(a[j][subset[t]]) * p[t] for t in range(k))
                for j in range(n) if j not in support
            }
            dominated = frozenset(j for j, value in external_payoff.items() if value < 0)
            intervals.append((support, dominated))
    return intervals


def transitive_order(a, subset):
    k = len(subset)
    outdegrees = {i: sum(a[i][j] == 1 for j in subset) for i in subset}
    if sorted(outdegrees.values()) != list(range(k)):
        return None
    return tuple(sorted(subset, key=lambda i: -outdegrees[i]))


def target(n, m):
    if m > n:
        return 0
    return comb(m + (n - m) // 2, m) + comb(m + (n - m - 1) // 2, m)


def run():
    total_tournaments = 0
    total_colourings = 0
    for n in range(1, 6):
        subsets = {m: list(combinations(range(n), m)) for m in range(1, n + 1)}
        max_positive = {m: 0 for m in range(1, n + 1, 2)}
        max_regular = {m: 0 for m in range(1, n + 1, 2)}
        max_alternating = {m: 0 for m in range(1, n + 1)}
        tournament_count = 1 << (n * (n - 1) // 2)
        for code in range(tournament_count):
            a = tournament_matrix(n, code)
            intervals = support_intervals(a)
            for mask in range(1, 1 << n):
                chosen = frozenset(i for i in range(n) if (mask >> i) & 1)
                count = sum(
                    support <= chosen and chosen <= support | dominated
                    for support, dominated in intervals
                )
                assert count == 1, (n, code, chosen, count)

            for m in max_positive:
                max_positive[m] = max(
                    max_positive[m],
                    sum(positive_kernel_probability(a, s) is not None for s in subsets[m]),
                )
                max_regular[m] = max(
                    max_regular[m],
                    sum(
                        all(sum(a[i][j] == 1 for j in s) == (m - 1) // 2 for i in s)
                        for s in subsets[m]
                    ),
                )

            for colours in product((0, 1), repeat=n):
                total_colourings += 1
                signs = [1 if colour == 0 else -1 for colour in colours]
                switched = [
                    [signs[i] * a[i][j] * signs[j] for j in range(n)]
                    for i in range(n)
                ]
                counts = {m: 0 for m in max_alternating}
                for m in counts:
                    for s in subsets[m]:
                        order = transitive_order(a, s)
                        if order is None or not all(
                            colours[order[i]] != colours[order[i + 1]] for i in range(m - 1)
                        ):
                            continue
                        counts[m] += 1
                        if m % 2:
                            assert all(
                                sum(switched[i][j] == 1 for j in s) == (m - 1) // 2
                                for i in s
                            ), (n, code, colours, s, order)
                        else:
                            ext = [[0] * (n + 1) for _ in range(n + 1)]
                            for i in range(n):
                                for j in range(n):
                                    ext[i][j] = a[i][j]
                                ext[n][i] = 1
                                ext[i][n] = -1
                            source_sign = -signs[order[0]]
                            ext_signs = signs + [source_sign]
                            ext_switched = [
                                [ext[i][j] * ext_signs[i] * ext_signs[j] for j in range(n + 1)]
                                for i in range(n + 1)
                            ]
                            extended_set = tuple(s) + (n,)
                            assert all(
                                sum(ext_switched[i][j] == 1 for j in extended_set) == m // 2
                                for i in extended_set
                            ), (n, code, colours, s, order)
                for m, count in counts.items():
                    max_alternating[m] = max(max_alternating[m], count)

        total_tournaments += tournament_count
        for m in range(1, n + 1):
            bound = target(n, m)
            if m % 2:
                assert max_positive[m] == bound, (n, m, max_positive[m], bound)
                assert max_regular[m] == bound, (n, m, max_regular[m], bound)
            assert max_alternating[m] == bound, (n, m, max_alternating[m], bound)
        print(f"n={n}: all {tournament_count} tournaments and {tournament_count * (1 << n)} colourings PASS")
    print(f"PASS: {total_tournaments} tournaments; {total_colourings} coloured tournaments; exact rational support-interval partition and all L(n,m) maxima.")


if __name__ == "__main__":
    run()
