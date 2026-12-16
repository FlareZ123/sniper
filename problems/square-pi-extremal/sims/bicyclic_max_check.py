"""Exact finite core classification table and all-order polynomial comparisons."""
import networkx as nx

def theta(lengths):
    H=nx.Graph(); k=2
    for ell in lengths:
        path=[0]+list(range(k,k+ell-1))+[1]; k+=ell-1
        nx.add_path(H,path)
    return H

def figure(a,b):
    H=nx.Graph();nx.add_cycle(H,range(a))
    nx.add_cycle(H,[0]+list(range(a,a+b-1)));return H

def dumb(a,b,c):
    H=nx.Graph();nx.add_cycle(H,range(a))
    nx.add_cycle(H,range(a+c-1,a+c-1+b))
    nx.add_path(H,[0]+list(range(a,a+c)));return H

def deficit_poly(H,r):
    t=len(H);D=dict(nx.all_pairs_shortest_path_length(H)); A=B=C=0
    for u,v in H.edges:
        x=sum(D[z][u]<D[z][v] for z in H)
        y=sum(D[z][v]<D[z][u] for z in H)
        if D[r][u]<D[r][v]:
            B+=2*(t-x)-2;C+=2-(t-x)**2-y*y
        elif D[r][u]>D[r][v]:
            B+=2*(t-y)-2;C+=2-(t-y)**2-x*x
        else:A+=1;B-=2;C+=2-x*x-y*y
    return A,B,C

cases=[
(theta((1,2,2)),[(1,10,-28),(2,4,-20)]),
(theta((1,2,3)),[(1,14,-45),(1,18,-65),(2,12,-60)]),
(theta((2,2,2)),[(0,16,-56),(0,18,-66)]),
(theta((1,2,4)),[(1,30,-114),(2,18,-78),(2,22,-102)]),
(theta((1,3,3)),[(0,20,-72),(0,28,-120)]),
(theta((2,2,3)),[(1,26,-96),(1,28,-108),(2,22,-108)]),
(figure(3,3),[(2,4,-12),(2,12,-52)]),
(figure(3,4),[(1,10,-30),(1,18,-78),(1,22,-102),(1,26,-126)]),
(dumb(3,3,1),[(2,8,-28),(2,20,-100)])]
for H,expected in cases:
    assert sorted(set(deficit_poly(H,r) for r in H))==expected
    for r in H:
        A,B,C=deficit_poly(H,r);n0=max(5,len(H))
        delta=A*n0*n0+(B-16)*n0+C+56
        der=2*A*n0+B-16
        assert A>=0 and delta>=0 and der>=0
        if (A,B,C)==(0,16,-56):
            assert nx.is_isomorphic(H,nx.complete_bipartite_graph(2,3))
            assert H.degree(r)==2
        elif delta==0:
            assert n0==5 and nx.is_isomorphic(H,nx.complete_bipartite_graph(2,3))
            assert der>0
print("all nine cores and exact polynomial comparisons passed")

N=0
for G in nx.graph_atlas_g():
    n=len(G)
    if n<5 or G.number_of_edges()!=n+1 or not nx.is_connected(G):continue
    D=dict(nx.all_pairs_shortest_path_length(G))
    spi=sum(sum(D[z][u]<D[z][v] for z in G)**2
            +sum(D[z][v]<D[z][u] for z in G)**2 for u,v in G.edges)
    best=n**3-n*n-16*n+58
    candidate=nx.complete_bipartite_graph(2,3)
    candidate.add_edges_from((2,w) for w in range(5,n))
    assert spi<=best
    assert (spi==best)==nx.is_isomorphic(G,candidate)
    N+=1
print("bicyclic atlas graphs:",N)
