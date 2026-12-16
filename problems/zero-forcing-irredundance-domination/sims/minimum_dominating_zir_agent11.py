"""Independent Q7.9 replay and exchange-normalization regression.
Requires NetworkX. Atlas: every graph through order seven, including disconnected.
"""
from itertools import combinations
import random
import networkx as nx


def dominates(G, S):
    return all(v in S or any(w in S for w in G[v]) for v in G)


def closure(G, S):
    B = set(S)
    while True:
        changes = set()
        for v in B:
            W = set(G[v]) - B
            if len(W) == 1:
                changes.update(W)
        if not changes:
            return B
        B.update(changes)


def is_zir(G, S):
    return all(v not in closure(G, S - {v}) for v in S)


def normalize_component(G, D):
    S = set(D)
    assert dominates(G, S)
    if len(G) <= 2:
        return {next(iter(G))}
    leaves = {v for v in G if G.degree(v) == 1}
    A = {next(iter(G[v])) for v in leaves}
    assert not (A & leaves)
    S = (S - leaves) | A
    assert len(S) <= len(D) and dominates(G, S)
    while True:
        bad = next((v for v in sorted(S - A) if len(set(G[v]) - S) < 2), None)
        if bad is None:
            return S
        old = (len(S), G.subgraph(S).number_of_edges())
        if dominates(G, S - {bad}):
            S.remove(bad)
        else:
            W = set(G[bad]) - S
            assert len(W) == 1
            w = next(iter(W))
            assert set(G[w]) & S == {bad} and w not in leaves
            S = (S - {bad}) | {w}
        assert A <= S and not (S & leaves) and dominates(G, S)
        assert (len(S), G.subgraph(S).number_of_edges()) < old


def normalize(G, D):
    return set().union(*(normalize_component(G.subgraph(C), D & C)
                         for C in nx.connected_components(G)))


def main():
    ngraphs = nsets = nminimum = badminimum = 0
    for G in nx.graph_atlas_g():
        ngraphs += 1
        minimum = None
        for k in range(len(G) + 1):
            for T in combinations(G, k):
                D = set(T)
                if not dominates(G, D):
                    continue
                if minimum is None:
                    minimum = k
                if k == minimum:
                    nminimum += 1
                    badminimum += not is_zir(G, D)
                S = normalize(G, D)
                assert len(S) <= k and dominates(G, S) and is_zir(G, S)
                assert k != minimum or len(S) == minimum
                nsets += 1
    rng = random.Random(20261202)
    for i in range(500):
        n = rng.randrange(1, 81)
        G = nx.gnp_random_graph(n, rng.random(), seed=rng.randrange(2**32))
        D = set(G)
        for v in rng.sample(list(G), n):
            if rng.randrange(2) and dominates(G, D - {v}):
                D.remove(v)
        S = normalize(G, D)
        assert len(S) <= len(D) and dominates(G, S) and is_zir(G, S)
    print(f'atlas graphs={ngraphs}, dominating input sets={nsets}, minimum dominating sets={nminimum}, non-ZIr minimum sets={badminimum}, random graphs=500: PASS')


if __name__ == '__main__':
    main()
