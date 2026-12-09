#!/usr/bin/env python3
"""Exhaustive connected triangle-free planar factor-critical graphs of
order n and independence (n+7)//4, for n=9 or 13. NetworkX 3.6.1.
Output: graph index, edge count, flattened sorted edge list (C++ input).
"""
from collections import defaultdict
from functools import lru_cache
from itertools import combinations
import networkx as nx
import sys

def bits(m):
    while m:
        x=m&-m
        yield x.bit_length()-1
        m^=x

def adj(n,es):
    g=[0]*n
    for a,b in es:g[a]|=1<<b;g[b]|=1<<a
    return tuple(g)

@lru_cache(None)
def alpha(g,m=None):
    if m is None:m=(1<<len(g))-1
    if not m:return 0
    v=max(bits(m),key=lambda v:(g[v]&m).bit_count())
    return max(alpha(g,m^(1<<v)),1+alpha(g,m&~(g[v]|(1<<v))))

def max_is(g):
    n=len(g);a=alpha(g)
    return tuple(m for s in combinations(range(n),a)
                 for m in [sum(1<<i for i in s)]
                 if all(not(g[i]&m) for i in s))

def factor_critical(g):
    @lru_cache(None)
    def perfect(m):
        if not m:return True
        x=m&-m;i=x.bit_length()-1
        return any(perfect(m^x^(1<<j)) for j in bits(g[i]&m))
    return all(perfect(((1<<len(g))-1)^(1<<i)) for i in range(len(g)))

def generate(n,A):
    # Every nontrivial connected factor-critical graph is nonbipartite.
    # A shortest odd cycle is induced; extend by vertices in a connected
    # ordering starting from that cycle. All intermediate induced graphs
    # are triangle-free planar and have independence <=A.
    layers={}
    for l in range(5,n+1,2):
        if l//2<=A:
            layers.setdefault(l,[]).append(nx.cycle_graph(l))
    for k in range(5,n+1):
        uniq={}
        for G in layers.pop(k,[]):
            h=nx.weisfeiler_lehman_graph_hash(G)
            if not any(nx.is_isomorphic(G,F) for F in uniq.get(h,[])):
                uniq.setdefault(h,[]).append(G)
        graphs=[G for gs in uniq.values() for G in gs]
        print('layer',k,'count',len(graphs),file=sys.stderr,flush=True)
        if k==n:
            return [tuple(sorted(tuple(sorted(e)) for e in G.edges()))
                    for G in graphs
                    if factor_critical(adj(k,G.edges())) and alpha(adj(k,G.edges()))==A]
        nxt=defaultdict(list)
        for G in layers.get(k+1,[]):
            nxt[nx.weisfeiler_lehman_graph_hash(G)].append(G)
        for G in graphs:
            g=adj(k,G.edges());mis=max_is(g)
            avail=[i for i in range(k) if g[i].bit_count()<A]
            for r in range(1,min(A,len(avail))+1):
                for ss in combinations(avail,r):
                    m=sum(1<<i for i in ss)
                    if any(g[i]&m for i in ss):continue
                    if alpha(g)==A and any(not(m&t) for t in mis):continue
                    H=G.copy();H.add_node(k);H.add_edges_from((i,k) for i in ss)
                    if not nx.check_planarity(H)[0]:continue
                    h=nx.weisfeiler_lehman_graph_hash(H)
                    if not any(nx.is_isomorphic(H,F) for F in nxt[h]):
                        nxt[h].append(H)
        layers[k+1]=[H for gs in nxt.values() for H in gs]
        alpha.cache_clear()

def separator_graphs(n0,r):
    A=(n0+5)//4
    hs=generate(n0,A)
    assert len(hs)=={7:5,11:1}[n0]
    out=defaultdict(list)
    for es in hs:
        g=adj(n0,es);mis=max_is(g)
        for m in range(1,1<<n0):
            if any(g[i]&m for i in bits(m)):continue
            if r==0 and not all(s&m for s in mis):continue
            E=list(es)+[(i,n0) for i in bits(m)]+[(n0,n0+1+i) for i in range(r)]
            G=nx.Graph();G.add_nodes_from(range(n0+r+1));G.add_edges_from(E)
            if not nx.check_planarity(G)[0]:continue
            h=nx.weisfeiler_lehman_graph_hash(G)
            if not any(nx.is_isomorphic(G,F) for F in out[h]):out[h].append(G)
    return [tuple(sorted(tuple(sorted(e)) for e in G.edges()))
            for gs in out.values() for G in gs]

if __name__=='__main__':
    n=int(sys.argv[1])
    if len(sys.argv)>2:
        assert sys.argv[2]=='separator'
        r=int(sys.argv[3]);assert (n,r) in ((7,0),(7,1),(11,1))
        gs=separator_graphs(n,r)
        assert len(gs)=={(7,0):0,(7,1):46,(11,1):11}[n,r]
    else:
        assert n in (9,13)
        gs=generate(n,(n+7)//4)
        assert len(gs)=={9:87,13:333}[n]
    for i,es in enumerate(gs):
        print(i,len(es),*(v for e in es for v in e))
