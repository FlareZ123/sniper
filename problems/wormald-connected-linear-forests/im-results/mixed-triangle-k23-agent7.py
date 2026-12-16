#!/usr/bin/env python3
"""Fourfold adaptive mixed triangle/K2,3 lift, with exhaustive regressions."""
from collections import Counter
from random import Random
from importlib.util import spec_from_file_location, module_from_spec
from pathlib import Path

p = Path(__file__).with_name('k23-lift-agent7.py')
if not p.exists():
    p = Path(__file__).with_name('k23_lift_agent7.py')
spec = spec_from_file_location('k23', p)
base = module_from_spec(spec)
spec.loader.exec_module(base)


def lift(n, edges):
    assert n > 0 and n % 4 == 0 and all(u != v for u, v in edges)
    end, adj = base.incidences(n, edges)
    assert all(len(a) == 3 for a in adj)
    colors = base.balanced(n, edges)
    bycolor = [[[h for h in a if colors[h // 2] == c] for a in adj] for c in (0, 1)]
    assert all(len(a) in (1, 2) for lists in bycolor for a in lists)
    high = [None] * n
    tri = set()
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
            if len(lists[v]) == 1 and lists[v][0] // 2 not in used:
                assert v not in tri
                tri.add(v)
                walk(v)
        for v in range(n):
            walk(v)
    assert len(used) == len(edges) and all(h is not None for h in high)
    assert len({h // 2 for h in high}) == n
    assert len(tri) == n // 2
    assert Counter(colors[high[v] // 2] for v in tri) == {0: n // 4, 1: n // 4}
    offsets = []
    pos = 0
    for v in range(n):
        offsets.append(pos)
        pos += 3 if v in tri else 5
    assert pos == 4 * n
    port = {h: offsets[v] + i for v, a in enumerate(adj) for i, h in enumerate(a)}
    out = [(port[2 * e], port[2 * e + 1], c) for e, c in enumerate(colors)]
    for v, a in enumerate(adj):
        h = high[v]
        c = colors[h // 2]
        other = next(j for j in a if j != h and colors[j // 2] == c)
        minority = next(j for j in a if colors[j // 2] != c)
        p, q, r = port[h], port[other], port[minority]
        if v in tri:
            out += [(p, r, c), (p, q, 1-c), (q, r, 1-c)]
        else:
            x, y = offsets[v] + 3, offsets[v] + 4
            out += [(p, x, c), (x, r, c), (r, y, c),
                    (x, q, 1-c), (q, y, 1-c), (y, p, 1-c)]
    return out, tri


def verify(n, edges):
    N = 4 * n
    out, _ = lift(n, edges)
    assert len(out) == 3 * N // 2
    assert all(u != v for u, v, c in out)
    assert len({tuple(sorted((u, v))) for u, v, c in out}) == len(out)
    assert Counter(v for u, w, c in out for v in (u, w)) == {v: 3 for v in range(N)}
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
        assert hist == {2: n // 4, 3: n // 2, 4: n // 4}, hist


def main():
    count = 0
    for edges in base.pairings(list(range(12))):
        if all(u != v for u, v in edges):
            verify(4, edges)
            count += 1
    rng = Random(20261130)
    for i in range(500):
        n = 4 * (1 + i % 25)
        while True:
            halfedges = [v for v in range(n) for _ in range(3)]
            rng.shuffle(halfedges)
            edges = list(zip(halfedges[::2], halfedges[1::2]))
            if all(u != v for u, v in edges):
                break
        verify(n, edges)
    print(f'PASS: {count} loopless four-vertex incidence pairings + 500 seeded cubic multigraphs (n=4..100)')


if __name__ == '__main__':
    main()
