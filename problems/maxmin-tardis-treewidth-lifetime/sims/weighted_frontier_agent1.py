"""Exact diagnostics for the weighted local-time-list MaxMinTaRDiS frontiers.
All temporal labels are singleton except the explicitly chosen item times.
No external optimization package is required for reverse-reach / cost checks.
"""
from itertools import product
from functools import lru_cache
from random import Random
import networkx as nx

class Builder:
    def __init__(self):
        self.edges=[]; self.weights=[]; self.anchors=[]; self.expensive=[]
    def vertex(self,w=None):
        v=len(self.weights);self.weights.append(w)
        if w is None:self.expensive.append(v)
        return v
    def edge(self,u,v,t):self.edges.append((u,v,t))
    def arc(self,u,v,t1,t2,cleanup=None):
        assert t1<t2
        p=self.vertex();self.edge(u,p,t1);self.edge(p,v,t2)
        if cleanup is not None:self.clean(p,cleanup)
        return p
    def clean(self,v,t):
        a=self.vertex(1);s=self.vertex();self.edge(a,s,1);self.edge(a,v,t);self.anchors.append(a)
    def finish(self,high):
        for v in self.expensive:self.weights[v]=high
        assert all(w>0 for w in self.weights)
        return self

def reverse_masks(n,edges,strict=False):
    rr=[1<<i for i in range(n)]
    for t in sorted({t for u,v,t in edges}):
        es=[(u,v) for u,v,k in edges if k==t]
        if strict:
            out=rr.copy()
            for u,v in es:out[u]|=rr[v];out[v]|=rr[u]
            rr=out
        else:
            g=nx.Graph();g.add_edges_from(es)
            for comp in nx.connected_components(g):
                mask=0
                for v in comp:mask|=rr[v]
                for v in comp:rr[v]=mask
    return rr

def exact_min(b,strict,high):
    """Independent exact branch on uncovered target with fewest available seeds.
    Omit cost >= high: construction supplies a strictly cheaper solution.
    Forced seeds are discovered from singleton affordable reverse sets.
    """
    n=len(b.weights);rr=reverse_masks(n,b.edges,strict)
    allowed=sum(1<<v for v,w in enumerate(b.weights) if w<high)
    req=[r&allowed for r in rr];assert all(req)
    cover=[0]*n
    for j,r in enumerate(req):
        while r:
            bit=r&-r;r-=bit;cover[bit.bit_length()-1]|=1<<j
    @lru_cache(None)
    def f(U):
        if not U:return 0
        vs=[v for v in range(n) if U>>v&1]
        r=req[min(vs,key=lambda v:req[v].bit_count())]
        return min(b.weights[s]+f(U&~cover[s]) for s in range(n) if r>>s&1)
    return f((1<<n)-1),rr

def proper(b):
    seen=set()
    for u,v,t in b.edges:
        if (u,t) in seen or (v,t) in seen:return False
        seen.add((u,t));seen.add((v,t))
    return True

def happy_path(weights,labels):
    """Binary PARTITION, tree, max degree four, tau=8, all variants."""
    assert len(weights)==len(labels)
    m=len(weights);W=sum(weights);M=W+1
    b=Builder();c=[b.vertex(M if j in (0,2*m-1) else 2*M) for j in range(2*m)]
    for v in c:b.clean(v,8)
    for i,(w,t) in enumerate(zip(weights,labels)):
        assert t in (3,6)
        L,R=c[2*i:2*i+2];u=b.vertex();v=b.vertex();x=b.vertex(w);y=b.vertex(w)
        b.clean(u,8)
        b.arc(L,u,1,2,8);b.arc(R,v,1,4,8);b.edge(u,v,t)
        b.arc(u,x,7,8);b.arc(v,y,5,6)
        if i+1<m:
            z=b.vertex();b.arc(R,z,2,3,8);b.arc(c[2*i+2],z,2,4,8)
    A=len(b.anchors);base=A+(2*m-1)*M;high=base+W+1
    b.finish(high)
    S=sum(w for w,t in zip(weights,labels) if t==6)
    expected=base+min(S,W-S)
    assert proper(b)
    G=nx.Graph((u,v) for u,v,t in b.edges)
    assert nx.is_tree(G) and max(dict(G.degree()).values())<=4
    return b,high,expected,base

def star_partition(weights,labels):
    """Binary PARTITION, simple height-three tree, tau=5, strict/nonstrict."""
    W=sum(weights);b=Builder();r=b.vertex(W+1);a=b.vertex(1);b.edge(r,a,3)
    for w,t in zip(weights,labels):
        assert t in (1,4)
        u=b.vertex();v=b.vertex();x=b.vertex(w);y=b.vertex(w)
        b.edge(r,u,t);b.edge(u,v,2);b.edge(v,y,3);b.edge(u,x,5)
    high=3*W+3;b.finish(high)
    S=sum(w for w,t in zip(weights,labels) if t==4)
    expected=1+min(W+S,2*W-S)
    assert nx.is_tree(nx.Graph((u,v) for u,v,t in b.edges))
    return b,high,expected

