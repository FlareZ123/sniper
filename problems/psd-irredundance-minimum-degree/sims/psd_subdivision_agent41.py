#!/usr/bin/env python3
"""Exact checks for the marked-edge closure theorem on subdivisions."""
import argparse
import random
from collections import Counter
import networkx as nx

def closure(g, seeds):
    B=set(seeds)
    while True:
        targets=set()
        for Q in nx.connected_components(g.subgraph(set(g)-B)):
            for b in B:
                R=set(g[b])&Q
                if len(R)==1:targets.update(R)
        if not targets:return B
        B.update(targets)

def subdivide(H,rng,max_internal=3):
    G=nx.Graph();G.add_nodes_from(H);paths={}
    for u,v in sorted(H.edges()):
        P=[u]+list(range(len(G),len(G)+rng.randrange(max_internal+1)))+[v]
        G.add_edges_from(zip(P,P[1:]));paths[u,v]=P
    return G,paths

def marked(H,paths,S):
    L=nx.Graph();L.add_nodes_from(H)
    multiple=set()
    for (u,v),P in paths.items():
        m=len(set(P[1:-1])&S)
        if m:L.add_edge(u,v)
        if m>=2:multiple.update([u,v])
    active=set();free=[];inactive=[]
    for U in nx.connected_components(L):
        if U&(S|multiple):active.update(U)
        else:
            inactive.append(U)
            if L.subgraph(U).number_of_edges()==len(U)-1:free.append(U)
    B=set(S)|active
    for (u,v),P in paths.items():
        if u in active and v in active:B.update(P)
    assert len(free)>=len(H)-len(S)
    return B,free,active,inactive

def check(H,G,paths,S):
    B,free,A,I=marked(H,paths,S)
    assert B==closure(G,S),(list(H.edges()),paths,S,B,closure(G,S))
    x=min(min(U) for U in free)
    assert x not in B
    count=0
    for s in S:
        B0=closure(G,S-{s});B1=closure(G,(S-{s})|{x})
        assert (s in B0)==(s in B1),(H.edges(),paths,S,s,x,B0,B1)
        count+=1
    return count, len(A),len(free),len(I)

def irredundant(G,S):return all(s not in closure(G,S-{s}) for s in S)
def maximal(G,S):return irredundant(G,S) and all(not irredundant(G,S|{x}) for x in set(G)-S)

def obstructions():
    H=nx.Graph([(0,1),(0,2),(0,5),(1,2),(1,3),(1,4),(3,4),(4,5)])
    G=H.copy();G.remove_edge(0,1);G.add_edges_from([(0,6),(1,6)])
    T={2,3}
    assert maximal(G,T|{6}) and not irredundant(H,T|{0}) and not irredundant(H,T|{1}) and maximal(H,T|{5})
    H=nx.Graph([(0,1),(0,2),(0,3),(1,2),(2,3)])
    G=H.copy();G.remove_edge(0,2);G.add_edges_from([(0,4),(2,4)])
    assert maximal(H,{1,3}) and irredundant(G,{1,3,4})

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--seed',type=int,default=418903);ap.add_argument('--trials',type=int,default=300);a=ap.parse_args();rng=random.Random(a.seed);stats=Counter()
    for _ in range(a.trials):
        n=rng.randrange(3,12)
        H=nx.gnp_random_graph(n,rng.uniform(.25,1),seed=rng.randrange(1<<32))
        if not nx.is_connected(H):continue
        c=nx.node_connectivity(H)
        G,paths=subdivide(H,rng)
        for __ in range(10):
            S=set(rng.sample(list(G),rng.randrange(c)))
            z,m,f,i=check(H,G,paths,S)
            stats['closure']+=1;stats['replacement']+=z;stats['nontrivial_closure']+=m>0;stats['free_components']+=f
    for parts in [(1,1),(1,1,1),(2,2),(1,3),(1,2,2),(2,2,3),(1,1,1,1,1),(1,2,3,4),(2,3,4),(4,5,6),(1,)*10]:
        H=nx.complete_multipartite_graph(*parts);c=len(H)-max(parts)
        for _ in range(10):
            G,paths=subdivide(H,rng)
            biggest=max(nx.get_node_attributes(H,'subset').values(),key=lambda i:parts[i])
            Z={v for v in H if H.nodes[v]['subset']!=biggest}
            assert len(Z)==c and closure(G,Z)==set(G)
            stats['upper_witnesses']+=1
            for __ in range(10):
                S=set(rng.sample(list(G),rng.randrange(c)))
                z,m,f,i=check(H,G,paths,S)
                stats['closure']+=1;stats['replacement']+=z;stats['nontrivial_closure']+=m>0;stats['free_components']+=f
    obstructions()
    print('seed',a.seed,'trials',a.trials,dict(stats),'PASS')
if __name__=='__main__':main()
