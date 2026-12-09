"""Deterministic regression for the dominating ZIr construction.
Requires networkx for its graph atlas and random graph generator.
"""
import networkx as nx
import random


def construct(G):
    S, private = set(), {}
    for C in nx.connected_components(G):
        H = G.subgraph(C)
        if len(C) <= 2:
            x = min(C)
            S.add(x)
            private[x] = set(C)
            continue
        L = {v for v in C if H.degree(v) == 1}
        A = {next(iter(H[v])) for v in L}
        B = C - L - A - {w for a in A for w in H[a]}
        I = set()
        for v in sorted(B):
            if not (I & set(H[v])):
                I.add(v)
        R = A | I
        S |= R
        for x in R:
            X = (C - L - R) | {x}
            F = set(X)
            for a in A:
                leaves = L & set(H[a])
                if a in X:
                    F |= leaves
                elif len(set(H[a]) & X) == 1:
                    F.add(min(leaves))
            private[x] = F
    return S, private


def check(G):
    S, P = construct(G)
    assert all(v in S or S & set(G[v]) for v in G)
    assert set(P) == S
    for x, F in P.items():
        assert F & S == {x}
        assert all(len(F & set(G[v])) != 1 for v in set(G)-F)
    return len(S)


if __name__ == '__main__':
    atlas = nx.graph_atlas_g()
    count = sum(check(G) for G in atlas)
    rng = random.Random(20261202)
    more = [nx.gnp_random_graph(rng.randint(8, 160), rng.choice([.005, .02, .05, .1, .2, .5]), seed=rng) for _ in range(500)]
    count2 = sum(check(G) for G in more)
    print(f'PASS: {len(atlas)} atlas graphs, {len(more)} random graphs, {count+count2} explicit private forts')
