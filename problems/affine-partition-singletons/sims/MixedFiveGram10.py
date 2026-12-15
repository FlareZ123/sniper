#!/usr/bin/env python3
"""Exhaustive mixed five-time support and pair-capacity CSP, F17."""
import itertools as it
import collections
from functools import lru_cache

p=17
W=[(2,3,(0,1,3,4),(0,1,2,3),(0,1,8,9)),
   (3,2,(0,1,2,3),(0,5,6,11),(0,3,6,9)),
   (4,2,(0,1,2,3),(0,1,5,10),(0,4,8,12)),
   (4,2,(0,1,2,3),(0,2,7,12),(0,4,8,12)),
   (4,2,(0,1,2,3),(0,5,9,10),(0,4,8,12))]
REPS=[(4,3),(3,4),(2,6),(6,4),(3,8),(4,6),(2,3),(3,2),(4,2),(5,2),(2,5)]
def orbits():
    G=[[((x+1)%p if x<p else p) for x in range(18)],
       [(3*x%p if x<p else p) for x in range(18)],
       [(pow(x,-1,p) if 0<x<p else 0 if x==p else p) for x in range(18)]]
    rem={(sum(1<<x for x in c),j) for c in it.combinations(range(18),5) for j in c}
    reps=[];sizes=[]
    while rem:
        x=min(rem);rem.remove(x);Q=[x]
        for y,j in Q:
            for g in G:
                z=(sum(1<<g[k] for k in range(18) if y>>k&1),g[j])
                if z in rem:rem.remove(z);Q.append(z)
        z,j=min((y,j) for y,j in Q if (y&3)==3 and y>>17&1 and j not in (0,1,17))
        reps.append((next(k for k in range(2,17) if z>>k&1 and k!=j),j));sizes.append(len(Q))
    assert reps==REPS and sum(sizes)==42840
    print("marked time orbits",reps,sizes)
def ev(Q,t):return sum(x*t**j for j,x in enumerate(Q))%17
def supports():
    S=[]
    for t,s,A,B,C in W:
        q=[(a,(b-a-c)%17,c) for a,b,c in it.product(A,B,C)]
        f=[sum(1<<i for i,Q in enumerate(q) if ev(Q,t)==v) for v in range(17)]
        g=[sum(1<<i for i,Q in enumerate(q) if ev(Q,s)==v) for v in range(17)]
        hs=set()
        for inds in it.combinations(range(17),4):
            m=sum(f[i] for i in inds)
            if m.bit_count()<25:continue
            for js in it.combinations(range(17),5):
                z=m&sum(g[j] for j in js)
                if z.bit_count()>=25:hs.add(z)
        print("grid",t,s,A,B,C,"supports",dict(collections.Counter(z.bit_count() for z in hs)))
        for z in sorted(hs):S.append((t,s,tuple(Q for i,Q in enumerate(q) if z>>i&1)))
    assert collections.Counter(len(Q) for _,_,Q in S)=={25:14,26:1}
    return S
A4=[A for A in it.combinations(range(17),4)
    if A==min(tuple(sorted((x+y)%17 for x in A)) for y in range(17))]
assert len(A4)==140
D=[(1,x,y) for x in range(17) for y in range(17)]+[(0,1,x) for x in range(17)]+[(0,0,1)]
assert len(D)==307
def norm(v):
    a=pow(next(x for x in v if x),-1,17)
    return tuple(x*a%17 for x in v)
@lru_cache(None)
def cap(h):
    # Choose the first four-set up to translation; best second set = top four convolution entries.
    return max(sum(sorted([sum(h[(b-a)%17] for a in A) for b in range(17)],reverse=True)[:4])
               for A in A4)
def solve(i,t,s,Q):
    vals={}
    for d in D:
        h=[0]*17
        for v in Q:h[sum(x*y for x,y in zip(d,v))%17]+=1
        if 4*sum(sorted(h,reverse=True)[:4])<56:continue
        c=cap(tuple(h))
        if c>=56:vals[d]=c
    ts=[j for j in range(17) if j not in (0,1,t,s)]
    assert len(ts)==13
    forbidden={norm((-a%17,1)) for a in (0,1,t,s)}|{(1,0)}
    dom={a:{u for u in range(17) if norm(((1-u*a)%17,u)) not in forbidden} for a in ts}
    adj={}
    for a,b in it.combinations(ts,2):
        adj[a,b]={u:set() for u in dom[a]};adj[b,a]={v:set() for v in dom[b]}
        for u,v in it.product(dom[a],dom[b]):
            if norm(((1-u*a)%17,u))==norm(((1-v*b)%17,v)):continue
            d=norm(((u-v)%17,(u*a-v*b)%17,(u*a*a-v*b*b-a+b)%17))
            if d in vals:adj[a,b][u].add(v);adj[b,a][v].add(u)
    nodes=0
    def dfs(ds):
        nonlocal nodes
        nodes+=1
        if not ds:return True
        if not all(ds.values()):return False
        a=min(ds,key=lambda a:len(ds[a]))
        for u in sorted(ds[a]):
            if dfs({b:ds[b]&adj[a,b][u] for b in ds if b!=a}):return True
        return False
    good=0
    for omit in ts:
        good+=dfs({a:v.copy() for a,v in dom.items() if a!=omit})
    print("support",i,"size",len(Q),"good linear directions",len(vals),"CSP feasible",good,"nodes",nodes)
    assert good==0
    return nodes
if __name__=="__main__":
    orbits()
    S=supports()
    nodes=sum(solve(i,*s) for i,s in enumerate(S))
    print("PASS:",len(S),"supports;",len(S)*13,"omitted-time cases;",nodes,"DFS nodes")
