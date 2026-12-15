#!/usr/bin/env python3
"""Finite regression for cyclic sandpile proof; not used as a proof hypothesis."""
from collections import Counter
from itertools import combinations
from fractions import Fraction
import networkx as nx


def bareiss(a):
    a = [list(row) for row in a]
    n = len(a)
    if n == 0:
        return 1
    sign, old = 1, 1
    for k in range(n - 1):
        if a[k][k] == 0:
            j = next((j for j in range(k + 1, n) if a[j][k]), None)
            if j is None:
                return 0
            a[k], a[j] = a[j], a[k]
            sign = -sign
        p = a[k][k]
        for i in range(k + 1, n):
            for j in range(k + 1, n):
                x = p * a[i][j] - a[i][k] * a[k][j]
                assert x % old == 0
                a[i][j] = x // old
            a[i][k] = 0
        old = p
    return sign * a[-1][-1]


def laplacian(g):
    n = len(g)
    return [[g.degree(i) if i == j else -int(g.has_edge(i, j))
             for j in range(n)] for i in range(n)]


def rank_mod(a, p):
    a = [[x % p for x in row] for row in a]
    k = 0
    for j in range(len(a[0]) if a else 0):
        i = next((i for i in range(k, len(a)) if a[i][j]), None)
        if i is None:
            continue
        a[k], a[i] = a[i], a[k]
        inv = pow(a[k][j], -1, p)
        for i in range(k + 1, len(a)):
            if a[i][j]:
                c = inv * a[i][j] % p
                a[i][j:] = [(x-c*y) % p for x, y in zip(a[i][j:], a[k][j:])]
        k += 1
    return k


def prime_divisors(n):
    p = 2
    while p * p <= n:
        if n % p == 0:
            yield p
            while n % p == 0:
                n //= p
        p += 1
    if n > 1:
        yield n


def symmetry(g):
    if len(g) == 1:
        return True, True
    u, v = next(iter(g.edges))
    v_orbit, e_orbit = set(), set()
    gm = nx.algorithms.isomorphism.GraphMatcher(g, g)
    for a in gm.isomorphisms_iter():
        v_orbit.add(a[0])
        e_orbit.add(tuple(sorted((a[u], a[v]))))
        if len(v_orbit) == len(g) and len(e_orbit) == g.number_of_edges():
            return True, True
    return len(v_orbit) == len(g), len(e_orbit) == g.number_of_edges()


def fundamental_swap_bound(g, tau):
    n, m = len(g), g.number_of_edges()
    t = nx.minimum_spanning_tree(g)
    te = {tuple(sorted(e)) for e in t.edges}
    ge = {tuple(sorted(e)) for e in g.edges}
    ne = ge - te
    f = nx.Graph()
    f.add_nodes_from(ge)
    for e in ne:
        path = nx.shortest_path(t, *e)
        assert len(path) >= 3
        f.add_edges_from((e, tuple(sorted((u, v)))) for u, v in zip(path, path[1:]))
    assert min(dict(f.degree).values()) >= 1
    cs = list(nx.connected_components(f))
    bound = 1
    for c in cs:
        assert len(c) >= 3
        bound *= 1 + f.subgraph(c).number_of_edges()
    if len(cs) == 1 and len(ne) >= 2:
        bound += 1
    assert tau >= bound, (n, m, tau, bound)
    if len(ne) >= 2:
        assert bound > m
    return len(cs)


def atlas():
    stats = Counter()
    for g in nx.graph_atlas_g():
        if not len(g) or not nx.is_connected(g):
            continue
        n, m = len(g), g.number_of_edges()
        g = nx.convert_node_labels_to_integers(g)
        L = laplacian(g)
        B = [row[:-1] for row in L[:-1]]
        tau = bareiss(B)
        assert tau > 0
        cyclic = all(n - rank_mod(L, p) <= 2 for p in prime_divisors(tau))
        stats['connected'] += 1
        if m > 0 and not nx.has_bridges(g):
            stats['bridgeless'] += 1
            comps = fundamental_swap_bound(g, tau)
            if m >= n + 1:
                stats['bridgeless_multicycle'] += 1
                assert tau > m
                if comps > 1:
                    stats['multiple_swap_components'] += 1
        vt, et = symmetry(g)
        if vt or et:
            stats['symmetric_union'] += 1
            assert cyclic == (m <= n), (n, m, tau, vt, et)
        if vt:
            stats['vertex_transitive'] += 1
            if min(dict(g.degree).values()) >= 3:
                assert nx.edge_connectivity(g) == g.degree(0)
        if et:
            stats['edge_transitive'] += 1
            if m > 0:
                # Contract every edge and apply Kirchhoff. The resulting
                # parallel edges are counted by the multigraph Laplacian.
                expected = Fraction(n-1, m)
                for e in g.edges:
                    h = nx.contracted_nodes(nx.MultiGraph(g), *e, self_loops=False)
                    h = nx.convert_node_labels_to_integers(h)
                    a = [[0] * len(h) for _ in h]
                    for u, v in h.edges():
                        a[u][u] += 1
                        a[v][v] += 1
                        a[u][v] -= 1
                        a[v][u] -= 1
                    r = Fraction(bareiss([row[:-1] for row in a[:-1]]), tau)
                    assert r == expected
    print('atlas:', dict(sorted(stats.items())))


def bitrank(rows):
    pivots = {}
    for x in rows:
        while x:
            j = x.bit_length() - 1
            if j in pivots:
                x ^= pivots[j]
            else:
                pivots[j] = x
                break
    return len(pivots)


def elementary_abelian():
    for k in range(2, 5):
        n = 1 << k
        count = 0
        for mask in range(1 << (n - 1)):
            s = [j for j in range(1, n) if mask >> (j - 1) & 1]
            d = len(s)
            if d < 3 or bitrank(s) < k:
                continue
            rows = [sum(1 << (x ^ y) for y in s) ^ ((d % 2) << x) for x in range(n)]
            for row in rows:
                acc = 0
                for i in range(n):
                    if row >> i & 1:
                        acc ^= rows[i]
                assert acc == 0
            rank = bitrank(rows)
            assert rank <= n // 2
            assert n - rank >= 3
            count += 1
        print('elementary abelian dimension', k, 'connected degree>=3 sets', count)


if __name__ == '__main__':
    atlas()
    elementary_abelian()
    print('PASS: sandpile, resistance trace, spanning-tree bound, and elementary abelian kernel regressions')
