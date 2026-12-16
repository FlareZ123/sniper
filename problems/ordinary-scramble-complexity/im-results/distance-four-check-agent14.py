#!/usr/bin/env python3
"""Exact structural regression for cheap-cut/distance-four dichotomy.
Requires NetworkX only for its public graph atlas and connectedness of samples.
All cuts, distance-four masks, biclique bounds, domination checks are exact.
"""
from collections import Counter
from random import Random
import networkx as nx


def bits(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit


def graph_data(n, edges):
    adj = [0] * n
    for u, v, w in edges:
        assert 0 <= u < n and 0 <= v < n and u != v and w > 0
        adj[u] |= 1 << v
        adj[v] |= 1 << u
    return adj


def closed(adj, mask):
    result = mask
    for v in bits(mask):
        result |= adj[v]
    return result


def beta4(adj):
    n = len(adj)
    full = (1 << n) - 1
    far = []
    for v in range(n):
        reach = 1 << v
        for _ in range(3):
            reach = closed(adj, reach)
        far.append(full ^ reach)
    intersections = [full] * (1 << n)
    beta = 0
    for X in range(1, 1 << n):
        bit = X & -X
        intersections[X] = intersections[X ^ bit] & far[bit.bit_length() - 1]
        beta = max(beta, min(X.bit_count(), intersections[X].bit_count()))
    return beta


def cut_data(edges, S, full):
    A = B = c = 0
    for u, v, w in edges:
        su, sv = (S >> u) & 1, (S >> v) & 1
        if su == sv:
            continue
        c += w
        if su:
            A |= 1 << u
            B |= 1 << v
        else:
            A |= 1 << v
            B |= 1 << u
    return c, A, B


def connected(adj, mask):
    if not mask:
        return False
    reach = mask & -mask
    while True:
        new = closed(adj, reach) & mask
        if new == reach:
            return reach == mask
        reach = new


def check_graph(n, edges, counts, label):
    full = (1 << n) - 1
    adj = graph_data(n, edges)
    assert connected(adj, full)
    b = beta4(adj)
    counts[label + '_graphs'] += 1
    counts[label + '_beta0'] += b == 0
    dom = full.bit_count()
    for D in range(1, full + 1):
        if D.bit_count() < dom and closed(adj, D) == full:
            dom = D.bit_count()
    max_small = [0] * (n + 1)
    for S in range(1, full, 2):
        T = full ^ S
        c, A, B = cut_data(edges, S, full)
        counts[label + '_cuts'] += 1
        assert A.bit_count() <= c and B.bit_count() <= c
        badS = S & ~closed(adj, A)
        badT = T & ~closed(adj, B)
        # The two one-sided implications are stronger than the joint dichotomy.
        if (T & ~B).bit_count() >= b + 1:
            counts[label + '_one_sided'] += 1
            assert badS.bit_count() <= b
        if (S & ~A).bit_count() >= b + 1:
            counts[label + '_one_sided'] += 1
            assert badT.bit_count() <= b
        if min(S.bit_count(), T.bit_count()) >= c + b + 1:
            counts[label + '_large_cut'] += 1
            D = A | B | badS | badT
            assert D.bit_count() <= 2 * (c + b)
            assert closed(adj, D) == full
            assert dom <= 2 * (c + b)
        for k in range(c + 1, n + 1):
            max_small[k] = max(max_small[k], min(S.bit_count(), T.bit_count()))
    for k in range(1, n + 1):
        t = k + b - 1
        counts[label + '_thresholds'] += 1
        if max_small[k] > t:
            counts[label + '_dominating_branch'] += 1
            assert dom <= 2 * t
        else:
            counts[label + '_small_branch'] += 1


def check_edit(n, edges, deleted, added, counts):
    """H=(G-X)+F, retain only connected nonempty H, exact beta4(H)."""
    full = (1 << n) - 1
    adj = graph_data(n, edges)
    assert connected(adj, full)
    keep = [v for v in range(n) if v not in deleted]
    if not keep:
        return
    idx = {v: i for i, v in enumerate(keep)}
    hedges = [(idx[u], idx[v], w) for u, v, w in edges
              if u in idx and v in idx]
    hedges += [(idx[u], idx[v], 1) for u, v in added]
    hadj = graph_data(len(keep), hedges)
    hfull = (1 << len(keep)) - 1
    if not connected(hadj, hfull):
        return
    b, x, p = beta4(hadj), len(deleted), len(added)
    counts['edit_graphs'] += 1
    for S in range(1, full, 2):
        T = full ^ S
        c, _, _ = cut_data(edges, S, full)
        if min(S.bit_count(), T.bit_count()) < c + p + x + b + 1:
            continue
        counts['edit_large_cut'] += 1
        HS = sum(1 << idx[v] for v in keep if (S >> v) & 1)
        HT = hfull ^ HS
        hc, A, B = cut_data(hedges, HS, hfull)
        assert hc <= c + p
        assert min(HS.bit_count(), HT.bit_count()) >= hc + b + 1
        D = A | B | (HS & ~closed(hadj, A)) | (HT & ~closed(hadj, B))
        assert D.bit_count() <= 2 * (hc + b)
        assert closed(hadj, D) == hfull
        DG = sum(1 << keep[i] for i in bits(D))
        DG |= sum(1 << v for v in deleted)
        # At most one newly added vertex is required per shortcut edge.
        old_DG = DG
        for u, v in added:
            if ((old_DG >> u) & 1) != ((old_DG >> v) & 1):
                DG |= (1 << u) | (1 << v)
        assert DG.bit_count() <= 2 * (c + p + b) + p + x
        assert closed(adj, DG) == full


def main():
    counts = Counter()
    for g in nx.graph_atlas_g():
        n = len(g)
        if n and nx.is_connected(g):
            check_graph(n, [(u, v, 1) for u, v in g.edges], counts, 'atlas')
    rng = Random(14142322)
    for _ in range(500):
        n = rng.randrange(6, 11)
        g = nx.random_labeled_tree(n, seed=rng.randrange(1 << 30))
        p = rng.random() * 0.6
        for u in range(n):
            for v in range(u + 1, n):
                if rng.random() < p:
                    g.add_edge(u, v)
        edges = [(u, v, rng.randrange(1, 4)) for u, v in g.edges]
        check_graph(n, edges, counts, 'weighted')
        deleted = set(rng.sample(range(n), rng.randrange(0, 3)))
        keep = [v for v in range(n) if v not in deleted]
        nonedges = [(u, v) for u in keep for v in keep if u < v and not g.has_edge(u, v)]
        added = rng.sample(nonedges, min(len(nonedges), rng.randrange(0, 3)))
        check_edit(n, edges, deleted, added, counts)
    # Planted nonvacuous shortcut/edit cases: a double-star with the bridge
    # subdivided once; a shortcut restores diameter 3. Add a pendant deleted vertex.
    for a in range(3, 7):
        for b in range(3, 7):
            n = a + b + 4
            edges = [(0, 2, 1), (2, 1, 1)]
            edges += [(0, j, 1) for j in range(3, 3 + a)]
            edges += [(1, j, 1) for j in range(3 + a, 3 + a + b)]
            edges += [(0, n - 1, 1)]
            check_edit(n, edges, {n - 1}, [(0, 1)], counts)
    for key in sorted(counts):
        print(f'{key}={counts[key]}')
    assert counts['atlas_large_cut'] and counts['weighted_large_cut'] and counts['edit_large_cut']
    print('PASS: exact distance-four and edited-graph structural bounds')


if __name__ == '__main__':
    main()
