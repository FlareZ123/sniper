"""Construct an extremal connected cubic graph of each even order n>=8."""
import networkx as nx


def construct(n):
    assert n >= 8 and n % 2 == 0
    s = 3*n//5
    d = n-s
    r = 3*d-2*s
    D, S = list(range(d)), list(range(d,n))
    S3 = set(S[:r])
    G = nx.Graph()
    G.add_nodes_from(range(n))
    for j in range(d):
        G.add_edge(D[j], S[j])
        G.add_edge(D[(j+1)%d], S[j])
    slots = []
    for x in S:
        slots.extend([x]*((3 if x in S3 else 2)-G.degree(x)))
    assert len(slots) == d
    M = nx.Graph()
    M.add_nodes_from(D, bipartite=0)
    M.add_nodes_from(range(n,n+d), bipartite=1)
    for j, x in enumerate(slots):
        M.add_edges_from((v,n+j) for v in D if not G.has_edge(v,x))
    m = nx.algorithms.bipartite.maximum_matching(M, top_nodes=D)
    assert len(m) == 2*d
    for j,x in enumerate(slots):
        G.add_edge(m[n+j],x)
    S2 = sorted(set(S)-S3)
    G.add_edges_from(zip(S2[::2],S2[1::2]))
    assert nx.is_connected(G) and all(G.degree(v)==3 for v in G)
    assert all(sum(w in D for w in G[v])>=2 for v in S)
    return G, set(S)


if __name__ == '__main__':
    for n in range(8,502,2):
        G,S = construct(n)
        assert len(S)==3*n//5
    print('PASS: all 247 even orders 8 through 500; cubic, connected, and private-fort witnesses by 2-domination')
