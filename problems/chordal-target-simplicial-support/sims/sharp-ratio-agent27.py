#!/usr/bin/env python3
"""Exact pointwise checks of separator ratio proofs (NetworkX graph atlas)."""
import networkx as nx
from itertools import combinations

def simplicial(G,v):
    return all(G.has_edge(a,b) for a,b in combinations(G[v],2))

def separator(G,x):
    a,b=next((a,b) for a,b in combinations(G[x],2) if not G.has_edge(a,b))
    T=set(G)-{a,b}
    for v in sorted(T):
        H=G.subgraph(set(G)-(T-{v}))
        if not nx.has_path(H,a,b):T.remove(v)
    assert x in T and all(G.has_edge(a,b) for a,b in combinations(T,2))
    return T

def main():
    ng=nv=npairs=nt=0
    for G in nx.graph_atlas_g():
        if len(G)<2 or not nx.is_connected(G) or not nx.is_chordal(G):continue
        ng+=1
        S=[v for v in G if simplicial(G,v)]
        D=dict(nx.all_pairs_shortest_path_length(G));h=nx.diameter(G)
        a,b=max(combinations(S,2),key=lambda ab:D[ab[0]][ab[1]])
        assert D[a][b]==h
        for x in set(G)-set(S):
            nv+=1;T=separator(G,x)
            C=list(nx.connected_components(G.subgraph(set(G)-T)))
            assert all(set(S)&K for K in C)
            assert max(D[x][s] for s in S)==max(D[x].values())
            for i,j in combinations(range(len(C)),2):
                for s0 in C[i]&set(S):
                    for t0 in C[j]&set(S):
                        s,t=s0,t0
                        p,q=D[x][s],D[x][t]
                        if p<q:s,t=t,s;p,q=q,p
                        if p<=2:L,M,A,B=1,1,5,8
                        elif q>=3:L,M,A,B=1,1,1,1
                        else:
                            m=2**p;L,M=m*m-4,3*m;A,B=m+1,m+4
                        # weight L on t, M on s; lower ratio A/B
                        for w in G:
                            assert B*(L*2**D[t][w]+M*2**D[s][w])>=A*(L+M)*2**D[x][w],(G.edges(),x,s,t,w)
                            nt+=1
                        npairs+=1
            if h>=3 and max(D[x].values())<=2:
                for w in G:assert 2*(2**D[a][w]+2**D[b][w])>=3*2**D[x][w]
    print('atlas graphs',ng,'nonsimplicial vertices',nv,'source pairs',npairs,'pointwise inequalities',nt,'PASS')
    for h in range(2,21):
        G=nx.path_graph(5);G.add_edges_from((5,j) for j in range(5));a=0
        for v in range(6,h+4):G.add_edge(a,v);a=v
        assert nx.is_chordal(G) and nx.diameter(G)==h
        assert {v for v in G if simplicial(G,v)}=={a,4}
        assert nx.shortest_path_length(G,2,a)==h and nx.shortest_path_length(G,2,4)==2
    print('19 lower witnesses h=2..20 PASS')
if __name__=='__main__':main()
