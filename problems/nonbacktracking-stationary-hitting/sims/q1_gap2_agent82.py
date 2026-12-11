#!/usr/bin/env python3
"""Exhaustive exact modular exclusion of the simplicial degree gap D-s=2.

Requires networkx (tested 3.6.1), no external data. Graph isomorphism only
reduces duplicate exterior graphs; all electrical checks use integer residues.
A singular modular matrix is an UNRESOLVED case, not an exclusion.
"""
from collections import defaultdict
from itertools import combinations
from math import isqrt
import networkx as nx

P = 1_000_000_007
assert all(P % j for j in range(2, isqrt(P) + 1))


def connected_graphs(max_edges):
    groups = {1: [nx.path_graph(2)]}
    for e in range(2, max_edges + 1):
        buckets = defaultdict(list)
        for g in groups[e - 1]:
            n = len(g)
            # Grow a spanning tree by leaves, then add all remaining edges.
            additions = [(i, n) for i in range(n)]
            additions += [(i, j) for i, j in combinations(range(n), 2)
                          if not g.has_edge(i, j)]
            for i, j in additions:
                h = g.copy()
                h.add_edge(i, j)
                # This is only an invariant prefilter; the final deduplication
                # uses exact graph isomorphism, never hash equality alone.
                key = (len(h), tuple(sorted(d for _, d in h.degree())),
                       nx.weisfeiler_lehman_graph_hash(h))
                if not any(nx.is_isomorphic(h, q) for q in buckets[key]):
                    buckets[key].append(h)
        groups[e] = [h for bucket in buckets.values() for h in bucket]
    return groups


def disjoint_graphs(groups, E):
    con = [(e, g) for e in range(1, E + 1) for g in groups[e]]
    def go(rem, i, comps):
        if rem == 0:
            yield nx.disjoint_union_all(comps)
            return
        for j in range(i, len(con)):
            e, g = con[j]
            if e > rem:
                break
            yield from go(rem - e, j, comps + [g])
    yield from go(E, 0, [])


def degree_vectors(low, s):
    n = len(low)
    tail = [0] * (n + 1)
    for i in reversed(range(n)):
        tail[i] = low[i] + tail[i + 1]
    def go(j, rem, a):
        if j == n:
            if rem == 0:
                yield a
            return
        lo = max(low[j], rem - s * (n - j - 1))
        hi = min(s, rem - tail[j + 1])
        for k in range(lo, hi + 1):
            yield from go(j + 1, rem - k, a + [k])
    yield from go(0, 2 * s, [])


def inverse(a):
    n = len(a)
    b = [row[:] + [int(i == j) for j in range(n)]
         for i, row in enumerate(a)]
    for i in range(n):
        t = next((t for t in range(i, n) if b[t][i]), None)
        if t is None:
            return None
        b[t], b[i] = b[i], b[t]
        v = pow(b[i][i], -1, P)
        b[i] = [x * v % P for x in b[i]]
        for k in range(n):
            if k != i and b[k][i]:
                v = b[k][i]
                b[k] = [(x - v * y) % P for x, y in zip(b[k], b[i])]
    return [row[n:] for row in b]


def conduct(d, e):
    den = d * e - d - e
    assert 0 < den < P
    return d * e * pow(den, -1, P) % P


def scan(groups, s, E):
    D = s + 2
    U = D * s - D - s
    den = s * (D - 2) * U
    assert 0 < den < P
    kappa = D * 2 * (U - 2) * pow(den, -1, P) % P
    stats = dict(graphs=0, vectors=0, eligible=0, singular=0,
                 diagonal_checks=0, nonempty=0, enough=0)
    for g in disjoint_graphs(groups, E):
        n = len(g)
        d0 = [g.degree(x) for x in range(n)]
        low = [max(0, 2 - d) for d in d0]
        if n < s or sum(low) > 2 * s:
            continue
        stats['graphs'] += 1
        edges = list(g.edges())
        comps = list(nx.connected_components(g))
        for k in degree_vectors(low, s):
            stats['vectors'] += 1
            d = [d0[x] + k[x] for x in range(n)]
            if any(not sum(k[x] for x in comp) for comp in comps):
                continue
            if any(d[x] == d[y] == 2 for x, y in edges):
                continue
            stats['eligible'] += 1
            c = [conduct(D, dx) for dx in d]
            L = [[0] * n for _ in range(n)]
            for x in range(n):
                L[x][x] = k[x] * c[x] % P
            for x, y in edges:
                z = conduct(d[x], d[y])
                L[x][x] = (L[x][x] + z) % P
                L[y][y] = (L[y][y] + z) % P
                L[x][y] = L[y][x] = -z % P
            G = inverse(L)
            if G is None:
                stats['singular'] += 1
                continue  # never treated as proof of impossibility
            H = [[c[x] * G[x][y] * c[y] % P for y in range(n)]
                 for x in range(n)]
            allowed = []
            for x, y in combinations((x for x in range(n) if k[x]), 2):
                stats['diagonal_checks'] += 1
                lhs = H[x][x] + 2 * H[x][y] + H[y][y]
                rhs = c[x] + c[y] - (s - 1) * kappa
                if (lhs - rhs) % P == 0:
                    allowed.append((x, y))
            stats['nonempty'] += bool(allowed)
            if len(allowed) >= s:
                stats['enough'] += 1
                print('UNRESOLVED:', s, edges, k, allowed)
    print('s=', s, 'E=', E, stats, flush=True)
    assert stats['singular'] == stats['enough'] == 0
    return stats


if __name__ == '__main__':
    groups = connected_graphs(8)
    print('connected counts:', {e: len(g) for e, g in groups.items()}, flush=True)
    for s, E in ((3, 8), (4, 6), (6, 5)):
        scan(groups, s, E)
    print('PASS: no gap-two candidate survives the exact necessary diagonal test.')
