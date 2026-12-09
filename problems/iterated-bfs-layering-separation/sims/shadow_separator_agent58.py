#!/usr/bin/env python3
"""Finite diagnostics for the shadow-capacity and weighted-separator lemmas.

Python 3 + NetworkX; not an enumeration of all exact-rank graphs.
"""
from fractions import Fraction as F
from random import Random
import networkx as nx


def independence_number(h):
    return max(map(len, nx.find_cliques(nx.complement(h))), default=0)


def shadow_checks(p):
    h = nx.Graph(p)
    a = max(dict(p.degree()).values(), default=0)
    chordal = nx.is_chordal(h)
    count = 0
    for root in h:
        dist = nx.single_source_shortest_path_length(h, root)
        for i in range(1, max(dist.values()) + 1):
            layer = [x for x in h if dist[x] == i]
            for S in nx.connected_components(h.subgraph(layer)):
                C = {y for x in S for y in h[x] if dist[y] == i-1}
                s = len(C)
                e = h.subgraph(C).number_of_edges()
                d = independence_number(h.subgraph(C))
                assert s > 0 and d > 0
                assert s*s <= d*(2*e+s)
                assert not chordal or d == 1
                if i >= 2:
                    assert len(S)+2*e+s <= a*s
                    assert 4*len(S) <= d*a*a
                else:
                    assert len(S) <= a
                count += 1
    return count


def weighted_centroid(h, tree, weight):
    # The decomposition uses frozensets as its nodes.
    assignment = {x: next(b for b in tree if x in b) for x in h}
    masses = {b: 0 for b in tree}
    for x, b in assignment.items():
        masses[b] += weight[x]
    total = sum(weight.values())
    for b in tree:
        t = tree.copy()
        t.remove_node(b)
        if all(2*sum(masses[c] for c in branch) <= total
               for branch in nx.connected_components(t)):
            S = set(b)
            rest = h.subgraph(set(h)-S)
            for X in nx.connected_components(rest):
                assert 2*sum(weight[x] for x in X) <= total
            return S
    raise AssertionError('no weighted centroid')


def separator_checks(h, rng):
    _, tree = nx.approximation.treewidth_min_fill_in(h)
    # Test the greedy root argument on arbitrary nested connected induced
    # subgraphs avoiding each chosen closed neighborhood. Actual rank is
    # not asserted by this diagnostic.
    count = 0
    for _ in range(4):
        w = {x: rng.randrange(0, 9) for x in h}
        S = weighted_centroid(h, tree, w)
        d = independence_number(h.subgraph(S))
        remaining = set(h)
        roots = []
        while S & remaining:
            r = rng.choice(sorted(S & remaining))
            assert all(not h.has_edge(r, q) for q in roots)
            roots.append(r)
            remaining -= {r} | set(h[r])
            if remaining:
                comps = list(nx.connected_components(h.subgraph(remaining)))
                remaining = set(rng.choice(comps))
        assert len(roots) <= d
        assert 2*sum(w[x] for x in remaining) <= sum(w.values())
        count += 1
    return count


def rank3_checks(h):
    # For a simple chordal max-degree-three projection, every vertex-root
    # sphere is acyclic unless H=K4. In K4 the midpoint-root sphere outside
    # the endpoints has only two vertices and cannot have a simple cycle.
    assert nx.is_chordal(h) and max(dict(h.degree()).values()) <= 3
    if len(h) == 4 and h.number_of_edges() == 6:
        return 1
    for root in h:
        dist = nx.single_source_shortest_path_length(h, root)
        for i in range(1, max(dist.values()) + 1):
            assert nx.is_forest(h.subgraph(x for x in h if dist[x] == i))
    return 1


def main():
    rng = Random(5820261206)
    graphs = [h for h in nx.graph_atlas_g() if len(h) and nx.is_connected(h)]
    ns = nc = nr = 0
    for h in graphs:
        ns += shadow_checks(h)
        nc += separator_checks(h, rng)
        if nx.is_chordal(h) and max(dict(h.degree()).values()) <= 3:
            nr += rank3_checks(h)
    for k in range(240):
        n = rng.randrange(5, 23)
        h = nx.gnp_random_graph(n, rng.uniform(.10, .65), seed=rng.randrange(1 << 30))
        for C, D in zip((cs := list(nx.connected_components(h))), cs[1:]):
            h.add_edge(min(C), min(D))
        p = nx.MultiGraph(h)
        for u, v in h.edges:
            if rng.randrange(5) == 0:
                p.add_edge(u, v)
        ns += shadow_checks(p)
        nc += separator_checks(h, rng)
    # The A50 sharp rank-three witness has chordal simple projection.
    p = nx.MultiGraph([(0,1),(0,1),(2,3),(2,3),(0,4),(1,4),(2,5),(3,5),(4,5)])
    assert nx.is_chordal(nx.Graph(p)) and all(d == 3 for _, d in p.degree())
    assert len(p)+p.number_of_edges() == 15
    ns += shadow_checks(p)
    # Exact finite arithmetic, rounded losses and permanent induction.
    losses = sum((10*(2*j+1)*10**6+27*j*j-1)//(27*j*j) for j in range(5,101))
    assert losses == 2377624
    u100 = F(11,5)+96*F(497,750)-F(losses,10**6)
    assert u100 > F(63,100)*(100+F(2,3))
    assert F(10,9*101) < F(497,750)-F(63,100)
    assert 4*F(63,100)**3 > 1
    print(f'PASS {len(graphs)} atlas + 240 multigraphs; {ns} sphere shadows; '
          f'{nc} weighted separator descents; {nr} simple chordal rank-three checks; '
          f'lossSum={losses}; u100={u100}')

if __name__ == '__main__':
    main()
