"""All connected graph-atlas graph/k/r maxima, r>=2, k=1..6."""
import itertools as it,networkx as nx
count=0
for g in nx.graph_atlas_g():
    n=len(g)
    if n<3 or not nx.is_connected(g):continue
    D=dict(nx.all_pairs_shortest_path_length(g));V=list(g)
    maxima={r:max(sum(D[a][b] for a,b in it.combinations(T,2)) for T in it.combinations(V,r)) for r in range(2,n+1)}
    for k in range(1,7):
        rho=max(r for r in range(1,n+1) if any(all(D[a][b]>k for a,b in it.combinations(T,2)) for T in it.combinations(V,r)))
        for r,S in maxima.items():
            assert S<=(r*r//4)*(k+1)*(rho-1)+(r*(r-1)//2)*k,(g,k,r,S,rho)
            count+=1
print("parameter checks:",count)
