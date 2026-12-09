#!/usr/bin/env python3
"""Exact replay of consecutive-row interpolation and the high-cut inequality."""
from math import factorial, prod
from random import Random
from itertools import combinations

def mul(a,b):
 c=[0]*(len(a)+len(b)-1)
 for i,v in enumerate(a):
  if v:
   for j,w in enumerate(b):
    if w:c[i+j]+=v*w
 return c

def add(a,b,k=1):
 if len(a)<len(b):a += [0]*(len(b)-len(a))
 for i,v in enumerate(b):a[i]+=v*k
 return a

def facs(a):
 v=[1]
 for c in a:v=mul(v,[c,1])
 return v

def data(M):
 r=len(M); H=[1]; R=[facs(range(n)) for n in range(max(M)+1)]
 for m in M:H=mul(H,R[m])
 D=prod(M[j]-M[i] for j in range(r) for i in range(j))
 B=[0]*(sum(M)+r+1); Psum=[0]*len(B); high=0
 for q in range(1,max(M)+1):
  Bq=[0]*len(B);Pq=[0]*len(B)
  for j,m in enumerate(M):
   if m<q:continue
   den=prod(m-k for k in M if k!=m);assert D%den==0
   other=[1]
   for k in M:
    if k!=m:other=mul(other,R[k])
   V=facs(k-q for k in M if k!=m)
   add(Bq,mul(mul(other,R[m-q]),V),D//den*(-1)**(r-1)*factorial(q-1))
   add(Pq,mul(other,facs(h for h in range(m) if h!=m-q)),D)
  add(B,Bq);add(Psum,Pq)
  if q<=M[0]:
   assert min(add(Pq[:],Bq,-1))>=0,(M,q);high+=1
 Hprime=[(i+1)*v*D for i,v in enumerate(H[1:])]
 assert add(Psum[:],Hprime,-1)==[0]*len(Psum)
 out=add(Psum[:],B,-1)
 return B,out,high

def small_direct():
 import sympy as sp
 x=sp.symbols('x'); R=[sp.prod(x+j for j in range(n)) for n in range(20)]
 C=[sum(factorial(q-1)*R[n-q] for q in range(1,n+1)) for n in range(20)]
 count=0
 for r in range(2,5):
  for M in combinations(range(6),r):
   B,_,_=data(M); A=sp.Matrix(r,r,lambda i,j:R[i+M[j]])
   exact=sum(A.cofactor(i,j)*C[i+M[j]] for i in range(r) for j in range(r))
   assert sp.expand(exact-sum(v*x**k for k,v in enumerate(B)))==0,(M,exact)
   count+=1
 print('independent exact cofactor identities',count)

if __name__=='__main__':
 small_direct(); rng=Random(123); count=high=inc=0
 for r in range(2,9):
  for _ in range(250):
   M=tuple(sorted(rng.sample(range(20),r)));B,O,h=data(M)
   assert min(O)>=0,('shape-bound failure',M)
   B0,O0,_=data(M[:-1]); D=prod(M[-1]-k for k in M[:-1]); Rm=facs(range(M[-1]))
   v=add(O[:],mul(Rm,O0),-D)
   if min(v)>=0:inc+=1
   high+=h;count+=1
  print('r',r,'PASS',count,'high-cut inequalities',high,'nested-increment PASS',inc,flush=True)
