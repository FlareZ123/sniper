#!/usr/bin/env python3
"""Exact diagnostics for interval partition rounding (not a proof of the theorem).
Python 3 + sympy. All probabilities and all load comparisons are rational.
"""
from collections import defaultdict
from fractions import Fraction as Q
from functools import lru_cache
from math import isqrt, inf
from random import Random
from sympy import Matrix


def part_load(part, r, demand):
    return sum(demand(a, b) >= r for a, b in part)


def loads(blocks, B, demand):
    hist = [Q(0)] * B
    for a, b, dist in blocks:
        assert sum(dist.values()) == 1 and all(p > 0 for p in dist.values())
        for part, p in dist.items():
            assert part[0][0] == a and part[-1][1] == b
            assert all(i < j for i, j in part)
            assert all(j == k for (_, j), (k, _) in zip(part, part[1:]))
            for i, j in part:
                d = demand(i, j)
                assert 0 <= d < B
                hist[d] += p
    for r in range(B - 2, -1, -1):
        hist[r] += hist[r + 1]
    return hist


def restrict(dist, a, b):
    ans = defaultdict(Q)
    for part, p in dist.items():
        sub = tuple((max(i, a), min(j, b)) for i, j in part if max(i, a) < min(j, b))
        ans[sub] += p
    return dict(ans)


def sparsify(blocks, reps, demand):
    # Differences relative to one support point per block already preserve
    # every block's probability sum. At most m+1 columns suffice for a null move.
    m = len(reps)
    pivots = 0
    while sum(len(dist) - 1 for _, _, dist in blocks) > m:
        alts = []
        for bi, (_, _, dist) in enumerate(blocks):
            base, *rest = dist
            alts.extend((bi, base, p) for p in rest)
        alts = alts[: m + 1]
        mat = Matrix([[part_load(p, r, demand) - part_load(base, r, demand)
                       for _, base, p in alts] for r in reps])
        vec = mat.nullspace()[0] if m else [1]
        move = defaultdict(Q)
        for (bi, base, p), c in zip(alts, vec):
            c = Q(int(c.p), int(c.q)) if hasattr(c, 'q') else Q(c)
            move[bi, p] += c
            move[bi, base] -= c
        step = min(blocks[bi][2][p] / -c for (bi, p), c in move.items() if c < 0)
        for (bi, p), c in move.items():
            dist = blocks[bi][2]
            dist[p] += step * c
            assert dist[p] >= 0
            if not dist[p]:
                del dist[p]
        pivots += 1
    return pivots


def round_parts(n, B, initial, demand):
    fixed, fractional = [], [(0, n, dict(initial))]
    initial_load = loads(fractional, B, demand)
    phases = pivots = 0
    while fractional:
        fixed.extend(b for b in fractional if len(b[2]) == 1)
        fractional = [b for b in fractional if len(b[2]) > 1]
        F = sum(b - a for a, b, _ in fractional)
        if F < 64:
            fixed.extend((a, b, {tuple((i, i + 1) for i in range(a, b)): Q(1)})
                         for a, b, _ in fractional)
            break
        old = loads(fractional, B, demand)
        k, q = isqrt(F) // 2, isqrt(4 * F - 1) + 1
        children = []
        for a, b, dist in fractional:
            children.extend((i, min(i + k, b), restrict(dist, i, min(i + k, b)))
                            for i in range(a, b, k))
        cuts = len(children) - len(fractional)
        split = loads(children, B, demand)
        assert all(v <= u + cuts for u, v in zip(old, split))
        bins = {}
        for r, v in enumerate(split):
            bins.setdefault(v // q, r)
        reps = list(bins.values())
        pivots += sparsify(children, reps, demand)
        new = loads(children, B, demand)
        assert all(new[r] == split[r] for r in reps)
        assert all(v <= u + q for u, v in zip(split, new))
        assert 3 * sum(b - a for a, b, dist in children if len(dist) > 1) <= F
        assert (cuts + q)**2 <= 25 * F
        fractional = children
        phases += 1
    final = loads(fixed, B, demand)
    increase = max(v - u for u, v in zip(initial_load, final))
    assert increase <= 0 or increase**2 <= 144 * n
    partition = tuple(seg for a, b, dist in sorted(fixed) for seg in next(iter(dist)))
    assert partition[0][0] == 0 and partition[-1][1] == n
    assert all(j == k for (_, j), (k, _) in zip(partition, partition[1:]))
    return phases, pivots, max(Q(0), increase)


def path_demands(weights):
    prefix = [0]
    for w in weights:
        prefix.append(prefix[-1] + w)
    @lru_cache(None)
    def demand(a, b):
        return min(max(prefix[s + 1] - prefix[a + 1], prefix[b - 1] - prefix[s])
                   for s in range(a, b))
    return demand


def all_partitions(n):
    for mask in range(1 << (n - 1)):
        ends = [0] + [i for i in range(1, n) if (mask >> (i - 1)) & 1] + [n]
        yield tuple(zip(ends, ends[1:]))


def exact_cover_check(rng, n):
    pos = sorted(rng.randrange(3 * n) for _ in range(n))
    w = [rng.randrange(1, 2 * n + 1) for _ in range(n)]
    edge = [[i != j and abs(pos[i] - pos[j]) <= 4 for j in range(n)] for i in range(n)]
    d = [[0 if i == j else w[i] if edge[i][j] else inf for j in range(n)] for i in range(n)]
    for k in range(n):
        for i in range(n):
            for j in range(n):
                d[i][j] = min(d[i][j], d[i][k] + d[k][j])
    def demand(a, b):
        return min(max(d[s][a], d[s][b - 1]) for s in range(n))
    best = n
    for part in all_partitions(n):
        ds = sorted((demand(a, b) for a, b in part), reverse=True)
        best = min(best, max(r + i + 1 for i, r in enumerate(ds)))
    full = (1 << n) - 1
    cover = n
    for H in range(1, n + 1):
        states = {0}
        for r in reversed(range(H)):
            masks = []
            for s in range(n):
                I = [i for i in range(n) if d[s][i] <= r]
                assert I == list(range(I[0], I[-1] + 1))
                masks.append(sum(1 << i for i in I))
            states = {p | m for p in states for m in masks}
        if full in states:
            cover = H
            break
    assert cover == best


def main():
    rng = Random(2312)
    phases = pivots = 0
    mx = Q(0)
    trials = 0
    for n in (1, 2, 15, 63, 64, 65, 81, 127, 256, 511):
        for _ in range(10):
            demand = path_demands([rng.randrange(1, 21) for _ in range(n)])
            init = defaultdict(Q)
            for j in range(8):
                a = 0
                part = []
                while a < n:
                    b = min(n, a + rng.randrange(1, 14))
                    part.append((a, b))
                    a = b
                init[tuple(part)] += Q(j + 1, 36)
            B = 1 + max(demand(a, b) for p in init for a, b in p)
            p, v, inc = round_parts(n, B, init, demand)
            phases += p
            pivots += v
            mx = max(mx, inc)
            trials += 1
    for n in range(1, 10):
        for _ in range(30):
            exact_cover_check(rng, n)
    print(f'PASS {trials} exact rational rounding trials; {phases} phases; {pivots} support pivots; max load increase {mx}; 270 exhaustive cover/partition comparisons')

if __name__ == '__main__':
    main()
