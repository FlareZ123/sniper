#!/usr/bin/env python3
"""Exact finite upper bounds for signed rectangle rank, ranks 2--4.
Standard library only. Enumerate all closed spanning row-coordinate sets.
"""
from itertools import combinations
from fractions import Fraction as Q
from collections import Counter


def inverse(a):
    n = len(a)
    a = [list(map(Q, row)) + [Q(i == j) for j in range(n)]
         for i, row in enumerate(a)]
    for i in range(n):
        p = next((k for k in range(i, n) if a[k][i]), None)
        if p is None:
            return None
        a[i], a[p] = a[p], a[i]
        v = a[i][i]
        a[i] = [x / v for x in a[i]]
        for k in range(n):
            if k != i:
                v = a[k][i]
                a[k] = [x - v * y for x, y in zip(a[k], a[i])]
    return [row[n:] for row in a]


def minimal_count(vectors):
    return sum(not any(w != z and w & z == w for w in vectors)
               for z in vectors)


def scan(r):
    n = (1 << r) - 1
    vecs = [tuple((x >> i) & 1 for i in range(r))
            for x in range(1, n + 1)]
    bases = []
    for bs in combinations(range(n), r):
        inv = inverse([vecs[i] for i in bs])
        if inv is None:
            continue
        compatible = []
        for target in vecs:
            x = [sum(a*b for a, b in zip(row, target)) for row in inv]
            z = [sum(a*b for a, b in zip(row, x)) for row in vecs]
            good = sum(1 << i for i, v in enumerate(z) if v in (0, 1))
            ones = sum(1 << i for i, v in enumerate(z) if v == 1)
            compatible.append((good, ones))
        bases.append((sum(1 << i for i in bs), compatible))

    counts = Counter()
    for a in range(1, 1 << n):
        if a.bit_count() < r:
            continue
        b = next(((mask, comp) for mask, comp in bases
                  if a & mask == mask), None)
        if b is None:
            continue
        _, comp = b
        allowed = [(g, z) for g, z in comp if a & g == a]
        closed = (1 << n) - 1
        for g, _ in allowed:
            closed &= g
        if a != closed:
            continue
        cols = sorted(z & a for _, z in allowed)
        assert len(cols) == len(set(cols)) and 0 not in cols
        rows = [sum(((z >> i) & 1) << j for j, z in enumerate(cols))
                for i in range(n) if (a >> i) & 1]
        assert len(rows) == len(set(rows)) and 0 not in rows
        bound = min(minimal_count(cols), minimal_count(rows))
        assert bound >= r
        counts[bound] += 1
    return len(bases), dict(sorted(counts.items()))


if __name__ == "__main__":
    expected = {2: (3, {2: 4}), 3: (29, {3: 63, 4: 9}),
                4: (940, {4: 3765, 5: 3108, 6: 90})}
    for r in (2, 3, 4):
        out = scan(r)
        print(r, out)
        assert out == expected[r]
    print("PASS")
