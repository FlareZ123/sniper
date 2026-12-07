#!/usr/bin/env python3
"""Exact diagnostics for adaptive lower-tail coupling. The proof is in the manuscript."""
from fractions import Fraction as Q
from itertools import product
from collections import defaultdict
from math import prod
from lower_tail_coupling19 import dyck, coords, literal, Bmap, runs

BLOCKS=((64,3),(49,1),(22,1),(13,1),(9,1),(6,1),(5,1),(4,1),(3,2),(2,4))
BASE=Q(8,3)
CONST=Q(143,18)

def check_schedule():
    p=Q(1);j=0
    for c,w in BLOCKS:
        p*=Q(c,c-1)**w; j+=w
        assert p*c**j<=BASE**16
    assert j==16 and prod(Q(c,c-1) for c,w in BLOCKS)==CONST
    print('PASS ten exact rational schedule inequalities and overhead')

def schedule(k):
    C=[c for c,w in BLOCKS for _ in range(w)]
    return [C[(16*r)//k] for r in range(k)]

def scalar_data(cs):
    x=Q(1);xs=[];D=Q(0)
    for r,c in enumerate(cs):
        xs.append(x);x*=Q(c,c-1);D+=x*c**r
    return xs,D

def cap(c,p,j):return max(0,j+2-(p+j+c)//c)

def check_scalar(N):
    cnt=0;run_checks=0
    for c in [2,3,4,5,6,9,13,22,49,64]:
        b=Q(c,c-1)
        for p in range(25):
            for L in range(25):
                d=max(0,Q(L)-Q(p,c-1))
                assert sum(cap(c,p,j) for j in range(1,L+1))>=d*d/(2*b)
                run_checks+=1
    for k in range(1,151):
        cs=schedule(k);xs,D=scalar_data(cs)
        assert D<=CONST*k*BASE**k
    for n in range(2,N+1):
        for ss in product('AB',repeat=n-1):
            w='A'+''.join(ss);k=w.count('A');cs=schedule(k)
            if k==n:continue
            for cs in [cs,[2]*k,[2+r%5 for r in range(k)]]:
                xs,D=scalar_data(cs);X=sum(xs)
                if n<=X:continue
                lhs=Q(0)
                for i,(p,L,t) in enumerate(runs(w),1):
                    r=k-i;c=cs[r]
                    lhs+=Q(sum(cap(c,p,j) for j in range(1,L+1)),2*t*c**r)
                assert lhs>=Q(n,4)/D*(1-X/n)**2,(w,cs,lhs,D,X)
                cnt+=1
    print('PASS run integrals',run_checks,'schedule sizes 150; weighted sign sums',cnt)

def check_local(N):
    checks=flips=0
    for m in range(1,N+1):
        words=list(dyck(m));Z=[coords(w) for w in words]
        for c in [2,3,4,7,64]:
            def rel(a,b):return all(x<=z<=c*x for x,z in zip(a,b))
            for src,z in zip(words,Z):
                for g in range(2*m+1):
                    s,sgn=literal(src,g)
                    if sgn=='B':
                        for y in range((m+c)//c,z[0]+2):
                            t,ts=literal(src,y-1)
                            assert ts=='A' and rel(coords(t),coords(s));flips+=1
                for tgt,x in zip(words,Z):
                    if not rel(x,z):continue
                    counts=defaultdict(int)
                    for g in range(2*m+1):
                        s,sgn=literal(src,g)
                        tg=(g+c)//c-1 if sgn=='A' else Bmap(src,tgt,g)
                        t,ts=literal(tgt,tg)
                        assert ts==sgn and rel(coords(t),coords(s))
                        counts[tg]+=1
                        assert counts[tg]<=(c if sgn=='A' else 1);checks+=1
    print('PASS adaptive indexed suffix maps',checks,'initial flips',flips)

def first_return(w):
    h=0
    for i,c in enumerate(w,1):
        h+=1 if c=='0' else -1
        if h==0:return i

def check_histories(N):
    dp={('',0):1};rows=[{0:1}];e=0
    for n in range(1,N+1):
        nxt=defaultdict(int)
        for (w,k),v in dp.items():
            for g in range(2*n-1):
                ww,s=literal(w,g);nxt[ww,k+(s=='A')]+=v
        dp=nxt;row=defaultdict(int);decomp=defaultdict(int);first=defaultdict(int);last=defaultdict(int);both=defaultdict(int)
        for (w,k),v in dp.items():
            row[k]+=v
            if first_return(w)<2*n:decomp[k]+=v
            if n>1 and w.startswith('01'):first[k]+=v
            if n>1 and w.endswith('01'):last[k]+=v
            if n>1 and w.startswith('01') and w.endswith('01'):both[k]+=v
        rows.append(row)
        if n>1:
            for k in range(1,n+1):
                assert first[k]==last[k]==rows[n-1].get(k-1,0)
                assert both[k]==rows[n-2].get(k-2,0)
                upper=0
                for m in range(2,n//2+1):
                    upper+=2*sum(v*rows[n-m].get(k-i,0) for i,v in rows[m].items())
                assert 0<=decomp[k]-first[k]-last[k]+both[k]<=upper
                e+=1
    print('PASS exact literal primitive/decomposable bounds',e)

if __name__=='__main__':
    check_schedule();check_scalar(13);check_local(6);check_histories(10)
