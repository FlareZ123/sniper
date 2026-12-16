"""Exact finite diagnostic of the truncated-resolvent switch lemma.
Run with Python 3, networkx>=3 and numpy. Not a proof dependency.
"""
import itertools
import networkx as nx
import numpy as np

FIXTURES = [
    (10, ((0, 9), (0, 2), (0, 8), (1, 2), (1, 6), (1, 3), (2, 5), (3, 7), (3, 6), (4, 9), (4, 5), (4, 8), (5, 9), (6, 7), (7, 8))),
    (16, ((0, 14), (0, 9), (0, 13), (1, 15), (1, 8), (1, 12), (2, 4), (2, 10), (2, 9), (3, 5), (3, 11), (3, 8), (4, 7), (4, 10), (5, 6), (5, 11), (6, 15), (6, 11), (7, 14), (7, 10), (8, 12), (9, 13), (12, 14), (13, 15))),
    (12, ((0, 3), (0, 2), (0, 5), (1, 5), (1, 11), (1, 8), (2, 4), (2, 7), (3, 9), (3, 11), (4, 6), (4, 7), (5, 6), (6, 7), (8, 10), (8, 9), (9, 10), (10, 11))),
    (12, ((0, 10), (0, 9), (0, 8), (1, 2), (1, 6), (1, 9), (2, 7), (2, 6), (3, 7), (3, 10), (3, 5), (4, 5), (4, 8), (4, 11), (5, 11), (6, 11), (7, 9), (8, 10))),
    (12, ((0, 4), (0, 10), (0, 8), (1, 4), (1, 6), (1, 3), (2, 9), (2, 5), (2, 11), (3, 7), (3, 11), (4, 9), (5, 7), (5, 9), (6, 8), (6, 10), (7, 11), (8, 10))),
    (12, ((0, 10), (0, 6), (0, 11), (1, 2), (1, 3), (1, 9), (2, 4), (2, 9), (3, 7), (3, 5), (4, 6), (4, 7), (5, 8), (5, 9), (6, 7), (8, 10), (8, 11), (10, 11))),
    (12, ((0, 6), (0, 5), (0, 8), (1, 2), (1, 11), (1, 3), (2, 10), (2, 9), (3, 4), (3, 10), (4, 10), (4, 9), (5, 11), (5, 6), (6, 8), (7, 9), (7, 11), (7, 8))),
    (12, ((0, 10), (0, 6), (0, 5), (1, 11), (1, 8), (1, 10), (2, 7), (2, 3), (2, 9), (3, 4), (3, 7), (4, 6), (4, 5), (5, 7), (6, 9), (8, 9), (8, 11), (10, 11))),
    (10, ((0, 2), (0, 5), (0, 4), (0, 3), (1, 3), (1, 2), (1, 5), (1, 8), (2, 8), (2, 6), (3, 9), (3, 5), (4, 9), (4, 6), (4, 7), (5, 9), (6, 8), (6, 7), (7, 9), (7, 8))),
    (10, ((0, 2), (0, 5), (0, 9), (0, 6), (1, 3), (1, 8), (1, 4), (1, 7), (2, 3), (2, 9), (2, 6), (3, 7), (3, 5), (4, 9), (4, 5), (4, 7), (5, 8), (6, 8), (6, 9), (7, 8))),
    (10, ((0, 8), (0, 4), (0, 3), (0, 6), (1, 6), (1, 5), (1, 4), (1, 7), (2, 5), (2, 4), (2, 3), (2, 9), (3, 7), (3, 9), (4, 9), (5, 7), (5, 8), (6, 8), (6, 9), (7, 8))),
    (10, ((0, 2), (0, 8), (0, 3), (0, 6), (1, 6), (1, 3), (1, 5), (1, 7), (2, 5), (2, 8), (2, 7), (3, 9), (3, 5), (4, 9), (4, 6), (4, 8), (4, 7), (5, 8), (6, 9), (7, 9))),
    (10, ((0, 2), (0, 5), (0, 4), (0, 6), (1, 6), (1, 9), (1, 8), (1, 7), (2, 4), (2, 7), (2, 3), (3, 4), (3, 9), (3, 8), (4, 6), (5, 7), (5, 9), (5, 8), (6, 7), (8, 9))),
]

def first_nonconstant_moment(G):
    n = len(G)
    A = nx.to_numpy_array(G, nodelist=range(n), dtype=object)
    P = np.eye(n, dtype=object)
    for k in range(1, n):
        Q = P @ A
        if len(set(Q.diagonal())) > 1:
            return k, P, Q
        P = Q
    return None, None, None

def check_switches(G):
    G = nx.convert_node_labels_to_integers(G)
    L, P, Q = first_nonconstant_moment(G)
    if L is None:
        return 0
    count = 0
    for (a,b),(c,d) in itertools.combinations(G.edges(), 2):
        if len({a,b,c,d}) != 4:
            continue
        for inserts in [((a,c),(b,d)), ((a,d),(b,c))]:
            if any(G.has_edge(*e) for e in inserts):
                continue
            H=G.copy()
            H.remove_edges_from([(a,b),(c,d)])
            H.add_edges_from(inserts)
            if not nx.is_isomorphic(G,H):
                continue
            LL, PP, QQ = first_nonconstant_moment(H)
            assert LL==L
            old={a:b,b:a,c:d,d:c}
            new={x:y for e in inserts for x,y in [e,e[::-1]]}
            for v in old:
                assert Q[v,v]-2*P[v,old[v]] == QQ[v,v]-2*PP[v,new[v]], (L,v,list(G.edges()),inserts)
            count+=1
    return count

def main():
    atlas = [G for G in nx.graph_atlas_g() if len(G)>0 and len(set(dict(G.degree()).values()))==1 and G.degree[0]>=3]
    records=[]
    for n, edges in FIXTURES:
        G=nx.Graph()
        G.add_nodes_from(range(n))
        G.add_edges_from(edges)
        assert len(set(dict(G.degree()).values())) == 1
        records.append(G)
    cases=atlas+records
    nonwalk=sum(first_nonconstant_moment(nx.convert_node_labels_to_integers(G))[0] is not None for G in cases)
    count=sum(check_switches(G) for G in cases)
    print(f"PASS: {len(cases)} regular graphs, {nonwalk} non-walk-regular, {count} isomorphic switches, {4*count} exact endpoint identities")

if __name__ == "__main__":
    main()
