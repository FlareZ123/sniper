#!/usr/bin/env python3
"""Exact tests of quadratic, quartic and sixth-moment fidelity bounds."""
from fractions import Fraction as F
from math import comb

def positive(A):
 A=[list(map(F,row)) for row in A];n=len(A)
 assert all(A[i][j]==A[j][i] for i in range(n) for j in range(n))
 for i in range(n):
  x=A[i][i];assert x>0
  for j in range(i+1,n):
   for k in range(i+1,n):A[j][k]-=A[j][i]*A[i][k]/x

def solve(A,b):
 M=[list(map(F,row))+[F(x)]for row,x in zip(A,b)];n=len(M)
 for i in range(n):
  j=next(j for j in range(i,n)if M[j][i]);M[i],M[j]=M[j],M[i]
  v=M[i][i];M[i]=[x/v for x in M[i]]
  for j in range(i+1,n):
   v=M[j][i]
   if v:M[j]=[x-v*y for x,y in zip(M[j],M[i])]
 x=[F(0)]*n
 for i in reversed(range(n)):x[i]=M[i][-1]-sum(M[i][j]*x[j]for j in range(i+1,n))
 assert all(sum(a*y for a,y in zip(row,x))==z for row,z in zip(A,b))
 return x

def matmul(A,B):return [[sum(x*y for x,y in zip(row,col))for col in zip(*B)]for row in A]
def trace(A):return sum(A[i][i]for i in range(len(A)))

def case(m,a,b):
 n=m+1;d=[F(comb(m,i),2**m)for i in range(n)];c=sum(x*x for x in d)
 z=[F(1),0,a,0,b]+[0]*(m-4);w=z.copy();w[2]=-a
 Z=[[F(z[abs(i-j)])for j in range(n)]for i in range(n)]
 W=[[F(w[abs(i-j)])for j in range(n)]for i in range(n)]
 positive(Z);positive(W)
 M=[[(Z[i][j]+W[i][j])/2 for j in range(n)]for i in range(n)]
 Y=[[(Z[i][j]-W[i][j])/2 for j in range(n)]for i in range(n)]
 coords=[(i,j)for i in range(n)for j in range(i,n)]
 idx={p:k for k,p in enumerate(coords)};A=[[F(0)]*len(coords)for _ in coords];rhs=[]
 for row,(i,j) in enumerate(coords):
  rhs.append(2*Y[i][j])
  for k in range(n):
   A[row][idx[min(k,j),max(k,j)]]+=M[i][k]/d[j]
   A[row][idx[min(i,k),max(i,k)]]+=M[k][j]/d[i]
 v=solve(A,rhs);V=[[v[idx[min(i,j),max(i,j)]]for j in range(n)]for i in range(n)]
 assert all(sum(M[i][k]*V[k][j]/d[j]+V[i][k]*M[k][j]/d[i]for k in range(n))==2*Y[i][j] for i in range(n)for j in range(n))
 J=[[V[i][j]/d[i]for j in range(n)]for i in range(n)]
 MD=[[M[i][j]*d[j]for j in range(n)]for i in range(n)]
 J2=matmul(J,J);J4=matmul(J2,J2);J6=matmul(J4,J2)
 Q=trace(matmul(MD,J2));Q4=trace(matmul(MD,J4));Q6=trace(matmul(MD,J6))
 assert Q==sum(Y[i][j]*V[j][i]for i in range(n)for j in range(n))
 assert Q4>=Q*Q and Q6>=Q*Q4
 xx=sum(d[i]*d[j]*(M[i][j]-int(i==j))**2 for i in range(n)for j in range(n))
 yy=sum(d[i]*d[j]*Y[i][j]**2 for i in range(n)for j in range(n))
 g=c*Q+xx-yy;g4=g+c*(Q4-Q*Q)/4;g6=g4+c*(Q6-Q*Q4)/8
 return g,g4,g6

if __name__=='__main__':
 g,g4,g6=case(10,F(3,4),F(11,40))
 assert g==F(-59987337472447684973,42936984755745283112960)
 assert g4>F(99,100000)
 print('PASS m=10: quadratic gap negative; quartic gap >99/100000')
 g,g4,g6=case(12,F(37,50),F(11,40))
 assert g<0 and g4<-F(44,100000) and g6>F(73,100000)
 print('PASS m=12: quadratic and quartic gaps negative; sixth-moment gap >73/100000')
