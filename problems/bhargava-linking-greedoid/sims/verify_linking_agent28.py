#!/usr/bin/env python3
"""Independent literal subset-versus-flow checks of the rank-slot network."""
from itertools import combinations
from random import Random
from collections import deque


def network(children, gains, root):
    n, marginal, merged, arcs = {}, {}, {}, []
    def visit(v):
        if not children[v]:
            n[v] = 1
            marginal[v] = gains[v][:]
            return
        for c in children[v]:
            visit(c)
        n[v] = sum(n[c] for c in children[v])
        tagged = [(a, c, j) for c in children[v]
                  for j, a in enumerate(marginal[c])]
        merged[v] = sorted((a for a, _, _ in tagged), reverse=True)
        marginal[v] = [a + b for a, b in zip(merged[v], gains[v])]
        for i, a in enumerate(merged[v]):
            arcs.extend(((v, i), (c, j)) for b, c, j in tagged if a == b)
    visit(root)
    return n, arcs


def linked(arcs, root, k, chosen):
    # Vertex splitting and unit integral augmentations, not the proof's DP.
    src, snk = ('s',), ('t',)
    cap, adj = {}, {}
    def add(a, b):
        cap[a, b], cap[b, a] = 1, 0
        adj.setdefault(a, []).append(b)
        adj.setdefault(b, []).append(a)
    def vin(v): return (0, v)
    def vout(v): return (1, v)
    verts = {v for arc in arcs for v in arc}
    verts.update((root, j) for j in range(k))
    verts.update((v, 0) for v in chosen)
    for v in verts: add(vin(v), vout(v))
    for a, b in arcs: add(vout(a), vin(b))
    for j in range(k): add(src, vin((root, j)))
    for v in chosen: add(vout((v, 0)), snk)
    if k == 0: return True
    for _ in range(k):
        prev, q = {src: None}, deque([src])
        while q and snk not in prev:
            a = q.popleft()
            for b in adj.get(a, []):
                if b not in prev and cap[a, b]:
                    prev[b] = a
                    q.append(b)
        if snk not in prev: return False
        b = snk
        while prev[b] is not None:
            a = prev[b]
            cap[a, b] -= 1
            cap[b, a] += 1
            b = a
    return True


def random_tree(n, rng):
    children = [[] for _ in range(n)]
    pool = list(range(n))
    while len(pool) > 1:
        d = rng.randint(2, min(len(pool), 4))
        cs = rng.sample(pool, d)
        pool = [v for v in pool if v not in cs]
        pool.append(len(children))
        children.append(cs)
    return children, pool[0]


def check(children, root, gains):
    n, arcs = network(children, gains, root)
    leaves = [v for v, cs in enumerate(children) if not cs]
    descendant = {}
    def visit(v):
        descendant[v] = ({v} if not children[v]
                         else set().union(*(visit(c) for c in children[v])))
        return descendant[v]
    visit(root)
    def value(s):
        return sum(sum(gains[v][:len(s & descendant[v])]) for v in descendant)
    checks = 0
    for k in range(len(leaves) + 1):
        family = [(set(s), value(set(s))) for s in combinations(leaves, k)]
        best = max(v for _, v in family)
        for s, v in family:
            assert linked(arcs, root, k, s) == (v == best), (children, gains, s)
            checks += 1
    return checks


def main():
    rng = Random(20261203)
    cases = checks = 0
    for n in range(1, 10):
        for t in range(40):
            cs, root = random_tree(n, rng)
            sizes = []
            for ch in cs:
                sizes.append(sum(sizes[c] for c in ch) if ch else 1)
            # Three regimes: tie-heavy, all equal, and larger signed range.
            width = (1, 0, 7)[t % 3]
            gains = [sorted([rng.randint(-width, width) for _ in range(m)], reverse=True)
                     for m in sizes]
            checks += check(cs, root, gains)
            cases += 1
    print(f'{cases} random tree profiles, {checks} literal subset/flow decisions PASS')


if __name__ == '__main__':
    main()
