#!/usr/bin/env python3
"""Independent F2 bar counts and exact partition dynamic programming.
The analytic weighted extremal theorem does not depend on these tests.
"""
from functools import lru_cache
from itertools import combinations
from math import prod
from random import Random
import importlib.util
from pathlib import Path
spec=importlib.util.spec_from_file_location('psym',Path(__file__).with_name('check-persistent-symmetrization-agent25.py'))
psym=importlib.util.module_from_spec(spec);spec.loader.exec_module(psym)
INF=psym.INF

def children(P):
    seen=set()
    for i,a in enumerate(P):
        if i and P[i-1]==a:continue
        for j in range(i+1,len(P)):
            if j>i+1 and P[j-1]==P[j]:continue
            Q=tuple(sorted(P[:i]+P[i+1:j]+P[j+1:]+(a+P[j],)))
            if Q not in seen:seen.add(Q);yield Q

def optimizer(w):
    @lru_cache(None)
    def opt(P):
        if len(P)==1:return 0
        return w[len(P)-2]*prod(x-1 for x in P)+max(map(opt,children(P)))
    return opt

def count(W,w):return sum(a*psym.bars(W,k) for k,a in enumerate(w,1) if a)

def weighted_step(sizes,Q,w):
    t=len(sizes); W,_=psym.expand(sizes,Q);before=count(W,w)
    _,a,b=max((Q[i][j],i,j) for i in range(t) for j in range(i+1,t))
    terminal=w[t-2]*prod(x-1 for x in sizes)
    Q[a][b]=Q[b][a]=INF
    W,groups=psym.expand(sizes,Q);after=count(W,w)
    assert before-after==terminal,(before,after,terminal,sizes)
    R=[x for x,g in enumerate(groups) if g not in (a,b)]
    L=[[W[x][y] for y in R] for x in R]
    def link(u):return sum(c*psym.bars(L,k-1,[W[u][x] for x in R]) for k,c in enumerate(w,1) if c)
    ua,ub=groups.index(a),groups.index(b);la,lb=link(ua),link(ub)
    def restrict(vs):return [[W[x][y] for y in vs] for x in vs]
    bu,bv,buv=(count(restrict(v),w) for v in (R+[ua],R+[ub],R+[ua,ub]))
    assert after==buv+(sizes[a]-1)*la+(sizes[b]-1)*lb
    assert buv<=bu+lb and buv<=bv+la
    if la>=lb:keep,drop,expect=a,b,bu+(sizes[a]+sizes[b]-1)*la
    else:keep,drop,expect=b,a,bv+(sizes[a]+sizes[b]-1)*lb
    sizes[keep]+=sizes[drop];del sizes[drop]
    del Q[drop]
    for row in Q:del row[drop]
    value=count(psym.expand(sizes,Q)[0],w)
    assert value==expect>=after
    return before,value,terminal

def hierarchy(rng,n):
    # generate nested partitions by random merge, and reverse to obtain edge order
    parts=[{i} for i in range(n)];blocks=[];target={len(parts)-1:prod(len(p)-1 for p in parts)}
    while len(parts)>1:
        i,j=sorted(rng.sample(range(len(parts)),2));a,b=parts[i],parts[j]
        block=[(min(x,y),max(x,y)) for x in a for y in b];rng.shuffle(block);blocks.append(block)
        parts[i]=a|b;del parts[j]
        target[len(parts)-1]=prod(len(p)-1 for p in parts)
    W=[[INF]*n for _ in range(n)];time=0
    for block in reversed(blocks):
        for a,b in block:time+=1;W[a][b]=W[b][a]=time
    assert time==n*(n-1)//2
    for k in range(1,n):assert psym.bars(W,k)==target[k],(n,k,target[k])
    return sum(target[k] for k in range(1,n))

def main():
    expected=[0,0,0,1,2,4,8,13,20,31,44,64,92,132,180,244,338,463,638,865,1154,1552,2096,2812,3792,5064,6764,9085,12160,16072,21314,28492,38430,50652,67046,89680,120272,159644,210664,280405]
    opt=optimizer((1,)*39)
    vals=[opt((1,)*n) for n in range(1,41)];assert vals==expected
    for n in range(1,36):assert vals[n+4]>=4*vals[n-1]+4*(n-1)
    rng=Random(250133);nc=0;ns=0;nh=0
    for n in range(4,11):
        for it in range(15):
            w=[rng.randrange(5) for _ in range(n-1)]
            optw=optimizer(w);mx=optw((1,)*n)
            t=n if it<8 else rng.randrange(2,n+1)
            sizes=[1]*t
            for _ in range(n-t):sizes[rng.randrange(t)]+=1
            Q=[[INF]*t for _ in range(t)];edges=list(combinations(range(t),2));rng.shuffle(edges)
            for i,(a,b) in enumerate(edges,1):Q[a][b]=Q[b][a]=i
            start=count(psym.expand(sizes,Q)[0],w);last=start;total=0
            while len(sizes)>1:
                before,last,term=weighted_step(sizes,Q,w);total+=term;ns+=1
            assert last==0 and start<=total<=mx
            nc+=1
        for _ in range(20):
            assert hierarchy(rng,n)<=vals[n-1];nh+=1
    print('PASS 40 exact DP values; 35 five-step recurrences;',nc,'weighted filtrations,',ns,'weighted clone steps,',nh,'complete hierarchical edge orders with exact full count vectors')
if __name__=='__main__':main()
