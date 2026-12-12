#!/usr/bin/env python3
"""Literal AB matchings for equal alternating component sizes; no path formula."""
from itertools import permutations
from random import Random
import sys

def precompute(L,r,b):
    n=L*r;target=n-3
    B=tuple((i//L)*L+(i+1)%L for i in range(n))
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

def check(L,r,b,Q,E):
    n=L*r;z=0
    for k,h in enumerate(Q):z|=E[k][h]
    badbits=((1<<(n*n))-1)^z
    if not badbits:return 0
    bad=[]
    while badbits:
        l=badbits&-badbits;badbits^=l;bad.append(divmod(l.bit_length()-1,n))
    assert b<=L-2,(L,r,b,Q,bad)
    assert all(x//L==y//L for x,y in bad),(L,r,b,Q,bad)
    assert len({x//L for x,y in bad})==1,(L,r,b,Q,bad)
    assert all((x-y)%L==b+1 for x,y in bad)
    assert len(bad)==(1 if b<=L-3 else L)
    for x,y in bad:
        off=(x//L)*L
        assert {k for k in range(L) if Q[off+k]==off+k}=={(y-off+k)%L for k in range(b+2)}
    return len(bad)

def main(max_exact=9,samples=2000):
    rng=Random(30);count=badcases=badpairs=0
    profiles=[(L,r) for L in range(2,max_exact+1) for r in range(3,max_exact//L+1)]
    for L,r in sorted(profiles,key=lambda p:p[0]*p[1]):
        n=L*r
        for b in range(1,(n-3)//2+1):
            E=precompute(L,r,b)
            for Q in permutations(range(n)):
                c=check(L,r,b,Q,E);count+=1;badcases+=c>0;badpairs+=c
        print('exact',L,r,'cumulative cases',count,'badcases',badcases,'badpairs',badpairs,flush=True)
    sample_count=sample_bad=0
    for L,r in [(2,5),(3,4),(4,3),(4,4),(5,3),(6,3)]:
        n=L*r
        for b in range(1,(n-3)//2+1):
            E=precompute(L,r,b)
            for _ in range(samples):
                Q=rng.sample(range(n),n);c=check(L,r,b,Q,E);sample_count+=1;sample_bad+=c>0
    print('sampled',sample_count,'badcases',sample_bad,flush=True)
    sharp=[]
    for L,r in [(3,3),(3,4),(4,3),(5,3),(6,3)]:
        n=L*r;b=L-2;Q=tuple(list(range(L))+[(k//L)*L+(k+1)%L for k in range(L,n)])
        E=precompute(L,r,b);assert check(L,r,b,Q,E)==L;sharp.append((L,r))
    print('sharp profiles',sharp,'PASS')
if __name__=='__main__':main(*(int(v) for v in sys.argv[1:]))
