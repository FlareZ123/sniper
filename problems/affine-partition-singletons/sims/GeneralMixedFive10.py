#!/usr/bin/env python3
"""Exact pair capacity and direction CSP for mixed five-time lists.

Usage: gridfile k1 k2 minimum_classes T unmatched_highs allow_low_repeat anchor5
Optional --maximal removes strict subsets of another enumerated support.
All arithmetic is integral. NumPy int16 entries fit: dot products <=768,
histogram counts <=80; reductions use widened integer accumulators.
"""
import itertools as it
import collections,sys,time
import numpy as np
from functools import lru_cache
p=17
ONE=[(4,3),(3,4),(2,6),(6,4),(3,8),(4,6),(2,3),(3,2),(4,2),(5,2),(2,5)]
TWO=[(3,4),(4,9),(2,6),(3,5),(3,6),(4,7),(6,8),(3,8),(4,6),(5,6),(5,8),(5,7),(2,3),(2,9),(8,9),(2,4),(5,10),(3,10),(2,5),(4,5),(7,11)]
THREE=[(3,4),(3,5),(2,6),(2,8),(4,7),(2,13),(3,12),(4,6),(3,8),(5,6),(3,7),(4,12),(2,9),(2,3),(2,7),(5,9),(2,10),(6,11),(2,5),(7,9),(4,11)]
def verify_orbits(n):
    G=[[((x+1)%p if x<p else p) for x in range(18)],
       [(3*x%p if x<p else p) for x in range(18)],
       [(pow(x,-1,p) if 0<x<p else 0 if x==p else p) for x in range(18)]]
    rem={(sum(1<<x for x in c),sum(1<<x for x in d))
         for c in it.combinations(range(18),5) for d in it.combinations(c,n)}
    reps=[];sizes=[]
    while rem:
        x=min(rem);rem.remove(x);Q=[x]
        for y,j in Q:
            for g in G:
                z=(sum(1<<g[k] for k in range(18) if y>>k&1),
                   sum(1<<g[k] for k in range(18) if j>>k&1))
                if z in rem:rem.remove(z);Q.append(z)
        z,j=min((y,j) for y,j in Q if (y&3)==3 and y>>17&1 and not (j&3)
                and bool(j>>17&1)==(n==3))
        if n==1:reps.append((next(k for k in range(2,17) if z>>k&1 and not(j>>k&1)),next(k for k in range(2,17) if j>>k&1)))
        else:reps.append(tuple(k for k in range(2,17) if j>>k&1))
        sizes.append(len(Q))
    assert reps=={1:ONE,2:TWO,3:THREE}[n] and sum(sizes)=={1:42840,2:85680,3:85680}[n]
    print("orbit coverage",n,len(reps),sum(sizes))
D=np.array([(1,x,y) for x in range(17) for y in range(17)]+[(0,1,x) for x in range(17)]+[(0,0,1)],dtype=np.int16)
DI={tuple(x):i for i,x in enumerate(D.tolist())}
def norm(v):
    a=pow(next(x for x in v if x),-1,17);return tuple(x*a%17 for x in v)
A4=[A for A in it.combinations(range(17),4) if A==min(tuple(sorted((x+y)%17 for x in A)) for y in range(17))]
assert len(A4)==140 and len(D)==307
ix=(np.arange(17,dtype=np.int16)[None,:,None]-np.array(A4,dtype=np.int16)[:,None,:])%17
@lru_cache(200000)
def cap(h):
    conv=np.asarray(h,dtype=np.int16)[ix].sum(axis=2)
    return int(np.partition(conv,-4,axis=1)[:,-4:].sum(axis=1).max())
def normhist(h):
    return min(h[i:]+h[:i] for i in range(17))
def supports(t,s,A,B,C,k1,k2,target,maximal=False):
    q=[(a,(b-a-c)%17,c) for a,b,c in it.product(A,B,C)]
    def ev(Q,t):return sum(x*t**j for j,x in enumerate(Q))%17
    f=[sum(1<<i for i,Q in enumerate(q) if ev(Q,t)==v) for v in range(17)]
    g=[sum(1<<i for i,Q in enumerate(q) if ev(Q,s)==v) for v in range(17)]
    def masks(fs,k,minsize):
        fs=sorted(fs,key=int.bit_count,reverse=True);n=len(fs);cs=[z.bit_count() for z in fs]
        def dfs(i,k,size,m):
            if k==0:yield m;return
            for j in range(i,n-k+1):
                if size+sum(cs[j:j+k])<minsize:break
                yield from dfs(j+1,k-1,size+cs[j],m|fs[j])
        yield from dfs(0,k,0,0)
    hs=set()
    for m in masks(f,k1,target):
        for z in masks([x&m for x in g],k2,target):hs.add(z)
    assert hs
    if maximal:
        keep=[]
        for z in sorted(hs,key=lambda z:(-z.bit_count(),z)):
            if not any(z&x==z for x in keep):keep.append(z)
        hs=keep
    return [tuple(Q for i,Q in enumerate(q) if z>>i&1) for z in sorted(hs)]
