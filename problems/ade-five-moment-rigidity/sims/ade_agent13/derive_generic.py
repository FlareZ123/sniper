#!/usr/bin/env python3
from fractions import Fraction as F
from math import comb, factorial, lcm
import sys
N=int(sys.argv[1]);J=int(sys.argv[2])
def C(n,k):return comb(n,k) if 0<=k<=n else 0
def A(r):return [C(r+1,2*j)*factorial(2*j)//factorial(j) for j in range(J)]
def D(r):
 a=A(r-1);return [sum(a[i]*2**i*C(i,j-i) for i in range(j+1)) for j in range(J)]
def E(roots,perp):
 a=[1]+[F(roots*perp[i-1],i) for i in range(1,J)];assert all(F(x).denominator==1 for x in a);return list(map(int,a))
def v(r,f):
 a=[r]
 for i in range(1,J):a.append(i*f[i]-sum(f[i-j]*a[j] for j in range(1,i)))
 return a
def inv(M):
 n=len(M); T=[[F(x) for x in row]+[F(i==j) for j in range(n)] for i,row in enumerate(M)]
 for i in range(n):
  k=next(j for j in range(i,n) if T[j][i]);T[i],T[k]=T[k],T[i];a=T[i][i];T[i]=[x/a for x in T[i]]
  for k in range(n):
   if k!=i:
    a=T[k][i];T[k]=[x-a*y for x,y in zip(T[k],T[i])]
 return [row[n:] for row in T]
def mv(M,w):return [sum(a*b for a,b in zip(row,w)) for row in M]
def mm(A,B):return [[sum(x*y for x,y in zip(row,col)) for col in zip(*B)] for row in A]
e6=E(72,A(5));e7=E(126,D(6));e8=E(240,e7)
cols=[(r,'A',v(r,A(r))) for r in range(1,N+1)]+[(r,'D',v(r,D(r))) for r in range(4,N+1)]+[(r,'E',v(r,f)) for r,f in zip((6,7,8),(e6,e7,e8))]
P=inv(list(map(list,zip(*(v(r,A(r)) for r in range(1,J+1))))))
T=[[C(r,j) for r in range(1,J+1)] for j in range(1,J+1)]
M=mm(T,P)
for r in range(1,N+1):assert mv(M,v(r,A(r)))==[C(r,j) for j in range(1,J+1)]
rows=[(r,ty,mv(M,w)) for r,ty,w in cols]
L=lcm(*(x.denominator for _,_,b in rows for x in b))
print(N,J,L,len(rows))
for r,ty,b in rows:print(r,ty,*[int(L*x) for x in b])
