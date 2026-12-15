#!/usr/bin/env python3
"""Exact rational-function linear algebra for the singular-locus certificate."""
from sympy.polys.fields import field
from sympy import QQ
from functools import lru_cache
K,w,u,z=field('w,u,z',QQ)

def prod(xs):
 r=K.one
 for x in xs:r*=x
 return r

def rising(x,n):return prod(x+k for k in range(n))

def W(j,s,l,side):
 n=a+b-1-j;i=a-1-s;y=b-j+s
 return rising(n,l)*(i-y+(l if side==0 else -l))/rising((i if side==0 else y)+1,l)

def equations(j,rows,C):
 @lru_cache(None)
 def red(l,h,side):
  if l==0:return K.one
  if l<h:return K.zero
  return sum((c*red(l-k,h,side) for k,c in enumerate(C[side]) if 0<k<=l),K.zero)
 return [(w+j-1-2*s)*C[2][j]+sum((C[2][j-l]*W(j,s,l,side)*red(l,h,side) for l in range(1,j+1) for side,h in enumerate((s+1,j-s)) if l>=h),K.zero) for s in rows]

def matrix(j,C):
 sides=[]
 for side in range(3):
  if len(C[side])<=j:C[side].append(K.zero);sides.append(side)
 rows=list(range(j));rhs=[-x for x in equations(j,rows,C)]
 M=[[W(j,s,j,k) if k<2 else w+j-1-2*s for k in sides] for s in rows]
 return M,rhs,sides

def det(M):
 n=len(M);M=[r[:] for r in M];d=K.one
 for k in range(n):
  if not M[k][k]:
   t=next((i for i in range(k+1,n) if M[i][k]),None)
   if t is None:return K.zero
   M[k],M[t]=M[t],M[k];d=-d
  p=M[k][k];d*=p;M[k]=[x/p for x in M[k]]
  for i in range(k+1,n):
   q=M[i][k];M[i]=[x-q*y for x,y in zip(M[i],M[k])]
 return d

def solve(j,C,piv=None):
 M,rhs,sides=matrix(j,C);n=len(sides);piv=list(range(n)) if piv is None else piv
 X=[M[i] for i in piv];d=det(X)
 assert d,(j,piv)
 for k,q in enumerate(sides):
  Y=[r[:] for r in X]
  for i,s in enumerate(piv):Y[i][k]=rhs[s]
  C[q][j]=det(Y)/d
 return M,rhs,sides,d
