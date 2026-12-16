#!/usr/bin/env python3
from itertools import combinations
from fractions import Fraction
from math import comb
import networkx as nx
from check_jet_count_agent56 import chain_counts, formula, direct

def bound(n,k):
    if n<=1: return 1
    if n%2==0: return (k+1)**(n//2)
    t3=3*((k+1)//2)+(k%2==0)
    return t3*(k+1)**((n-3)//2)

def equality_graph(G):
    n=len(G)
    if n<=1:return True
    parts=[len(c) for c in nx.connected_components(G)]
    return (all(d==len(c)-1 for c in nx.connected_components(G) for _,d in G.subgraph(c).degree())
            and sorted(parts)==([2]*(n//2) if n%2==0 else [2]*((n-3)//2)+[3]))

def frac_d(G):
    B=nx.Graph();L={(v,0) for v in G};B.add_nodes_from(L);B.add_nodes_from((v,1) for v in G)
    B.add_edges_from(((u,0),(v,1)) for u in G for v in G[u])
    return len(nx.algorithms.bipartite.maximum_matching(B,top_nodes=L))//2

def frac_equality(G):
    triangles=0
    for W in nx.connected_components(G):
        H=G.subgraph(W)
        if len(H)==1:continue
        if len(H)==3 and H.number_of_edges()==3:
            triangles+=1;continue
        if not nx.is_bipartite(H):return False
        col=nx.algorithms.bipartite.color(H)
        if not any(all(any(H.degree(a)==1 for a in H[u]) for u in H if col[u]==c) for c in (0,1)):
            return False
    return triangles<=1

def w_path(n): return Fraction(3,2)**(n%2)*2**(n//2)

def gap_coeffs(l):
    t=(l-1)//2
    c=[Fraction(0) for _ in range(t+1)]
    c[0]=Fraction(3,2)*2**t
    for r in range(1,t+1):
        for I in combinations(range(l),r):
            if any((v+1)%l in I for v in I):continue
            w=Fraction(1)
            for a,b in zip(I,I[1:]+(I[0]+l,)):
                w*=w_path(max(b-a-3,0))
            c[r]+=w
    return c

if __name__=='__main__':
    total=direct_total=0
    for G in nx.graph_atlas_g():
        C,P=chain_counts(G)
        d=frac_d(G); E=frac_equality(G)
        for k in range(2,13):
            v=formula(C,P,k); B=bound(len(G),k)
            assert v<=B,(G.edges(),k,v,B)
            assert v<=bound(d,k),(G.edges(),k,v,d)
            assert (v==bound(d,k))==E,(G.edges(),k,v,d,E)
            assert (v==B)==equality_graph(G),(G.edges(),k,v,B)
            total+=1
            if len(G)<=4 and k<=5:
                assert direct(G,k)==v
                direct_total+=1
    for l in range(3,20,2):
        t=(l-1)//2
        c=gap_coeffs(l)
        target=[Fraction(3,2)*2**t*comb(t,r) for r in range(t+1)]
        assert all(x<=y for x,y in zip(c,target))
        assert (c==target)==(l==3)
    print('PASS',total,'sharp order/equality and fractional-matching/equality comparisons each;',direct_total,'direct vector checks; 9 exact odd-cycle gap polynomials')
