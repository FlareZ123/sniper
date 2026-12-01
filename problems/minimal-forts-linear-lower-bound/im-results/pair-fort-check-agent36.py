import networkx as nx
from itertools import combinations

def minforts(G):
    n=len(G);N=[sum(1<<j for j in G[i]) for i in range(n)];fs=[]
    for W in sorted(range(1,1<<n),key=int.bit_count):
        if any(f&W==f for f in fs):continue
        if all((W>>i)&1 or (N[i]&W).bit_count()!=1 for i in range(n)):fs.append(W)
    return fs

def check_equality_structure(G,fs):
    n=len(G);P=[tuple(i for i in range(n) if f>>i&1) for f in fs]
    if any(len(p)!=2 for p in P) or len(set(v for p in P for v in p))!=2*len(P):return False
    R=set(G)-{v for p in P for v in p}
    if len(R)!=len(P):return False
    if any(G.has_edge(u,v) for u,v in combinations([v for p in P for v in p],2)):return False
    H=nx.Graph();H.add_nodes_from(range(len(P)),bipartite=0);H.add_nodes_from([n+r for r in R],bipartite=1)
    for i,(u,v) in enumerate(P):
        if set(G[u])!=set(G[v]):return False
        H.add_edges_from((i,n+r) for r in G[u] if r in R)
    M=nx.algorithms.bipartite.maximum_matching(H,top_nodes=range(len(P)))
    if len(M)!=2*len(P):return False
    D=nx.DiGraph();D.add_nodes_from(range(len(P)))
    for i,(u,v) in enumerate(P):
        for r in G[u]:
            j=M[n+r]
            if i!=j:D.add_edge(i,j)
    return nx.is_directed_acyclic_graph(D)

if __name__=='__main__':
    cnt=eq=0
    for G in nx.graph_atlas_g():
        if not len(G):continue
        fs=minforts(G)
        if all(f.bit_count()<=2 for f in fs):
            cnt+=1;assert len(G)<=3*len(fs)
            if len(G)==3*len(fs):
                eq+=1;assert check_equality_structure(G,fs)
    print('pair-only atlas cases',cnt,'equality cases',eq)
    total=0
    for k in range(1,5):
        edges=list(combinations(range(k),2));m=len(edges)
        for mask in range(1<<m):
            for cmask in range(1<<m):
                G=nx.Graph();G.add_nodes_from(range(3*k))
                for i in range(k):G.add_edges_from([(2*i,2*k+i),(2*i+1,2*k+i)])
                for j,(a,b) in enumerate(edges):
                    if mask>>j&1:G.add_edges_from([(2*a,2*k+b),(2*a+1,2*k+b)])
                    if cmask>>j&1:G.add_edge(2*k+a,2*k+b)
                N=[sum(1<<j for j in G[i]) for i in range(3*k)];U=(1<<(3*k))-1
                for rep in range(1<<k):
                    B=sum(1<<(2*i+((rep>>i)&1)) for i in range(k))
                    while B!=U:
                        C=B
                        for i in range(3*k):
                            if B>>i&1:
                                W=N[i]&~B
                                if W and not W&(W-1):C|=W
                        assert C!=B
                        B=C
                total+=1
    print('ordered DAG equality constructions verified:',total)
