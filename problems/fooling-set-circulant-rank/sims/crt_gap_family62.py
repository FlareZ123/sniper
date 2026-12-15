#!/usr/bin/env python3
"""Exact generic constructor and spatial support checks for CRT gap family."""
from fractions import Fraction as F
from itertools import product
from math import gcd,isqrt

def construct(X,p,a,Q,s,r):
 P=p**a;e=p**s;d=p**r;n=d//e;h=P//d
 assert X>=5 and Q>=3 and Q%2 and 1<=s<r<a and gcd(X,P)==gcd(X,Q)==gcd(P,Q)==1
 mu=F(h*Q-1,2*h*Q);M=F(1,X)-mu
 g=[F(x==0)+F(n-1,X)-n*mu for x in range(X)]
 G=[[F(0)]*X for _ in range(n)];A=[[F(0)]*X for _ in range(n)]
 for x in range(X):G[0][x]=A[1][x]=g[x]
 A[1][1]=F(0);A[2][1]=g[1];G[0][3]=F(0);G[2][3]=g[3]
 for i in range(1,n):
  x=1 if i==1 else 2;delta=X*M-sum(G[i]);G[i][x]+=delta;G[0][x]-=delta
 for i in [0]+list(range(2,n)):
  x=3 if i==0 else 4;delta=X*M-sum(A[i]);A[i][x]+=delta;A[1][x]-=delta
 assert all(sum(row)==X*M for row in G+A)
 assert all(sum(row[x] for row in G)==sum(row[x] for row in A)==g[x] for x in range(X))
 assert all(G[i][x]*A[i][x]==0 for i,x in product(range(n),range(X)))
 def J(t,z):return int(1<=z<=(Q-1)//2) if z else int(1<=t<=(h-1)//2)
 U=[sum(F(J(t,z),h) for t in range(h)) for z in range(Q)]
 def f(x,y,z):
  v=y%d;w=v%e
  if v==0:return F(x==0)-J(y//d,z)
  if w==0:return h*(F(1,X)-U[z]) if y==v else F(0)
  if w<e-w:return G[(v-w)//e][x]
  vv=(-v)%d;return A[(vv-(e-w))//e][(-x)%X]
 return f,P,d,e,n,h,M,g

def check(X,p,a,Q,s,r):
 f,P,d,e,n,h,M,g=construct(X,p,a,Q,s,r)
 V=[[[f(x,y,z) for z in range(Q)] for y in range(P)] for x in range(X)]
 assert V[0][0][0]==1
 for x,y,z in product(range(X),range(P),range(Q)):
  assert (not (x or y or z)) or V[x][y][z]*V[-x%X][-y%P][-z%Q]==0
  assert V[x][y][z]-V[0][y][z]==V[x][y%d][0]-V[0][y%d][0]
 Fxy=[[sum(V[x][v+d*t][z] for t,z in product(range(h),range(Q)))/(h*Q) for v in range(d)] for x in range(X)]
 assert all(sum(Fxy[x][w+e*i] for i in range(n))==g[x] for x,w in product(range(X),range(e)))
 assert all(sum(Fxy[x][v] for x in range(X))/X==M for v in range(d))
 Fyz=[[sum(V[x][v+d*t][z] for x,t in product(range(X),range(h)))/(X*h) for z in range(Q)] for v in range(d)]
 assert all(Fyz[v][z]-M==Fyz[v%e][z]-M for v,z in product(range(d),range(Q)))
 bound=(X-1)*(1+d-e)+(Q-1)*(e+P-d)+1+P-d
 assert bound==X+P*Q-d+(X-Q)*(d-e)
 print('PASS',X,P,Q,'e,d',e,d,'entries',X*P*Q,'upper',bound)

def prime(n):return n>=2 and all(n%d for d in range(2,isqrt(n)+1))
if __name__=='__main__':
 for t in [(8,3,3,5,1,2),(10,3,3,7,1,2),(16,3,3,25,1,2),(8,3,4,5,1,3),(8,3,4,7,2,3),(32,3,3,31,1,2),(8,5,3,9,1,2)]:check(*t)
 for a,b in [(3,17),(3,19),(4,43),(5,127)]:
  P=3**a;assert prime(b) and 2*b+1>P
  assert all(pow(2,b,l)!=1 for l in range(3,P+1,2) if prime(l))
  X=2**b;Q=X-1;e=P//9;d=P//3
  upper=X+P*Q-d+(X-Q)*(d-e)
  assert X+P*Q-1-upper==e-1
 print('GENERIC CONSTRUCTOR AND UNBOUNDED GAP CHECKS PASS')
