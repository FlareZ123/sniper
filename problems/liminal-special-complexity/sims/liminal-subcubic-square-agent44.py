#!/usr/bin/env python3
"""Exact replay of square perfect-matching Fibonacci interpolation."""
from fractions import Fraction
from functools import lru_cache
from itertools import combinations
import networkx as nx


def pm(G):
    vs=list(G); idx={v:i for i,v in enumerate(vs)}
    adj=[sum(1<<idx[u] for u in G[v]) for v in vs]
    @lru_cache(None)
    def rec(S):
        if S==0:return 1
        i=(S&-S).bit_length()-1
        A=adj[i]&S; val=0
        while A:
            bit=A&-A;A-=bit
            val+=rec(S^(1<<i)^bit)
        return val
    return rec((1<<len(vs))-1) if len(vs)%2==0 else 0


def split(H):
    G=nx.Graph();port={}
    for v in H:
        N=list(H[v]);m=len(N)
        assert m>0
        C=[('copy',v,j) for j in range(m)];G.add_nodes_from(C)
        for j,u in enumerate(N):port[v,u]=C[j]
        for j in range(m-1):nx.add_path(G,[C[j],('filler',v,j),C[j+1]])
    G.add_edges_from((port[u,v],port[v,u]) for u,v in H.edges)
    return G


def fib(m):
    a,b=1,1
    for _ in range(m):a,b=b,a+b
    return a


def graph(H,m):
    G=nx.Graph();G.add_nodes_from(H);groups=[]
    for i,(u,v) in enumerate(H.edges):
        P=[('path',i,j) for j in range(2*m)]
        nx.add_path(G,P);G.add_edges_from([(u,P[0]),(v,P[0])]);groups.append(P)
    return G,groups


def coefficients(H):
    G,groups=graph(H,1);Q=nx.power(G,2)
    for a,b in groups:Q.remove_edge(a,b)
    g=len(groups);c=[0]*(g+1)
    for mask in range(1<<g):
        active=[v for i,P in enumerate(groups) if mask>>i&1 for v in P]
        c[mask.bit_count()]+=pm(Q.subgraph(list(H)+active))
    return c


def oracle(H,m,c):
    a,b=fib(m),fib(m-1);g=len(c)-1
    return sum(v*a**(g-j)*b**j for j,v in enumerate(c))


def recover(H):
    c=coefficients(H);g=len(c)-1;X=[];Y=[]
    for m in range(1,g+2):
        a,b=fib(m),fib(m-1);X.append(Fraction(b,a));Y.append(Fraction(oracle(H,m,c),a**g))
    assert len(set(X))==g+1
    ans=0
    for i in range(g+1):
        t=Y[i]
        for j in range(g+1):
            if i!=j:t*=(-X[j])/(X[i]-X[j])
        ans+=t
    assert ans==pm(H)==c[0]
    return c


def main():
    checks=0
    for edges in range(1,1<<9):
        H=nx.Graph();H.add_nodes_from(range(6));H.add_edges_from((i,3+j) for i in range(3) for j in range(3) if edges>>(3*i+j)&1)
        if min(dict(H.degree()).values())==0:continue
        G=split(H);assert max(dict(G.degree()).values())<=3 and nx.is_bipartite(G)
        assert pm(H)==pm(G);checks+=1
    print('PASS occurrence splitting',checks,flush=True)
    for m in range(1,12):assert pm(nx.power(nx.path_graph(2*m),2))==fib(m)
    print('PASS 11 square-path counts',flush=True)
    cases=[nx.path_graph(2),nx.path_graph(4),nx.cycle_graph(4),nx.complete_graph(4),nx.star_graph(3),nx.path_graph(6),nx.cycle_graph(6)]
    full=0
    for H in cases:
        c=recover(H)
        for m in (1,2,3):
            G,_=graph(H,m);assert nx.is_connected(G) and nx.is_bipartite(G) and max(dict(G.degree()).values())<=3
            assert pm(nx.power(G,2))==oracle(H,m,c);full+=1
        print('PASS interpolation',len(H),H.number_of_edges(),'coefficients',c,flush=True)
    print('PASS',len(cases),'interpolations and',full,'full square counts')

if __name__=='__main__':main()
