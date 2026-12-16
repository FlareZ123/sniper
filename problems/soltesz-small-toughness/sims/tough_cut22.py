"""Exact finite diagnostics for the cut-localization and degree-core results.

Requires NetworkX (graph atlas). All tests use integer component counts and
Fraction, with no numerical optimization. Finite tests are not the theorem.
"""
from fractions import Fraction
from itertools import combinations
import networkx as nx


def audit(g, reciprocals=(2, 3, 4)):
    n = len(g)
    adj = [0] * n
    edges = list(g.edges())
    for u, v in edges:
        adj[u] |= 1 << v
        adj[v] |= 1 << u
    full = (1 << n) - 1

    def parts(mask, missing=None):
        a = adj
        if missing is not None:
            u, v = missing
            a = adj.copy()
            a[u] ^= 1 << v
            a[v] ^= 1 << u
        out = []
        while mask:
            frontier = mask & -mask
            mask ^= frontier
            seen = 0
            while frontier:
                bit = frontier & -frontier
                frontier ^= bit
                seen |= bit
                new = a[bit.bit_length() - 1] & mask
                mask ^= new
                frontier |= new
            out.append(seen)
        return out

    cs = [len(parts(full ^ s)) for s in range(full + 1)]
    assert cs[0] == 1
    ratios = [Fraction(s.bit_count(), c) for s, c in enumerate(cs) if c > 1]
    tau = min(ratios, default=Fraction(n))
    deleted = {e: [len(parts(full ^ s, e)) for s in range(full + 1)] for e in edges}
    loc = disjoint = degree = 0
    if tau <= 1:
        tights = [s for s, c in enumerate(cs) if s and tau * c == s.bit_count()]
        for (u, v), ce in deleted.items():
            uv = (1 << u) | (1 << v)
            if ce[0] != 1:
                assert not any((s & uv) == uv for s in tights)
                continue
            for t in range(1, full + 1):
                if (t & uv) or tau * ce[t] <= t.bit_count():
                    continue
                for x in range(1, full + 1):
                    if not (x & t) and len(parts(x)) == 1:
                        assert sum(bool(c & t) for c in parts(full ^ x)) == 1
                        loc += 1
                for s in tights:
                    if not (s & t) and (s & uv) == uv:
                        raise AssertionError((g, s, t, u, v))
                disjoint += sum(not (s & t) for s in tights)
    if min(dict(g.degree()).values()) >= 2:
        for k in reciprocals:
            if tau < Fraction(1, k):
                continue
            high = sum(1 << v for v in range(n) if adj[v].bit_count() >= k + 2)
            aug = all(cs[s] + sum((s >> u) & (s >> v) & 1 for u, v in edges) <= k*s.bit_count()
                      for s in range(1, full+1) if not (s & ~high))
            if aug or high.bit_count() <= 2:
                assert any(ce[0] == 1 and all(c <= k*s.bit_count() for s,c in enumerate(ce) if s)
                           for ce in deleted.values())
                degree += 1
    return loc, disjoint, degree


def overlap_example(k):
    """Leafless 1/k-tough graph with an edge internal to a tight S and
    critical at overlapping tight T. Not minimally tough."""
    g = nx.complete_graph(3)  # hub triangle, u=0,v=1,x=2
    for h in range(3):
        for _ in range(k):
            g.add_edge(h, len(g))
    for _ in range(k-1):
        m = len(g)
        g.add_edge(m, m+1)
    w = len(g)
    g.add_edges_from((w, j) for j in range(w))
    return g, {w, 0, 1}, {w, 2}


def main():
    counts = [0, 0, 0]
    graphs = 0
    for g in nx.graph_atlas_g():
        if len(g) < 3 or not nx.is_connected(g):
            continue
        graphs += 1
        counts = [a+b for a,b in zip(counts, audit(g))]
    for k in (2, 3):
        g, s, t = overlap_example(k)
        assert min(dict(g.degree()).values()) == 2
        for mask in range(1, 1 << len(g)):
            cut = {j for j in g if mask >> j & 1}
            assert nx.number_connected_components(g.subgraph(set(g)-cut)) <= k*len(cut)
        assert nx.number_connected_components(g.subgraph(set(g)-s)) == k*len(s)
        assert nx.number_connected_components(g.subgraph(set(g)-t)) == k*len(t)
        g.remove_edge(0, 1)
        assert nx.number_connected_components(g.subgraph(set(g)-t)) == k*len(t)+1
    print('atlas connected graphs:', graphs)
    print('localization instances, disjoint tight/witness pairs, degree-core instances:', *counts)
    print('overlap counterexamples k=2,3: PASS all cuts; both are leafless, nonminimal')


if __name__ == '__main__':
    main()
