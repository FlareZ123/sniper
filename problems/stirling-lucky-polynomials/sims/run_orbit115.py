#!/usr/bin/env python3
"""Run-aware orbit capacities for the common-word bipartite cut."""
from collections import defaultdict, Counter
from functools import lru_cache
from itertools import permutations
from math import comb, factorial
from random import Random
from timing_classes115 import carries, large_layouts, random_history, count
from projection_orbit115 import root_pairs, maxflow


def runs(w,d):
    out=[];k=0
    for a in tuple(w)+(-1,):
        if a==d:k+=1
        elif k:out.append(k);k=0
    return tuple(out)


@lru_cache(maxsize=100000)
def capacity(K,r):
    n=sum(K);assert 0<=2*r<=n
    suf=[sum(K[i:]) for i in range(len(K)+1)]
    @lru_cache(None)
    def fixed(i,h):
        if i==len(K):return int(h==0)
        f=suf[i]-2*h;k=K[i]
        if f<0:return 0
        return sum(comb(h,p)*comb(f,k-2*p)*fixed(i+1,h-p)
                   for p in range(min(h,k//2)+1) if 0<=k-2*p<=f)
    q=sum(comb(r,h)*fixed(0,h) for h in range(r+1));assert q%2**r==0
    return q//2**r


def canonical(v,pairs,close=None):
    # Normalize touched pair names by their first large occurrence.
    v=list(v);mask=set(close or ());free=[]
    def swap(a,b):
        nonlocal v,mask
        v=[b if j==a else a if j==b else j for j in v]
        mask={b if j==a else a if j==b else j for j in mask}
    for a,b in pairs:
        hit=[j for j in v if j in (a,b)]
        if hit:
            if hit[0]==b:swap(a,b)
        else:free.append((a,b))
    same=0
    if close is not None:
        for a,b in free:
            if (a in mask)==(b in mask):same+=1
            elif b in mask:swap(a,b)
    return tuple(v),len(free),frozenset(mask),same


def network(c,w,layouts=None):
    c=tuple(c);w=tuple(w);v=tuple(d for d in w if d>=2)
    if layouts is None:layouts=large_layouts(c,v)
    P=root_pairs(c);q=carries(c)
    parity=[{j for j,a in enumerate(c) if a==2 or a==1 and q[j]%2==pi} for pi in range(2)]
    K=(runs(w,0),runs(w,1));raw=[{},{}];cap=[{},{}];masks=defaultdict(dict);edges=set()
    for H in layouts:
        V=[tuple(j for j,d in zip(H,v) if d%2==pi) for pi in range(2)]
        if any(len(set(V[pi]))!=len(V[pi]) or not set(V[pi])<=parity[pi] for pi in range(2)):continue
        close=(set(H)|{j for j,a in enumerate(c) if a==1}) & (parity[1]-set(V[1]))
        a,r,_,_=canonical(V[0],P);b,s,mask,same=canonical(V[1],P,close)
        raw[0][a]=factorial(sum(K[0]))//2**r;raw[1][b]=factorial(sum(K[1]))//2**s
        cap[0][a]=capacity(K[0],r);masks[b][mask]=capacity(K[1],same)
        edges.add((a,b))
    for b,D in masks.items():cap[1][b]=min(raw[1][b],sum(D.values()))
    return cap,raw,edges


def brute_capacity(K,r):
    n=sum(K);seen=set()
    for p in permutations(range(n)):
        blocks=[];a=0
        for k in K:blocks.append(set(p[a:a+k]));a+=k
        for x in range(0,2*r,2):
            i=next(i for i,B in enumerate(blocks) if x in B);j=next(i for i,B in enumerate(blocks) if x+1 in B)
            if i>j:blocks[i].remove(x);blocks[i].add(x+1);blocks[j].remove(x+1);blocks[j].add(x)
        seen.add(tuple(tuple(sorted(B)) for B in blocks))
    return len(seen)


def check():
    rng=Random(1154175);b=0
    for n in range(9):
        for _ in range(12):
            K=runs(tuple(0 if rng.randrange(3) else 2 for _ in range(n+5)),0)
            if sum(K)>8:continue
            r=rng.randrange(sum(K)//2+1)
            assert capacity(K,r)==brute_capacity(K,r);b+=1
    tested=improve=0;mix=0
    for _ in range(1300):
        n=rng.randrange(1,13);c=tuple(rng.choices((0,1,2),weights=(4,1,5),k=n));w=random_history(c,rng)
        if sum(d>=2 for d in w)>7:continue
        cap,raw,edges=network(c,w);upper=maxflow(cap,edges);old=maxflow(raw,edges)
        assert upper<=old
        if tested<500:assert count(c,w)<=upper,(c,w,upper)
        tested+=1;improve+=upper<old;mix+=1 in c
    print('Burnside brute checks',b,'words',tested,'mixed',mix,'strict flow improvements',improve,'500 exact counts PASS')

if __name__=='__main__':check()
