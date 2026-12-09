#!/usr/bin/env python3
"""Literal k-fold exponent sumsets vs exact equigenerated bivariate extremum."""
from math import gcd
from functools import reduce
from collections import deque
import sys

def expected(d):
    if d<=2: return 1
    if d%2: return (d-1)//2
    if d%4==0: return d//2-1
    return max(1,d//2-2)

def stab(d,A):
    g=reduce(gcd,A)
    L=d//g
    a=[x//g for x in A]
    # Python bitset encodes all exponents of k-fold sumset.
    S=1
    for k in range(1,max(1,L//2)+1):
        U=0
        for x in a: U |= S<<x
        S=U
        if S&(S>>1): return k
    raise AssertionError((d,A,g,L))

def dist(L,A):
    if L<=2: return 1
    T={x%L for x in A}|{(-x)%L for x in A}
    q=deque([0]); d={0:0}
    while q:
        x=q.popleft()
        for t in T:
            y=(x+t)%L
            if y not in d:
                d[y]=d[x]+1;q.append(y)
    return d[1]

def check(D):
    total=0; layers=0
    for d in range(1,D+1):
        mx=0; winners=[]
        for mask in range(1<<(d-1)):
            A=[0,d]+[i for i in range(1,d) if mask>>(i-1)&1]
            s=stab(d,A)
            g=reduce(gcd,A);L=d//g
            ell=dist(L,[x//g for x in A])
            assert s<=ell,(d,A,s,ell)
            f=expected(d)
            if f>1:
                ext=(g==1 and len(A)==3 and gcd(A[-1],d)==1 and (f*A[-1])%d in (1,d-1))
                assert (s==f)==ext,(d,A,s,ext)
            if s>mx: mx=s;winners=[A]
            elif s==mx and len(winners)<3: winners.append(A)
            total+=1;layers+=s
        assert mx==expected(d),(d,mx,expected(d))
        print(d,mx,winners,'PASS',flush=True)
    print('PASS',total,'ideals;',layers,'literal power sumsets')

if __name__=='__main__': check(int(sys.argv[1]) if len(sys.argv)>1 else 17)
