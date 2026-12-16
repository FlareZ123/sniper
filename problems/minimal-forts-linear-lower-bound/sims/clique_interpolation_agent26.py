#!/usr/bin/env python3
"""Exact diagnostics for fort-transversal interpolation and clique covers."""
from itertools import combinations, product
from random import Random
from functools import lru_cache


def bits(m):
    while m:
        a = m & -m
        yield a.bit_length() - 1
        m ^= a


def analyze(w):
    n = len(w)
    allv = (1 << n) - 1
    unit = [sum(1 << j for j in range(n) if w[i][j] == 1) for i in range(n)]
    pos = [sum(1 << j for j in range(n) if w[i][j]) for i in range(n)]
    heavy = [p ^ u for p, u in zip(pos, unit)]
    def forces(s):
        white = allv ^ s
        while white:
            new = 0
            for i in bits(allv ^ white):
                x = pos[i] & white
                if x and x & (x - 1) == 0 and not x & heavy[i]:
                    new |= x
            if not new:
                return False
            white &= ~new
        return True
    forts = []
    for a in range(1, allv + 1):
        if any(f & a == f for f in forts):
            continue
        if all((pos[i] & a).bit_count() != 1 or heavy[i] & a
               for i in bits(allv ^ a)):
            forts.append(a)
    z = 0
    minima = []
    for k in range(n + 1):
        for vs in combinations(range(n), k):
            s = sum(1 << i for i in vs)
            if forces(s):
                minima.append(s)
        if minima:
            z = k
            break
    assert set(minima) == {s for s in range(allv + 1)
                           if s.bit_count() == z and all(s & f for f in forts)}
    f = len(forts)
    e = f - z
    assert e >= 0
    swap_bound = max(1, e)
    checked = 0
    for s, t in combinations(minima, 2):
        u = s & t
        a, b = list(bits(s ^ u)), list(bits(t ^ u))
        k = len(a)
        # One edge per unhit fort, independent of any chosen matching.
        edges = []
        for F in forts:
            if not F & u:
                edges.append((next(i for i, x in enumerate(a) if F >> x & 1),
                              next(j for j, y in enumerate(b) if F >> y & 1)))
        assert len(edges) - k <= e
        adj = [sorted({j for i2, j in edges if i2 == i}) for i in range(k)]
        mate = [-1] * k
        def augment(i, seen):
            for j in adj[i]:
                if j not in seen:
                    seen.add(j)
                    if mate[j] < 0 or augment(mate[j], seen):
                        mate[j] = i
                        return True
            return False
        assert all(augment(i, set()) for i in range(k))
        bm = [0] * k
        for j, i in enumerate(mate):
            bm[i] = b[j]
        reach = [1 << i for i in range(k)]
        for i, j in edges:
            reach[i] |= 1 << mate[j]
        for j in range(k):
            for i in range(k):
                if reach[i] >> j & 1:
                    reach[i] |= reach[j]
        remaining = (1 << k) - 1
        curr = s
        while remaining:
            i = next(i for i in bits(remaining)
                     if all(reach[j] >> i & 1 for j in bits(reach[i] & remaining)))
            comp = reach[i] & remaining
            assert comp.bit_count() <= swap_bound
            for j in bits(comp):
                curr ^= (1 << a[j]) | (1 << bm[j])
            remaining ^= comp
            assert curr.bit_count() == z and forces(curr)
        assert curr == t
        checked += 1
    # Enumerate unordered positive-clique partitions by restricted growth.
    partitions = 0
    def cover(v, blocks):
        nonlocal partitions
        if v == n:
            r = len(blocks)
            sizes = sorted(x.bit_count() for x in blocks)
            assert all(x <= z + 1 for x in sizes)
            if r >= 2:
                assert sizes[0] + sizes[1] <= z + swap_bound + 2
                assert n <= (r - 1) * z + r + swap_bound
            if r <= 3:
                assert 2 * f + z >= n
                assert 3 * f != n or z == f
            partitions += 1
            return
        x = 1 << v
        for j, block in enumerate(blocks):
            if block & pos[v] == block:
                blocks[j] |= x
                cover(v + 1, blocks)
                blocks[j] ^= x
        blocks.append(x)
        cover(v + 1, blocks)
        blocks.pop()
    cover(0, [])
    # Weighted split, one positive clique and one independent set.
    splits = 0
    for c in range(allv + 1):
        ii = allv ^ c
        if all((c ^ (1 << v)) & pos[v] == c ^ (1 << v) for v in bits(c)) and all(not pos[v] & ii for v in bits(ii)):
            assert 2 * f + z >= n
            assert 3 * f != n or z == f
            splits += 1
    return f, checked, partitions, splits


def make(n, vals):
    w = [[0] * n for _ in range(n)]
    for (i, j), x in zip(combinations(range(n), 2), vals):
        w[i][j] = w[j][i] = x
    return w


def main():
    totals = [0] * 5
    def record(w):
        totals[0] += 1
        for i, x in enumerate(analyze(w), 1):
            totals[i] += x
    for n in range(1, 7):
        for vals in product(range(2), repeat=n * (n - 1) // 2):
            record(make(n, vals))
    print('ordinary through six:', totals, flush=True)
    for n in range(1, 6):
        for vals in product(range(3), repeat=n * (n - 1) // 2):
            record(make(n, vals))
    print('plus weighted through five:', totals, flush=True)
    rng = Random(260212)
    for n in range(6, 11):
        for _ in range(100):
            r = rng.randrange(1, 5)
            groups = [rng.randrange(r) for i in range(n)]
            vals = [rng.randrange(1, 3) if groups[i] == groups[j] else rng.randrange(3)
                    for i, j in combinations(range(n), 2)]
            record(make(n, vals))
    print('PASS graphs, forts, pairs, clique partitions, split partitions:', totals)


if __name__ == '__main__':
    main()
