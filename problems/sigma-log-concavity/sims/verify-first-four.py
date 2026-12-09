#!/usr/bin/env python3
"""Verify the first four factorial log-concavity inequalities.
Input: profile stream from partition-support-profiles.cpp run 9 8 8.
The C++ run itself checks each exceptional host's full-support inequality.
"""
from collections import Counter
from itertools import product
import sys

def intparts(n, lo=1):
    if n==0:
        yield (); return
    for k in range(lo,n+1):
        for p in intparts(n-k,k):yield (k,)+p

def conv(p,q,limit):
    r=Counter()
    for (a,b),x in p.items():
        for (c,d),y in q.items():
            if a+b+c+d<=limit:r[a+c,b+d]+=x*y
    return r

def read_profiles(path):
    out={}
    with open(path) as f:
        while line:=f.readline():
            n,N,k=map(int,line.split()); z=list(map(int,f.readline().split()));uv=list(zip(z[::2],z[1::2]));assert len(uv)==k
            out[n]=[]
            for i in range(N):
                rank,*vals=map(int,f.readline().split());assert len(vals)==k
                p={}
                for (u,v),x in zip(uv,vals):
                    if x:p[u,v]=p[v,u]=x
                out[n].append((rank,p))
    return out

def check(P):
    assert set(P)==set(range(2,10))
    assert [len(P[n]) for n in range(2,10)]==[1,2,5,17,79,570,7744,181937]
    for k in (2,3,4):
        tested=bad=0;badcounts=Counter()
        for j in range(k+1,2*k+1):
            for types in intparts(j):
                for xs in product(*(P[h+1] for h in types)):
                    q={(0,0):1}
                    for _,p in xs:q=conv(q,p,2*k)
                    x=q.get((k-1,k+1),0)
                    if not x:continue
                    tested+=1;y=q.get((k,k),0)
                    if k*y<(k+1)*x:
                        assert k==4 and types==(8,), (k,types,x,y)
                        bad+=1;badcounts[x,y]+=1
        print(f'rank {k}: positive inputs {tested}; defective profiles {bad}; exceptional counts {dict(badcounts)}',flush=True)
        assert tested=={2:25,3:778,4:198588}[k]
        assert bad=={2:0,3:0,4:2}[k]
    print('PASS: all non-full-support exceptions excluded')
if __name__=='__main__':
    check(read_profiles(sys.argv[1]))