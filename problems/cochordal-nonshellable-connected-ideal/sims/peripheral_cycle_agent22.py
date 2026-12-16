"""Finite diagnostics for the largest-exterior induced-cycle lemma (not proof).
Python 3, networkx >=3.2. Run: python peripheral_cycle_agent22.py
"""
from collections import Counter
from itertools import combinations
import random
import networkx as nx


def attachments(g, comp, cyc):
    return {v for u in comp for v in g[u] if v in cyc}


def components(g, cyc):
    return list(nx.connected_components(g.subgraph(set(g) - set(cyc))))


def good(g, cyc, comp):
    cut = set(nx.articulation_points(g.subgraph(comp)))
    return [u for u in comp if u not in cut and
            (not (nb := set(g[u]) & set(cyc)) or
             len(nb) == 1 and g.degree(next(iter(nb))) == 4)]


def check(g, counts):
    assert nx.is_biconnected(g) and max(dict(g.degree()).values()) <= 4
    cycles = list(nx.chordless_cycles(g))
    assert min(map(len, cycles)) >= 7
    if len(cycles) == 1:
        counts['cycles'] += 1
        return
    pairs = [(c, components(g, c)) for c in cycles]
    m = max(max(map(len, hs), default=0) for c, hs in pairs)
    assert m >= 3
    counts['graphs'] += 1
    for c, hs in pairs:
        if max(map(len, hs), default=0) != m:
            continue
        counts['maximizers'] += 1
        if len(hs) == 1:
            counts['connected_exterior'] += 1
            continue
        assert len(hs) == 2
        a, b = sorted(hs, key=len, reverse=True)
        roots = attachments(g, a, set(c))
        assert len(roots) == 2 and attachments(g, b, set(c)) == roots
        assert all(g.degree(v) == 4 for v in roots)
        if len(b) == 1:
            counts['singleton_switch'] += 1
            # Both root-root cycle arcs are induced, and can be joined to b.
            x, y = sorted(c.index(v) for v in roots)
            arcs = [c[x:y+1], c[y:] + c[:x+1]]
            c = arcs[0] + list(b)
            assert len(c) >= 7 and all(g.subgraph(c).degree(v) == 2 for v in c)
            hs = components(g, c)
            assert len(hs) == 2 and all(len(h) >= 2 for h in hs)
        assert all(len(set(g[u]) & set(c)) <= 1 for h in hs for u in h)
        assert all(len(h) >= 2 for h in hs)
        assert any(good(g, c, h) for h in hs)
        counts['pivot'] += 1


def subdivided(edges, lengths):
    g = nx.Graph()
    v = 1 + max(max(e) for e in edges)
    for (x,y), k in zip(edges, lengths):
        p = [x] + list(range(v,v+k-1)) + [y]
        v += k-1
        nx.add_path(g,p)
    return g


def main():
    counts = Counter()
    # All four-branch subdivisions in this finite length range with girth >=7.
    for lengths in __import__('itertools').combinations_with_replacement(range(1,9),4):
        if lengths[0]+lengths[1] >= 7:
            check(subdivided([(0,1)]*4,lengths), counts)
    rng = random.Random(20261204)
    for n in range(3,10):
        for trial in range(150):
            # Start with a cycle, add a random admissible set of chords.
            h = nx.cycle_graph(n)
            extra = [(u,v) for u,v in combinations(range(n),2) if not h.has_edge(u,v)]
            rng.shuffle(extra)
            for u,v in extra:
                if h.degree(u)<4 and h.degree(v)<4 and rng.random()<0.45:
                    h.add_edge(u,v)
            edges = list(h.edges())
            lengths = [rng.randrange(2,5) for _ in edges]
            g = subdivided(edges,lengths)
            if min(map(len,nx.cycle_basis(g))) < 7 or any(len(c)<7 for c in nx.chordless_cycles(g)):
                continue
            check(g, counts)
    print(dict(sorted(counts.items())))
    assert counts['singleton_switch'] and counts['pivot'] and counts['connected_exterior']
    print('PASS: all tested maximizers satisfy the analytic dichotomy')

if __name__ == '__main__':
    main()
