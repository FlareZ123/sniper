import networkx as nx
from collections import Counter

def paths(G,x,r):
    def go(p):
        if len(p)==r+1:
            yield p; return
        for y in G[p[-1]]:
            if y not in p: yield from go(p+(y,))
    return list(go((x,)))

ng=nh=ne=nxp=nev=0
for G in nx.graph_atlas_g():
    if not G or not nx.is_connected(G): continue
    ng+=1
    dist=dict(nx.all_pairs_shortest_path_length(G))
    for r in range(2,5):
        mu=max([1]+[n for x in G for n in Counter(p[-1] for p in paths(G,x,r)).values()])
        layers={x:{y for y in G if dist[x][y]==r-1} for x in G}
        T={frozenset((u,v)):sum(u in L and v in L for L in layers.values()) for u,v in G.edges}
        assert sum(T.values())==sum(G.subgraph(L).number_of_edges() for L in layers.values())
        for x,L in layers.items():
            for y in L:
                assert len(set(G[y])&L)<=mu
                nh+=1
        for u,v in G.edges:
            common={p for p in G if dist[u][p]==dist[v][p]==r-1}
            assert len(common)==T[frozenset((u,v))]
            exceptions=set().union(*(set(G[p]) for p in common))
            assert len(exceptions)<=max(dict(G.degree()).values())*len(common)
            for z in G:
                if dist[u][z]==dist[v][z]==r and z not in exceptions:
                    P={p for p in G[z] if dist[u][p]==r-1}
                    Q={q for q in G[z] if dist[v][q]==r-1}
                    assert P and Q and P.isdisjoint(Q)
                    nxp+=1
            ne+=1
        short_even=any(p[-1] in G[x] for t in range(2,r+1) for x in G for p in paths(G,x,2*t-1))
        if not short_even:
            b=[0,1,1,2]
            for t in range(4,r+1): b.append((t-1)*sum(b[i]*b[t-i] for i in range(1,t)))
            assert mu<=b[r]
            nev+=1
print(dict(connected_atlas=ng,horizontal_vertices=nh,edge_roots=ne,distinct_predecessor_cases=nxp,even_girth_cases=nev))
