#!/usr/bin/env python3
"""Independent exact GF(2) diagnostic for the three-set parity theorem.

The analytic theorem is not inferred from finitely many checks.
"""
from itertools import combinations


def rank_and_consistency(sets):
    m = len(sets[0])
    assert m >= 3 and m % 2 == 1
    assert len(sets) == 3 and all(len(s) == m for s in sets)
    vertices = sorted(set.union(*(set(s) for s in sets)))
    edges = {edge: j for j, edge in enumerate(combinations(vertices, 2))}
    width = len(edges)
    rows = []
    for subset in sets:
        for v in subset:
            mask = 0
            rhs = ((m - 1) // 2) % 2
            for u in subset:
                if u != v:
                    mask ^= 1 << edges[tuple(sorted((u, v)))]
                    rhs ^= int(u < v)
            rows.append((mask, rhs))

    def rank(vectors):
        pivots = {}
        for x in vectors:
            while x:
                pos = (x & -x).bit_length() - 1
                if pos in pivots:
                    x ^= pivots[pos]
                else:
                    pivots[pos] = x
                    break
        return len(pivots)

    r = rank([row for row, _ in rows])
    ra = rank([row | (rhs << width) for row, rhs in rows])
    return r, ra


def canonical_pattern(m, t):
    d = m - 2 * t
    assert m >= 3 and m % 2 == 1 and t >= 1 and d >= 1
    A, B, C = (set(range(j*t, (j+1)*t)) for j in range(3))
    D = set(range(3*t, 3*t+d))
    return [sorted(A|B|D), sorted(A|C|D), sorted(B|C|D)]


def main():
    count = 0
    for m in range(3, 32, 2):
        for t in range(1, (m-1)//2+1):
            r, ra = rank_and_consistency(canonical_pattern(m, t))
            assert r == 3*m-4, (m, t, r)
            assert ra == r + t%2, (m, t, r, ra)
            count += 1
    print(f"PASS: {count} exact canonical triple ranks, odd m=3..31")


if __name__ == "__main__":
    main()
