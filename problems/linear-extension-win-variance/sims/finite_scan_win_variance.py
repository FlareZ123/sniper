#!/usr/bin/env python3
"""Exact exhaustive scan of posets through six elements for Conjecture 10.

Enumerates every strict partial order whose relations point forward in the
natural order 0 < 1 < ... < n-1. Every finite poset is isomorphic to one
such representation (choose any linear extension as the label order).
For each poset, enumerates all linear extensions and computes exact rational
rank variance and win(x) = E[r(x)-q(x)], with q=0/r=n+1 at empty sides.

This is finite evidence only; it is not an asymptotic proof.
"""
from fractions import Fraction
import json


def analyze(n: int, mask: int):
    pairs = [(i, j) for i in range(n) for j in range(i + 1, n)]
    le = [[False] * n for _ in range(n)]
    for k, (i, j) in enumerate(pairs):
        if (mask >> k) & 1:
            le[i][j] = True
    for k in range(n):
        for i in range(n):
            if le[i][k]:
                for j in range(n):
                    if le[k][j] and not le[i][j]:
                        return None

    pred = [sum(1 << i for i in range(n) if le[i][j]) for j in range(n)]
    rank_sum = [0] * n
    rank_sq_sum = [0] * n
    win_sum = [0] * n
    extension_count = 0

    def visit(done: int, order: list[int]):
        nonlocal extension_count
        if len(order) == n:
            extension_count += 1
            rank = [0] * n
            for position, x in enumerate(order, 1):
                rank[x] = position
            for x in range(n):
                rank_sum[x] += rank[x]
                rank_sq_sum[x] += rank[x] * rank[x]
                q = max((rank[y] for y in range(n) if le[y][x]), default=0)
                r = min((rank[y] for y in range(n) if le[x][y]), default=n + 1)
                win_sum[x] += r - q
            return
        for x in range(n):
            if not ((done >> x) & 1) and (pred[x] & ~done) == 0:
                visit(done | (1 << x), order + [x])

    visit(0, [])
    if extension_count == 0:
        raise AssertionError("A finite poset must have a linear extension")

    rows = []
    for x in range(n):
        mean = Fraction(rank_sum[x], extension_count)
        variance = Fraction(rank_sq_sum[x], extension_count) - mean * mean
        win = Fraction(win_sum[x], extension_count)
        if variance:
            ratio = Fraction(n) * win / variance
            slack12 = win - Fraction(12, n) * variance
            rows.append((ratio, slack12, x, variance, win))
    return extension_count, min(rows) if rows else None, le


def main():
    output = []
    for n in range(2, 7):
        pair_count = n * (n - 1) // 2
        posets = 0
        minimum = None
        minimum_slack = None
        minimum_data = None
        for mask in range(1 << pair_count):
            result = analyze(n, mask)
            if result is None:
                continue
            posets += 1
            extension_count, best, le = result
            if best is not None:
                ratio, slack, x, variance, win = best
                if minimum is None or ratio < minimum:
                    minimum = ratio
                    minimum_data = {
                        "mask": mask,
                        "extension_count": extension_count,
                        "x": x,
                        "variance": str(variance),
                        "win": str(win),
                        "relations": [[i, j] for i in range(n) for j in range(i + 1, n) if le[i][j]],
                    }
                if minimum_slack is None or slack < minimum_slack:
                    minimum_slack = slack
        output.append({
            "n": n,
            "transitive_forward_relation_masks": posets,
            "minimum_n_win_over_variance": str(minimum),
            "minimum_slack_for_win_ge_12_variance_over_n": str(minimum_slack),
            "minimizer": minimum_data,
        })
    print(json.dumps({
        "scope": "all finite posets up to isomorphism, represented by at least one natural linear extension",
        "n_range": [2, 6],
        "result": output,
        "caveat": "Exact finite enumeration only; no conclusion for unbounded n.",
    }, indent=2))


if __name__ == "__main__":
    main()