def unary_star(weights,bins,capacity,labels):
    """Unary Bin Packing, tree, tau=2b+3, strict/nonstrict."""
    assert sum(weights)==bins*capacity
    W=sum(weights);L=2*bins+3
    d=list(range(bins,0,-1));K=bins*W+capacity*sum(d)+1
    b=Builder();r=b.vertex()
    for j in range(1,bins+1):
        a=b.vertex(K+capacity*sum(d[j-1:]));b.clean(a,L);b.arc(a,r,2*j-1,2*j,L)
    for w,j in zip(weights,labels):
        assert 1<=j<=bins
        u=b.vertex();b.clean(u,L);b.edge(r,u,2*j+1)
        for s in range(1,bins+1):
            x=b.vertex(w);b.arc(u,x,2*s+2,2*s+3)
    A=len(b.anchors);high=A+2*K+1;b.finish(high)
    loads=[sum(w for w,j in zip(weights,labels) if j==l) for l in range(1,bins+1)]
    suffix=[sum(d[l]*(capacity-loads[l]) for l in range(j,bins)) for j in range(bins)]
    T=A+K+bins*W;expected=T+min(suffix)
    assert (expected>=T)==all(x==capacity for x in loads)
    assert nx.is_tree(nx.Graph((u,v) for u,v,t in b.edges))
    return b,high,expected,T

def unary_happy(weights,bins,labels):
    """Unary Bin Packing, bounded pathwidth and proper schedule, tau=O(b)."""
    m=len(weights);W=sum(weights);K=W+1
    b=Builder();h=[[b.vertex(K) for _ in range(bins)] for _ in weights]
    arcs=[];soft=[];varedges=[];vararcs=[]
    # all fixed incidence arcs: their directed endpoint graph is bipartite.
    for i,(w,j) in enumerate(zip(weights,labels)):
        s=b.vertex()
        for q in range(bins):arcs.append((h[i][q],s))
        u=b.vertex();v=b.vertex();b.clean(u,12*bins+4);b.clean(v,12*bins+4)
        a=[b.vertex(w) for q in range(bins)];soft.append(a)
        for q in range(bins):
            for k in range(bins):
                if q!=k:arcs.append((h[i][q],a[k]))
            vararcs.append((h[i][q],u,8*bins+4*q+1,8*bins+4*q+2))
            vararcs.append((v,a[q],8*bins+4*q+4,8*bins+4*q+5))
        varedges.append((u,v,8*bins+4*(j-1)+3))
        if i+1<m:
            for q in range(bins):
                z=b.vertex()
                for k in range(bins):
                    if k!=q:arcs.append((h[i][k],z))
                arcs.append((h[i+1][q],z))
    # greedy proper coloring of the incidence graph, degree <= 2b.
    used={};late=12*bins+4
    for u,v in arcs:
        a=used.setdefault(u,set());c=used.setdefault(v,set())
        t=next(t for t in range(1,4*bins+1) if t not in a|c)
        a.add(t);c.add(t);b.arc(u,v,t,4*bins+t,late)
    for u,v,s,t in vararcs:b.arc(u,v,s,t,late)
    for u,v,t in varedges:b.edge(u,v,t)
    for group in h:
        for v in group:b.clean(v,late)
    A=len(b.anchors);base=A+m*K;high=base+W+1;b.finish(high)
    loads=[sum(w for w,j in zip(weights,labels) if j==l) for l in range(1,bins+1)]
    expected=base+W-max(loads)
    assert proper(b)
    return b,high,expected

def run():
    rng=Random(3112026);counts=[0,0,0,0]
    for n in range(1,7):
        for _ in range(6):
            ws=[rng.randrange(1,20) for i in range(n)]
            for bits in product((0,1),repeat=n):
                b,H,expect=star_partition(ws,[1+3*j for j in bits])
                for strict in (False,True):assert exact_min(b,strict,H)[0]==expect
                counts[0]+=1
                b,H,expect,_=happy_path(ws,[3+3*j for j in bits])
                got,rr=exact_min(b,True,H);assert got==expect,(ws,bits,got,expect)
                assert reverse_masks(len(b.weights),b.edges,False)==rr
                counts[1]+=1
    for bins in (2,3,4):
        for n in (2,3,4):
            for _ in range(3):
                ws=[rng.randrange(1,6) for i in range(n)];W=sum(ws);ws[-1]+=(-W)%bins;C=sum(ws)//bins
                choices=list(product(range(1,bins+1),repeat=n));rng.shuffle(choices)
                for labels in choices[:min(len(choices),40)]:
                    b,H,expect,T=unary_star(ws,bins,C,labels)
                    for strict in (False,True):assert exact_min(b,strict,H)[0]==expect,(ws,bins,labels,strict)
                    counts[2]+=1
                    # exact check on all proper schedules; n,bins small enough.
                    b,H,expect=unary_happy(ws,bins,labels)
                    got,rr=exact_min(b,True,H);assert got==expect,(ws,bins,labels,got,expect)
                    assert reverse_masks(len(b.weights),b.edges,False)==rr
                    counts[3]+=1
    print('PASS: binary star, Happy tree path, unary star, unary Happy:',counts)

if __name__=='__main__':run()
