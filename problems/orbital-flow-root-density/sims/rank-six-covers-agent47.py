#!/usr/bin/env python3
"""Exhaustive d<=5 free-cover certificate, using NetworkX 3.x.

Generate all cubic bridgeless loopless multigraph kernels through order 10
via open-ear insertion and exact multigraph isomorphism.  For every
nonzero normalized voltage assignment, prove the full shifted comparison
via a short unbalanced cycle (separate cycle-core certificate), a single
crossed edge, or exact deletion-contraction.
"""
from collections import defaultdict, Counter
from functools import lru_cache
from itertools import chain, zip_longest
import networkx as nx

def canon(es):
    vs=sorted(set(chain.from_iterable(es)))
    labels={v:i for i,v in enumerate(vs)}
    return tuple(sorted(tuple(sorted((labels[u],labels[v]))) for u,v in es))

def add_ear(es,i,j,n):
    E=list(es)
    u,v=es[i]
    if i==j:
        E.pop(i)
        E += [(u,n),(n,n+1),(n,n+1),(n+1,v)]
    else:
        a,b=es[j]
        E.pop(j)
        E.pop(i)
        E += [(u,n),(n,v),(a,n+1),(n+1,b),(n,n+1)]
    return canon(E)

def graph(es):
    g=nx.Graph()
    for u,v in es:
        if g.has_edge(u,v):
            g[u][v]['m']+=1
        else:
            g.add_edge(u,v,m=1)
    return g

def grow(gs):
    bins=defaultdict(list)
    seen=set()
    for E in gs:
        n=max(max(e) for e in E)+1
        for i in range(len(E)):
            for j in range(i,len(E)):
                F=add_ear(E,i,j,n)
                if F in seen:
                    continue
                seen.add(F)
                g=graph(F)
                key=nx.weisfeiler_lehman_graph_hash(g,edge_attr='m')
                # The hash is only a bucket index, never an isomorphism test.
                if any(nx.is_isomorphic(g,h,edge_match=lambda a,b:a['m']==b['m'])
                       for h,_ in bins[key]):
                    continue
                bins[key].append((g,F))
    return [E for l in bins.values() for _,E in l]

def cycles(E,k):
    n=max(max(e) for e in E)+1
    adj=[[] for _ in range(n)]
    for i,(u,v) in enumerate(E):
        adj[u].append((v,i))
        adj[v].append((u,i))
    masks=set()
    for s in range(n):
        def visit(u,path,mask):
            for v,i in adj[u]:
                if v==s:
                    if len(path)>=2 and not mask>>i&1:
                        masks.add(mask|1<<i)
                elif v>s and v not in path and len(path)<k:
                    visit(v,path+[v],mask|1<<i)
        visit(s,[s],0)
    return sorted(masks)

def tree_chords(E):
    n=max(max(e) for e in E)+1
    pa=list(range(n))
    def root(x):
        while pa[x]!=x:
            x=pa[x]
        return x
    chords=[]
    tree=[]
    for i,(u,v) in enumerate(E):
        a,b=root(u),root(v)
        if a==b:
            chords.append(i)
        else:
            pa[a]=b
            tree.append(i)
    assert len(tree)==n-1
    return tree,chords

def plus(a,b):
    return tuple(x+y for x,y in zip_longest(a,b,fillvalue=0))

def times(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            c[i+j]+=x*y
    return tuple(c)

@lru_cache(maxsize=500000)
def P(es):
    if not es:
        return (1,)
    # Graph loop factors y.  Graph bridge gives zero.
    for i,(u,v) in enumerate(es):
        if u==v:
            return (0,)+P(canon(es[:i]+es[i+1:]))
    g=nx.MultiGraph()
    g.add_edges_from(es)
    for v,d in g.degree():
        if d==1:
            return (0,)
        if d==2:
            adj=list(g.edges(v,keys=True))
            u,w=adj[0][1],adj[1][1]
            return P(canon(tuple(e for e in es if v not in e)+((u,w),)))
    if list(nx.bridges(g)):
        return (0,)
    comps=list(nx.biconnected_component_edges(nx.Graph(g)))
    if len(comps)>1:
        a=(1,)
        for c in comps:
            ce=set(tuple(sorted(e)) for e in c)
            a=times(a,P(canon(tuple(e for e in es if e in ce))))
        return a
    # Delete or contract a non-loop non-bridge edge, with positive signs.
    u,v=max(set(es),key=lambda e:(es.count(e),-sum(dict(g.degree())[x] for x in e)))
    i=es.index((u,v))
    de=es[:i]+es[i+1:]
    co=tuple((u if x==v else x,u if y==v else y) for x,y in de)
    return plus(P(canon(co)),P(canon(de)))

def switch_classes(E,k=5):
    tree,chords=tree_chords(E)
    nc=len(chords)
    short=[sum(1<<j for j,i in enumerate(chords) if c>>i&1)
           for c in cycles(E,k)]
    g=nx.Graph()
    g.add_edges_from(E[i] for i in tree)
    # cm[i] is the fundamental-cycle parity vector of sole negative edge i.
    cm=[0]*len(E)
    for j,i in enumerate(chords):
        cm[i]|=1<<j
        p=nx.shortest_path(g,*E[i])
        pe={tuple(sorted(e)) for e in zip(p,p[1:])}
        for t in tree:
            if E[t] in pe:
                cm[t]|=1<<j
    cnt=Counter()
    for volt in range(1,1<<nc):
        if any((volt&c).bit_count()%2 for c in short):
            cnt['short']+=1
            continue
        if volt in cm:
            cnt['single']+=1
            continue
        bits=[0]*len(E)
        for j,i in enumerate(chords):
            bits[i]=volt>>j&1
        lift=canon(tuple((2*u+i,2*v+(i^b))
                         for (u,v),b in zip(E,bits) for i in [0,1]))
        p,q=P(lift),P(E)
        d=nc-1
        target=q
        for _ in range(d):
            target=times(target,(1,1))
        diff=tuple(a-b for a,b in zip_longest(p,target,fillvalue=0))
        assert len(p)==2*nc and len(q)==nc+1, (E,volt,p,q)
        assert not any(x<0 for x in diff), (E,volt,p,q,target)
        print('RESIDUAL', E, 'volt',volt,'chords',chords,
              'P_lift',p,'P_base',q,'difference',diff,flush=True)
        cnt['exact']+=1
    return cnt

if __name__=='__main__':
    gs=[((0,1),)*3]
    for n in range(2,11,2):
        counts=Counter()
        for E in gs:
            counts.update(switch_classes(E))
        print('order',n,'kernels',len(gs),'classes',sum(counts.values()),
              'short',counts['short'],'single',counts['single'],
              'exact',counts['exact'],flush=True)
        assert sum(counts.values())==len(gs)*((1<<(n//2+1))-1)
        if n<10:
            gs=grow(gs)
