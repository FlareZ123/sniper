#!/usr/bin/env python3
"""Exact diagnostics for the weighted semi-cutting Voronoi/MST theorem.
Dependencies: Python 3, NetworkX (atlas only; all distances integral).
Usage: python semicut_voronoi_agent12.py [--random N] [--no-atlas]
"""
from collections import defaultdict
from itertools import combinations, product
from heapq import heappop, heappush
import argparse, random, math
import networkx as nx

INF = math.inf

def distances(vertices, edges, source, clean=False):
    adj = {v: [] for v in vertices}
    for x, y, w, marked in edges:
        if clean and marked: continue
        adj[x].append((y,w)); adj[y].append((x,w))
    d = {v: INF for v in vertices}; d[source] = 0
    q = [(0,source)]
    while q:
        a,x = heappop(q)
        if a != d[x]: continue
        for y,w in adj[x]:
            b = a+w
            if b < d[y]: d[y]=b; heappush(q,(b,y))
    return d

def components(vertices, edges):
    par = {v:v for v in vertices}
    def root(x):
        while par[x] != x:
            par[x] = par[par[x]]; x=par[x]
        return x
    for x,y,*_ in edges: par[root(x)] = root(y)
    groups=defaultdict(set)
    for x in vertices: groups[root(x)].add(x)
    return list(groups.values())

def rank(vertices, edges):
    return len(vertices)-len(components(vertices,[e for e in edges if e[3]]))

def potential(vertices, edges, terminals, rng=None):
    """Lift the clean-star/pure-terminal-component reductions exactly."""
    if len(terminals)==1:
        assert rank(vertices,edges)==0
        return distances(vertices,edges,next(iter(terminals)),True)
    marked=[e for e in edges if e[3]]
    ports={v for x,y,*_ in marked for v in (x,y)}
    choices=[(0,t) for t in sorted(terminals-ports)]
    choices += [(1,c) for c in components(vertices,marked) if len(c)>1 and c<=terminals]
    assert choices
    typ,val = rng.choice(choices) if rng else choices[0]
    if typ==0:
        t=val
        eps=min(w for x,y,w,m in edges if t in (x,y))
        merged={t}|{y if x==t else x for x,y,w,m in edges if t in (x,y) and w==eps}
        assert merged&terminals=={t}
        representative=t
    else:
        merged=val; representative=min(merged); eps=0; t=None
    mp={v:representative if v in merged else v for v in vertices}
    vs=set(mp.values()); ts={mp[v] for v in terminals}; es=[]
    for x,y,w,m in edges:
        if mp[x]==mp[y]: continue
        z=w-(eps if t in (x,y) else 0)
        assert z>0
        es.append((mp[x],mp[y],z,m))
    assert rank(vs,es)==len(ts)-1
    p=potential(vs,es,ts,rng)
    return {v:p[mp[v]]-(eps if v==t else 0) for v in vertices}

def norm(p,t):
    return {v:x-p[t] for v,x in p.items()}

