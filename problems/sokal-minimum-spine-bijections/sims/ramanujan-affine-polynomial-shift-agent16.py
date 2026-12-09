"""Exact bivariate high-cut diagnostics for Agent 16; the theorem is analytic.
Coefficients stored as (degree in x, degree in s): integer.
"""
from math import prod
from itertools import combinations
from collections import defaultdict
from fractions import Fraction

def mul(A,B):
 C=defaultdict(int)
 for (i,j),v in A.items():
  if v:
   for (k,l),w in B.items():
    if w:C[i+k,j+l]+=v*w
 return {k:v for k,v in C.items() if v}
def add(A,B,c=1):
 for k,v in B.items():A[k]=A.get(k,0)+c*v
 return A
def facs(a,mode):
 P={(0,0):1}
 for c in a:
  q={(0,0):c}
  if mode in [0,2]:q[1,0]=1
  if mode in [1,2]:q[0,1]=1
  P=mul(P,q)
 return P
def data(P):
 # V(P)*[(r-1)G_s-B_s^*], coefficients indexed by (x degree,s degree).
 r=len(P); D=prod(P[j]-P[i] for j in range(r) for i in range(j));G={(0,0):1}
 for p in P:G=mul(G,facs(range(p),2))
 B={}
 for d in range(1,P[-1]+1):
  for j,p in enumerate(P):
   if p<d:continue
   den=prod(p-k for k in P if k!=p);assert D%den==0
   other={(0,0):1}
   for k in P:
    if k!=p:other=mul(other,facs(range(k),2))
   V=facs((k-d for k in P if k!=p),0)
   add(B,mul(mul(mul(other,facs(range(p-d),0)),V),facs(range(d),1)),D//den*(-1)**(r-1))
 return add({k:D*(r-1)*v for k,v in G.items()},B,-1)
if __name__=='__main__':
 n=inc=0
 for r in range(2,7):
  for tail in combinations(range(1,8),r-1):
   P=(0,)+tail; out=data(P); assert min(out.values(),default=0)>=0,P;n+=1
   if r>2:
    D=prod(P[-1]-p for p in P[:-1]); q=add(out.copy(),mul(data(P[:-1]),facs(range(P[-1]),2)),-D)
    assert min(q.values(),default=0)>=0,P;inc+=1
 print('symbolic W and nested increments:',n,inc)
 for k in range(1,51):
  assert sum(Fraction(1,h) for h in range((k-1)**2+1,k*k+1))>=Fraction(1,(k+1)//2)
  for e in range(1,31):
   assert sum(Fraction(1,h) for h in range(e+(k-1)**2,e+k*k))>=Fraction(1,e+(k+1)//2)
 print('harmonic block inequalities:',50*31)
