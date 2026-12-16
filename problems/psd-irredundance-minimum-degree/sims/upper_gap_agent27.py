"""Independent exact fort diagnostics for upper PSD gap and clique-join forests.
Requires Python 3.10+ and NetworkX (graph atlas and graph generation only).
"""
import random
import networkx as nx


def parameters(g):
    g = nx.convert_node_labels_to_integers(g)
    n = len(g)
    full = (1 << n) - 1
    adj = [sum(1 << j for j in g[i]) for i in range(n)]
    closed = [adj[i] | 1 << i for i in range(n)]
    isolates = sum(x == 0 for x in adj)
    forts = []
    for mask in range(1, full + 1):
        if mask.bit_count() < 2:
            continue
        if any((adj[i] & mask).bit_count() == 1 for i in range(n) if not mask >> i & 1):
            continue
        todo = mask & -mask
        seen = 0
        while todo:
            bit = todo & -todo
            todo ^= bit
            seen |= bit
            todo |= adj[bit.bit_length() - 1] & mask & ~seen
        if seen == mask:
            forts.append(mask)
    free = [True] * (full + 1)
    for mask in forts:
        free[mask] = False
    p = [False] * (full + 1)
    nd = [False] * (full + 1)
    for w in range(full + 1):
        if free[w]:
            free[w] = all(free[w ^ (1 << i)] for i in range(n) if w >> i & 1)
        nd[w] = free[w] and any(not (w & c) for c in closed)
        p[w] = all(any(f >> i & 1 and not (f & ~(w | 1 << i)) for f in forts)
                   for i in range(n) if not w >> i & 1)
    fmax = [w.bit_count() for w in range(full + 1) if free[w]
            and all(not free[w | 1 << i] for i in range(n) if not w >> i & 1)]
    pmin = [w.bit_count() for w in range(full + 1) if p[w]
            and all(not p[w ^ 1 << i] for i in range(n) if w >> i & 1)]
    hmax = [w.bit_count() for w in range(full + 1) if nd[w]
            and all(not nd[w | 1 << i] for i in range(n) if not w >> i & 1)]
    return (n + isolates - max(pmin), n + isolates - max(fmax),
            n + isolates - min(fmax), n + isolates - min(pmin)), min(fmax), min(hmax)


def join_clique(h, r):
    g = nx.disjoint_union(nx.complete_graph(r), h)
    g.add_edges_from((i, j) for i in range(r) for j in range(r, len(g)))
    return g


def forest_expected(h, r):
    m = len(h)
    if h.number_of_edges() == m * (m - 1) // 2:
        return (m + r - 1,) * 4
    p = sum(len(c) >= 2 for c in nx.connected_components(h))
    ns = [frozenset(h[v]) | {v} for v in h]
    L = max(len(a) for a in ns if not any(b < a for b in ns))
    return (r + p, r + p, r + p + max(0, L - 2), m + r - 2)


def main():
    atlas = [g for g in nx.graph_atlas_g() if len(g)]
    ext = 0
    positive_dense = 0
    for g in atlas:
        n = len(g)
        (ir, z, zb, IR), _, _ = parameters(g)
        gap = IR - zb
        assert 0 <= gap <= max(0, n - 4), (g, gap)
        if n >= 5 and gap == n - 4:
            assert nx.is_isomorphic(g, join_clique(nx.empty_graph(n - 2), 2))
            ext += 1
        if nx.is_connected(g) and IR == n - 2 and gap > 0:
            u = [v for v in g if g.degree(v) == n - 1]
            assert len(u) >= 2
            h = g.subgraph(set(g) - set(u[:2])).copy()
            (_, _, _, _), s, t = parameters(h)
            assert zb == n - min(s, 1 + t)
            if gap == n - 5:
                comps = [h.subgraph(c) for c in nx.connected_components(h) if len(c) >= 2]
                assert len(comps) == 1 and nx.is_tree(comps[0])
                assert all(comps[0].degree(v) <= 1 or any(comps[0].degree(w) == 1 for w in comps[0][v]) for v in comps[0])
            positive_dense += 1
    assert ext == 3
    joins = forests = 0
    for h in atlas:
        if len(h) > 6:
            continue
        for r in (2, 3):
            g = join_clique(h, r)
            actual, _, _ = parameters(g)
            if h.number_of_edges() < len(h) * (len(h) - 1) // 2:
                _, s, t = parameters(h)
                assert actual[2:] == (len(g) - min(s, 1 + t), len(g) - 2)
            joins += 1
            if nx.is_forest(h):
                assert actual == forest_expected(h, r), (h, r, actual, forest_expected(h, r))
                forests += 1
    rng = random.Random(20261203)
    for _ in range(100):
        m = rng.randrange(3, 10)
        h = nx.empty_graph(m)
        for v in range(1, m):
            if rng.randrange(4):
                h.add_edge(v, rng.randrange(v))
        r = rng.choice((2, 3))
        actual, _, _ = parameters(join_clique(h, r))
        assert actual == forest_expected(h, r), (h, r, actual, forest_expected(h, r))
        forests += 1
    print(f'PASS atlas={len(atlas)} extremizers={ext} positive_dense={positive_dense} joins={joins} forests={forests}')


if __name__ == '__main__':
    main()
