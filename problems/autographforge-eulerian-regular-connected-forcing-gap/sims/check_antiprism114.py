"""Independent graph construction and certificates (requires NetworkX)."""
import itertools
import networkx as nx


def graph(L):
    n = 2*L
    G = nx.Graph()
    G.add_nodes_from(range(n+12))
    for i in range(n):
        for d in (1, 2):
            G.add_edge(i, (i+d) % n)
    for i, t in enumerate((0,L)):
        base = n+6*i
        for a,b in itertools.combinations(range(6),2):
            if a//2 != b//2:
                G.add_edge(base+a,base+b)
        G.remove_edge(t,t+1)
        G.remove_edge(base,base+2)
        G.add_edge(t,base)
        G.add_edge(t+1,base+2)
    return G


def check(L):
    n=2*L
    G=graph(L)
    assert nx.is_connected(G) and nx.is_eulerian(G)
    assert all(d==4 for _,d in G.degree())
    assert nx.check_planarity(G)[0]
    assert all(not G.has_edge(a,b) or not G.has_edge(b,c) or not G.has_edge(c,a)
               for u in G for a,b,c in itertools.combinations(G[u],3))
    assert nx.node_connectivity(G)==2
    for a,b in ((n+4,n+5),(n+10,n+11)):
        assert set(G[a])==set(G[b])
    S={0,1,2,3,n+3,n+4,n+6,n+9,n+10}
    assert len(S)==9 and all(set(G[u])&S for u in S)
    B=set(S)
    steps = ([(j-2,j) for j in range(4,L+2)] +
             [(n+6,n+11),(n+9,n+7),(n+7,n+8)] +
             [(j-2,j) for j in range(L+2,n)] +
             [(0,n),(1,n+2),(n,n+5),(n+3,n+1)])
    for u,j in steps:
        assert u in B and set(G[u])-B=={j}
        B.add(j)
    assert len(B)==n+12
    D=min(nx.shortest_path_length(G,a,b) for a in (n+4,n+5) for b in (n+10,n+11))
    assert D>= (L+1)//2
    if L>=32:
        assert D+1>2*len(S)-2
        assert 4*(D+1)>5*len(S)-2
    return n+12,D+1

if __name__=='__main__':
    for L in (4,5,8,16,32,63,64,65,100,200):
        print(L,check(L))
