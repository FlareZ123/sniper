#!/usr/bin/env python3
"""Exact small-graph checks for fixed-k limited packing; NetworkX only for atlas."""
from itertools import combinations
import random


def neighbors(n, edges):
    B = [1 << i for i in range(n)]
    for i, j in edges:
        B[i] |= 1 << j
        B[j] |= 1 << i
    return B


def compatible_forest(B):
    n = len(B)
    edges = [(i, j) for i in range(n) for j in range(i) if B[i] >> j & 1]
    parent = list(range(n))
    def find(i):
        while i != parent[i]:
            parent[i] = parent[parent[i]]
            i = parent[i]
        return i
    T = [[] for _ in B]
    weight = 0
    for w, i, j in sorted(((B[i] & B[j]).bit_count(), i, j) for i, j in edges)[::-1]:
        a, b = find(i), find(j)
        if a != b:
            parent[a] = b
            T[i].append(j)
            T[j].append(i)
            weight += w
    return T if weight == 2 * len(edges) else None


def states(mask, k):
    vertices = [1 << i for i in range(mask.bit_length()) if mask >> i & 1]
    for j in range(min(k, len(vertices)) + 1):
        for s in combinations(vertices, j):
            yield sum(s)


def dp(B, k, weights=None):
    T = compatible_forest(B)
    if T is None:
        raise ValueError('not dually chordal')
    n = len(B)
    if weights is None:
        weights = [1] * n
    roots, order = [], []
    parent = [-2] * n
    for r in range(n):
        if parent[r] != -2:
            continue
        parent[r] = -1
        roots.append(r)
        stack = [r]
        while stack:
            v = stack.pop()
            order.append(v)
            for u in T[v]:
                if parent[u] == -2:
                    parent[u] = v
                    stack.append(u)
    D = [None] * n
    for v in reversed(order):
        projections = []
        for u in T[v]:
            if parent[u] != v:
                continue
            I = B[u] & B[v]
            table = {}
            for R, val in D[u].items():
                key = R & I
                if key not in table or val > table[key]:
                    table[key] = val
            projections.append((I, table))
        D[v] = {}
        for S in states(B[v], k):
            val = weights[v] if S >> v & 1 else 0
            for I, table in projections:
                key = S & I
                if key not in table:
                    break
                val += table[key]
            else:
                D[v][S] = val
    return sum(max(D[r].values()) for r in roots)


def brute(B, k, weights=None):
    n = len(B)
    if weights is None:
        weights = [1] * n
    return max(sum(weights[i] for i in range(n) if S >> i & 1)
               for S in range(1 << n)
               if all((S & b).bit_count() <= k for b in B))


def independent(n, edges):
    E = [(1 << a) | (1 << b) for a, b in edges]
    return max(s.bit_count() for s in range(1 << n) if all(s & e != e for e in E))


def bipartite_reduction(n, edges):
    h = n
    E = [(h, n + 1)]
    for j, (a, b) in enumerate(edges, n + 2):
        E.extend([(a, j), (b, j), (h, j)])
    return n + 2 + len(edges), E


def padding(n, E, k):
    return k*n, list(E) + [(v, n+(k-1)*v+i) for v in range(n) for i in range(k-1)]


def run():
    import networkx as nx
    rng = random.Random(5104)
    atlas, dually, tests, reductions, pads = nx.graph_atlas_g(), 0, 0, 0, 0
    for G in atlas:
        n, E = len(G), list(G.edges())
        B = neighbors(n, E)
        if compatible_forest(B) is not None:
            dually += 1
            w = [rng.randrange(-5, 11) for _ in B]
            for k in range(min(n, 4)+1):
                assert dp(B, k) == brute(B, k), (n,E,k)
                assert dp(B, k, w) == brute(B, k, w), (n,E,k,w)
                tests += 2
        if n + 2 + len(E) <= 16:
            m, F = bipartite_reduction(n, E)
            assert brute(neighbors(m, F), 1) == independent(n, E)+1
            reductions += 1
        if n <= 6:
            for k in range(2, 4):
                if k*n > 15:
                    continue
                m, F = padding(n, E, k)
                assert brute(neighbors(m,F), k) == (k-1)*n+brute(B,1)
                pads += 1
    print(f'atlas={len(atlas)} compatible={dually} dp_checks={tests} reductions={reductions} padding={pads}')


if __name__ == '__main__':
    run()
