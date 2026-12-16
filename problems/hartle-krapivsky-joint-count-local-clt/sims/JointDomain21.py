#!/usr/bin/env python3
"""Finite witnesses for the exact rate-domain constructive proof.
The arbitrary-size argument is in the manuscript; these are exact graph checks.
"""
from collections import Counter, deque
from heapq import heapify, heappop, heappush
from random import Random


def add_vertex(G):
    v=len(G); G.append([]);return v

def edge(G,u,v):
    G[u].append(v);G[v].append(u)

def leaf(G,v):
    w=add_vertex(G);edge(G,v,w)

def module(G,profile,p):
    """A core tree with p external port stubs, then prescribed leaf children."""
    n=len(profile);ports=[i for i,(r,l) in enumerate(profile) if r>=2][:p]
    assert len(ports)==p
    ds=[r-int(i in ports) for i,(r,l) in enumerate(profile)]
    assert min(ds)>=1 and sum(ds)==2*(n-1)
    vertices=[add_vertex(G) for _ in ds]
    pr=[i for i,d in enumerate(ds) for _ in range(d-1)]
    heap=[i for i,d in enumerate(ds) if d==1];heapify(heap)
    for i in pr:
        v=heappop(heap);edge(G,vertices[i],vertices[v]);ds[i]-=1;ds[v]-=1
        if ds[i]==1:heappush(heap,i)
    u=heappop(heap);v=heappop(heap);edge(G,vertices[u],vertices[v])
    for v,(r,l) in zip(vertices,profile):
        for _ in range(l):leaf(G,v)
    return [vertices[i] for i in ports],dict(zip(vertices,profile))

def balanced(base,H):
    assert sum(r-2 for r,l in base)==0
    v=next(x for x in base if x[0]==1);plus=base.copy();plus.remove(v);minus=base+[v]
    G=[];ports=[];expect={}
    for i in range(2**(H+1)-1):
        prof,p=(base,2) if i==0 else ((plus,3) if i<2**H-1 else (minus,1))
        po,ex=module(G,prof,p);ports.append(po);expect.update(ex)
        if i:
            parent=(i-1)//2
            edge(G,po[0],ports[parent][(i-1)%2+(parent!=0)])
    return G,expect

def hubbed(base,repeats,A):
    """A block of a rooted core forest, connected to the single hub."""
    b=-sum(r-2 for r,l in base);assert b>0
    G=[[]];expect={}
    for _ in range(repeats):
        slots=deque([0]*b)
        for r,l in sorted(base,reverse=True):
            v=add_vertex(G);edge(G,slots.popleft(),v);expect[v]=(r,l)
            slots.extend([v]*(r-1))
            for _ in range(l):leaf(G,v)
        assert not slots
        for _ in range(A):leaf(G,0)
    expect[0]=(b*repeats,A*repeats)
    return G,expect

def check(G,expect):
    N=len(G); assert sum(map(len,G))==2*(N-1)
    par=[-2]*N;par[0]=-1;order=[0]
    for v in order:
        for u in G[v]:
            if u==par[v]:continue
            assert par[u]==-2;par[u]=v;order.append(u)
    assert len(order)==N
    types=Counter()
    for v,nb in enumerate(G):
        k=len(nb);l=sum(len(G[u])==1 for u in nb)
        if v in expect:
            assert (k-l,l)==expect[v] and k>=2,(v,k,l,expect[v])
        else: assert k==1
        types[k,l]+=1
    L=types[1,0];C=N-L
    for K in range(1,7):
        known={(k,l):c for (k,l),c in types.items() if 2<=k<=K and l<k}
        h=N-L-sum(known.values())
        A=L-sum(l*c for (k,l),c in known.items())
        B=2*C-sum((k-l)*c for (k,l),c in known.items())
        assert min(h,A)>=0 and B>=h and A+B>=(K+1)*h
        R=sum(c for (k,l),c in types.items() if k>=2 and k-l==1)
        R0=sum(c for (k,l),c in known.items() if k-l==1)
        assert R<=R0+min(h,A//K)
    size=[1]*N
    for v in reversed(order[1:]):size[par[v]]+=size[v]
    assert size[0]==N
    return sum(s.bit_length() for s in size)

def main():
    rng=Random(20261213);total=0;max_ratio=0
    for _ in range(20):
        high=[(rng.randrange(3,8),rng.randrange(4)) for i in range(3+rng.randrange(4))]
        one=[(1,rng.randrange(1,5)) for i in range(sum(r-2 for r,l in high))]
        base=high+one+[(2,rng.randrange(4)) for i in range(rng.randrange(5))]
        for H in range(1,5):
            G,p=balanced(base,H);s=check(G,p);max_ratio=max(max_ratio,s/len(G));total+=1
        extra=base+[(1,rng.randrange(1,5)) for i in range(rng.randrange(1,5))]
        for A in [0,5]:
            G,p=hubbed(extra,10,A);s=check(G,p);max_ratio=max(max_ratio,s/len(G));total+=1
    print('PASS',total,'exact constructed trees,',6*total,'cutoff inequalities; max hook bit sum/N',max_ratio)
if __name__=='__main__':main()