def check(vertices, edges, T, rng, stats):
    k=len(T); marks=[e for e in edges if e[3]]
    if rank(vertices,edges)!=k-1: return
    pairs=list(combinations(sorted(T),2))
    H={t:distances(vertices,edges,t,True) for t in T}
    G={t:distances(vertices,edges,t) for t in T}
    if any(not G[a][b]<H[a][b] for a,b in pairs): return
    stats['tight']+=1
    p=norm(potential(vertices,edges,T),min(T))
    assert all(v<INF for v in p.values())
    for _ in range(2): assert p==norm(potential(vertices,edges,T,rng),min(T))
    N={v:{t for t in T if p[t]+H[t][v]==p[v]} for v in vertices}
    for v in vertices:
        assert p[v]==min(p[t]+H[t][v] for t in T) and N[v]
        if v in T: assert N[v]=={v}
    for x,y,w,m in edges:
        assert abs(p[x]-p[y])<=w
        if m: assert p[x]==p[y]
    W={(a,b):p[a]+p[b]+G[a][b] for a,b in pairs}
    def weight(a,b): return W[min(a,b),max(a,b)]
    P=sorted({v for x,y,*_ in marks for v in (x,y)})
    comps=[c for c in components(vertices,marks) if len(c)>1]
    C={v:i for i,c in enumerate(comps) for v in c}
    assert len(P)==k+len(comps)-1
    for choices in product(*(sorted(N[v]) for v in P)):
        r=dict(zip(P,choices)); stats['assignments']+=1
        inc=nx.MultiGraph(); inc.add_nodes_from(('t',t) for t in T); inc.add_nodes_from(('c',i) for i in range(len(comps)))
        inc.add_edges_from((('t',r[v]),('c',C[v])) for v in P)
        assert nx.is_tree(inc)
        # Every terminal cut, including singleton cuts and tied marks.
        t0=min(T); other=sorted(T-{t0})
        for mask in range((1<<len(other))-1):
            A={t0}|{t for i,t in enumerate(other) if mask>>i&1}
            cross=[2*p[x]+w for x,y,w,m in marks if (r[x] in A)!=(r[y] in A)]
            assert cross
            z=min(cross)
            assert z==min(weight(a,b) for a in A for b in T-A)
            stats['cuts']+=1
        if len(marks)==k-1:
            for i,(x,y,w,m) in enumerate(marks):
                a,b=r[x],r[y]
                assert a!=b and weight(a,b)==2*p[x]+w
                assert H[a][x]+w+H[b][y]==G[a][b]
                stats['private']+=1
    if len(marks)!=k-1: return
    stats['forest']+=1
    # Eligible terminal edges are those joining different strict-lower clusters.
    by=defaultdict(list)
    for a,b in pairs: by[weight(a,b)].append((a,b))
    prev=[]; eligible=set()
    count=1
    for w in sorted(by):
        cc=components(T,prev); idx={v:i for i,c in enumerate(cc) for v in c}
        multi=nx.MultiGraph(); multi.add_nodes_from(range(len(cc)))
        for a,b in by[w]:
            if idx[a]!=idx[b]:
                eligible.add((a,b)); multi.add_edge(idx[a],idx[b])
        for c in nx.connected_components(multi):
            if len(c)==1: continue
            ids=sorted(c); lap=[[0]*len(ids) for _ in ids]; ix={v:i for i,v in enumerate(ids)}
            for a,b in multi.subgraph(c).edges():
                i,j=ix[a],ix[b]; lap[i][i]+=1;lap[j][j]+=1;lap[i][j]-=1;lap[j][i]-=1
            count*=bareiss([row[:-1] for row in lap[:-1]])
        prev.extend(by[w])
    support={}; predicted=1
    for i,(x,y,w,m) in enumerate(marks):
        predicted*=len(N[x])*len(N[y])
        for a,b in product(N[x],N[y]):
            q=tuple(sorted((a,b))); assert a!=b and q not in support
            support[q]=i
    assert set(support)==eligible and predicted==count
    for (a,b),i in support.items():
        possible=[]
        for j,(x,y,w,m) in enumerate(marks):
            if min(G[a][x]+w+G[b][y],G[a][y]+w+G[b][x])==G[a][b]: possible.append(j)
        assert possible==[i]
    stats['mst_pairs']+=len(support)

def bareiss(a):
    if not a: return 1
    a=[row[:] for row in a]; n=len(a); d=1
    for k in range(n-1):
        q=a[k][k]; assert q>0
        for i in range(k+1,n):
            for j in range(k+1,n):
                x=a[i][j]*q-a[i][k]*a[k][j]; assert x%d==0; a[i][j]=x//d
        for i in range(k+1,n): a[i][k]=0
        d=q
    return a[-1][-1]

def main():
    ap=argparse.ArgumentParser(); ap.add_argument('--random',type=int,default=30000);ap.add_argument('--no-atlas',action='store_true'); args=ap.parse_args()
    rng=random.Random(12122026); stats=defaultdict(int)
    if not args.no_atlas:
        for G in nx.graph_atlas_g():
            n=len(G)
            if not 2<=n<=6 or not nx.is_connected(G): continue
            V=set(G); E=list(G.edges())
            for k in range(2,n+1):
                for T in combinations(V,k):
                    for F in combinations(E,k-1):
                        F=set(F); edges=[(x,y,1,(x,y) in F) for x,y in E]
                        check(V,edges,set(T),rng,stats)
        print('atlas',dict(stats),flush=True)
    for _ in range(args.random):
        n=rng.randrange(2,10); V=set(range(n)); E=[]
        # A connected random tree, independent extra edges and parallel edges.
        for i in range(1,n): E.append((i,rng.randrange(i),rng.randrange(1,10)))
        for i,j in combinations(V,2):
            if rng.random()<.25: E.append((i,j,rng.randrange(1,10)))
        k=rng.randrange(2,n+1); T=set(rng.sample(sorted(V),k))
        # Include cardinality-tight and cyclic rank-tight samples.
        m=min(len(E),k-1+rng.choice([0,0,0,1,2]))
        F=set(rng.sample(range(len(E)),m)); edges=[(*e,i in F) for i,e in enumerate(E)]
        check(V,edges,T,rng,stats)
    print('total',dict(stats),flush=True)
if __name__=='__main__': main()
