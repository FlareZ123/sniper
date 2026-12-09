#!/usr/bin/env python3
"""Exact small-order diagnostic for the marked 2-connected deletion theorem."""
from collections import Counter
from itertools import combinations
import networkx as nx


def connected(mask, adj):
    if not mask:
        return False
    seen = mask & -mask
    todo = seen
    while todo:
        bit = todo & -todo
        todo ^= bit
        new = adj[bit.bit_length() - 1] & mask & ~seen
        seen |= new
        todo |= new
    return seen == mask


def paths_or_none(vertices, edges):
    q = nx.Graph()
    q.add_nodes_from(vertices)
    q.add_edges_from(edges)
    lengths = []
    for component in nx.connected_components(q):
        h = q.subgraph(component)
        if max(dict(h.degree()).values()) > 2 or h.number_of_edges() != len(h) - 1:
            return None
        lengths.append(len(h))
    return sorted(lengths)


def audit(g):
    n = len(g)
    full = (1 << n) - 1
    adj = [sum(1 << v for v in g[u]) for u in range(n)]
    good = [connected(full ^ d, adj) for d in range(1 << n)]
    pairs = [(i, j) for i, j in combinations(range(n), 2) if good[(1 << i) | (1 << j)]]
    total = pair_min = balanced = 0
    for s in range(1, 1 << n):
        u = full ^ s
        m, ell = u.bit_count(), s.bit_count()
        vertices = [i for i in range(n) if u >> i & 1]
        edges = [(i, j) for i, j in pairs if u >> i & 1 and u >> j & 1]
        p = Counter()
        d = u
        while True:
            if good[d]:
                p[d.bit_count()] += 1
                if d.bit_count() >= 2:
                    q = nx.Graph()
                    q.add_nodes_from(i for i in vertices if d >> i & 1)
                    q.add_edges_from((i, j) for i, j in edges if d >> i & 1 and d >> j & 1)
                    assert nx.is_connected(q)
            if d == 0:
                break
            d = (d - 1) & u
        expected = [1] + [max(n - ell*r, 0) for r in range(1, m + 1)]
        assert all(p[r] >= expected[r] for r in range(m + 1))
        h = min(m, ell)
        L = paths_or_none(vertices, edges)
        pair_tight = len(edges) == m - h
        assert pair_tight == (L is not None and len(L) == h)
        if pair_tight:
            assert all(p[r] == sum(max(a-r+1, 0) for a in L) for r in range(1, m+1))
            pair_min += 1
        equality = sum(p.values()) == sum(expected)
        pred = pair_tight and (not L or L[-1]-L[0] <= 1)
        assert equality == pred
        total += 1
        balanced += equality
    return total, pair_min, balanced


def main():
    counts = Counter()
    graphs = Counter()
    for graph in nx.graph_atlas_g():
        if len(graph) < 3 or not nx.is_biconnected(graph):
            continue
        graphs[len(graph)] += 1
        a, b, c = audit(graph)
        counts['marked instances'] += a
        counts['pair-tight'] += b
        counts['total-tight'] += c
    print('biconnected atlas graphs:', dict(graphs))
    print(dict(counts))
    print('PASS: all coefficient bounds, pair-tight full profile, equality test, safe-deletion connectivity')


if __name__ == '__main__':
    main()
