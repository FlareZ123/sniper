#!/usr/bin/env python3
"""Literal BFS diagnostics for weighted-tree and tagged path constructions."""
from collections import deque
from itertools import combinations
import random


def distances(g):
    ds = {}
    for r in g:
        d = {r: 0}
        q = deque([r])
        while q:
            x = q.popleft()
            for y in g[x]:
                if y not in d:
                    d[y] = d[x] + 1
                    q.append(y)
        assert len(d) == len(g)
        ds[r] = d
    return ds


def roots(g, ds):
    n = list(g)
    intervals = {(x, y): {z for z in n if ds[x][z]+ds[z][y] == ds[x][y]}
                 for x in n for y in n}
    return {r for r in n if all(len(intervals[r, x] & intervals[r, y] & intervals[x, y]) == 1
                               for x, y in combinations(n, 2))}


def edge(g, x, y):
    g.setdefault(x, set()).add(y)
    g.setdefault(y, set()).add(x)


def local(w):
    if w == 1:
        return {0: {1}, 1: {0}}, 0, 1
    if w == 2:
        g = {}
        for z in (2, 3, 4):
            edge(g, 0, z); edge(g, 1, z)
        return g, 0, 1
    g = {}
    for k in range(w):
        edge(g, (k, 0), (k, 1))
        if k+1 < w:
            for j in (0, 1): edge(g, (k, j), (k+1, j))
    edge(g, 'c', (0, 0)); edge(g, 'c', (1, 1))
    edge(g, 'd', (w-2, 0)); edge(g, 'd', (w-1, 1))
    return g, (0, 0), (w-1, 1)


def tree_case(edges):
    g = {0: set()}
    weighted = {0: {}}
    for i, (a, b, w) in enumerate(edges):
        f, lo, hi = local(w)
        label = lambda x: a if x == lo else b if x == hi else ('edge', i, x)
        for x in f:
            for y in f[x]: edge(g, label(x), label(y))
        weighted.setdefault(a, {})[b] = w
        weighted.setdefault(b, {})[a] = w
    d = distances(g)
    assert roots(g, d) == set(weighted)
    for r in weighted:
        todo = [(r, 0, None)]
        while todo:
            x, k, prev = todo.pop()
            assert d[r][x] == k
            todo += [(y, k+w, x) for y, w in weighted[x].items() if y != prev]
    assert len(g) == 1 + sum(1 if w == 1 else 4 if w == 2 else 2*w+1 for _, _, w in edges)


def tagged_path(weights, global_chains=False):
    # Base ordinal sum of the Boolean-ideal ladders. For a heavy block,
    # the last bit is the singleton and preceding bits form a chain.
    base, S, filters = {0}, [0], []
    offset = prefix = 0
    plus = {0}; minus = {0}
    for w in weights:
        if w == 1:
            prefix |= 1 << offset; offset += 1
            base.add(prefix); S.append(prefix); plus.add(prefix); minus.add(prefix)
            filters.append(None); continue
        s = 1 << (offset+w-1)
        chain = [prefix | (((1 << k)-1) << offset) for k in range(w)]
        base.update(chain); base.update(x | s for x in chain)
        plus.update([prefix] + [x | s for x in chain])
        minus.update(chain + [chain[-1] | s])
        filters.append(({prefix, prefix | s, chain[1] | s},
                        {chain[-2], chain[-1], chain[-1] | s}))
        prefix = chain[-1] | s; offset += w; S.append(prefix)
    if global_chains:
        F = [plus, minus]
    else:
        F = []
        for j in range(len(S)):
            f = set()
            if j and filters[j-1]: f |= filters[j-1][1]
            if j < len(filters) and filters[j]: f |= filters[j][0]
            if f: F.append(f)
    labels = base | {x | (1 << (offset+j)) for j, f in enumerate(F) for x in f}
    g = {x: set() for x in labels}
    for x in labels:
        for bit in range(offset+len(F)):
            y = x ^ (1 << bit)
            if y in labels: edge(g, x, y)
    d = distances(g)
    assert all(d[x][y] == (x ^ y).bit_count() for x in g for y in g)
    assert roots(g, d) == set(S)
    if global_chains and all(w == 2 for w in weights):
        assert len(g) == 7*len(weights)+3
    if not global_chains:
        heavy = sum(w >= 2 for w in weights)
        runs = sum(w >= 2 and (j == 0 or weights[j-1] == 1) for j, w in enumerate(weights))
        assert len(g) == 1+sum(2*w-1 for w in weights)+5*heavy+runs


if __name__ == '__main__':
    rng = random.Random(211208)
    for w in range(1, 13): tree_case([(0, 1, w)])
    for _ in range(60):
        tree_case([(rng.randrange(i), i, rng.randrange(1, 6)) for i in range(1, rng.randrange(2, 7))])
    for k in range(1, 9): tagged_path([2]*k, True)
    for _ in range(50): tagged_path([rng.randrange(1, 6) for _ in range(rng.randrange(1, 7))])
    print('PASS: 72 unrestricted weighted trees; 58 tagged partial-cube paths; literal all-triple roots, exact distances and orders')
