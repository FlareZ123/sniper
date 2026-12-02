"""Finite diagnostics for the diameter-four dominating-support theorem."""
from collections import Counter
from itertools import combinations
from random import Random
import networkx as nx


def distances(B):
    return dict(nx.all_pairs_shortest_path_length(B))


def wd(D, w):
    return sum(w[x]*w[y]*D[x][y] for x,y in combinations(w,2))


def trial(B, D, S, U, w, counts):
    n = sum(w.values())
    s, u = len(S), len(U)
    if max(D[x][y]+(x in S)+(y in S) for x,y in combinations(B,2)) != 4:
        return
    W = wd(D,w)
    delta = n*(n-1)+len(B)*(n-1)-W
    ess = sum(w[x]*w[y] for x,y in B.edges if x in S and y in S)
    esu = sum(w[x]*w[y] for x,y in B.edges if (x in S) != (y in S))
    cc = sum(w[x] for x in S for y in U if D[x][y] <= 2)
    bare_deficit = sum(4-D[x][y] for x,y in combinations(U,2))
    sq = sum(w[x]**2 for x in S)
    assert delta == n*(s-1)-s+sq+u+bare_deficit+ess+esu+cc
    assert ess+esu+cc >= 4*(n-u)-4*s
    low = sum(w[x] <= 3 for x in S)
    assert ess+esu+cc >= 4*(n-u)-8*low
    counts['deficit_and_charge_identities'] += 1
    if not S or not U or not all(any(B.has_edge(x,y) for y in S) for x in U):
        return
    for a in U:
        for s0 in set(B[a]) & S:
            assign = {x:s0 if B.has_edge(x,s0) else min(set(B[x])&S) for x in U-{a}}
            C = nx.Graph()
            C.add_nodes_from(B)
            C.add_edges_from((a,x) for x in S)
            C.add_edges_from((x,y) for x,y in assign.items())
            E = distances(C)
            assert nx.is_tree(C)
            assert max(E[x][y]+(x in S)+(y in S) for x,y in combinations(B,2)) <= 4
            assert wd(E,w) >= W
            for x,y in combinations(set(B)-{a},2):
                assert E[x][y] >= D[x][y]
            used=set()
            witness={}
            for x in S:
                if D[a][x] <= 1:
                    continue
                z=s0 if B.has_edge(x,s0) else min(set(B[x]) & set(B[s0]))
                assert z != a
                if z in U:
                    assert assign[z] == s0
                pair=frozenset((x,z))
                assert pair not in used
                used.add(pair)
                assert w[x]*w[z]*(E[x][z]-D[x][z]) >= w[x]*(D[a][x]-1)
                witness[x]=z
            for x in U-{a}:
                if D[a][x] <= 2:
                    continue
                z=witness[assign[x]]
                pair=frozenset((x,z))
                assert pair not in used
                used.add(pair)
                assert w[z]*(E[x][z]-D[x][z]) >= D[a][x]-2
            counts['dominating_support_replacements']+=1
            counts['strict_gain'] += wd(E,w) > W
            counts['diameter_shortfall'] += max(E[x][y]+(x in S)+(y in S) for x,y in combinations(B,2)) < 4


def main():
    rng=Random(20261202)
    counts=Counter()
    for B in nx.graph_atlas_g():
        if len(B)<3 or not nx.is_biconnected(B) or nx.diameter(B)>4:
            continue
        D=distances(B)
        V=set(B)
        for bits in rng.sample(range(1<<len(B)), min(12,1<<len(B))):
            S={x for x in B if bits & (1<<x)}
            U=V-S
            if max(D[x][y]+(x in S)+(y in S) for x,y in combinations(B,2)) != 4:
                continue
            for _ in range(1):
                w={x:rng.randint(2,15) if x in S else 1 for x in B}
                trial(B,D,S,U,w,counts)
    print(dict(counts))


if __name__=='__main__':
    main()
