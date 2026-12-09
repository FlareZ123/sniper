#!/usr/bin/env python3
"""Exact enumeration of subcubic connected block graphs and rooted bearing decks."""
from collections import defaultdict, deque
from functools import lru_cache
from itertools import combinations_with_replacement, product
import argparse

@lru_cache(None)
def partitions(n, k, lo=1):
    if k == 0:
        return ((),) if n == 0 else ()
    return tuple((a,)+p for a in range(lo,n//k+1) for p in partitions(n-a,k-1,a))

@lru_cache(None)
def blocks(n, c):
    # A child block of c+1 vertices uses c degree units at each vertex.
    out=set()
    for sizes in partitions(n,c):
        for children in product(*(rooted(s,3-c) for s in sizes)):
            out.add(tuple(sorted(children)))
    return tuple(sorted(out))

@lru_cache(None)
def rooted(n, cap):
    if n==1: return ((),)
    out=set()
    for k in range(1,cap+1):
        for costs in range(k,cap+1):
            for cs in partitions(costs,k):
                # cs nondecreasing. All positive child-block orders must sum n-1.
                for ss in compositions(n-1,k):
                    if any(s<c for s,c in zip(ss,cs)): continue
                    for bs in product(*(blocks(s,c) for s,c in zip(ss,cs))):
                        out.add(tuple(sorted(bs)))
    return tuple(sorted(out))

@lru_cache(None)
def compositions(n,k):
    if k==0: return ((),) if n==0 else ()
    return tuple((a,)+p for a in range(1,n-k+2) for p in compositions(n-a,k-1))

def graph(code):
    adj=[]; incident=[]; cliques=[]
    def vertex(c):
        v=len(adj);adj.append(set());incident.append([])
        for block in c:
            members=[v]+[vertex(child) for child in block]
            j=len(cliques);cliques.append(members)
            for a in members:
                incident[a].append(j);adj[a].update(b for b in members if b!=a)
        return v
    vertex(code)
    return adj,incident,cliques

def canonical(inc,cliques):
    @lru_cache(None)
    def rec(v,parent):
        return tuple(sorted(tuple(sorted(rec(w,b) for w in cliques[b] if w!=v)) for b in inc[v] if b!=parent))
    return min(rec(v,-1) for v in range(len(inc)))

def deck(adj):
    def tree(root):
        parent={root:-1};children=[[] for _ in adj];q=deque([root]);dist={root:0}
        while q:
            u=q.popleft()
            for v in adj[u]:
                if v not in parent:
                    parent[v]=u;children[u].append(v);q.append(v);dist[v]=dist[u]+1
                elif dist[v]==dist[u]+1:
                    assert parent[v]==u, 'not geodetic'
        def enc(u): return '('+''.join(sorted(enc(v) for v in children[u]))+')'
        assert len(parent)==len(adj)
        return enc(root)
    return tuple(sorted(tree(v) for v in range(len(adj))))

def edges(a): return [(u,v) for u,ns in enumerate(a) for v in sorted(ns) if u<v]

def census(limit):
    for n in range(1,limit+1):
        graphs={}; fibers=defaultdict(list)
        for c in rooted(n,3):
            a,i,b=graph(c);assert max(map(len,a))<=3
            canon=canonical(i,b)
            if canon in graphs: continue
            graphs[canon]=a;fibers[deck(a)].append(canon)
        ambiguous=[f for f in fibers.values() if len(f)>1]
        print(n,len(rooted(n,3)),len(graphs),len(fibers),len(ambiguous),max(map(len,fibers.values())),flush=True)
        if ambiguous and n==limit:
            for c in ambiguous[0]: print(edges(graphs[c]),flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--limit',type=int,default=14);census(p.parse_args().limit)
