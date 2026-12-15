#!/usr/bin/env python3
"""Finite local degree/threshold state projection for rank-layer CNFs."""
import itertools as it,math,functools
from rankfirst_layers_agent91 import layer_counts
@functools.lru_cache(None)
def graphs(limit,budget):
    slots=[(r,t,r-1 if r==t else r+t-5) for r in range(limit) for t in range(r,limit)]
    deg=[0]*11
    for r,t,w in slots:
        if w<0:
            deg[r]+=1
            if t!=r:deg[t]+=1
    # All zero-cost choices and affordable nonzero flips.
    dev=sorted([(abs(w),r,t,(-1 if w<0 else 1)) for r,t,w in slots if abs(w)<=budget])
    best={}
    def go(start,cost):
        key=tuple(deg)
        if cost<best.get(key,budget+1):best[key]=cost
        for i in range(start,len(dev)):
            w,r,t,d=dev[i]
            if cost+w>budget:break
            deg[r]+=d
            if t!=r:deg[t]+=d
            go(i+1,cost+w)
            deg[r]-=d
            if t!=r:deg[t]-=d
    go(0,0)
    return tuple(sorted(best.items(),key=lambda x:x[1]))
@functools.lru_cache(None)
def subset_layers(limit,t,budget):
    return tuple((sum(1<<r for r in rs),sum(rs)-math.comb(t,2)) for rs in it.combinations(range(limit),t) if sum(rs)-math.comb(t,2)<=budget)
@functools.lru_cache(None)
def mixed_layers(h,limit,counts,budget):
    out=[];u=[0]*11
    def go(j,mask,cost):
        if j==len(counts):out.append((tuple(u),cost));return
        for m,g in subset_layers(limit,counts[j],budget-cost):
            if m&~mask:continue
            for r in range(limit):u[r]+=(m>>r)&1
            go(j+1,m,cost+g)
            for r in range(limit):u[r]-=(m>>r)&1
    go(0,(1<<limit)-1,0)
    return tuple(out)
@functools.lru_cache(32)
def states(h,limit,counts,budget,caps):
    out={};g=graphs(limit,budget);m=mixed_layers(h,limit,counts,budget)
    for u,b in m:
        for d,a in g:
            if a+b>budget:break
            H=tuple(x+y for x,y in zip(u,d))
            if any(H[r]>caps[r] or (r and H[r]>H[r-1]) for r in range(11)):continue
            # Positive prefix and number of restored positions implicit in h,limit.
            key=tuple(zip(H,u));c=a+b
            if c<out.get(key,budget+1):out[key]=c
    return out
def add_projection(c, HR, UR, z, h, limit, opts, budget, caps):
    """Exact local state minimum-cost MDD, a necessary projection of rank graph.

    Return unary bits for the minimum achievable local signed AA + mixed cost
    given the chosen ranked H and U.  The actual literal rank graph is retained
    by the caller, so minimizing over graphs is a sound additional relaxation.
    """
    table={}
    for _,p,counts,_ in opts:
        for k,v in states(h,limit,(h,)+counts,budget,caps).items():
            if v<table.get(k,budget+1):table[k]=v
    q=[c.new() for _ in range(budget)];c.mono(q)
    if not table:
        c.add();return q
    def eq(bits,k):return c.AND(c.u(bits,k),-c.u(bits,k+1))
    def label(r,t):
        H,U=t
        return c.AND(eq(HR[z,r],H),eq(UR[r],U))
    labels={};nodes={};term=[eq(q,k) for k in range(budget+1)]
    def build(items,r):
        if r==11:
            assert len(items)==1
            return term[items[0][1]]
        branches={}
        for key,cost in items:branches.setdefault(key[r],[]).append((key,cost))
        child=tuple((a,build(v,r+1)) for a,v in sorted(branches.items()))
        sig=(r,child)
        if sig in nodes:return nodes[sig]
        tests=[]
        for a,b in child:
            key=(r,a)
            if key not in labels:labels[key]=label(r,a)
            tests.append(c.AND(labels[key],b))
        v=c.any(tests);nodes[sig]=v;return v
    c.add(build(list(table.items()),0))
    return q
