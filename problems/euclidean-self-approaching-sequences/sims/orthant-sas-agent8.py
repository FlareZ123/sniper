#!/usr/bin/env python3
"""Exact rational strict SAS of length 2*d+(d-1)//4+1."""
from fractions import Fraction as F
from itertools import combinations
from math import lcm
import sys
def check(A):
    d=len(A[0]); P=A+[[F(0)]*d]
    den=lcm(*(x.denominator for p in P for x in p))
    Q=[[int(den*x) for x in p] for p in P]
    D={(i,j):sum((a-b)**2 for a,b in zip(Q[i],Q[j]))
       for i,j in combinations(range(len(P)),2)}
    return all(x>0 for x in D.values()) and all(
        D[i,j]>D[i,k]>D[j,k] for i,j,k in combinations(range(len(P)),3))
def positive_block(A):
    d=len(A[0]); v=F(1,4)/(1+max(a[0] for a in A)); h=v*v
    b=[h*F(j,10) for j in (9,8,7,6)]
    old=[a+[F(0)]*4 for a in A]
    e=F(1,2)
    while True:
        new=[]
        for j in range(4):
            x=[F(0)]*(d+4); x[d+j]=e*(1+b[j]*e*e);new.append(x)
        last=[F(0)]*(d+4);last[0]=e*e*v;last[d:]=[e/2]*4
        trial=old+new+[last]
        if check(trial):return trial
        e*=e
def construction(d):
    assert d>=1
    k=(d-1)//4; r=d-4*k
    A=[[F(0)]*r for _ in range(r)]
    for i in range(r):A[i][i]=F(1,2**i)
    assert check(A)
    for _ in range(k):A=positive_block(A)
    assert len(A)==d+k
    for i in range(d):
        e=F(1,2)
        while True:
            x=[F(0)]*d;x[i]=-e
            if check(A+[x]):A.append(x);break
            e*=e
    assert check(A) and len(A)+1==2*d+k+1
    return A+[[F(0)]*d]
if __name__=='__main__':
    for d in map(int,sys.argv[1:] or ['1','2','3','4','5','9']):
        P=construction(d)
        print('d=',d,'n=',len(P),'max_den_bits=',max(x.denominator.bit_length() for p in P for x in p),flush=True)
