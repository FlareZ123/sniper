import networkx as nx
from itertools import combinations

def data(G):
    n=len(G)
    if n==2:return 4
    g=n; b=0
    for k in range(1,n+1):
        for S in combinations(G,k):
            H=G.subgraph(S)
            if k<g and nx.is_connected(H) and all(v in S or any(u in G[v] for u in S) for v in G):g=k
            if k>b and nx.is_bipartite(H):b=k
    return n-g+b

def check(G):
    n=len(G); d=dict(nx.all_pairs_shortest_path_length(G)); R=min(max(x.values()) for x in d.values()); Lb=data(G)
    assert n>=2*R
    for p in range(1,R+3):
        Delta=max(sum(0<t<=p for t in x.values()) for x in d.values())
        base=2+2*max(0,R-p)+(n==2*R and R<=p)
        assert Lb-Delta>=base, (n,R,p,Lb,Delta,base)

atlas=[G for G in nx.graph_atlas_g() if len(G)>=2 and nx.is_connected(G)]
for G in atlas:check(G)
w=0
for R in range(1,5):
    for n in range(2*R,min(11,2*R+4)):
        for cycle in [False,True]:
            k=2*R+int(cycle)
            if n<k:continue
            G=nx.cycle_graph(k) if cycle else nx.path_graph(k)
            v=R-1
            for u in range(k,n):G.add_edges_from((u,t) for t in [v,*list(G[v])])
            d=dict(nx.all_pairs_shortest_path_length(G)); Lb=data(G)
            assert min(max(x.values()) for x in d.values())==R
            for p in range(1,R+3):
                if cycle or p<R or n==2*R:
                    Delta=max(sum(0<t<=p for t in x.values()) for x in d.values())
                    assert Lb-Delta==2+2*max(0,R-p)+(n==2*R and R<=p),(R,n,cycle,p,Lb,Delta)
                    w+=1
print(f'PASS: {len(atlas)} connected atlas graphs; {w} exact witness/power cases')
