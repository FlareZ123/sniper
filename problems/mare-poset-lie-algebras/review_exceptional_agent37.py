#!/usr/bin/env python3
"""Independent exact reconstruction of the unweighted exceptional covers.
Sparse Python integer matrix operations; modular ranks only lower bounds.
"""
from collections import defaultdict,deque
from itertools import product

def clean(A):return {p:x for p,x in A.items() if x}
def scale(A,t):return clean({p:t*x for p,x in A.items()})
def plus(A,B):
 R=A.copy()
 for p,x in B.items():R[p]=R.get(p,0)+x
 return clean(R)
def mul(A,B):
 row=defaultdict(list)
 for (i,j),x in B.items():row[i].append((j,x))
 res=defaultdict(int)
 for (i,k),x in A.items():
  for j,y in row[k]:res[i,j]+=x*y
 return clean(res)
def br(A,B):return plus(mul(A,B),scale(mul(B,A),-1))
def tr(A):return {(j,i):x for (i,j),x in A.items()}
def serre(E,C):
 F=list(map(tr,E));H=[br(x,y) for x,y in zip(E,F)];n=len(E)
 for i,j in product(range(n),repeat=2):
  assert br(H[i],H[j])=={}
  assert br(H[i],E[j])==scale(E[j],C[i][j])
  assert br(H[i],F[j])==scale(F[j],-C[i][j])
  assert br(E[i],F[j])==(H[i] if i==j else {})
  if i!=j:
   for Z in [E,F]:
    B=Z[j]
    for _ in range(1-C[i][j]):B=br(Z[i],B)
    assert not B
 return H

def minuscule(arms):
 n=1+sum(arms);C=[[2*(i==j) for j in range(n)] for i in range(n)];v=1
 for arm in arms:
  u=0
  for _ in range(arm):C[u][v]=C[v][u]=-1;u=v;v+=1
 w=tuple(int(i==arms[0]) for i in range(n));weights={w};todo=deque([w]);cols=list(zip(*C))
 def shift(w,a,k):return tuple(x+k*y for x,y in zip(w,a))
 while todo:
  w=todo.popleft()
  for i in range(n):
   x=shift(w,cols[i],-w[i])
   if x not in weights:weights.add(x);todo.append(x)
 W=sorted(weights);ix={w:i for i,w in enumerate(W)}
 E=[{(ix[shift(w,cols[i],1)],j):1 for j,w in enumerate(W) if w[i]==-1} for i in range(n)]
 serre(E,C)
 return W,E,C

def sumall(A):
 R={}
 for x in A:R=plus(R,x)
 return R

def rank_lower(U,target,p=65521):
 D=tr(U);base={};todo=[]
 def insert(A):
  A={k:x%p for k,x in A.items() if x%p}
  while A:
   k=min(A);x=A[k]
   if k not in base:
    f=pow(x,-1,p);A={j:v*f%p for j,v in A.items()};base[k]=A;todo.append(A);return
   for j,v in base[k].items():
    y=(A.get(j,0)-x*v)%p
    if y:A[j]=y
    elif j in A:del A[j]
 insert(U);insert(D)
 for A in todo:
  if len(base)>=target:return len(base)
  insert(br(U,A));insert(br(D,A))
 return len(base)

W,E,C=minuscule((2,2,1));assert len(W)==27
F=[plus(E[2],E[4]),plus(E[1],E[3]),E[0],E[5]]
serre(F,[[2,-1,0,0],[-1,2,-2,0],[0,-1,2,-1],[0,0,-1,2]])
assert rank_lower(sumall(F),52)>=52
B=br(E[2],br(E[1],E[0]));Z=[E[5],E[4],E[3],E[2],E[1],B];mask=2435149
sg=lambda i:1-2*((mask>>i)&1)
U=sumall([{(i,j):x*sg(i)*sg(j)*sg(27+k) for (i,j),x in A.items()} for k,A in enumerate(Z)])
assert all(x==1 for x in U.values()) and len(U)==36
assert rank_lower(U,78)>=78
# Exact rational root grading: solve C r = (-1,1,1,1,1,1).
from fractions import Fraction as Q
rhs=[-1,1,1,1,1,1];A=[[Q(x) for x in row+[y]] for row,y in zip(C,rhs)]
for j in range(6):
 i=next(i for i in range(j,6) if A[i][j]);A[i],A[j]=A[j],A[i];v=A[j][j];A[j]=[x/v for x in A[j]]
 for i in range(6):
  if i!=j:v=A[i][j];A[i]=[x-v*y for x,y in zip(A[i],A[j])]
r=[row[-1] for row in A];grade=[sum(x*y for x,y in zip(w,r)) for w in W]
assert all(grade[i]-grade[j]==1 for i,j in U)
print('E6/F4: exact Serre, root replacement signs, grading, rank lower bounds PASS')
W,E,C=minuscule((3,2,1));assert len(W)==56
assert rank_lower(sumall(E),133)>=133
print('E7: exact Serre and lower rank 133 PASS')
E=[{(v,u):1 for u,v in [(0,1),(2,3),(2,4),(3,5),(4,5),(6,7)]},{(v,u):1 for u,v in [(1,2),(5,6)]}]
serre(E,[[2,-3],[-1,2]]);assert rank_lower(sumall(E),14)>=14
print('G2: exact eight-vertex Serre and lower rank 14 PASS')
