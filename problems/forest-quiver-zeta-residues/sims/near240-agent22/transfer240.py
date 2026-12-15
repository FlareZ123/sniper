#!/usr/bin/env python3
"""General core transfer and exact valuation."""
from collections import Counter,defaultdict
from itertools import product,combinations
from functools import lru_cache
from math import prod
import json,sys
M=1089;A=240;N=1089;MASK=(1<<N)-1
BITS=list(product((0,1),repeat=2))

def kernel_terms(weights,edges):
    n=len(weights);full=(1<<n)-1
    inc=[0]*n;out=[0]*n;nb=[0]*n
    for a,b in edges:out[a]|=1<<b;inc[b]|=1<<a;nb[a]|=1<<b;nb[b]|=1<<a
    def comps(U):
        c=[]
        while U:
            b=U&-U;v=b;stack=[b.bit_length()-1];U^=b
            while stack:
                i=stack.pop();q=nb[i]&U
                while q:
                    t=q&-q;q^=t;U^=t;v|=t;stack.append(t.bit_length()-1)
            c.append(v)
        return c
    @lru_cache(None)
    def go(U):
        if not U:return {():1}
        S=sum(1<<i for i in range(n) if U>>i&1 and not out[i]&U)
        assert S
        z=S;ret=Counter()
        while z:
            sign=1 if z.bit_count()%2 else -1
            for arr in product(*(go(C).items() for C in comps(U^z))):
                k=tuple(sorted([U]+[v for K,c in arr for v in K]));v=sign*prod(c for K,c in arr);ret[k]+=v
            z=(z-1)&S
        return {k:v for k,v in ret.items() if v}
    return go(full)

def add(a,b):return tuple(x+y for x,y in zip(a,b))
def mul(k,a):return tuple(k*x for x in a)
def ev(a,y,z):return a[0]+y*a[1]+z*a[2]
def combine(core):
    S,weights,edges,slots,*_=core;n=len(weights);K=kernel_terms(weights,edges)
    out=Counter(a for a,b in edges);out.update(slots)
    E=[(M*(out[i]-1)-w,0,0) for i,w in enumerate(weights)]
    # all weights on arms: x=121,y,z,untied max=121,w=121-y-z
    ws=[(121,0,0),(0,1,0),(0,0,1),(121,0,0),(121,-1,-1)]
    zero=(0,0,0);Aneg=(-A,0,0)
    F=[]
    for bits in product((0,1),repeat=3):
        L=[]
        for w,b in zip(ws[:3],bits):
            L.append([(zero,1),(Aneg,-1)] if b else [(zero,-1),(add((-M-A,0,0),mul(-1,w)),1)])
        for w in ws[3:]:L.append([(zero,1),(add((-M,0,0),mul(-1,w)),-1)])
        T=Counter()
        for choices in product(*L):
            es=E[:];e=zero;co=1
            for p,(d,c) in zip(slots,choices):es[p]=add(es[p],d);e=add(e,d);co*=c
            v=[zero]* (1<<n)
            for k in range(1,1<<n):
                b=k&-k;v[k]=add(v[k^b],es[b.bit_length()-1])
            for ds,c in K.items():T[e,tuple(sorted(v[d] for d in ds))]+=co*c
        F.append([(e,ds,c) for (e,ds),c in T.items() if c])
    return F

def modnorm(ts,y,z):
    T=Counter()
    for e,ds,c in ts:
        e=ev(e,y,z);ds=[ev(d,y,z) for d in ds]
        if not all(ds):raise RuntimeError(('zero',y,z,e,ds))
        for d in ds:
            if d<0:e-=d;c=-c
        T[e,tuple(sorted(map(abs,ds)))]+=c
    return [(e,ds,c) for (e,ds),c in T.items() if c]

def fprod(es,N):
    q=1;mask=(1<<N)-1
    for e in es:q=(q^(q<<e))&mask
    return q

def fmul(a,b,N):
    q=0;mask=(1<<N)-1
    while b:
        t=b&-b;q^=a<<(t.bit_length()-1);b^=t
    return q&mask

def vsum(arr,S,N=N):
    X=sum(121+s for s in S);v0=min(e for e,ds,c,b in arr)
    # multiply by H and max-arm denominators, all units; exact char2 at precision <= M
    base0=fprod([A]+[M-s for s in S],N);base1=fprod([M+121+A]+[121+s for s in S],N)
    q=0;mask=(1<<N)-1
    # aggregate exact terms mod 2 before expansion
    T=Counter((e,ds,b) for e,ds,c,b in arr if c%2 and e-v0<N)
    for (e,ds,b),c in T.items():
        if not c%2:continue
        p=(base1 if b else base0)<<(e-v0);p&=mask
        for d in ds:
            while d<N:p=(p^(p<<d))&mask;d*=2
        q^=p
    if not q:return None
    n=(q&-q).bit_length()-1
    return v0+n,q>>n,N-n

def getvs(F,y,z,S):
    X=sum(121+s for s in S)
    arr=[modnorm(f,y,z) for f in F]
    return [vsum([(e,ds,c,0) for e,ds,c in arr[i]]+[(e-X,ds,c,1) for e,ds,c in arr[i+4]],S) for i in range(4)],arr

