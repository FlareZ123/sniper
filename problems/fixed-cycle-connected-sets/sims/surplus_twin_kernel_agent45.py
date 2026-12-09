#!/usr/bin/env python3
"""Exact compressed cycle/connected-set counts; independent small checks.

A core has vertices 0..k-1, simple edges, and each (u,v,m) group adds m
independent degree-two vertices adjacent to u,v. Root must be in the core.
Only standard library. The theorem's kernel and cutoff are analytic, not
inferred from these diagnostics.
"""
from itertools import combinations
from random import Random
from math import comb


def connected(mask, edges):
    if not mask:
        return False
    reach = mask & -mask
    while True:
        old = reach
        for u, v in edges:
            if mask >> u & 1 and mask >> v & 1:
                if reach >> u & 1:
                    reach |= 1 << v
                if reach >> v & 1:
                    reach |= 1 << u
        if reach == old:
            return reach == mask


def counts(k, edges, groups, root=0):
    """Return (all nonempty connected subsets, those containing root)."""
    total = sum(m for _, _, m in groups)  # singleton twins
    rooted = 0
    for mask in range(1, 1 << k):
        factor = 1
        both = []
        for u, v, m in groups:
            q = ((mask >> u) & 1) + ((mask >> v) & 1)
            if q == 1:
                factor <<= m
            elif q == 2:
                both.append((u, v, (1 << m) - 1))
        for choice in range(1 << len(both)):
            w = factor
            active = list(edges)
            for i, (u, v, nonempty) in enumerate(both):
                if choice >> i & 1:
                    w *= nonempty
                    active.append((u, v))
            if connected(mask, active):
                total += w
                if mask >> root & 1:
                    rooted += w
    return total, rooted


def cycles(k, edges, groups):
    """Count actual simple undirected cycles of the expanded simple graph."""
    mult = [[0] * k for _ in range(k)]
    for u, v in edges:
        mult[u][v] += 1
        mult[v][u] += 1
    for u, v, m in groups:
        mult[u][v] += m
        mult[v][u] += m
    ans = sum(comb(mult[u][v], 2) for u, v in combinations(range(k), 2))
    # Each length>=3 cycle has a unique least vertex and two orientations.
    directed = 0
    for s in range(k):
        def dfs(v, used, length, weight):
            nonlocal directed
            if length >= 3:
                directed += weight * mult[v][s]
            for w in range(s + 1, k):
                if not (used >> w & 1) and mult[v][w]:
                    dfs(w, used | (1 << w), length + 1,
                        weight * mult[v][w])
        dfs(s, 1 << s, 1, 1)
    assert directed % 2 == 0
    return ans + directed // 2


def expand(k, edges, groups):
    e = list(edges)
    for u, v, m in groups:
        for _ in range(m):
            e.extend(((u, k), (v, k)))
            k += 1
    return k, e


def literal_counts(n, edges, root):
    masks = [s for s in range(1, 1 << n) if connected(s, edges)]
    return len(masks), sum((s >> root) & 1 for s in masks)


def literal_cycles(n, edges):
    # Independent explicit enumeration of canonical simple cyclic traversals
    # in the expanded graph (not compressed weights).
    adj = [set() for _ in range(n)]
    for u, v in edges:
        adj[u].add(v)
        adj[v].add(u)
    paths = set()
    for s in range(n):
        def walk(p):
            if len(p) >= 3 and s in adj[p[-1]]:
                paths.add(min(tuple(p), (s,) + tuple(reversed(p[1:]))))
            for v in adj[p[-1]]:
                if v > s and v not in p:
                    walk(p + [v])
        walk([s])
    return len(paths)


def coverage_count(k, edges):
    return sum(all((s >> u & 1) or (s >> v & 1) for u, v in edges)
               for s in range(1 << k))


def test():
    # Packing bounds and strict arithmetic used in the proof.
    assert 2 * 31**22 < 32**22
    assert 2 * 15**11 < 16**11
    assert 31**10 * 2**16 < (3 * 2**14 - 3) * 32**10
    assert 15**11 * 2**16 < (2**15 - 6) * 16**11
    assert 5 * (45 + 36 * 4 * 10) == 7425
    assert coverage_count(3, [(0, 1), (1, 2), (0, 2)]) == 4
    assert coverage_count(4, [(0, 1), (1, 2), (2, 3)]) == 8
    assert coverage_count(5, [(0, 1), (0, 2), (3, 4)]) == 15
    assert coverage_count(6, [(0, 1), (2, 3), (4, 5)]) == 27
    # Independent check of the three distinct degree-two class bound.
    for e in combinations(list(combinations(range(6), 2)), 3):
        count = 0
        for s in range(1 << 6):
            hit = sum(bool(s & ((1 << u) | (1 << v))) for u, v in e)
            count += 1 << hit
        assert count <= 23 * (1 << 9) // 32
    rng = Random(20261204)
    trials = 0
    for k in range(2, 7):
        pairs = list(combinations(range(k), 2))
        for _ in range(80):
            edges = [e for e in pairs if rng.randrange(3) == 0]
            groups = [(u, v, rng.randrange(1, 4))
                      for u, v in rng.sample(pairs, rng.randrange(min(3, len(pairs)) + 1))]
            if k + sum(m for _, _, m in groups) > 11:
                continue
            n, ex = expand(k, edges, groups)
            root = rng.randrange(k)
            assert counts(k, edges, groups, root) == literal_counts(n, ex, root)
            assert cycles(k, edges, groups) == literal_cycles(n, ex)
            trials += 1
    # Exact zero-surplus and one-surplus double-star candidate counts.
    for c in range(1, 51):
        assert cycles(2, [], [(0, 1, c + 1)]) == c * (c + 1) // 2
        assert counts(2, [], [(0, 1, c + 1)])[0] == 3 * 2**(c + 1) + c
        for a in range(1, c + 1):
            b = c + 1 - a
            g = [(0, 1, a), (0, 2, b)]
            assert cycles(3, [(1, 2)], g) == c * (c + 1) // 2
            assert counts(3, [(1, 2)], g)[0] == 5 * 2**(c + 1) + c
    print(f'PASS: packing arithmetic; 455 triple-edge profiles; {trials} literal expanded-graph comparisons; 50 bipartite and 1275 double-star counts')


if __name__ == '__main__':
    test()
