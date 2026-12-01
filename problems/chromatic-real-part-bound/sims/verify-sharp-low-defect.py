#!/usr/bin/env python3
"""Additional exact local comparisons for the sharp low-defect bound.
Input: profile stream from defect-five-profiles.cpp (see previous certificate).
"""
from collections import Counter
from itertools import product
import argparse

def intparts(n,lo=1):
    if n==0:
        yield ();return
    for k in range(lo,n+1):
        for p in intparts(n-k,k):yield (k,)+p

def conv(p,q,limit):
    r=Counter()
    for (a,b),x in p.items():
        for (c,d),y in q.items():
            if a+b+c+d<=limit:r[a+c,b+d]+=x*y
    return r

def read_profiles(f):
    allp={}
    while line:=f.readline():
        n,N,k=map(int,line.split());z=list(map(int,f.readline().split()));uv=list(zip(z[::2],z[1::2]));assert len(uv)==k
        allp[n]=[]
        for i in range(N):
            rank,*vals=map(int,f.readline().split());assert len(vals)==k
            p={}
            for (u,v),x in zip(uv,vals):
                if x:p[u,v]=p[v,u]=x
            allp[n].append((rank,p))
    return allp

def verify(P):
    for u,v,r,s,k,L in [(1,3,2,2,2,2),(1,4,2,3,3,5)]:
        tested=0;bad=0;worst=0
        for j in range(v,u+v+1):
            for types in intparts(j):
                for xs in product(*(P[h+1] for h in types)):
                    q={(0,0):1}
                    for _,p in xs:q=conv(q,p,u+v)
                    x=q.get((u,v),0)
                    if not x:continue
                    tested+=1
                    y=q.get((r,s),0)
                    delta=k*x-y
                    indicator=q.get((0,j),0) if j==u+v else 0
                    assert indicator in (0,1)
                    assert delta<=L*indicator,(types,delta,indicator,x,y)
                    bad+=delta>0;worst=max(worst,delta)
        print(f'{u},{v} -> {r},{s}: tested {tested}, positive deficits {bad}, largest deficit {worst}; PASS')

if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('profiles');args=parser.parse_args()
    with open(args.profiles) as f:verify(read_profiles(f))
