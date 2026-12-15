#!/usr/bin/env python3
"""Exact rank graph states indexed by degree vector and loop count."""
import itertools as it, math, functools
from rankstate_mdd_agent91 import mixed_layers
@functools.lru_cache(None)
def graphstates(limit,budget):
    slots=[(r,t,r-1 if r==t else r+t-5) for r in range(limit) for t in range(r,limit)]
    d=[0]*11; loops=0
    for r,t,w in slots:
        if w<0:
            d[r]+=1
            if t==r: loops+=1
            else: d[t]+=1
    dev=sorted((abs(w),r,t,-1 if w<0 else 1) for r,t,w in slots if abs(w)<=budget)
    best={}
    def go(start,cost,l):
        key=(tuple(d),l)
        if key in best: assert best[key]==cost
        else: best[key]=cost
        for i in range(start,len(dev)):
            w,r,t,sgn=dev[i]
            if cost+w>budget:break
            d[r]+=sgn
            if t!=r:d[t]+=sgn
            go(i+1,cost+w,l+sgn if r==t else l)
            d[r]-=sgn
            if t!=r:d[t]-=sgn
    go(0,0,loops)
    for (d,l),cost in best.items():
        assert (sum(d)-l)%2==0
        assert sum(r*v for r,v in enumerate(d))-l-5*((sum(d)-l)//2)+14==cost
    return tuple(sorted(((d,l,cost) for (d,l),cost in best.items()),key=lambda x:x[2]))
@functools.lru_cache(32)
def states(h,limit,counts,budget,caps):
    table={}
    g=graphstates(limit,budget)
    for U,b in mixed_layers(h,limit,counts,budget):
        for d,l,a in g:
            if a+b>budget:break
            H=tuple(x+y for x,y in zip(U,d))
            if any(H[r]>caps[r] or (r and H[r]>H[r-1]) for r in range(11)):continue
            k=tuple(zip(H,U))
            opts=table.setdefault(k,{})
            if l in opts: assert opts[l]==a+b
            opts[l]=a+b
    return table

def project(c,HR,UR,loopbits,h,limit,opts,budget,caps):
    table={}
    for _,p,counts,_ in opts:
        for key,vals in states(h,limit,(h,)+counts,budget,caps).items():
            dst=table.setdefault(key,{})
            for l,a in vals.items():
                if l in dst: assert dst[l]==a
                dst[l]=a
    q=[c.new() for _ in range(budget)];c.mono(q)
    if not table:c.add();return q
    def eq(bits,k):return c.AND(c.u(bits,k),-c.u(bits,k+1))
    labels={};nodes={};term={}
    def terminal(opts):
        key=tuple(sorted(opts.items()))
        if key not in term:
            term[key]=c.any([c.AND(eq(loopbits,l),eq(q,a)) for l,a in key])
        return term[key]
    def build(items,r):
        if r==11:
            assert len(items)==1
            return terminal(items[0][1])
        branches={}
        for key,vals in items:branches.setdefault(key[r],[]).append((key,vals))
        child=tuple((a,build(v,r+1)) for a,v in sorted(branches.items()))
        sig=(r,child)
        if sig in nodes:return nodes[sig]
        tests=[]
        for (H,U),b in child:
            key=(r,H,U)
            if key not in labels:labels[key]=c.AND(eq(HR[r],H),eq(UR[r],U))
            tests.append(c.AND(labels[key],b))
        v=c.any(tests);nodes[sig]=v;return v
    c.add(build(list(table.items()),0))
    return q
