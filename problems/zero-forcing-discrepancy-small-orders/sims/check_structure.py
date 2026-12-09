import networkx as nx
from itertools import combinations

def force(A,W):
    while W:
        hit=0
        for i,a in enumerate(A):
            if W>>i&1: continue
            b=a&W
            if b and not b&(b-1): hit|=b
        if not hit:return False
        W&=~hit
    return True

def special(H):
    n=len(H)
    if H.number_of_edges()==n*(n-1)//2:return True
    if not nx.is_bipartite(H):return False
    if n==1:return True
    a,b=nx.bipartite.sets(H)
    return H.number_of_edges()==len(a)*len(b)

def bipartite_nontrivial(H):
    if len(H)<3 or not nx.is_bipartite(H):return False
    a,b=nx.bipartite.sets(H)
    return H.number_of_edges()==len(a)*len(b)

def double_star(H):
    hubs=[i for i in H if H.degree(i)>1]
    return len(hubs)==2 and H.has_edge(*hubs) and H.number_of_edges()==len(H)-1

def rule(G):
    H=nx.complement(G);C=[H.subgraph(c) for c in nx.connected_components(H)]
    return (any(double_star(c) or bipartite_nontrivial(c) for c in C) or any(special(a) and special(b) and max(len(a),len(b))>=2 for a,b in combinations(C,2)))

if __name__=='__main__':
    cases=pairs=0
    for G in nx.graph_atlas_g():
        n=len(G)
        if n<2 or not nx.is_connected(G):continue
        A=[sum(1<<j for j in G[i]) for i in range(n)]
        masks=[(1<<i)|(1<<j) for i,j in combinations(range(n),2)]
        actual=any(force(A,W) and all(not force(A,W|1<<i) for i in range(n) if not W>>i&1) for W in masks)
        assert actual==rule(G),(G.edges(),actual,rule(G))
        cases+=1;pairs+=len(masks)
    print('connected atlas graphs',cases,'pair candidates',pairs,'PASS')
