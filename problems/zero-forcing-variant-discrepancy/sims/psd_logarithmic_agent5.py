#!/usr/bin/env python3
"""Exact synchronous PSD schedules and graph-atlas checks for logarithmic deficit.
Run Python 3; NetworkX is needed only for --atlas. No floating-point arithmetic.
"""
from itertools import combinations
import argparse


def graph(n, arity=3):
    """All orders n >= arity+2. One dedicated gateway and arity-1 hubs/level."""
    assert arity >= 2 and n >= arity+2
    h = 1
    while n > arity**h+(arity-1)*h+2:
        h += 1
    k = (arity-1)*h+1
    m = n-k-2
    assert 0 <= m <= arity**h-1
    adj = [set() for _ in range(n)]
    def add(u,v):
        adj[u].add(v); adj[v].add(u)
    x = k
    # hubs 0,...,k-2; gateway k-1; x=k. Path k+1,...,n-1.
    for u,v in combinations(range(k+1),2):
        add(u,v)
    for u in range(k+1,n-1):
        add(u,u+1)
    def split(lo, hi, depth):
        if lo >= hi:
            return
        assert depth < h
        size = hi-lo
        b = min(arity-1,size)
        q,r = divmod(size-b,b+1)
        assert q+(r>0) <= arity**(h-depth-1)-1
        pos = lo
        for j in range(b+1):
            end = pos+q+(j<r)
            split(pos,end,depth+1)
            if j < b:
                add(end,(arity-1)*depth+j)
            pos = end+1
        assert pos == hi+1
    split(k+1,n-1,0)
    add(n-1,k-1)
    fast=set(range(k)); slow=set(range(k-1))|{k+1}
    return adj,fast,slow,h


def components(adj,W):
    remaining=set(W)
    while remaining:
        v=remaining.pop(); C={v}; stack=[v]
        while stack:
            u=stack.pop()
            ns=adj[u]&remaining
            remaining.difference_update(ns); C.update(ns); stack.extend(ns)
        yield C


def process(adj,S,psd=True):
    B=set(S); W=set(range(len(adj)))-B; trace=[]
    while W:
        F=set()
        for C in components(adj,W) if psd else [W]:
            # Count only actual blue-white edges, efficiently on small C.
            row={}
            for v in C:
                for u in adj[v]&B:
                    row[u]=v if u not in row else None
            F.update(v for v in row.values() if v is not None)
        if not F:
            return None
        trace.append(F); B.update(F); W.difference_update(F)
    return trace


def verify_family():
    count=0
    for a in range(2,7):
        # Dense small orders and full/near-full capacities at larger depths.
        orders=set(range(a+2,130))
        for h in range(1,5):
            N=a**h+(a-1)*h+2
            if N<=1400: orders.update((N-1,N,N+1))
        for n in sorted(orders):
            adj,S,T,h=graph(n,a)
            k=len(S)
            fast=process(adj,S); slow=process(adj,T)
            assert fast is not None and 1<=len(fast)<=h, (a,n,k,h,fast)
            assert slow is not None and len(slow)==n-k and all(len(F)==1 for F in slow), (a,n,k,h,slow)
            assert len(T)==k
            assert all(v in adj[u] for u,v in combinations(range(k+1),2))
            count+=1
    print('family schedules PASS',count)


def minimum_sets(adj,psd):
    n=len(adj)
    for k in range(n+1):
        good=[]
        for S in combinations(range(n),k):
            trace=process(adj,S,psd)
            if trace is not None:
                good.append((set(S),trace))
        if good:
            return k,good
    raise AssertionError


def verify_atlas():
    import networkx as nx
    graphs=sets=rounds=0
    for G in nx.graph_atlas_g():
        n=len(G)
        if not n: continue
        adj=[set(G[v]) for v in range(n)]
        k,good=minimum_sets(adj,True); p,_=minimum_sets(adj,False)
        t=min(map(lambda x:len(x[1]),good)); L=max(map(lambda x:len(x[1]),good)); e=n-k-L
        d=k+t+e
        assert p<=k+2*e
        assert 2*n+p<=(2*k+p)*(2*p+1)**t
        assert 2*n<=3*d*(4*d+1)**d
        for S,trace in good:
            multi=set().union(*(F for F in trace if len(F)>1))
            assert len(multi)<=2*(n-k-len(trace))
            assert process(adj,S|multi,False) is not None
            B=set(S)
            for F in trace:
                b=len(B); C=list(components(adj,set(range(n))-B))
                assert len(C)<=p+b
                edges=sum(sum(bool(adj[u]&D) for u in B) for D in C)
                assert len(F)<=edges<=p*(b+len(C))<=p*(p+2*b)
                B.update(F); rounds+=1
            sets+=1
        graphs+=1
    print('atlas PASS',graphs,'graphs,',sets,'minimum sets,',rounds,'rounds')

if __name__=='__main__':
    parser=argparse.ArgumentParser(); parser.add_argument('--atlas',action='store_true'); a=parser.parse_args()
    verify_family()
    if a.atlas: verify_atlas()