@lru_cache(None)
def pre(t,s,k1,k2,repeat,anchor5):
    ts=tuple(j for j in range(17) if j not in (0,1,t,s));assert len(ts)==13
    forbidden={norm((-a%17,1)) for a in (0,1)}
    if not anchor5 or not repeat:forbidden.add((1,0))
    if k1==4 or not repeat:forbidden.add(norm((-t%17,1)))
    if not repeat:forbidden.add(norm((-s%17,1)))
    norms={a:[norm(((1-u*a)%17,u)) for u in range(17)] for a in ts}
    dom={a:sum(1<<u for u in range(17) if norms[a][u] not in forbidden) for a in ts}
    edges={}
    for a,b in it.combinations(ts,2):
        M=np.full((17,17),-1,dtype=np.int16)
        for u,v in it.product(range(17),repeat=2):
            if not(dom[a]>>u&1 and dom[b]>>v&1) or norms[a][u]==norms[b][v]:continue
            d=norm(((u-v)%17,(u*a-v*b)%17,(u*a*a-v*b*b-a+b)%17))
            M[u,v]=DI[d]
        edges[a,b]=M
    return ts,dom,edges
def solve(t,s,Q,k1,k2,T,unmatched,repeat,anchor5,quick=False):
    q=np.array(Q,dtype=np.int16);ev=(D@q.T)%17
    h=np.zeros((307,17),dtype=np.int16)
    np.add.at(h,(np.arange(307)[:,None],ev),1)
    good=np.zeros(308,dtype=bool) # last entry is sentinel for impossible pairs
    for i in np.flatnonzero(4*np.partition(h,-4,axis=1)[:,-4:].sum(axis=1)>=T):
        if quick or cap(normhist(tuple(h[i].tolist())))>=T:good[i]=True
    ts,dom,edges=pre(t,s,k1,k2,repeat,anchor5);adj={}
    for (a,b),m in edges.items():
        M=good[m];adj[a,b]=[sum(1<<v for v,x in enumerate(row) if x) for row in M]
        adj[b,a]=[sum(1<<v for v,x in enumerate(row) if x) for row in M.T]
    nodes=0
    def dfs(ds):
        nonlocal nodes
        nodes+=1
        if not ds:return True
        a=min(ds,key=lambda a:ds[a].bit_count());m=ds[a]
        while m:
            lb=m&-m;u=lb.bit_length()-1;m-=lb
            d={b:ds[b]&adj[a,b][u] for b in ds if b!=a}
            if all(d.values()) and dfs(d):return True
        return False
    goodcases=[]
    for keep in it.combinations(ts,unmatched):
        if dfs({a:dom[a] for a in keep}):goodcases.append(keep)
    return goodcases,nodes,int(good.sum())
def main():
    args=sys.argv[1:];maximal="--maximal" in args
    if maximal:args.remove("--maximal")
    file,k1,k2,target,T,unmatched,repeat,anchor5=args
    k1,k2,target,T,unmatched,repeat,anchor5=map(int,(k1,k2,target,T,unmatched,repeat,anchor5))
    verify_orbits(3 if anchor5 else 1 if k1==4 else 2)
    st=time.time();total=bad=nodes=grids=0;sizehist=collections.Counter();maxgood=0;refined=0
    for line in open(file):
        x=list(map(int,line.split()));assert len(x)==(16 if anchor5 else 15)
        t,s=x[:2];A=tuple(x[2:6]);B=tuple(x[6:10]);C=tuple(x[10:-1])
        S=supports(t,s,A,B,C,k1,k2,target,maximal);grids+=1
        for Q in S:
            total+=1;sizehist[len(Q)]+=1
            g,n,good=solve(t,s,Q,k1,k2,T,unmatched,repeat,anchor5,quick=True);nodes+=n;maxgood=max(maxgood,good)
            if g:
                refined+=1
                g,n,good=solve(t,s,Q,k1,k2,T,unmatched,repeat,anchor5);nodes+=n
            if g:
                bad+=1;print("FEASIBLE",t,s,A,B,C,len(Q),g,Q,flush=True)
        if grids%100==0:print("PROGRESS",grids,total,bad,nodes,"elapsed",round(time.time()-st,2),flush=True)
    print("FINAL",grids,total,bad,nodes,dict(sizehist),"maxgoodD_loose",maxgood,"refined",refined,"elapsed",time.time()-st,flush=True)
    assert bad==0
if __name__=="__main__":main()
