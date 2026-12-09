"""Supplementary exact checks for the fixed-order SPI theorem."""
import networkx as nx

def spi(G):
    d=dict(nx.all_pairs_shortest_path_length(G))
    return sum(sum(d[x][u]<d[x][v] for x in G)**2
               +sum(d[x][u]>d[x][v] for x in G)**2 for u,v in G.edges)

count=0
for n in range(2,301):
    Cn=(n*n//4)*(n*n-2*(n*n//4))
    for a in range(1,n):
        for b in range(max(a,n-a),n):
            lhs=n*a*b*((n-a)**2+(n-b)**2)
            rhs=Cn*(a+b)
            assert lhs<=rhs,(n,a,b)
            assert (lhs==rhs)==(a+b==n and b-a<=1),(n,a,b)
            count+=1
print("degree cap checks:",count)
N=0
for G in nx.graph_atlas_g():
    n=len(G)
    if n<2 or not nx.is_connected(G):continue
    S=spi(G)
    assert n*(n-1)<=S<=(n*n//4)*(n*n-2*(n*n//4))
    assert (S==n*(n-1))==(G.number_of_edges()==n*(n-1)//2)
    assert (S==(n*n//4)*(n*n-2*(n*n//4)))==nx.is_isomorphic(G,nx.complete_bipartite_graph(n//2,(n+1)//2))
    N+=1
print("atlas checks:",N)
