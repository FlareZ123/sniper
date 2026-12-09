#!/usr/bin/env python3
"""Independent exact A-binomial basis through seventh frame moment."""
from fractions import Fraction as Q
from math import comb, factorial, lcm
import sys
N=int(sys.argv[1]) if len(sys.argv)>1 else 231
J=int(sys.argv[2]) if len(sys.argv)>2 else 8

def C(n,k):return comb(n,k) if 0<=k<=n else 0

def frame_a(r):return [C(r+1,2*k)*factorial(2*k)//factorial(k) for k in range(J)]
def frame_d(r):
    a=frame_a(r-1)
    return [sum(a[i]*2**i*C(i,k-i) for i in range(k+1)) for k in range(J)]
def frame_e(root_count,perp):
    a=[1]+[Q(root_count*perp[k-1],k) for k in range(1,J)]
    assert all(x.denominator==1 for x in map(Q,a))
    return list(map(int,a))

def raw(r,f):
    v=[r]
    for k in range(1,J):v.append(k*f[k]-sum(v[j]*f[k-j] for j in range(1,k)))
    return v

def inverse(a):
    n=len(a)
    a=[[Q(x) for x in row]+[Q(i==j) for j in range(n)] for i,row in enumerate(a)]
    for i in range(n):
        t=next(k for k in range(i,n) if a[k][i])
        a[i],a[t]=a[t],a[i]
        d=a[i][i];a[i]=[x/d for x in a[i]]
        for k in range(n):
            if k!=i:
                d=a[k][i];a[k]=[x-d*y for x,y in zip(a[k],a[i])]
    return [row[n:] for row in a]

def matvec(M,x):return [sum(y*z for y,z in zip(row,x)) for row in M]
P=inverse(list(map(list,zip(*(raw(r,frame_a(r)) for r in range(1,J+1))))))
# Convert raw coordinates to integer binomial coordinates using the pivots.
def coord(r,f):
    u=matvec(P,raw(r,f))
    return [sum(u[i-1]*C(i,j) for i in range(1,J+1)) for j in range(1,J+1)]
for r in range(1,N+1):assert coord(r,frame_a(r))==[C(r,j) for j in range(1,J+1)]
e6=frame_e(72,frame_a(5));e7=frame_e(126,frame_d(6));e8=frame_e(240,e7)
cols=[(r,0,coord(r,frame_d(r))) for r in range(4,N+1)]+[(r,1,coord(r,f)) for r,f in zip((6,7,8),(e6,e7,e8))]
L=lcm(*(x.denominator for _,_,col in cols for x in col))
print(N,J,L,len(cols))
for r,e,col in cols:
    w=[x*L for x in col];assert all(x.denominator==1 for x in w) and w[0]==r*L
    print(r,e,*map(int,w))
