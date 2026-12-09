#!/usr/bin/env python3
"""Finite diagnostics of the abstract representative and cycle-switch lemmas.

Resource tuples are ('f', id) or ('e', u, v, id). The test is independent of
weighted-core construction and is not an exhaustive graph-level proof.
"""
from itertools import product, combinations
from random import Random


def rank(resources, n):
    p = list(range(n))
    def root(x):
        while p[x] != x:
            x = p[x]
        return x
    z = 0
    for e in set(resources):
        if e[0] == 'f':
            z += 1
        else:
            a, b = root(e[1]), root(e[2])
            if a != b:
                p[a] = b
                z += 1
    return z


def rank_condition(slots, n):
    for mask in range(1, 1 << len(slots)):
        x = [slots[i] for i in range(len(slots)) if mask >> i & 1]
        if rank(set().union(*x), n) < len(x):
            return False
    return True


def brute(slots, n):
    for t in product(*slots):
        if len(set(t)) == len(t) == rank(t, n):
            return True
    return False


def find_cycle(chosen, edges, n):
    # Chosen edge IDs can repeat when both endpoint ports are reserved.
    seen_edges = set(e for e in chosen if e is not None)
    adj = [[] for _ in range(n)]
    for e in seen_edges:
        u, v, _ = edges[e]
        adj[u].append((v, e)); adj[v].append((u, e))
    for start in range(n):
        def dfs(u, path, ids):
            for v, e in adj[u]:
                if e in ids:
                    continue
                if v == start and len(path) >= 2:
                    return path, ids + [e]
                if v not in path:
                    r = dfs(v, path + [v], ids + [e])
                    if r is not None:
                        return r
            return None
        r = dfs(start, [start], [])
        if r is not None:
            return r
    return None


def repair(chosen, edges, n):
    chosen = list(chosen)
    while True:
        cycle = find_cycle(chosen, edges, n)
        if cycle is None:
            return tuple(chosen)
        vs, es = cycle
        # One slot per vertex, so each cycle vertex reserves exactly one edge.
        assert all(chosen[v] in es for v in vs)
        assert len({chosen[v] for v in vs}) == len(vs)
        old = len(set(chosen) - {None})
        for v in vs:
            other = next(e for e in es if e != chosen[v] and v in edges[e][:2])
            if v in edges[other][2]:
                chosen[v] = other
                break
        else:
            raise AssertionError('selected one-way cycle violates hypothesis')
        assert len(set(chosen) - {None}) == old-1


def main():
    rng = Random(301339)
    cases = 3000
    for _ in range(cases):
        n = rng.randrange(2, 6)
        resources = [('f', i) for i in range(rng.randrange(0, 4))]
        for i in range(rng.randrange(1, 7)):
            u, v = rng.sample(range(n), 2)
            resources.append(('e', u, v, i))
        slots = [set(r for r in resources if rng.random() < 0.45)
                 for _ in range(rng.randrange(1, 6))]
        assert rank_condition(slots, n) == brute(slots, n)

    cycle_cases = 0
    pairs = list(combinations(range(4), 2))
    for types in product(range(4), repeat=len(pairs)):
        edges = []
        for (u, v), t in zip(pairs, types):
            if t:
                edges.append((u, v, {u} if t == 1 else {v} if t == 2 else {u, v}))
        choices = [[None]+[i for i, e in enumerate(edges) if v in e[2]] for v in range(4)]
        # Skip graphs containing a directed cycle of one-sided edges: precisely
        # the weaker condition in the one-slot corollary.
        one = [(u, v) if u in a else (v, u) for u, v, a in edges if len(a)==1]
        def cyclic(v, path):
            return any(w in path or cyclic(w, path | {w}) for x,w in one if x==v)
        if any(cyclic(v,{v}) for v in range(4)):
            continue
        for _ in range(8):
            selected = tuple(rng.choice(c) for c in choices)
            es = [e for e in selected if e is not None]
            if len(set(es)) != len(es):
                continue
            out = repair(selected, edges, 4)
            assert all(e is None or v in edges[e][2] for v,e in enumerate(out))
            assert tuple(e is None for e in out) == tuple(e is None for e in selected)
            assert find_cycle(out, edges, 4) is None
            cycle_cases += 1
    edges = [(0,1,{0,1}), (0,1,{0,1})]
    assert repair((0,1),edges,2) in [(0,0),(1,1)]
    print(f'{cases} rank-versus-brute models; {cycle_cases} reservation-switch models; parallel cycle PASS')

if __name__ == '__main__':
    main()
