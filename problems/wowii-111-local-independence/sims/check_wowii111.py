#!/usr/bin/env python3
"""Exact local diagnostics for WOWII 111 and its sharp companion.
Requires networkx for graph generators and block decomposition.
The analytic proof does not depend on these tests.
"""
from functools import lru_cache
import random
import networkx as nx


def check(g):
    g = nx.convert_node_labels_to_integers(g)
    n = len(g)
    assert n > 0 and nx.is_connected(g)
    masks = [sum(1 << v for v in g[u]) for u in g]

    @lru_cache(None)
    def alpha(mask):
        if not mask:
            return 0
        bit = mask & -mask
        v = bit.bit_length() - 1
        return max(alpha(mask ^ bit), 1 + alpha(mask & ~(bit | masks[v])))

    a = alpha((1 << n) - 1)
    r = sum(alpha(m) - 1 for m in masks)
    delta = min(map(int.bit_count, masks))
    S = [v for v, m in enumerate(masks) if m.bit_count() == delta]
    T = (1 << n) - 1
    for v in S:
        T &= masks[v] | (1 << v)
    t = n - T.bit_count()
    assert a*t*r >= n*(a-1)**2, (n, a, r, t, list(g.edges()))
    assert a <= 1 + -(-t*r // n)
    if n == 1:
        return a, False
    assert r >= a-1
    blocks = list(nx.biconnected_components(g))
    occurrence = {v: sum(v in B for B in blocks) for v in g}
    private_block_graph = all(
        all(g.has_edge(u, v) for u in B for v in B if u != v)
        and any(occurrence[v] == 1 for v in B) for B in blocks)
    assert (r == a-1) == private_block_graph, (n, a, r, blocks)
    sizes = sorted(map(len, blocks))
    expected_eq = (a == 1 or (private_block_graph and len(sizes) == a
                   and all(x == sizes[0]+1 for x in sizes[1:])))
    eq = a*t*r == n*(a-1)**2
    assert eq == expected_eq, (n, a, r, t, blocks)
    return a, eq


def main():
    rng = random.Random(11147)
    total = eq = 0
    for g in nx.graph_atlas_g():
        if len(g) and nx.is_connected(g):
            _, e = check(g); total += 1; eq += e
    print('atlas connected:', total, 'equality excluding singleton:', eq)
    random_total = random_eq = 0
    for n in range(3, 17):
        for _ in range(130):
            g = nx.gnp_random_graph(n, rng.random(), seed=rng.randrange(2**32))
            if nx.is_connected(g):
                _, e = check(g); random_total += 1; random_eq += e
    print('seeded connected random:', random_total, 'equality:', random_eq)
    block_total = block_eq = 0
    for a in range(2, 8):
        for d in range(2, 5):
            for _ in range(4):
                g = nx.complete_graph(d)
                for i in range(a-1):
                    blocks = list(nx.biconnected_components(g))
                    occur = {v: sum(v in B for B in blocks) for v in g}
                    eligible = [v for v in g if occur[v] > 1 or any(
                        v in B and sum(occur[w] == 1 for w in B) >= 2 for B in blocks)]
                    v = rng.choice(eligible)
                    new = list(range(len(g), len(g)+d))
                    g.add_nodes_from(new)
                    for u in [v]+new:
                        for w in [v]+new:
                            if u < w: g.add_edge(u,w)
                _, e = check(g); assert e
                block_total += 1; block_eq += e
    print('sharp constructions:', block_total, 'equality:', block_eq)
    arithmetic = 0
    for a in range(2, 101):
        for n in range(a+2, 201):
            for d in range(2, n-a+2):
                r = max(a, a*d-n)
                assert a*r*(n-d) >= n*(a-1)**2
                arithmetic += 1
    print('integer high-excess range:', arithmetic, 'PASS')


if __name__ == '__main__':
    main()
