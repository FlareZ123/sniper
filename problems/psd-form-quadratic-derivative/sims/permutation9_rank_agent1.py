#!/usr/bin/env python3
"""Exact rank witness for the derivative map of uncorrected P in z,y1..y8."""
from collections import defaultdict
from itertools import combinations_with_replacement
from math import gcd
from permutation9_cone_agent1 import C
n=9; M=1000003

def add(*ps):
 r=defaultdict(int)
 for p in ps:
  for k,v in p.items():r[k]+=v
 return {k:v for k,v in r.items() if v}
def scale(p,c):return {k:c*v for k,v in p.items() if c*v}
def mul(p,q):
 r=defaultdict(int)
 for k,v in p.items():
  for l,w in q.items():r[tuple(a+b for a,b in zip(k,l))]+=v*w
 return {k:v for k,v in r.items() if v}
def powp(p,n):
 r={(0,)*9:1}
 for _ in range(n):r=mul(r,p)
 return r

def polynomial(C=C):
 a=[{tuple(int(i==j) for j in range(9)):1} for i in range(9)];z=a[0];y=a[1:]+[scale(add(*a[1:]),-1)]
 p={j:add(*(powp(v,j) for v in y)) for j in range(2,7)};t=p[2]
 terms=[powp(z,6),mul(powp(z,4),t),mul(powp(z,3),p[3]),mul(powp(z,2),powp(t,2)),mul(powp(z,2),p[4]),mul(mul(z,t),p[3]),mul(z,p[5]),powp(t,3),mul(t,p[4]),powp(p[3],2),p[6]]
 return add(*(scale(t,c) for t,c in zip(terms,C)))

def deriv(p,i,j):
 r={}
 for k,v in p.items():
  if k[i]>0 and k[j]>(i==j):
   kk=list(k);kk[i]-=1;kk[j]-=1;r[tuple(kk)]=v*k[i]*(k[j]-(i==j))
 return r

def rank(C=C):
 p=polynomial(C); D=[deriv(p,i,j) for i,j in combinations_with_replacement(range(9),2)]
 mons=sorted(set().union(*(set(d) for d in D)));A=[[d.get(m,0)%M for d in D] for m in mons]
 piv=[];k=0;det=1
 for c in range(len(D)):
  i=next((i for i in range(k,len(A)) if A[i][c]),None)
  if i is None:continue
  A[k],A[i]=A[i],A[k];mons[k],mons[i]=mons[i],mons[k]
  pivot=A[k][c];det=det*pivot%M;piv.append(mons[k]);inv=pow(pivot,-1,M);A[k]=[x*inv%M for x in A[k]]
  for j in range(k+1,len(A)):
   t=A[j][c]
   if t:A[j]=[(x-t*y)%M for x,y in zip(A[j],A[k])]
  k+=1
 assert k==45
 # A minor with the selected pivot rows in this order; determinant is product of pivots.
 print('PASS rank',k,'nonzero minor mod',M,'det',det,'nonzero P coefficients',len(p))
 print('pivot rows:',piv)
 return piv,det
if __name__=='__main__':rank()
