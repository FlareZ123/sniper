#!/usr/bin/env python3
"""Finite diagnostics for the structural manuscript. Requires networkx, sympy."""
import networkx as nx
import sympy as S
from math import comb
from itertools import combinations

def jet(G,k):
    J=nx.Graph()
    J.add_nodes_from((v,i) for v in G for i in range(k))
    J.add_edges_from(((u,i),(v,j)) for u,v in G.edges()
                     for i in range(k) for j in range(k-i))
    return J

def planar1(G):
    cuts=set(nx.articulation_points(G))
    for W in nx.biconnected_components(G):
        B=G.subgraph(W);n=len(B);e=B.number_of_edges();c=W&cuts
        if n==2:continue
        if n==3 and e==3 and len(c)<=2:continue
        if n%2==0 and all(d==2 for v,d in B.degree()):continue
        if n==4 and e==5 and all(B.degree(v)==2 for v in c):continue
        if n==4 and e==6 and not c:continue
        return False
    return True

def planar_pred(G,k):
    if k==1:return nx.check_planarity(G)[0]
    if k==2:return planar1(G)
    if k==3:return all(max((d for v,d in H.degree()),default=0)<=2
                       and (H.number_of_edges()<len(H) or len(H)==3)
                       for H in (G.subgraph(W) for W in nx.connected_components(G)))
    if k==4:return max((d for v,d in G.degree()),default=0)<=1
    return G.number_of_edges()==0

def fraction_double(G):
    B=nx.Graph();L={(v,0) for v in G}
    B.add_nodes_from(L);B.add_nodes_from((v,1) for v in G)
    B.add_edges_from(((u,0),(v,1)) for u in G for v in G[u])
    return len(nx.algorithms.bipartite.maximum_matching(B,top_nodes=L))//2

def matching_pred(G,k):
    return (k//2)*fraction_double(G)+(k%2)*len(nx.max_weight_matching(G,maxcardinality=True))

def diameter_pred(G,k):
    if len(G)==1:return 0 if k==1 else None
    if k==1:return nx.diameter(G)
    return max(nx.diameter(G),2,3 if any(not (set(G[u])&set(G[v]))
                                          for u,v in G.edges()) else 2)

def c4(G):
    return sum(comb(len(set(G[u])&set(G[v])),2) for u,v in combinations(G,2))//2

def c4_pred(G,k):
    return (G.number_of_edges()*comb(k+1,4)
            +sum(comb(d,2) for _,d in G.degree())*(k*k*(k*k-1)//12)
            +c4(G)*(k*(k+1)*(k*k+k+1)//6))

def matrices(G):
    A=S.Matrix(nx.to_numpy_array(G,dtype=int).tolist())
    D=S.diag(*[d for v,d in G.degree()])
    return A,D

def tree(G):
    A,D=matrices(G)
    return int((D-A)[1:,1:].det())

def tree_pred(G,k):
    A,D=matrices(G)
    r=S.Rational(2*tree(G),k*(k+1))
    for j in range(2,k+1):
        r*=(j*D-(-1)**(j-1)*A).det()
    return r

if __name__=='__main__':
    plan=match=diam=cycles=trees=0
    for G in nx.graph_atlas_g():
        if len(G)==0:continue
        for k in range(1,6):
            J=jet(G,k)
            assert nx.check_planarity(J)[0]==planar_pred(G,k),(list(G.edges()),k,'planar')
            plan+=1
            assert len(nx.max_weight_matching(J,maxcardinality=True))==matching_pred(G,k),(list(G.edges()),k,'matching')
            match+=1
            assert c4(J)==c4_pred(G,k),(list(G.edges()),k,'4-cycle')
            cycles+=1
            if nx.is_connected(G) and len(G)>1:
                assert nx.diameter(J)==diameter_pred(G,k),(list(G.edges()),k,'diameter')
                diam+=1
                if len(G)<=4 and k<=4:
                    assert tree(J)==tree_pred(G,k),(list(G.edges()),k,'trees')
                    trees+=1
    for k in range(1,11):
        P=S.Matrix(k,k,lambda i,j:S.Rational(1,k-i) if i+j<k else 0)
        z=S.symbols('z')
        assert P.charpoly(z).as_expr().expand()==S.prod(z-S.Rational((-1)**d,d+1) for d in range(k)).expand()
    print('PASS',plan,'planarity',match,'matching',cycles,'4-cycle',
          diam,'diameter',trees,'spanning-tree comparisons; 10 exact layer spectra')
