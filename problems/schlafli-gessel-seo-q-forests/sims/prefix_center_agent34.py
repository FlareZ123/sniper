#!/usr/bin/env python3
"""Replay relative-height and budget absorption and exact center identities."""
from itertools import product
from collections import Counter
from math import comb
from random import Random

def paths(h,j,a=1,i=None):
    if i is None:i=j
    if a==h+1:
        if i==h:yield ()
        return
    for u,v in product(range(2),repeat=2):
        z=i+u+v
        if z>h:continue
        for k in range(max(z,a+1 if a<h else a),h+1):
            for tail in paths(h,j,a+1,k):yield ((i,u,v,k-z),)+tail

def check(n,h,j,path):
    L=[];U=[];events=[]
    s=sum(s for i,u,v,s in path)
    E=j*j+h*h-sum(i for i,u,v,s in path)+comb(h,2)-comb(j,2)+sum(v+s for i,u,v,s in path)
    for a,(i,u,v,s0) in enumerate(path,1):
        x=i+u+v
        L.extend(range(1-a+x,2-a+x+s0));U.extend(range(n-2*a+x+1,n-2*a+x+s0+1))
        for stage,count in [('u',u),('v',v),('w',s0)]:
            for _ in range(count):events.append((i,a,stage));i+=1
    assert Counter(L)==Counter(list(range(1,j+1))+[x-a+2 for x,a,t in events]+[x-a+1 for x,a,t in events if t=='w'])
    assert E==comb(j+1,2)+comb(h,2)+sum(a+(t!='u') for x,a,t in events)
    mu2=2*E+j*n+sum(m-1 for m in list(range(n-h+1,n+1))+U)-sum(L)
    expected=n*(h+j+s)+j*(j-1)+sum(3*(a-1)+2*(t=='v') if t!='w' else 2*(a-1) for x,a,t in events)
    assert mu2==expected,(n,h,j,path,mu2,expected)
    assert mu2>=n*(h+j+s)+j*(j-1)
    assert len(L)-j==h-j+s
    R=max(L); cap=max([n+j]+U)
    rho=min(R,(cap-(n-h))//2)
    assert rho>=max(j,R-1)
    assert all(Counter(L)[d]>=1 for d in range(1,rho+1))
    D0=Counter(list(range(n-h+1,n+j+1))+U)
    assert all(D0[m]>=1 for m in range(n-h+1,n-h+2*rho+1))
    return 1

if __name__=='__main__':
    count=0
    for n in range(1,8):
        for h in range(1,n+1):
            for j in range(1,h+1):
                for P in paths(h,j):count+=check(n,h,j,P)
    print('exhaustive paths',count)
    rng=Random(34)
    for _ in range(10000):
        n=rng.randrange(1,201);h=rng.randrange(1,n+1);j=rng.randrange(1,h+1)
        i=j;P=[]
        for a in range(1,h+1):
            u=rng.randrange(min(1,h-i)+1);v=rng.randrange(min(1,h-i-u)+1);z=i+u+v
            k=rng.randrange(max(z,a+1 if a<h else a),h+1)
            P.append((i,u,v,k-z));i=k
        check(n,h,j,P)
    print('random paths',10000)
