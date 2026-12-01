"""Direct regression; Python 3 + NetworkX graph_atlas_g()."""
import networkx as nx
from math import comb

def C(n,k):
    return comb(n,k) if 0 <= k <= n else 0

def table(G):
    n=len(G)
    a=[sum(1<<j for j in G[i]) for i in range(n)]
    out=[0]*(n+1)
    for mask in range(1<<n):
        b=mask
        while True:
            old=b
            for i in range(n):
                if b>>i&1:
                    w=a[i]&~b
                    if w and not w&(w-1):
                        b|=w
            if b==old:
                break
        if b!=(1<<n)-1:
            out[mask.bit_count()]+=1
    return out

count=0
for G in nx.graph_atlas_g():
    n=len(G)
    if n==0:
        continue
    ng=table(G)
    for k in range(min(n,5)+1):
        assert ng[k]>=(1 if k==0 else C(n-k-1,k))
    for v in G:
        if G.degree[v]!=2:
            continue
        x,y=list(G[v])
        R=[u for u in G if u not in {v,x,y}]
        H=G.copy()
        H.remove_node(v)
        H.add_edge(x,y)
        H=nx.convert_node_labels_to_integers(H)
        J=G.subgraph(R).copy()
        J.add_node(x)
        J.add_edges_from((x,u) for u in R if G.has_edge(x,u) or G.has_edge(y,u))
        J=nx.convert_node_labels_to_integers(J)
        nh,nj=table(H),table(J)
        for k in range(n+1):
            assert ng[k]>=(nh[k] if k<len(nh) else 0)+(nj[k-1] if 1<=k<=len(nj) else 0),(n,G.edges(),v,k,ng,nh,nj)
        count+=1
assert count==1989
print('PASS',count,'rooted degree-two reductions across graph atlas orders <=7')
