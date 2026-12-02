#!/usr/bin/env python3
"""Literal closure and seed-colored isomorphism replay for the split/bipartite reductions."""
import itertools as it
import networkx as nx


def construct(A, B, t, split):
    g = nx.Graph()
    u = [[('U', side, i) for i in range(t)] for side in range(1 if split else 2)]
    f = [('F', i) for i in range(3 if split else 5)]
    g.add_nodes_from(it.chain(*u, f))
    g.add_edges_from(zip(f, f[1:]))
    part = {x: j for j, group in enumerate(u) for x in group}
    part.update({x: i % 2 for i, x in enumerate(f)})
    groups = []
    core = [[], []]
    def pair(tag, neighbors, side):
        q = [(tag, 0), (tag, 1)]
        g.add_nodes_from(q)
        g.add_edges_from((x, v) for x in q for v in neighbors)
        part.update({x: side for x in q})
        groups.append(q)
    for side, H in enumerate((A, B)):
        c = {v: ('C', side, v) for v in H}
        p = {e: ('P', side, *e) for e in H.edges()}
        core[side].extend(it.chain(c.values(), p.values()))
        g.add_nodes_from(core[side])
        for v in c.values():
            part[v] = 1
            pair(('L', v), [v], 0)
        for e, v in p.items():
            part[v] = 0
            if split:
                pair(('I', v), [v, c[e[0]], c[e[1]]], 1)
            else:
                g.add_edges_from((v, c[w]) for w in e)
                pair(('L', v), [v], 1)
        if split:
            g.add_edges_from((v, f[2 * side]) for v in core[side])
        else:
            g.add_edges_from((v, f[j]) for v in c.values() for j in (2 * side, 2 * side + 2))
            g.add_edges_from((v, f[j]) for v in p.values() for j in (1, 3))
    if split:
        pair('special', [], 1)
        clique = list(it.chain(*u, *core, [f[1]]))
        g.add_edges_from(it.combinations(clique, 2))
        g.add_edges_from((v, w) for v in u[0] for w in list(g) if v != w)
        assert nx.is_chordal(g)
        independent = set(g)-set(clique)
        assert not any(v in independent and w in independent for v,w in g.edges())
    else:
        for side in range(2):
            pair(('special', side), [], side)
        g.add_edges_from((v, w) for side in range(2) for v in u[side]
                         for w in list(g) if part[w] != side)
        assert nx.is_bipartite(g)
    return g, u, f, groups


def closure(g, seeds):
    blue = set(seeds)
    while True:
        add = set()
        for v in blue:
            white = set(g[v]) - blue
            if len(white) == 1:
                add.update(white)
        if not add:
            return blue
        blue.update(add)


def is_fort(g, F):
    return all(len(set(g[v]) & F) != 1 for v in g if v not in F)


def colored_iso(g, S, T):
    a, b = g.copy(), g.copy()
    nx.set_node_attributes(a, {v: v in S for v in a}, 'seed')
    nx.set_node_attributes(b, {v: v in T for v in b}, 'seed')
    return nx.is_isomorphic(a, b, node_match=lambda x, y: x['seed'] == y['seed'])


def check(A, B, t, split):
    g, u, f, groups = construct(A, B, t, split)
    m = A.number_of_nodes() + B.number_of_nodes() + A.number_of_edges() + B.number_of_edges()
    assert len(g) == (3*m+t+5 if split else 3*m+2*t+9)
    assert nx.diameter(g) == (2 if split else 3)
    assert min(dict(g.degree()).values()) == nx.node_connectivity(g) == t
    assert all(is_fort(g, set(q)) for q in groups + [f])
    assert all(is_fort(g, set(q)) for block in u for q in it.combinations(block, 2))
    fixed = set(it.chain(*(block[:-1] for block in u), (q[0] for q in groups)))
    assert len(fixed) + 1 == (m+t+1 if split else m+2*t+1)
    for i, v in enumerate(f):
        assert (len(closure(g, fixed | {v})) == len(g)) == (i in (0, len(f)-1))
    assert colored_iso(g, fixed | {f[0]}, fixed | {f[-1]}) == nx.is_isomorphic(A, B)
    return g, fixed, f


def main():
    # All unlabeled graphs of orders two through four, all unordered pairs,
    # two values of t. Direct colored graph isomorphism, not gadget decoding.
    graphs = [g for g in nx.graph_atlas_g() if 2 <= len(g) <= 4]
    checks = 0
    for A, B in it.combinations_with_replacement(graphs, 2):
        for t in (1, 2):
            for split in (True, False):
                check(A, B, t, split)
                checks += 1
    # Literal minimum-set census on the smallest two-empty-input instances.
    # This includes candidates violating a gadget's fort constraints.
    small = nx.empty_graph(2)
    counts = []
    for split in (True, False):
        g, fixed, f = check(small, small, 1, split)
        k = len(fixed)+1
        number = sum(len(closure(g, S)) == len(g) for S in it.combinations(g, k))
        expected = 2 ** (4 + (2 if split else 3))
        assert number == expected, (split, number, expected)
        counts.append((len(g), k, number))
    print('PASS', checks, 'gadget/isomorphism checks; exact minimum-set censuses', counts)


if __name__ == '__main__':
    main()
