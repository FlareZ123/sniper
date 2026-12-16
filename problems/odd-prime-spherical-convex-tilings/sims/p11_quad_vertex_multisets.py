#!/usr/bin/env python3
"""Exact multiplicity check for the four p=11 quadrilateral angle candidates."""
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache

P = 11
CANDIDATES = (
    (F(3, 11), F(4, 11), F(9, 11), F(10, 11)),
    (F(4, 11), F(5, 11), F(7, 11), F(10, 11)),
    (F(4, 11), F(6, 11), F(7, 11), F(9, 11)),
    (F(5, 11), F(6, 11), F(7, 11), F(8, 11)),
)


def compositions(n, k):
    if k == 1:
        yield (n,)
        return
    for a in range(n + 1):
        for tail in compositions(n - a, k - 1):
            yield (a,) + tail


def vertex_patterns(angles):
    k = len(angles)
    out = []
    for q in (1, 2):  # q=1: T vertex; q=2: ordinary vertex
        for degree in range(q + 1, (q * P - 1) // 2 + 1):
            for row in compositions(degree, k):
                if sum(row[i] * angles[i] for i in range(k)) == q:
                    out.append((row, q))
    return tuple(out)


def all_multisets(angles):
    pats = vertex_patterns(angles)
    target = P * (len(angles) - 2) + 4
    initial = (P,) * len(angles)

    @lru_cache(None)
    def search(remaining, qsum, start):
        if not any(remaining):
            return ((),) if qsum == target else ()
        if qsum >= target:
            return ()
        solutions = []
        for j in range(start, len(pats)):
            row, q = pats[j]
            if all(row[i] <= remaining[i] for i in range(len(remaining))):
                nxt = tuple(remaining[i] - row[i] for i in range(len(remaining)))
                for suffix in search(nxt, qsum + q, j):
                    solutions.append((j,) + suffix)
        return tuple(solutions)

    return pats, search(initial, 0, 0)


def main():
    expected = ({2}, {2}, {2, 4, 6}, {2, 4, 6, 8})
    for angles, expected_T in zip(CANDIDATES, expected):
        pats, sols = all_multisets(angles)
        histogram = Counter(sum(pats[j][1] == 1 for j in sol) for sol in sols)
        positive_T = {t for t, count in histogram.items() if t > 0 and count}
        assert positive_T == expected_T, (angles, histogram)
        print(f"angles={','.join(map(str, angles))}")
        print(f"  patterns={len(pats)} multisets={len(sols)} T_histogram={dict(sorted(histogram.items()))}")
        print(f"  non-edge-to-edge T values={sorted(positive_T)}")
    print("PASS: every non-edge-to-edge multiset has T in {2,4,6,8}.")


if __name__ == "__main__":
    main()
