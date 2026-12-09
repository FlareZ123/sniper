"""Finite diagnostics for the all-minimum-degree-three line-graph theorem."""
from itertools import combinations
from collections import Counter
from math import comb
import random
import networkx as nx
from check_line_graph_degree4_agent4 import matching_rows, cuts, rank_gf2


def rank_integral(H):
    G=nx.convert_node_labels_to_integers(nx.line_graph(H),ordering='sorted')
    n=len(G)
    E=sorted(tuple(sorted(e)) for e in G.edges())
    rows=list(matching_rows(E,n)); masks=[sum(1<<j for j in c) for c in combinations(range(n),4)]
    A=[[r.get(m,0) for m in masks] for r in rows]
    rank=0
    for col in range(len(masks)):
        p=next((i for i in range(rank,len(A)) if abs(A[i][col])==1),None)
        if p is None:continue
        A[rank],A[p]=A[p],A[rank]
        if A[rank][col]<0:A[rank]=[-v for v in A[rank]]
        for i in range(rank+1,len(A)):
            c=A[i][col]
            if c:A[i]=[x-c*y for x,y in zip(A[i],A[rank])]
        rank+=1
    assert not any(any(r) for r in A[rank:])
    return len(rows),rank,comb(n,4)-comb(n,3)


def check(H):
    C=list(cuts(H))
    if any(len(c)<4 for _,c in C):return None
    assert not any(H.degree(a)==H.degree(b)==H.degree(c)==3 and H.has_edge(a,b) and H.has_edge(b,c) and H.has_edge(a,c) for a,b,c in combinations(H,3))
    n=H.number_of_edges();wheel=nx.is_isomorphic(H,nx.wheel_graph(5));rook=nx.is_isomorphic(H,nx.complete_bipartite_graph(3,3));
    total=bad=overlap=partners=0;badstar=False
    for a,d in H.degree:
        if d<4:continue
        J=H.copy();J.remove_node(a)
        B=nx.Graph();B.add_nodes_from(H[a])
        for u,v in combinations(H[a],2):
            eu=frozenset((a,u));ev=frozenset((a,v))
            if any(eu in cut and ev in cut for _,cut in C):B.add_edge(u,v);bad+=1
            total+=1
        Q=nx.complement(B)
        if not nx.is_connected(Q):assert wheel;badstar=True
        if nx.is_connected(J) and not nx.has_bridges(J):
            assert max(dict(B.degree()).values())<=2
            for u in B:
                if B.degree(u)==2:
                    p,q=list(B[u]);assert H.degree(u)==H.degree(p)==H.degree(q)==3
                    assert H.has_edge(u,p) and H.has_edge(u,q);overlap+=1
        if not wheel:
            for b in H[a]:
                if H.degree(b)!=3:continue
                for c in H[b]:
                    if c!=a and H.degree(c)==3 and H.has_edge(a,c):
                        assert any(j!=c for j in Q[b]),(list(H.edges()),a,b,c)
                        partners+=1
    assert badstar==wheel
    return total,bad,overlap,partners,wheel,rook


def main():
    rows,r,t=rank_integral(nx.wheel_graph(5));print('wheel W5:',rows,'matchings, rank',r,'/',t);assert r==t==14
    rng=random.Random(434305);candidates=[];seen=set();count=Counter();ranks=0
    for H in nx.graph_atlas_g():
        if H.number_of_edges()>=8 and nx.is_connected(H) and min(dict(H.degree()).values())>=3:candidates.append(H)
    for N in range(8,13):
        for _ in range(100):
            H=nx.gnp_random_graph(N,rng.uniform(.35,.76),seed=rng.randrange(2**32))
            if nx.is_connected(H) and min(dict(H.degree()).values())>=3:candidates.append(H)
    for H in candidates:
        key=(len(H),frozenset(frozenset(e) for e in H.edges()))
        if key in seen:continue
        seen.add(key)
        res=check(H)
        if res is None:continue
        a,b,o,p,wheel,rook=res;count.update(graphs=1,pairs=a,bad=b,overlaps=o,triangle_partner_checks=p,wheel=wheel,rook=rook)
        if H.number_of_edges()<=16 and not rook and ranks<90:
            r,t=rank_gf2(H);assert r==t;ranks+=1
    print(dict(count),ranks,'exact GF2 rank checks')

if __name__=='__main__':main()
