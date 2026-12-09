#!/usr/bin/env python3
"""Exact domination-polynomial branch states and product-power recurrence."""
from functools import lru_cache
import networkx as nx

def trim(a):
    a=list(a)
    while a and not a[-1]: a.pop()
    return tuple(a)
def add(a,b):
    return trim((a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b))))
def sub(a,b): return add(a,tuple(-v for v in b))
def mul(a,b):
    if not a or not b: return ()
    r=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b): r[i+j]+=x*y
    return trim(r)
def prod(a):
    r=(1,)
    for b in a:r=mul(r,b)
    return r
def der(a): return tuple(i*a[i] for i in range(1,len(a)))
def shift(a,k=1): return (0,)*k+a if a else ()

@lru_cache(None)
def states(shape):
    ch=[states(s) for s in shape]
    A=shift(prod(add(add(a,b),c) for a,b,c in ch))
    Q=prod(add(a,b) for a,b,c in ch)
    C=prod(b for a,b,c in ch)
    B=sub(Q,C)
    assert all(v>=0 for v in A+B+C)
    return A,B,C

def branch(shape):
    A,B,C=states(shape); Q=add(A,B); P=add(Q,C)
    return P,Q,B
def starstem(t):return (((),)*t,)
def prod_int(a):
    r=1
    for v in a:r*=v
    return r

def powerprod(factors):
    """Ordinary exact coefficient recurrence; no huge-base radix extraction."""
    fs=[]; offset=0; deg=0; h0=1
    for f,m in factors:
        if m==0: continue
        if not f:return ()
        z=next(i for i,v in enumerate(f) if v)
        offset+=m*z; f=f[z:]; deg+=m*(len(f)-1); h0*=f[0]**m
        if len(f)>1: fs.append((f,m))
    if not fs:return shift((h0,),offset)
    A=prod(f for f,m in fs)
    B=()
    for i,(f,m) in enumerate(fs):
        term=mul(der(f),prod(g for j,(g,k) in enumerate(fs) if j!=i))
        B=add(B,tuple(m*v for v in term))
    h=[h0]
    for k in range(1,deg+1):
        num=sum(B[j]*h[k-1-j] for j in range(min(k,len(B))))-sum(A[j]*(k-j)*h[k-j] for j in range(1,min(k,len(A))))
        q,r=divmod(num,k*A[0]); assert r==0 and q>=0
        h.append(q)
    assert sum(h)==prod_int(sum(f)**m for f,m in fs)*h0//prod_int(f[0]**m for f,m in fs)
    return shift(tuple(h),offset)

def domination(types):
    ps=[];qs=[];bs=[]
    for s,m in types:
        p,q,b=branch(s);ps.append((p,m));qs.append((q,m));bs.append((b,m))
    P,Q,B=powerprod(ps),powerprod(qs),powerprod(bs)
    T=sub(add(shift(P),Q),B); Tp=add(shift(mul((1,1),P)),shift(Q))
    assert min(T)>=0 and min(Tp)>=0
    return T,Tp

def mode(a):
    M=max(a); modes=tuple(i for i,v in enumerate(a) if v==M)
    u=all(a[i]<=a[i+1] for i in range(modes[0])) and all(a[i]>=a[i+1] for i in range(modes[-1],len(a)-1)) and modes==tuple(range(modes[0],modes[-1]+1))
    return modes,u

def brute(shape):
    G=nx.Graph();G.add_node(0)
    def build(s,v):
        for c in s:
            w=len(G);G.add_edge(v,w);build(c,w)
    build(shape,0); n=len(G); statesv=[[0]*(n+1) for _ in range(3)]
    nb=[sum(1<<j for j in G[i]) for i in range(n)]
    for m in range(1<<n):
        undom=[i for i in range(n) if not m>>i&1 and not nb[i]&m]
        if not undom:
            statesv[0 if m&1 else 1][m.bit_count()]+=1
        elif undom==[0]:statesv[2][m.bit_count()]+=1
    return tuple(trim(a) for a in statesv)

def shape_at(G,v,parent=-1): return tuple(sorted(shape_at(G,w,v) for w in G[v] if w!=parent))
def size(s): return 1+sum(size(c) for c in s)

def main():
    t=0
    for n in range(1,9):
        gs=[nx.empty_graph(1)] if n==1 else nx.nonisomorphic_trees(n)
        shapes={shape_at(G,v) for G in gs for v in G}
        for s in shapes:assert states(s)==brute(s);t+=1
    a,b=domination([(starstem(8),127),(starstem(9),517)])
    assert len(a)==6959 and len(b)==6960
    assert mode(a)==((3805,),True) and mode(b)==((3807,),True)
    print('rooted branch brute checks',t)
    print('orders',len(a)-1,len(b)-1,'unique modes',mode(a),mode(b))
    print('adjacent exact signs',a[3805]>a[3804],a[3805]>a[3806],b[3807]>b[3806],b[3807]>b[3808])
if __name__=='__main__':main()
