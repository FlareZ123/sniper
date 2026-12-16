#!/usr/bin/env python3
"""Independent exact regression for the three/four-shore coefficient band.
All labeled simple graphs on 2..6 vertices, plus weighted triangle/K4 quotients.
No external dependencies. Coefficients computed from the defining deletion sum.
"""
from collections import Counter
from itertools import combinations, product
from math import comb


def choose(n, k):
    return comb(n, k) if 0 <= k <= n else 0


def partitions(n):
    """Unordered partitions via restricted-growth labels."""
    def walk(a, mx):
        if len(a) == n:
            yield tuple(a), mx + 1
            return
        for i in range(mx + 2):
            yield from walk(a + [i], max(mx, i))
    yield from walk([0], 0)


def components(n, edges, mask):
    parent = list(range(n))
    def root(x):
        while parent[x] != x:
            x = parent[x]
        return x
    c = n
    while mask:
        bit = mask & -mask
        mask ^= bit
        u, v = edges[bit.bit_length() - 1]
        u, v = root(u), root(v)
        if u != v:
            parent[u] = v
            c -= 1
    return c


def partition_masks(n, edges):
    ans = {2: [], 3: [], 4: []}
    for a, s in partitions(n):
        if s in ans:
            ans[s].append(sum(1 << i for i, (u, v) in enumerate(edges) if a[u] != a[v]))
    return ans


def check_graph(n, edges, g, cs, pm):
    if cs[g] != 1:
        return None
    cuts = Counter((g & mask).bit_count() for mask in pm[2])
    lam = min(cuts)
    if lam < 3:
        return None
    m = g.bit_count()
    rmax = 2 * lam - 3
    three = Counter((g & mask).bit_count() for mask in pm[3])
    four = Counter((g & mask).bit_count() for mask in pm[4])
    c = [0] * (rmax + 1)
    d = g
    while True:
        deleted = m - d.bit_count()
        r = deleted - cs[d] + 1
        if 0 <= r <= rmax:
            c[r] += (-1)**deleted
        if d == 0:
            break
        d = (d - 1) & g
    for r in range(rmax + 1):
        w = choose(m, r)
        w -= sum(a * choose(m - b + 1, r - b + 1) for b, a in cuts.items())
        w += sum(a * (choose(m - b + 1, r - b + 2) + 2 * choose(m - b + 1, r - b + 1))
                 for b, a in three.items())
        if r == rmax:
            w -= four[2 * lam]
        assert c[r] == (-1)**r * w, (n, edges, g, lam, r, c[r], w)
    if lam == 3:
        assert three[5] >= 6 * four[6], (n, g, three[5], four[6])
    return lam, rmax + 1, three[(3 * lam + 1)//2] > 0, four[2 * lam] > 0


def run():
    stats = Counter()
    for n in range(2, 7):
        edges = list(combinations(range(n), 2))
        pm = partition_masks(n, edges)
        cs = [components(n, edges, g) for g in range(1 << len(edges))]
        for g in range(1 << len(edges)):
            v = check_graph(n, edges, g, cs, pm)
            if v:
                lam, nr, p3, p4 = v
                stats['simple_graphs'] += 1
                stats['coefficients'] += nr
                stats['lambda_' + str(lam)] += 1
                stats['nonzero_first_three_shore'] += p3
                stats['nonzero_first_four_shore'] += p4
    # Every edge-multiplicity vector in {0,1,2,3} on a triangle, or
    # {0,1,2} on K4 (max 12 edges). Independent exact deletion sum.
    for n, cap in [(3, 3), (4, 2)]:
        pairs = list(combinations(range(n), 2))
        for mult in product(range(cap + 1), repeat=len(pairs)):
            edges = [e for e, h in zip(pairs, mult) for _ in range(h)]
            pm = partition_masks(n, edges)
            g = (1 << len(edges)) - 1
            if not pm[2] or min((g & mask).bit_count() for mask in pm[2]) < 3:
                continue
            cs = [components(n, edges, d) for d in range(g + 1)]
            v = check_graph(n, edges, g, cs, pm)
            assert v
            stats['multigraphs'] += 1
            stats['multi_coefficients'] += v[1]
    print(dict(sorted(stats.items())))


if __name__ == '__main__':
    run()
