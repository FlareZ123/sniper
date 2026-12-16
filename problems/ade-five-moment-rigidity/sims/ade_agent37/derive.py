#!/usr/bin/env python3
"""Exact D-binomial columns and complementary integral-lattice keys, J=8."""
from fractions import Fraction as F
from math import comb, factorial
import sys
N=int(sys.argv[1]) if len(sys.argv)>1 else 231
J=8
L=14320487301120
K=[
 [1,0,0,0,0,0,0,0],
 [0,2,0,0,0,0,0,0],
 [0,0,1,0,0,0,0,-3580121825280],
 [0,0,0,1,0,0,0,-8502789335040],
 [0,0,0,0,1,0,-1728,-8869305848832],
 [0,0,0,0,0,16,-2688,-2013297302016],
 [0,0,0,0,0,0,3072,-9196591472640],
 [0,0,0,0,0,0,0,L]]
M=(1,2,1,1,1,16,3072,L)
def C(n,k):
    return comb(n,k) if 0<=k<=n else 0
def A(r):
    return [C(r+1,2*j)*factorial(2*j)//factorial(j) for j in range(J)]
def D(r):
    a=A(r-1)
    return [sum(a[i]*2**i*C(i,j-i) for i in range(j+1)) for j in range(J)]
def E(roots,p):
    return [1]+[F(roots*p[i-1],i) for i in range(1,J)]
def raw(r,f):
    a=[F(r)]
    for i in range(1,J):
        a.append(i*f[i]-sum(f[i-j]*a[j] for j in range(1,i)))
    return a
def inv(m):
    t=[[F(x) for x in row]+[F(i==j) for j in range(J)] for i,row in enumerate(m)]
    for i in range(J):
        k=next(k for k in range(i,J) if t[k][i])
        t[i],t[k]=t[k],t[i]
        q=t[i][i];t[i]=[x/q for x in t[i]]
        for k in range(J):
            if k!=i:
                q=t[k][i];t[k]=[x-q*y for x,y in zip(t[k],t[i])]
    return [row[J:] for row in t]
def mv(m,v):
    return [sum(x*y for x,y in zip(row,v)) for row in m]
P=inv(list(zip(*(raw(r,D(r)) for r in range(1,J+1)))))
T=[[C(r,j) for r in range(1,J+1)] for j in range(1,J+1)]
def coords(r,f):
    return mv(T,mv(P,raw(r,f)))
assert raw(2,D(2))==[2*x for x in raw(1,A(1))]
assert raw(3,D(3))==raw(3,A(3))
assert all(K[i][j]%M[i]==0 for i in range(J) for j in range(J))
assert all(K[i][i]==M[i] and all(K[i][j]==0 for j in range(i)) for i in range(J))
for r in range(1,N+1):
    assert coords(r,D(r))==[C(r,j) for j in range(1,J+1)]
e6=E(72,A(5));e7=E(126,D(6));e8=E(240,e7)
types=[(r,'A',A(r)) for r in range(1,N+1) if r!=3]
types += [(r,'E',f) for r,f in zip((6,7,8),(e6,e7,e8)) if r<=N]
types.sort(key=lambda t:(t[0],t[1]))
print(N,J,L,len(types))
for r,ty,f in types:
    d=coords(r,f)
    c=mv(K,d)
    assert all(x.denominator==1 for x in c)
    w=[x*L for x in d]
    assert all(x.denominator==1 for x in w)
    assert w[0]==r*L
    a,b,c,z=(int(c[i])%M[i] for i in (1,5,6,7))
    print(r,ty,a,b,c,z,*map(int,w))
