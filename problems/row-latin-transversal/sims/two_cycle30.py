#!/usr/bin/env python3
"""Literal exact AB matching census; independently tests two-cycle structure."""
from itertools import permutations
from random import Random
import sys

def precompute(L,m,b):
    n=L+m; target=n-3
    B=tuple([(i+1)%L for i in range(L)]+[L+(i+1)%m for i in range(m)])
    E=[[0]*n for _ in range(n)]
    def rec(i,left,right,c,t):
        if t==target:
            if c!=b:return
            X=[j for j in range(n) if not (left>>j)&1]
            Y=[j for j in range(n) if not (right>>j)&1]
            for k in X:
                for h in Y:
                    E[k][h] |= sum(1<<(x*n+y) for x in X if x!=k for y in Y if y!=h)
            return
        if i==n or c>b or t-c>target-b or t+n-i<target:return
        rec(i+1,left,right,c,t)
        for h,cc in ((i,0),(B[i],1)):
            if not (right>>h)&1:
                rec(i+1,left|(1<<i),right|(1<<h),c+cc,t+1)
    rec(0,0,0,0,0)
    return E

def graph(E,Q):
    z=0
    for k,h in enumerate(Q):z|=E[k][h]
    return z

def check(L,m,b,Q,E):
    n=L+m; z=graph(E,Q); F=(1<<n)-1
    rows=[(z>>(x*n))&F for x in range(n)]
    badK=[]; badJ=[]
    for x,r in enumerate(rows):
        for y in range(n):
            if (r>>y)&1:continue
            assert (x<L)==(y<L),(L,m,b,Q,'cross',x,y)
            (badK if x<L else badJ).append((x,y))
    uc=sum(r==F for r in rows)
    us=sum(all((r>>y)&1 for r in rows) for y in range(n))
    assert min(uc,us)>=L,(L,m,b,Q,uc,us)
    if b<=L-3:
        assert len(badK)<=1,(L,m,b,Q,badK)
        if b>m:assert not badK,(L,m,b,Q,badK)
        if badK:
            x,y=badK[0]
            assert (x-y)%L==b+1
            assert {k for k in range(L) if Q[k]==k}=={(y+i)%L for i in range(b+2)}
            assert not badJ and min(uc,us)>=n-1
    else:
        assert b==L-2
        if badK:
            assert L==m and all(Q[k]==k for k in range(L)) and all(Q[L+k]==L+(k+1)%m for k in range(m))
            assert set(badK)=={(k,(k+1)%L) for k in range(L)} and not badJ
            assert uc==us==L
    return len(badK)>0

def main(max_exact=8,random_trials=1000):
    count=bad=0; rng=Random(30)
    for n in range(5,max_exact+1):
        for m in range(2,n//2+1):
            L=n-m
            for b in range(1,(n-3)//2+1):
                E=precompute(L,m,b)
                for Q in permutations(range(n)):
                    bad+=check(L,m,b,Q,E);count+=1
        print('exact through',n,'instances',count,'bad larger-cycle instances',bad,flush=True)
    sampled=0; sampled_bad=0
    for L,m in [(6,4),(7,3),(7,4),(8,2),(8,4),(9,3),(7,7),(8,6)]:
        n=L+m
        for b in range(1,(n-3)//2+1):
            E=precompute(L,m,b)
            for _ in range(random_trials):
                Q=rng.sample(range(n),n);sampled_bad+=check(L,m,b,Q,E);sampled+=1
    print('sampled instances',sampled,'bad larger-cycle instances',sampled_bad,flush=True)
    sharp=[]
    for L in range(3,8):
        m=L;b=L-2;n=L+m
        Q=tuple(list(range(L))+[L+(k+1)%L for k in range(L)])
        E=precompute(L,m,b);assert check(L,m,b,Q,E)
        z=graph(E,Q);P=tuple([(k+1)%L for k in range(L)]+list(range(L,n)))
        assert sum((z>>(x*n+P[x]))&1 for x in range(n))==L
        sharp.append(n)
    print('balanced sharp orders',sharp,'PASS')
if __name__=='__main__':main(*(int(v) for v in sys.argv[1:]))
