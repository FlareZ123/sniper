#!/usr/bin/env python3
"""Exact rational fooling circulant, rank at most 866 at order 26784."""
from fractions import Fraction as F
from itertools import product
from math import lcm
X,P,Q=32,27,31
H=3;mu=F(H*Q-1,2*H*Q);M=F(1,X)-mu;C=2*F(1,X)-3*mu

def J(t,z):return int(1<=z<=15) if z else int(t==1)
def U(z):return sum(F(J(t,z),H) for t in range(H))
def g(x):return int(x==0)+C
G=[[F(0)]*X for _ in range(3)];A=[[F(0)]*X for _ in range(3)]
for x in range(X):G[0][x]=g(x);A[1][x]=g(x)
A[1][1]=0;A[2][1]=g(1)
G[0][3]=0;G[2][3]=g(3)
for i,x in [(1,1),(2,2)]:
 d=X*M-sum(G[i]);G[i][x]+=d;G[0][x]-=d
for i,x in [(0,3),(2,4)]:
 d=X*M-sum(A[i]);A[i][x]+=d;A[1][x]-=d
assert all(sum(row)==X*M for row in G+A)
assert all(sum(r[x] for r in G)==sum(r[x] for r in A)==g(x) for x in range(X))
assert all(G[i][x]*A[i][x]==0 for i,x in product(range(3),range(X)))

def f(x,y,z):
 v=y%9
 if v==0:return int(x==0)-J(y//9,z)
 if v in (3,6):return 3*(F(1,X)-U(z)) if y==v else F(0)
 if v%3==1:return G[(v-1)//3][x]
 return A[((-v)%9-1)//3][(-x)%X]

def phi(p,j):return 1 if j==0 else p**(j-1)*(p-1)

shape=(X,P,Q);ps=(2,3,31);ex=(5,3,1)
V=[f(x,y,z) for x,y,z in product(range(X),range(P),range(Q))]
assert V[0]==1
idx=lambda x,y,z:(x*P+y)*Q+z
for x,y,z in product(range(X),range(P),range(Q)):
 if x or y or z:assert V[idx(x,y,z)]*V[idx((-x)%X,(-y)%P,(-z)%Q)]==0
D=lcm(*(v.denominator if isinstance(v,F) else 1 for v in V))
W=[int(v*D) for v in V]

def project_axis(arr,axis,j):
 p=ps[axis];n=shape[axis];d=p**j;d0=d//p if j else 1
 sums={};sums0={}
 for xyz in product(*(range(n) for n in shape)):
  a=list(xyz);a[axis]%=d;k=tuple(a);sums[k]=sums.get(k,0)+arr[idx(*xyz)]
  if j:
   a[axis]%=d0;k0=tuple(a);sums0[k0]=sums0.get(k0,0)+arr[idx(*xyz)]
 out=[]
 for xyz in product(*(range(n) for n in shape)):
  a=list(xyz);a[axis]%=d;k=tuple(a);v=d*sums[k]
  if j:a[axis]%=d0;v-=d0*sums0[tuple(a)]
  out.append(v)
 return out
S=[]
for i in range(ex[0]+1):
 Wi=project_axis(W,0,i)
 for j in range(ex[1]+1):
  Wij=project_axis(Wi,1,j)
  for k in range(ex[2]+1):
   if any(project_axis(Wij,2,k)):S.append((i,j,k))
allowed={(i,j,0) for i in range(2,6) for j in (0,2)}|{(0,j,1) for j in (0,1,3)}|{(0,j,0) for j in (0,3)}|{(1,j,0) for j in (0,2)}
assert set(S)==allowed,(S,allowed)
rank=sum(phi(2,i)*phi(3,j)*phi(31,k) for i,j,k in S)
print('X,P,Q',X,P,Q,'N',X*P*Q,'target',X+P*Q-1,'rank',rank,'denominator',D)
print('conductor support',S)
assert rank==866<868
print('EXACT COUNTEREXAMPLE PASS')
