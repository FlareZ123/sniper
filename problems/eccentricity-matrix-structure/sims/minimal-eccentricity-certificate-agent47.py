import networkx as nx
from itertools import combinations
import random

def verify(G,check_helly=False):
    ds=dict(nx.all_pairs_shortest_path_length(G))
    e={x:max(ds[x].values()) for x in G}
    r=min(e.values()); D=max(e.values())
    M={x for x in G if all(e[x]<=e[y] for y in G[x])}
    eps={x:min(e[s]+ds[s][x] for s in M) for x in G}
    assert eps==e
    H=nx.Graph(); H.add_nodes_from(G)
    H.add_edges_from((x,y) for x,y in combinations(G,2) if ds[x][y]==min(e[x],e[y]))
    Q=nx.Graph(); Q.add_nodes_from(M)
    tight={}
    for x in G:
        A={s for s in M if e[s]+ds[s][x]==e[x]}
        tight[x]=A
        U=A|{s for s in M if ds[s][x]==e[s]}
        u=next(iter(U));Q.add_edges_from((u,v) for v in U if v!=u)
    qcomp={s:i for i,S in enumerate(nx.connected_components(Q)) for s in S}
    pred={x:qcomp[next(iter(tight[x]))] for x in G}
    assert all(len({qcomp[s] for s in A})==1 for A in tight.values())
    comps={frozenset(c) for c in nx.connected_components(H)}
    out={frozenset(x for x in G if pred[x]==i) for i in set(pred.values())}
    assert comps==out
    if D>=2*r-1 and all(e[s]==r for s in M):
        assert len(comps)==1 and nx.diameter(H)<= (6 if D==2*r else 7)
    helly=False
    if check_helly:
        balls=list({frozenset(y for y in G if ds[x][y]<=R) for x in G for R in range(e[x]+1)})
        I=nx.Graph();I.add_nodes_from(range(len(balls)));I.add_edges_from((i,j) for i,j in combinations(range(len(balls)),2) if balls[i]&balls[j])
        helly=all(set.intersection(*(set(balls[i]) for i in c)) for c in nx.find_cliques(I))
        if helly:
            assert r==(D+1)//2 and all(e[s]==r for s in M) and len(comps)==1
    return helly, M, comps, e

if __name__=='__main__':
    a=h=0
    for G in nx.graph_atlas_g():
        if len(G)>1 and nx.is_connected(G):
            helly,*_=verify(G,True);a+=1;h+=helly
    rng=random.Random(471201);b=0
    for _ in range(2000):
        n=rng.randrange(2,31);p=rng.uniform(0.06,0.7)
        G=nx.gnp_random_graph(n,p,seed=rng.randrange(1<<32))
        for c in list(nx.connected_components(G))[1:]: G.add_edge(0,next(iter(c)))
        verify(G);b+=1
    E=[(0,3),(0,10),(0,15),(10,8),(10,13),(15,16),(7,4),(7,9),(7,12),(4,13),(9,8),(9,16)]
    G=nx.Graph(E);_,M,C,e=verify(G)
    assert min(e.values())==3 and max(e.values())==6 and C=={frozenset({13,16}),frozenset(set(G)-{13,16})}
    print('atlas',a,'Helly',h,'random',b,'counterexample minima',sorted(M),'ecc',sorted(e.items()),'components',sorted(map(sorted,C)))
