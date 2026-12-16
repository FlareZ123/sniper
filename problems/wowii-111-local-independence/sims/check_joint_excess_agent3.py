#!/usr/bin/env python3
"""Diagnostic for the exact WOWII111 joint (n,a,t) local-excess minimum.
No finite computation is used by the theorem. Requires NetworkX 3.x.
"""
from functools import lru_cache
from collections import defaultdict
from itertools import combinations
import networkx as nx

def expected(n,a,t):
    if a==1: return 0 if n>=2 and t==0 else (-1 if n==1 and t==0 else None)
    if not (a<=t<=n): return None
    if t<=n-2: return max(a-1,a*(n-t)-n+a-1)
    if a>=3:
        return a-1 if t==n-1 or (t==n and n>=a+2) else None
    if t==n-1:
        if n%2: return 1
        return n//2+2 if n>=6 else None
    if n%2==0 and n>=4: return 2
    if n%2==1 and n>=5: return (n+3)//2
    return None

def invariants(G):
    nodes=list(G); idx={v:i for i,v in enumerate(nodes)}; n=len(nodes)
    adj=[sum(1<<idx[w] for w in G[v]) for v in nodes]
    @lru_cache(None)
    def mis(s):
        if not s: return 0
        bits=[i for i in range(n) if (s>>i)&1]
        v=max(bits,key=lambda i:(adj[i]&s).bit_count())
        z=s^(1<<v)
        return max(mis(z),1+mis(z&~adj[v]))
    a=mis((1<<n)-1)
    r=sum(mis(s)-1 for s in adj)
    d=min(s.bit_count() for s in adj)
    T=(1<<n)-1
    for v,s in enumerate(adj):
        if s.bit_count()==d:T&=s|(1<<v)
    return n,a,n-T.bit_count(),r

def cover_graph(C):
    G=nx.Graph()
    for c in C:
        G.add_nodes_from(c);G.add_edges_from(combinations(c,2))
    return G

def witness(n,a,t):
    e=expected(n,a,t)
    if e is None:return None
    if a==1:return nx.complete_graph(n)
    if t<=n-2:
        u=n-t
        if n>=a*u:
            sizes=[u]+[u+1]*(a-1);sizes[-1]+=n-a*u
            C=[];v=1
            for s in sizes:
                C.append([0]+list(range(v,v+s-1)));v+=s-1
            return cover_graph(C)
        # Dense common core, with private vertices. Split incidences except at 0.
        C=[list(range(u-1))+[u]]+[list(range(u))+[u+i] for i in range(1,a)]
        v=u+a
        for x in range(1,u):
            hits=[i for i,c in enumerate(C) if x in c]
            for i in hits[1:]:
                if v==n:break
                C[i][C[i].index(x)]=v;v+=1
            if v==n:break
        assert v==n,(n,a,t,v)
        return cover_graph(C)
    if a>=3:
        if t==n-1:
            C=[[0,i] for i in range(1,a+1)];C[-1]+=list(range(a+1,n))
        else:
            C=[[0,1,2]+list(range(a+2,n)),[0,3],[1,4]]+[[0,i] for i in range(5,a+2)]
        return cover_graph(C)
    if t==n-1 and n%2:
        H=nx.complete_bipartite_graph((n-1)//2,(n-1)//2);H.add_node(n-1)
    elif t==n and n%2==0:
        q=n//2;H=nx.complete_bipartite_graph(q,q);H.remove_edge(0,q)
    else:
        q=(t-1)//2
        H=nx.Graph();H.add_nodes_from(range(n))
        P=range(q-1);b,c=q-1,q;Q=range(q+1,2*q+1)
        H.add_edges_from((v,w) for v in P for w in Q)
        H.add_edge(b,q+1);H.add_edges_from((c,w) for w in list(Q)[1:])
    return nx.complement(H)

def check():
    minima={};atlas=0;counts=defaultdict(int)
    for G in nx.graph_atlas_g():
        if not G or not nx.is_connected(G):continue
        n,a,t,r=invariants(G);e=expected(n,a,t)
        assert e is not None and r>=e,(n,a,t,r,e)
        k=n,a,t;minima[k]=min(minima.get(k,r),r);atlas+=1
    for n in range(1,8):
        for a in range(1,n+1):
            for t in range(n+1):
                e=expected(n,a,t)
                if a==n and n>=2:continue
                if e is not None:assert minima.get((n,a,t))==e,(n,a,t,e,minima.get((n,a,t)))
                else:assert (n,a,t) not in minima
    # all feasible triples n<=18: independently calculate actual invariants of witness.
    for n in range(1,19):
        for a in range(1,n):
            for t in range(n+1):
                e=expected(n,a,t)
                if e is None:continue
                G=witness(n,a,t);assert nx.is_connected(G)
                got=invariants(G);assert got==(n,a,t,e),(n,a,t,e,got)
                counts['witness']+=1
    print('PASS',atlas,'connected atlas graphs;',len(minima),'attained atlas triples;',counts['witness'],'constructed witnesses through n=18')
if __name__=='__main__':check()
