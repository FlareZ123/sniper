#!/usr/bin/env python3
"""Exact arithmetic and small-graph diagnostics for the 208/151 bound.
Requires Python 3 and NetworkX only for the graph diagnostics. All-size
mathematical proof is independent of the finite tests.
"""
from fractions import Fraction as Q
from functools import lru_cache
import random
import networkx as nx

C=Q(151,208)
BETA=6*C-4
A=16*C-9
B=(20*C+5)/7
S=8*C-2

def f(x):
    x=Q(x)
    if x<=1: return x
    if x<=Q(5,4): return 1+A*(x-1)
    if x<=Q(7,4): return 1+A/4+B*(x-Q(5,4))
    if x<=2: return 1+A/4+B/2+S*(x-Q(7,4))
    j=max(4,(2*x+Q(1,2)).__floor__())
    return j*x-Q(j*j,4)

def arithmetic():
    assert 1<A<B<S<4
    assert f(2)==4 and f(Q(3,2))==Q(489,208)
    assert 1+A-2*BETA==4*C
    assert f(Q(3,2))+Q(3,2)*B==9*C
    assert f(2)+2*S==16*C
    assert 0<BETA<2
    for d in range(3,1001):
        assert 2*d*f(Q(d,2))>=C*Q(d*(2*d*d+1),3)
        if d>=5: assert f(Q(d,2))+Q(d*d,2)>=C*d*d
        if d>=4: assert d+BETA>=C*(d+2)
    for j in range(1001): assert f(j)==j*j

def check(g):
    n=len(g)
    adj=tuple(sum(1<<int(w) for w in g[v]) for v in range(n))
    full=(1<<n)-1
    def bits(m):
        while m:
            b=m&-m; yield b.bit_length()-1; m-=b
    def deg(v,m): return (adj[v]&m).bit_count()
    @lru_cache(None)
    def comp(m):
        out=[]
        while m:
            seen=m&-m; q=seen
            while q:
                b=q&-q; q-=b
                fresh=adj[b.bit_length()-1]&m&~seen
                seen|=fresh; q|=fresh
            out.append(seen);m^=seen
        return tuple(out)
    @lru_cache(None)
    def loads(m):
        if not m:return (Q(0),)*n
        best=None; W=0; s=m
        while s:
            twodeg=sum(deg(v,m)+deg(v,m^s) for v in bits(s))
            v=Q(twodeg,2*s.bit_count())
            if best is None or v<best: best=v;W=s
            elif v==best:W|=s
            s=(s-1)&m
        tail=list(loads(m^W))
        for v in bits(W):tail[v]=best
        return tuple(tail)
    @lru_cache(None)
    def potential(m):
        l=loads(m)
        return sum(f(l[v]) for v in bits(m))+BETA*sum(all(deg(v,j)==2 for v in bits(j)) for j in comp(m))
    @lru_cache(None)
    def costs(m):
        if not m:return 0,0
        vs=list(bits(m));d=min(deg(v,m) for v in vs)
        vals=[(v,deg(v,m),costs(m^(1<<v))) for v in vs]
        return max(d*d+z[0] for _,k,z in vals if k==d),min(k*k+z[1] for _,k,z in vals)
    D,O=costs(full)
    assert C*D<=O,(g.edges(),D,O)
    batches=0
    for m in range(1,full+1):
        if len(comp(m))!=1:continue
        vs=list(bits(m));d=min(deg(v,m) for v in vs)
        if d<2:continue
        assert potential(m)<=costs(m)[1]
        if all(deg(v,m)==2 for v in vs):continue
        complete_bipartite=(len(vs)==2*d and all(deg(v,m)==d for v in vs) and nx.is_bipartite(g.subgraph(vs)))
        if complete_bipartite:
            assert C*costs(m)[0]<=potential(m);continue
        for v in vs:
            if deg(v,m)!=d:continue
            j=m^(1<<v)
            before=loads(m);after=loads(j)
            assert all(after[w]<=before[w] for w in bits(j))
            if d>=3:
                assert min(after[w] for w in bits(j))>=Q(d,2)-Q(1,4)
                assert potential(m)-potential(j)>=C*d*d
            else:
                l=0
                while j:
                    w=min(bits(j),key=lambda w:deg(w,j))
                    if deg(w,j)>=2:break
                    assert deg(w,j)==1
                    j^=1<<w;l+=1
                assert j
                assert potential(m)-potential(j)>=C*(4+l)
            batches+=1
    return batches

if __name__=='__main__':
    arithmetic()
    graphs=[g for g in nx.graph_atlas_g() if not any(nx.triangles(g).values())]
    r=random.Random(151208)
    for _ in range(45):
        a=r.randrange(2,6);b=r.randrange(2,6);p=r.random()
        g=nx.Graph();g.add_nodes_from(range(a+b));g.add_edges_from((i,a+j) for i in range(a) for j in range(b) if r.random()<p)
        graphs.append(g)
    for d in range(2,6):graphs.append(nx.complete_bipartite_graph(d,d))
    print('arithmetic PASS; graphs',len(graphs),'connected core batches',sum(check(g) for g in graphs),'PASS')
