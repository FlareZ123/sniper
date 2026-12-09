#!/usr/bin/env python3
"""Construct the fivefold Wormald lift; check exact component histograms."""
from collections import Counter
from random import Random


def incidences(n, edges):
    end = [v for edge in edges for v in edge]
    adj = [[] for _ in range(n)]
    for h, v in enumerate(end):
        adj[v].append(h)
    return end, adj


def balanced(n, edges):
    m = len(edges)
    end, adj = incidences(n + 1, edges + [(n, v) for v in range(n)])
    used = [False] * (m + n)
    stack, tour = [(n, None)], []
    while stack:
        v, entry = stack[-1]
        while adj[v] and used[adj[v][-1] // 2]:
            adj[v].pop()
        if adj[v]:
            h = adj[v].pop()
            used[h // 2] = True
            stack.append((end[h ^ 1], h))
        else:
            stack.pop()
            if entry is not None:
                tour.append(entry // 2)
    assert all(used)
    trails, trail = [], []
    for e in reversed(tour):
        if e < m:
            trail.append(e)
        elif trail:
            trails.append(trail)
            trail = []
    assert not trail
    colors = [-1] * m
    odd = 0
    for trail in trails:
        start = odd % 2 if len(trail) % 2 else 0
        odd += len(trail) % 2
        for i, e in enumerate(trail):
            assert colors[e] == -1
            colors[e] = (start + i) % 2
    assert Counter(colors) == {0: m // 2, 1: m // 2}
    return colors


def lift(n, edges):
    assert n > 0 and n % 4 == 0
    end, adj = incidences(n, edges)
    assert all(len(a) == 3 for a in adj)
    colors = balanced(n, edges)
    bycolor = [[[h for h in a if colors[h // 2] == c] for a in adj] for c in (0, 1)]
    assert all(len(a) in (1, 2) for lists in bycolor for a in lists)
    high = [None] * n
    used = set()
    for c, lists in enumerate(bycolor):
        def walk(v):
            while True:
                h = next((h for h in lists[v] if h // 2 not in used), None)
                if h is None:
                    return
                used.add(h // 2)
                if len(lists[v]) == 2:
                    assert high[v] is None
                    high[v] = h
                v = end[h ^ 1]
        for v in range(n):
            if len(lists[v]) == 1:
                walk(v)
        for v in range(n):
            walk(v)
    assert len(used) == len(edges) and all(h is not None for h in high)
    assert len({h // 2 for h in high}) == n
    port = {h: 5 * v + i for v, a in enumerate(adj) for i, h in enumerate(a)}
    out = [(port[2 * e], port[2 * e + 1], c) for e, c in enumerate(colors)]
    for v, a in enumerate(adj):
        h = high[v]
        c = colors[h // 2]
        other = next(j for j in a if j != h and colors[j // 2] == c)
        minority = next(j for j in a if colors[j // 2] != c)
        p, q, r, x, y = port[h], port[other], port[minority], 5 * v + 3, 5 * v + 4
        out += [(p, x, c), (x, r, c), (r, y, c),
                (x, q, 1-c), (q, y, 1-c), (y, p, 1-c)]
    return out


def verify(n, edges):
    N = 5 * n
    out = lift(n, edges)
    assert len(out) == 3 * N // 2
    assert all(u != v for u, v, c in out)
    assert len({tuple(sorted((u, v))) for u, v, c in out}) == len(out)
    degrees = Counter(v for u, w, c in out for v in (u, w))
    assert degrees == {v: 3 for v in range(N)}
    for c in (0, 1):
        adj = [[] for _ in range(N)]
        for u, v, col in out:
            if col == c:
                adj[u].append(v)
                adj[v].append(u)
        assert all(len(a) in (1, 2) for a in adj)
        seen, hist = set(), Counter()
        for v in range(N):
            if v in seen:
                continue
            comp = [v]
            seen.add(v)
            for u in comp:
                for w in adj[u]:
                    if w not in seen:
                        seen.add(w)
                        comp.append(w)
            e = sum(len(adj[u]) for u in comp) // 2
            assert e == len(comp) - 1
            hist[e] += 1
        assert hist == {1: n // 4, 3: n // 2, 4: n // 2}, hist


def pairings(xs):
    if not xs:
        yield []
        return
    for i in range(1, len(xs)):
        for rest in pairings(xs[1:i] + xs[i+1:]):
            yield [(xs[0] // 3, xs[i] // 3)] + rest


def main():
    count = 0
    for edges in pairings(list(range(12))):
        verify(4, edges)
        count += 1
    assert count == 10395
    rng = Random(20261130)
    for i in range(500):
        n = 4 * (1 + i % 25)
        halfedges = [v for v in range(n) for _ in range(3)]
        rng.shuffle(halfedges)
        verify(n, list(zip(halfedges[::2], halfedges[1::2])))
    print(f'PASS: {count} labelled four-vertex incidence pairings + 500 seeded cubic pseudographs (n=4..100)')


if __name__ == '__main__':
    main()
