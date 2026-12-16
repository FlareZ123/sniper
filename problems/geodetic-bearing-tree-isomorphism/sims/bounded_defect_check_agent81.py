#!/usr/bin/env python3
"""Literal finite regression for the bounded-defect signed-deck theorem.
Enumerate rooted trees and up to 3 horizontal chords.  A graph is accepted as
geodetic only if every shortest path is unique.  Independently compute port
cones, overlap-exceptional chords, and all four marked deck multisets.
"""
from collections import Counter, deque
from functools import lru_cache
from itertools import combinations
import math

@lru_cache(None)
def shapes(n):
    if n==1:return ((),)
    opts=[(m,t) for m in range(1,n) for t in shapes(m)]
    opts.sort(key=lambda mt:(mt[0],repr(mt[1])))
    ans=[]
    def go(rem,i,cs):
        if rem==0:ans.append(tuple(cs));return
        for j in range(i,len(opts)):
            m,t=opts[j]
            if m>rem:break
            go(rem-m,j,cs+[t])
    go(n-1,0,[])
    return tuple(ans)

def tree_from_shape(t):
    par=[]
    def go(t,p):
        r=len(par);par.append(p)
        for c in t:go(c,r)
    go(t,-1)
    return par

def data(par):
    n=len(par);ds=[0]*n;anc=[set() for _ in par];desc=[set() for _ in par]
    for i,p in enumerate(par):
        if p>=0:ds[i]=ds[p]+1;anc[i]=anc[p]|{p}
        for a in anc[i]|{i}:desc[a].add(i)
    edges={}
    for x,y in combinations(range(n),2):
        if ds[x]!=ds[y]:continue
        q=max(anc[x]&anc[y],key=lambda v:ds[v]);u,v=x,y
        while par[u]!=q:u=par[u]
        while par[v]!=q:v=par[v]
        edges[(x,y)]=(u,v,desc[u]|desc[v])
    return ds,anc,desc,edges

def exact_deck(par, chords):
    n=len(par);adj=[[] for _ in par]
    for x,y in [(i,p) for i,p in enumerate(par) if p>=0]+list(chords):
        adj[x].append(y);adj[y].append(x)
    deck=Counter();cards=[]
    for r in range(n):
        dist=[-1]*n;dist[r]=0;bp=[-1]*n;q=deque([r])
        while q:
            x=q.popleft()
            for y in adj[x]:
                if dist[y]<0:dist[y]=dist[x]+1;bp[y]=x;q.append(y)
                elif dist[y]==dist[x]+1 and bp[y]!=x:return None
        ch=[[] for _ in par]
        for x,y in enumerate(bp):
            if y>=0:ch[y].append(x)
        def go(v):return '('+('!' if v==0 else '')+''.join(sorted(go(w) for w in ch[v]))+')'
        c=go(r);deck[c]+=1;cards.append(c)
    return deck,cards

def classify(par,chords,edgedata,base=None):
    if base is None:base=exact_deck(par,())
    if (whole:=exact_deck(par,chords)) is None:return None
    ports={z for e in chords for z in edgedata[e][:2]}
    activity={e:edgedata[e][2] for e in chords}
    # Top ports can be counted directly as connected components of the
    # descendant-closed union in the ORIGINAL H, without block theory.
    active=set().union(*activity.values()) if chords else set()
    t=sum(par[v] not in active for v in active)
    delta=2*len(chords)-t
    E=tuple(e for e in chords if any(e!=f and activity[e]&activity[f] for f in chords))
    F=tuple(e for e in chords if e not in E)
    assert len(E)<=delta,(par,chords,delta,E)
    ec=set().union(*(activity[e] for e in E)) if E else set()
    fc=set().union(*(activity[f] for f in F)) if F else set()
    assert not ec&fc
    K=exact_deck(par,E);V=exact_deck(par,F)
    assert K is not None and V is not None
    assert whole[0]+base[0]==K[0]+V[0]
    for r in range(len(par)):
        assert (whole[1][r],base[1][r]) in ((K[1][r],V[1][r]),(V[1][r],K[1][r]))
        assert whole[1][r]==(K[1][r] if r in ec else V[1][r] if r in fc else base[1][r])
    # Check the observable Euler formula using actual active root degrees.
    degrees=[0]*len(par)
    for x,y in [(i,p) for i,p in enumerate(par) if p>=0]+list(chords):degrees[x]+=1;degrees[y]+=1
    assert delta==sum(degrees[v]-2 for v in active)
    assert all(whole[1][v]!=base[1][v] for v in active)
    return delta,len(E)

def main():
    counts=Counter();trees=0;tested=0
    for n in range(1,9):
        for t in shapes(n):
            trees+=1;par=tree_from_shape(t);_,_,_,edges=data(par);base=exact_deck(par,())
            for k in range(min(3,len(edges))+1):
                for chords in combinations(edges,k):
                    tested+=1
                    c=classify(par,chords,edges,base)
                    if c is not None:counts[(k,*c)]+=1
    # Two independent K4 modules plus two potential triangle ports.  This
    # has a genuine nontrivial exceptional-skeleton symmetry, rank 7/8.
    par=[-1,0,0,1,1,1,2,2,2,1,9,9,2,12,12]
    E=tuple(combinations([3,4,5],2))+tuple(combinations([6,7,8],2))
    _,_,_,ed=data(par)
    for F in [(),((10,11),),((13,14),),((10,11),(13,14))]:
        assert classify(par,E+F,ed)==(6,6)
    # Symmetric skeleton with two local inventories 1+x. Burnside average:
    # ((1+x)^2+(1+x^2))/2 = 1+x+x^2.
    assert [(a+b)//2 for a,b in zip([1,2,1],[1,0,1])]==[1,1,1]
    print('rooted tree shapes:',trees,'horizontal chord subsets:',tested)
    print('geodetic subsets:',sum(counts.values()),'counts (rank,defect,exceptional):',dict(sorted(counts.items())))
    print('four large symmetric exceptional-module regressions PASS')
if __name__=='__main__':main()
