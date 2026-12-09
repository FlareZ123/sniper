#!/usr/bin/env python3
"""Exact diagnostic for the four-label PTT tree-incidence construction."""
from collections import defaultdict
from itertools import product
import sys

def check(d):
    edges, ids, coloring, labels = set(), {}, {}, {}
    def new(key, label):
        assert key not in ids
        i = len(ids)
        ids[key], labels[i] = i, label
        return i
    def join(part, a, b):
        A = [i for i in part if labels[i] == a]
        B = [i for i in part if labels[i] == b]
        for u in A:
            for v in B:
                edges.add(tuple(sorted((u, v))))
    def relabel(part, a, b):
        for u in part:
            if labels[u] == a:
                labels[u] = b
    def build(p, c):
        if len(p) == d - 1:
            root = new(('v', p), 1)
            coloring[root] = c
            part = [root] + [new(('p', p, j), 2) for j in range(d)]
            join(part, 1, 2)
            return part
        other = [j for j in range(3) if j != c]
        part = []
        for j in range(d):
            part.extend(build(p + (j,), other[j % 2]))
        part.extend(new(('s', p, j), 4) for j in range(d))
        join(part, 1, 4)
        relabel(part, 1, 3)
        relabel(part, 4, 3)
        root = new(('v', p), 1)
        coloring[root] = c
        part.append(root)
        join(part, 1, 2)
        return part
    part = build((), 0)
    assert len(part) == len(ids)
    assert len([i for i in part if labels[i] == 1]) == 1
    assert not any(labels[i] == 4 for i in part)
    expected, rows = set(), {}
    for key, i in ids.items():
        if key[0] == 'v':
            continue
        typ, p, j = key
        V = ([ids['v', p[:k]] for k in range(d)] if typ == 'p'
             else [ids['v', p + (k,)] for k in range(d)])
        rows[i] = V
        expected.update(tuple(sorted((i, u))) for u in V)
        seen = {coloring[u] for u in V}
        assert len(seen) >= 2
        missing = {0, 1, 2} - seen
        coloring[i] = next(iter(missing)) if missing else j % 3
    assert edges == expected
    nbr = defaultdict(set)
    for i, j in edges:
        nbr[i].add(j)
        nbr[j].add(i)
    assert min(len(nbr[i]) for i in part) == d
    assert all({coloring[j] for j in nbr[i] | {i}} == {0, 1, 2} for i in part)
    visited = {ids['v', ()]}
    stack = list(visited)
    while stack:
        for j in nbr[stack.pop()]:
            if j not in visited:
                visited.add(j)
                stack.append(j)
    assert len(visited) == len(part)
    if d == 2:
        resources = [i for k, i in ids.items() if k[0] == 'v']
        for bits in product(range(2), repeat=len(resources)):
            col = dict(zip(resources, bits))
            assert any(len({col[j] for j in V}) == 1 for V in rows.values())
    return len(part), len(edges), len(rows)

if __name__ == '__main__':
    for d in range(2, int(sys.argv[1]) + 1 if len(sys.argv) > 1 else 6):
        print('d=%d vertices=%d edges=%d rows=%d PASS' % (d, *check(d)))
