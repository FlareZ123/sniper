#!/usr/bin/env python3
"""Exact finite diagnostics; not part of the proof. Requires NetworkX."""
from itertools import combinations
import random
import networkx as nx

def path_masks(G):
    n=len(G); adj=[sum(1<<j for j in G[i]) for i in range(n)]
    ends=[0]*(1<<n)
    for i in range(n): ends[1<<i]=1<<i
    for mask in range(1,1<<n):
        e=ends[mask]
        while e:
            low=e&-e; e-=low; i=low.bit_length()-1
            free=adj[i]&~mask
            while free:
                b=free&-free; free-=b; ends[mask|b]|=b
    return ends

def pairings(v):
    if not v: yield (); return
    for i in range(1,len(v)):
        for tail in pairings(v[1:i]+v[i+1:]): yield ((v[0],v[i]),)+tail

def good_pairing(ends,pairs,n):
    full=(1<<n)-1
    S=sum(1<<a for a,b in pairs)
    for k in range(1<<(len(pairs)-1)):
        mask=S
        for i,(a,b) in enumerate(pairs[1:]):
            if k>>i&1: mask^=(1<<a)|(1<<b)
        if ends[mask] and ends[full^mask]: return True
    return False

def check_graph(G, pairs):
    n=len(G); assert min(dict(G.degree()).values())>=n//2
    ends=path_masks(G); count=0
    for M in pairs:
        assert good_pairing(ends,M,n),(G.edges(),M)
        count+=1
    return count

def random_pairing(n,rng):
    p=list(range(n)); rng.shuffle(p); return tuple(zip(p[::2],p[1::2]))

def random_dirac(n,rng):
    G=nx.gnp_random_graph(n,rng.uniform(.25,.85),seed=rng.randrange(2**32))
    while True:
        v=min(G,key=G.degree)
        if G.degree(v)>=n//2: return G
        w=rng.choice([w for w in G if w!=v and not G.has_edge(v,w)])
        G.add_edge(v,w)

def check_balance():
    cases=0
    for t in range(2,101):
        for n0 in range(2*t+1):
            for n1 in range(2*t-n0+1):
                n2=2*t-n0-n1
                c=[0]*n0+[1]*n1+[2]*n2
                D=sum(c[i+1]-c[i] for i in range(0,len(c),2))
                assert 0<=D<=2
                for r in range(9):
                    ks=kt=t
                    if r==0 and D==2:
                        assert 0 in c[::2]
                        ks+=1; kt-=1; z=D
                    else:
                        z=min(range(D-r,D+r+1,2),key=abs)
                    assert abs(t+z-ks)<=1 and abs(t-z-kt)<=1
                    cases+=1
    return cases

def main():
    rng=random.Random(241380)
    atlas_g=atlas_p=0
    for G in nx.graph_atlas_g():
        n=len(G)
        if n>=2 and n%2==0 and min(dict(G.degree()).values())>=n//2:
            atlas_g+=1; atlas_p+=check_graph(G,pairings(tuple(range(n))))
    print('atlas graphs',atlas_g,'pairings',atlas_p)
    rand_g=rand_p=0
    for n in (8,10,12,14):
        for _ in range(75):
            G=random_dirac(n,rng);rand_g+=1
            rand_p+=check_graph(G,(random_pairing(n,rng) for _ in range(40)))
    print('random graphs',rand_g,'pairings',rand_p)
    special=0
    for m in range(3,10):
        A=list(range(m+1)); B=list(range(m+1,2*m));G=nx.Graph();G.add_nodes_from(range(2*m))
        G.add_edges_from(combinations(A,2));G.add_edges_from(combinations(B,2))
        G.add_edges_from(zip(A[:m-1],B));G.add_edges_from((m,b) for b in B)
        M=tuple(zip(A[:m-1],B))+((m-1,m),)
        special+=check_graph(G,[M])
    print('star-cut checks',special)
    for m in range(4,16,2):
        A=list(range(m+2));B=list(range(m+2,2*m+1))
        G=nx.complete_bipartite_graph(m+2,m-1)
        M=tuple(zip(A[::2],A[1::2]))+tuple(zip(B[:-1:2],B[1:-1:2]))
        G.add_edges_from(M[:len(A)//2]);assert min(dict(G.degree()).values())>=m
        if m<=6:
            ends=path_masks(G)
            for k in range(1<<len(M)):
                mask=sum(1<<p[k>>i&1] for i,p in enumerate(M))
                assert not ends[mask]
    print('odd obstruction families',6)
    print('abstract repair cases',check_balance())
if __name__=='__main__':main()
