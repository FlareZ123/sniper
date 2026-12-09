import networkx as nx
from functools import lru_cache
from itertools import combinations

def params(G):
    n=len(G)
    N=[sum(1<<j for j in G[i]) for i in range(n)]
    C=[N[i]|(1<<i) for i in range(n)]
    @lru_cache(None)
    def dp(s,kind):
        cov=0
        for i in range(n):
            if s>>i&1:
                cov |= C[i] if kind in (0,3) else N[i]
        return max([0]+[1+dp(s|1<<i,kind) for i in range(n)
                       if not(s>>i&1) and (C[i] if kind in (0,2) else N[i])&~cov])
    return tuple(dp(0,i) for i in range(4))

def pred(H):
    d=dict(H.degree()); D=max(d.values())
    edge=any(d[u]>=2 and d[v]>=2 for u,v in H.edges())
    cliques=all(H.subgraph(c).number_of_edges()==len(c)*(len(c)-1)//2
                for c in nx.connected_components(H))
    star_or_tri=all(H.subgraph(c).number_of_edges()==0 or
                    max(d[v] for v in c)==len(c)-1 and
                    (H.subgraph(c).number_of_edges()==len(c)-1 or len(c)==3)
                    for c in nx.connected_components(H))
    tri3=any(d[v]>=3 and any(H.has_edge(a,b) for a,b in combinations(H[v],2))
             for v in H)
    return (1 if D==0 else 3 if edge else 2,
            2 if cliques else 4,
            2 if D==0 else 3 if D==1 else 5 if tri3 else 4,
            1 if D==0 else 2 if star_or_tri else 3)

def subcubic(H):
    d=dict(H.degree()); D=max(d.values())
    if D<=2: return D+2
    for c in nx.connected_components(H):
        X=H.subgraph(c)
        if max(d[v] for v in c)!=3: continue
        tri=any(d[v]==3 and any(H.has_edge(a,b) for a,b in combinations(H[v],2))
                for v in c)
        sq=any(len(set(H[u])&set(H[v]))>=2 for u,v in combinations(c,2))
        if tri or sq and not ((len(c)==5 and nx.is_isomorphic(X,nx.complete_bipartite_graph(2,3)))
                              or (len(c)==6 and nx.is_isomorphic(X,nx.complete_bipartite_graph(3,3)))):
            return 5
    return 4

cnt=[0,0]; dist={}
for H in nx.graph_atlas_g():
    if not len(H): continue
    G=nx.complement(H)
    if min(dict(G.degree()).values())==0: continue
    c4=all(len(set(H[u])&set(H[v]))<=1 for u,v in combinations(H,2))
    D=max(dict(H.degree()).values())
    if not c4 and D>3: continue
    got=params(G)
    if c4:
        assert got==pred(H),(H.edges(),got,pred(H))
        cnt[0]+=1
        dist[got]=dist.get(got,0)+1
    if D<=3:
        assert got[2]==subcubic(H),(H.edges(),got,subcubic(H))
        cnt[1]+=1
print('PASS',cnt,'quadruples',dist)
