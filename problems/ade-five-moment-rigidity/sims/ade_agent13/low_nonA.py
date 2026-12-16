#!/usr/bin/env python3
"""Independent exact A-binomial coordinates for rank-150 mixed ADE census."""
from fractions import Fraction as F
from math import comb, factorial, lcm
import sys

def C(n,k):return comb(n,k) if 0<=k<=n else 0

def A(r):return [C(r+1,2*j)*factorial(2*j)//factorial(j) for j in range(7)]
def D(r):
    a=A(r-1)
    return [sum(a[i]*2**i*C(i,j-i) for i in range(j+1)) for j in range(7)]
def E(roots,perp):
    a=[1]+[F(roots*perp[i-1],i) for i in range(1,7)]
    assert all(F(x).denominator==1 for x in a)
    return list(map(int,a))

def raw(r,f):
    v=[r]
    for i in range(1,7):v.append(i*f[i]-sum(f[i-j]*v[j] for j in range(1,i)))
    return v

def invert(M):
    n=len(M); T=[[F(x) for x in row]+[F(i==j) for j in range(n)] for i,row in enumerate(M)]
    for i in range(n):
        k=next(j for j in range(i,n) if T[j][i]);T[i],T[k]=T[k],T[i]
        a=T[i][i];T[i]=[x/a for x in T[i]]
        for k in range(n):
            if k!=i:
                a=T[k][i];T[k]=[x-a*y for x,y in zip(T[k],T[i])]
    return [row[n:] for row in T]
def mv(M,w):return [sum(a*b for a,b in zip(row,w)) for row in M]
def mm(A,B):return [[sum(x*y for x,y in zip(row,col)) for col in zip(*B)] for row in A]

N=int(sys.argv[1]) if len(sys.argv)>1 else 150
K=int(sys.argv[2]) if len(sys.argv)>2 else 149
P=invert(list(map(list,zip(*(raw(r,A(r)) for r in range(1,8))))))
T=[[C(r,j) for r in range(1,8)] for j in range(1,8)]
M=mm(T,P)
for r in range(1,N+1):assert mv(M,raw(r,A(r)))==[C(r,j) for j in range(1,8)]
e6=E(72,A(5));e7=E(126,D(6));e8=E(240,e7)
cols=sorted([(r,0,mv(M,raw(r,D(r)))) for r in range(4,min(N,K)+1)]+[(r,1,mv(M,raw(r,f))) for r,f in zip((6,7,8),(e6,e7,e8)) if r<=K])
L=lcm(*(x.denominator for _,_,b in cols for x in b))
assert L==1018710
# Construct a cyclic residue generator directly: search a column whose final
# residue is coprime to L, and scale by its modular inverse. If none, use
# a Bezout combination of the final coordinates instead.
from math import gcd
G=None
for r,ex,b in cols:
    w=[int(L*x) for x in b]
    if gcd(w[-1],L)==1:
        G=[x*pow(w[-1],-1,L)%L for x in w];break
if G is None:
    # Extended Euclid in the module; combine columns until last coordinate 1.
    def egcd(a,b):
        if b==0:return a,1,0
        g,x,y=egcd(b,a%b);return g,y,x-(a//b)*y
    g=L;G=[0]*7
    for _,_,b in cols:
        w=[int(L*x)%L for x in b];h,u,v=egcd(g,w[-1]);G=[(u*a+v*b)%L for a,b in zip(G,w)];g=h
        if g==1:break
    assert g==1
assert G[-1]==1
print(N,K,L,len(cols))
print(*G)
for r,ex,b in cols:
    w=[L*x for x in b];assert all(x.denominator==1 for x in w);w=list(map(int,w));assert w[0]==L*r
    z=w[-1]%L
    assert all(x%L==z*g%L for x,g in zip(w,G))
    assert w[-1]>=-L*r
    print(r,ex,z,*w)
