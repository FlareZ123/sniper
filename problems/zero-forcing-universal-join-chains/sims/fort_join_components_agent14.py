#!/usr/bin/env python3
"""Independent exact fort enumeration and component-factor check; Python 3 + NetworkX."""
from collections import Counter
from itertools import product
import networkx as nx


def data(G):
    n = len(G)
    allv = (1 << n) - 1
    nb = [sum(1 << j for j in G[i]) for i in range(n)]
    bad = [False] * (1 << n)
    for w in range(1, 1 << n):
        if all((nb[i] & w).bit_count() != 1 for i in range(n) if not (w >> i & 1)):
            bad[w] = True
    # Upward closure of forts: a white set permits forcing iff it contains no fort.
    for i in range(n):
        b = 1 << i
        for w in range(1 << n):
            if w & b:
                bad[w] |= bad[w ^ b]
    force = [not bad[allv ^ s] for s in range(1 << n)]
    sat = [force[s] and any(s >> i & 1 and nb[i] & ~s == 0 for i in range(n))
           for s in range(1 << n)]
    def mins(ok):
        return Counter(s.bit_count() for s in range(1 << n) if ok[s] and
                       all(not ok[s ^ (1 << i)] for i in range(n) if s >> i & 1))
    return mins(force), mins(sat)


def mul(A, B):
    C = Counter()
    for a, x in A.items():
        for b, y in B.items():
            C[a + b] += x * y
    return C


def shift(A, k, c=1):
    return Counter({j+k: c*v for j,v in A.items()})


def predicted(H, t):
    r = len(list(nx.isolates(H)))
    parts = [data(nx.convert_node_labels_to_integers(H.subgraph(C)))
             for C in nx.connected_components(H) if len(C) >= 2]
    M = Counter({0:1})
    for Mi, Bi in parts:
        assert min(Bi) == min(Mi) + 1
        M = mul(M, Mi)
    B = Counter()
    for i, (_, Bi) in enumerate(parts):
        term = Bi
        for j, (Mj, _) in enumerate(parts):
            if i != j:
                term = mul(term, Mj)
        B.update(term)
    if r >= 2:
        return shift(M, t+r-2, r*t)
    if r == 1:
        return shift(M, t, t+1) + shift(B, t-1, t)
    if len(H):
        return shift(M, t) + shift(B, t-1, t)
    return Counter({max(1,t-1): t})


def blow(H, mult, typ):
    G = nx.Graph()
    blocks = []
    for i, r in enumerate(mult):
        a = list(range(len(G), len(G)+r))
        G.add_nodes_from(a)
        blocks.append(a)
        if typ[i]:
            G.add_edges_from((u,v) for u in a for v in a if u<v)
    for i,j in H.edges():
        G.add_edges_from(product(blocks[i],blocks[j]))
    return G, blocks


def main():
    graphs = [G for G in nx.graph_atlas_g() if 1 <= len(G) <= 6]
    nj = nmin = 0
    for H in graphs:
        for t in (1,2,3):
            J = nx.complete_graph(len(H)+t)
            J.remove_edges_from((i,j) for i in H for j in H if i<j and not H.has_edge(i,j))
            direct, _ = data(J)
            assert direct == predicted(H,t), (H.edges(),t,direct,predicted(H,t))
            nj += 1
            nmin += sum(direct.values())
    print('component formula:',len(graphs),'bases;',nj,'joins;',nmin,'minimal sets PASS')
    # Compare every profile in every graph through order 3, both twin types,
    # independently enumerate the true minimal sets using fort upsets.
    tests = 0
    for H in [G for G in nx.graph_atlas_g() if 1<=len(G)<=3]:
        q = len(H)
        for typ in product((False,True),repeat=q):
            base,_ = blow(H,[2]*q,typ)
            G,_ = blow(H,[3]*q,typ)
            # Exact profile supports, not counts (orbit multiplicities vary).
            assert set(data(G)[0]) == {k+q for k in data(base)[0]}
            tests += 1
    print('simultaneous twin spectrum:',tests,'mixed-type comparisons PASS')


if __name__ == '__main__':
    main()
