#!/usr/bin/env python3
"""Exact small-DAG diagnostics for Agent23's hypergraph depth transfers."""
from itertools import combinations
from collections import deque


def depth(n, arcs, removed=0):
    lev = [0]*n
    for v in range(n):
        if not (removed >> v & 1):
            lev[v] = 1+max((lev[u] for u,w in arcs if w == v and not (removed >> u & 1)), default=0)
    return max(lev, default=0)


def encode(n, arcs, triangular):
    parents = [[u for u,w in arcs if w == v] for v in range(n)]
    d = max(map(len, parents))
    assert n >= 2 and d >= 1 and all(v-1 in parents[v] for v in range(1,n))
    es = []
    groups = [set((2*v,2*v+1)) for v in range(n)]
    if triangular:
        assert d <= 2
        size = 2*n
        seeds = {0,1}
        for v in range(1,n):
            p = parents[v]
            if len(p)==1:
                for a in range(2): es.append({2*p[0],2*p[0]+1,2*v+a})
            else:
                a,b = size,size+1
                size += 2
                groups[v].update((a,b))
                es += [{2*p[0],2*p[0]+1,a}, {2*p[1],2*p[1]+1,b}, {a,b,2*v}, {a,b,2*v+1}]
    else:
        size = 2*n+2*d-2
        anchors = list(range(2*n,size))
        seeds = {0,1,*anchors}
        for v in range(1,n):
            p = parents[v]
            base = {2*u+a for u in p for a in range(2)} | set(anchors[:2*(d-len(p))])
            for a in range(2): es.append(base | {2*v+a})
    assert len({frozenset(e) for e in es}) == len(es)
    r = 3 if triangular else 2*d+1
    assert all(len(e)==r for e in es) and len(seeds)==r-1
    return size, [sum(1<<v for v in e) for e in es], sum(1<<v for v in seeds), [sum(1<<v for v in g) for g in groups]


def propagate(x, es):
    y = 0
    for e in es:
        w = e & ~x
        if w and not w & (w-1): y |= w
    return y


def close(x, es):
    while True:
        y = x | propagate(x,es)
        if y==x: return x
        x = y


def burn_exact(size, es):
    full = (1<<size)-1
    levels = {0}
    for t in range(1,size+1):
        new=set()
        for x in levels:
            y=x|propagate(x,es)
            if y==full: return t
            w=full^y
            while w:
                b=w&-w;w-=b
                if y|b==full: return t
                new.add(y|b)
        levels=new
    assert False


def lower(n, arcs):
    # Any schedule's source groups S require T>=|S| and >=depth(D-S).
    return min(max(s.bit_count(),depth(n,arcs,s)) for s in range(1<<n))


def all_dags(n, maxdeg=None):
    req=[(v-1,v) for v in range(1,n)]
    opt=[(u,v) for v in range(n) for u in range(v-1)]
    for mask in range(1<<len(opt)):
        a=req+[e for i,e in enumerate(opt) if mask>>i&1]
        if maxdeg is None or all(sum(w==v for u,w in a)<=maxdeg for v in range(n)): yield a


def bit_cut(n, arcs, q):
    p=(n-1).bit_length()
    groups=[[] for _ in range(p)]
    for u,v in arcs: groups[(u^v).bit_length()-1].append((u,v))
    cuts=sorted(range(p),key=lambda j:len(groups[j]))[:q]
    removed=sum(1<<v for v in set(v for j in cuts for u,v in groups[j]))
    assert removed.bit_count()*p <= q*len(arcs)
    assert depth(n,arcs,removed)<=1<<(p-q)
    def project(x):
        return sum(((x>>j)&1)<<i for i,j in enumerate(j for j in range(p) if j not in cuts))
    assert all(project(u)<project(v) for u,v in arcs if not (removed>>u&1 or removed>>v&1))


if __name__=='__main__':
    cuts=encs=opt=0
    for n in range(2,7):
        for arcs in all_dags(n):
            for q in range((n-1).bit_length()+1): bit_cut(n,arcs,q);cuts+=1
            for tri in (False,True):
                if tri and max(sum(w==v for u,w in arcs) for v in range(n))>2:continue
                size,es,seeds,groups=encode(n,arcs,tri)
                full=(1<<size)-1
                assert close(seeds,es)==full
                encs+=1
                if size<=15:
                    assert burn_exact(size,es)>=lower(n,arcs)
                    opt+=1
    print('PASS',cuts,'bit cuts;',encs,'encodings;',opt,'exact round minima')
