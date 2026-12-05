"""Finite diagnostics for the weighted clique-tree contraction (no proof premise)."""
from functools import lru_cache
from fractions import Fraction
import random
import networkx as nx

Z = [Fraction(3, 2), Fraction(2), Fraction(3), Fraction(10)]


def weights(g):
    sizes = [len(c) for c in nx.find_cliques(g)]
    return [sum(z**s for s in sizes) for z in Z]


def check(g):
    assert nx.is_chordal(g) and nx.is_connected(g)
    if g.number_of_edges() == len(g)*(len(g)-1)//2:
        return 0
    W = weights(g)
    beta = [(2*z-1)/(3*z-2) for z in Z]
    valid = [False]*len(Z)
    checked = 0
    for v in g:
        layer = {}
        for u, d in nx.single_source_shortest_path_length(g, v).items():
            if d:
                layer.setdefault(d, []).append(u)
        passroot = [True]*len(Z)
        for L in layer.values():
            for C in nx.connected_components(g.subgraph(L)):
                h = g.subgraph(C)
                if h.number_of_edges() == len(h)*(len(h)-1)//2:
                    continue
                checked += 1
                for i, w in enumerate(weights(h)):
                    passroot[i] &= w <= beta[i]*W[i]/Z[i]
        valid = [a or b for a,b in zip(valid,passroot)]
    assert all(valid), (g.edges(), valid)
    return checked


def random_chordal(n, rng):
    g = nx.Graph()
    g.add_node(0)
    for i in range(1,n):
        c = rng.choice(list(nx.find_cliques(g)))
        neighbors = rng.sample(c, rng.randint(1,len(c)))
        g.add_edges_from((i,j) for j in neighbors)
    return g


if __name__ == '__main__':
    atlas = [g for g in nx.graph_atlas_g() if len(g) and nx.is_connected(g) and nx.is_chordal(g)]
    rng = random.Random(20261205)
    samples = [random_chordal(n,rng) for n in range(8,21) for _ in range(25)]
    tested = sum(check(g) for g in atlas+samples)
    print(f'PASS: {len(atlas)} connected chordal atlas graphs, {len(samples)} seeded chordal graphs; {tested} noncomplete layer components, four exact rational weights')
