#!/usr/bin/env python3
"""Constructive exact width certificate for max degree 4, radius 2."""
import random
import networkx as nx
from radius_two_subcubic_agent23 import arcs, vertices, support


def construct(out, inc, component):
    S0 = sum(1 << v for v in component)
    out = [x & S0 for x in out]
    inc = [x & S0 for x in inc]
    R = S0
    order = []
    obstruction = False

    def capped(v):
        return support(v, R, out, S0)

    def erase(v, cap):
        nonlocal R
        assert (R >> v) & 1
        assert capped(v).bit_count() <= cap, (out, inc, order, v, cap)
        order.append(v)
        R ^= 1 << v

    while R:
        assert all(not (inc[z] & R) or (out[z] & R).bit_count() <= 1
                   for z in vertices(S0 ^ R))
        L = [v for v in vertices(R) if capped(v).bit_count() <= 2]
        if not L:
            assert all((out[v] | inc[v]).bit_count() == 4 for v in component)
            assert all(not ((out[v] | inc[v]) & R) for v in vertices(R))
            X = 0
            for v in vertices(R):
                X |= out[v] | inc[v]
            assert not (X & R)
            assert all((out[z] | inc[z]).bit_count() == 4
                       and not ((out[z] | inc[z]) & ~R) for z in vertices(X))
            obstruction = True
            erase(next(vertices(R)), 3)
            continue
        safe = [v for v in L if not (inc[v] & R) or (out[v] & R).bit_count() <= 1]
        if safe:
            erase(safe[0], 2)
            continue
        Lmask = sum(1 << v for v in L)
        assert all(inc[v] & Lmask for v in L), (R, L, out, inc, order)
        pos = {}
        path = []
        v = L[0]
        while v not in pos:
            pos[v] = len(path)
            path.append(v)
            v = next(vertices(inc[v] & Lmask))
        cycle = list(reversed(path[pos[v]:]))
        assert all((out[x] >> y) & 1 for x, y in zip(cycle, cycle[1:] + cycle[:1]))
        for v in cycle:
            erase(v, 2)
    return order, obstruction


def construct_two(out, inc, component):
    S0 = sum(1 << v for v in component)
    out = [x & S0 for x in out]
    inc = [x & S0 for x in inc]
    R = S0
    order = []

    def capped(v):
        return support(v, R, out, S0) | support(v, R, inc, S0)

    def problem(v):
        return (out[v] & R).bit_count() == 2 and (inc[v] & R).bit_count() == 2

    def erase(v, cap):
        nonlocal R
        assert (R >> v) & 1 and capped(v).bit_count() <= cap, (out, inc, order, v, cap)
        order.append(v)
        R ^= 1 << v

    while R:
        assert all(not problem(z) for z in vertices(S0 ^ R)), (R, order)
        L = [v for v in vertices(R) if capped(v).bit_count() <= 5]
        if not L:
            assert all(capped(v).bit_count() == 6 for v in vertices(R))
            assert all(not ((out[v] | inc[v]) & R) for v in vertices(R))
            X = 0
            for v in vertices(R):
                X |= out[v] | inc[v]
            assert all((out[v] | inc[v]).bit_count() == 4 for v in component)
            assert all((out[z] | inc[z]).bit_count() == 4
                       and not ((out[z] | inc[z]) & ~R) for z in vertices(X))
            erase(next(vertices(R)), 6)
            continue
        safe = [v for v in L if not problem(v)]
        if safe:
            erase(safe[0], 5)
            continue
        Lmask = sum(1 << v for v in L)
        pairs = [(v, w) for v in L for w in vertices((out[v] | inc[v]) & Lmask)]
        assert pairs, (R, L, out, inc, order)
        v, w = pairs[0]
        erase(v, 5)
        erase(w, 5)
    return order


def check(g, mask):
    n = len(g)
    e = list(g.edges())
    out, inc = arcs(n, e, [(mask >> i) & 1 for i in range(len(e))])
    D = nx.DiGraph()
    D.add_nodes_from(range(n))
    D.add_edges_from((u, v) for u in range(n) for v in vertices(out[u]))
    C = nx.condensation(D, list(nx.strongly_connected_components(D)))
    order = []
    obstruction = False
    for k in reversed(list(nx.topological_sort(C))):
        seq, obs = construct(out, inc, C.nodes[k]['members'])
        order += seq
        obstruction |= obs
    R = (1 << n) - 1
    w = 0
    for v in order:
        w = max(w, support(v, R, out, (1 << n) - 1).bit_count())
        R ^= 1 << v
    bip4 = any(all(g.degree(v) == 4 for v in comp) and nx.is_bipartite(g.subgraph(comp))
               for comp in nx.connected_components(g))
    assert w <= 3 and (bip4 or w <= 2), (list(g.edges()), mask, w, order)
    order2 = []
    for comp in nx.connected_components(g):
        order2 += construct_two(out, inc, comp)
    R = (1 << n) - 1
    t = 0
    for v in order2:
        t = max(t, (support(v, R, out, (1 << n) - 1) |
                    support(v, R, inc, (1 << n) - 1)).bit_count())
        R ^= 1 << v
    assert t <= 6 and (bip4 or t <= 5), (list(g.edges()), mask, t, order2)
    return w, obstruction


def main():
    rng = random.Random(23)
    ng = nd = 0
    for g in nx.graph_atlas_g():
        if not g or len(g) > 6 or max(dict(g.degree()).values()) > 4:
            continue
        for mask in range(1 << g.number_of_edges()):
            check(g, mask)
            nd += 1
        ng += 1
    assert (ng, nd) == (174, 40452)
    print("atlas", ng, nd, flush=True)
    for n in range(5, 25):
        for _ in range(8):
            g = nx.random_regular_graph(4, n, seed=rng)
            for i in range(100):
                check(g, rng.getrandbits(g.number_of_edges()))
                nd += 1
            ng += 1
    for n in range(4, 17):
        g = nx.Graph()
        g.add_nodes_from(range(2*n))
        g.add_edges_from((u, n+(u+j)%n) for u in range(n) for j in range(4))
        e = list(g.edges())
        mask = sum(1 << i for i, (u, v) in enumerate(e) if v == n+u)
        w, obs = check(g, mask)
        assert w == 3 and obs
        ng += 1
        nd += 1
    assert (ng, nd) == (347, 56465)
    print("total", ng, nd, flush=True)


if __name__ == "__main__":
    main()
