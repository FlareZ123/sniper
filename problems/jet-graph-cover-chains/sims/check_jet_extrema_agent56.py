#!/usr/bin/env python3
"""Finite diagnostics for the sharp fixed-base-count jet bounds."""
from check_jet_count_agent56 import chain_counts, formula, intersection_poset
import networkx as nx

def min_count(M,k):
    return 1 if M==1 else M*((k+1)//2)+int(k%2==0)

def max_count(M,k):
    if M==1: return 1
    m=k//2
    return (m+1)**(M-1)+(M-1)*sum(j**(M-2) for j in range(1,m+1+(k%2)))

def star_dual(G):
    P,mis=intersection_poset(G)
    mis=list(mis)
    D={sum(1<<j for j,J in enumerate(mis) if I&J==I) for I in P}
    M=len(mis)
    return any(D=={S for S in range(1,1<<M) if S&(1<<i) or S.bit_count()==1} for i in range(M))

if __name__=='__main__':
    total=0
    for G in nx.graph_atlas_g():
        if len(G)>7: continue
        C,P=chain_counts(G)
        M=formula(C,P,1)
        # Equality classification by the dual Helly family, and bottom-plus-singletons.
        mx=star_dual(G)
        mn=(M==1 or len(C)==2)
        for k in range(2,9):
            v=formula(C,P,k)
            lo,hi=min_count(M,k),max_count(M,k)
            assert lo<=v<=hi,(G.edges(),k,M,lo,v,hi)
            assert (v==lo)==mn,(G.edges(),k,'min equality')
            assert (v==hi)==mx,(G.edges(),k,'max equality')
            total+=1
    print('PASS',total,'atlas graph/order sharp-bound and equality comparisons')
    for M in range(2,10):
        G=nx.complete_graph(M-1); G.add_nodes_from(range(M-1,2*(M-1)))
        G.add_edges_from((i,M-1+i) for i in range(M-1))
        C,P=chain_counts(G)
        assert formula(C,P,1)==M
        for k in range(1,12): assert formula(C,P,k)==max_count(M,k)
    print('PASS 8 whiskered-clique families, k=1..11')
