#!/usr/bin/env python3
"""Exact diagnostics for the modified PTT three-label construction."""
from itertools import product
import sys


def check(d):
    edges = []
    kinds = []
    roots = {}
    path_rows = {}
    sibling_rows = {}
    packs = []
    actual = []
    def new(kind):
        u = len(edges)
        edges.append(set())
        kinds.append(kind)
        return u
    def join(a, b):
        assert a.isdisjoint(b)
        if a and b:
            actual.extend((frozenset(a), frozenset(b)))
        for u in a:
            edges[u].update(b)
        for v in b:
            edges[v].update(a)
    def build(w):
        if len(w) == d - 1:
            v = roots[w] = new('resource')
            c = set(new('path') for _ in range(d))
            path_rows[w] = c
            join({v}, c)
            return {v}, set(), c
        a, b, c = set(), set(), set()
        for i in range(d):
            x, y, z = build(w + (i,))
            a |= x
            b |= y
            c |= z
        packs.append(frozenset(a))
        s = sibling_rows[w] = set(new('sibling') for _ in range(d))
        b |= s
        join(a, b)
        b |= a
        v = roots[w] = new('resource')
        join({v}, c)
        return {v}, b, c
    a, b, c = build(())
    assert len(a | b | c) == len(edges) and not(a & b or b & c or a & c)
    top = {roots[(i,)] for i in range(d)}
    for w, rows in path_rows.items():
        expected = {roots[w[:j]] for j in range(d)}
        assert all(edges[v] == expected for v in rows)
    assert all(edges[v] == top for v in sibling_rows[()])
    assert all(top <= edges[v] for rows in sibling_rows.values() for v in rows)
    assert min(map(len, edges)) == d
    # Every child pack is an inclusion-minimal actually joined class >= K,
    # for every 2 <= K <= d. No nonsingleton actual class is a proper subset.
    actual_sets = set(actual)
    for a in packs:
        assert a in actual_sets
        assert not any(1 < len(b) < d and b < a for b in actual_sets)
    # A (d-1)-color total-domatic coloring.
    q = d - 1
    total = [None] * len(edges)
    for w, v in roots.items():
        total[v] = 0 if not w else (w[0] % q if len(w) == 1 else len(w)-1)
    for rows in path_rows.values():
        for i, v in enumerate(sorted(rows)):
            total[v] = i % q
    for rows in sibling_rows.values():
        for v in rows:
            total[v] = 0
    assert all({total[u] for u in n} == set(range(q)) for n in edges)
    # A (d+1)-color ordinary-domatic coloring, distinct omitted branch colors.
    closed = [None] * len(edges)
    for w, v in roots.items():
        if not w:
            closed[v] = 0
        else:
            i = w[0] + 1
            j = i % d + 1
            rest = [k for k in range(1, d+1) if k != i and k != j]
            closed[v] = i if len(w) == 1 else rest[len(w)-2]
    for w, rows in path_rows.items():
        j = (w[0] + 1) % d + 1
        for v in rows:
            closed[v] = j
    for rows in sibling_rows.values():
        for v in rows:
            closed[v] = 0
    assert all({closed[v]} | {closed[u] for u in n} == set(range(d+1)) for v,n in enumerate(edges))
    print(f'd={d} vertices={len(edges)} edges={sum(map(len,edges))//2} child_packs={len(packs)} delta={d} TDOM_lower={q} DOM={d+1} PASS', flush=True)


if __name__ == '__main__':
    for d in map(int, sys.argv[1:] or ['2','3','4','5']):
        check(d)
