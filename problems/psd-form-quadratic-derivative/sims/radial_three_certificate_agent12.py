#!/usr/bin/env python3
"""Finite exact conic certificate for independent radial three-block sextics.
SciPy locates candidate supports; all accepted equalities and positive weights
are checked with Python Fraction. The polytope enclosure and pair enumeration
are exact, with no numerical hull or geometric completeness assumption.
"""
from fractions import Fraction as Q
from itertools import product,combinations,combinations_with_replacement
from math import gcd
from functools import reduce
import numpy as np
from scipy.optimize import linprog
from mixed_sextic_certificate_agent12 import exact_solve

E=((0,1),(0,2),(1,2))
def dot(x,y):return sum(a*b for a,b in zip(x,y))
def solve_square(A,b):
 a=[list(map(Q,r))+[Q(v)] for r,v in zip(A,b)];k=len(b)
 for j in range(k):
  p=next((i for i in range(j,k) if a[i][j]),None)
  if p is None:return None
  a[j],a[p]=a[p],a[j];v=a[j][j];a[j]=[x/v for x in a[j]]
  for i in range(k):
   if i!=j:
    v=a[i][j];a[i]=[x-v*y for x,y in zip(a[i],a[j])]
 return tuple(r[-1] for r in a)
def enclosure():
 I={}
 for i in range(3):
  I[tuple(-int(i==j) for j in range(3))]=Q(0)
  I[tuple(int(i==j) for j in range(3))]=Q(1)
 for u in list(product(range(-2,3),repeat=3))+[(-3,2,2),(2,-3,2),(2,2,-3)]:
  if gcd(*u)!=1 or not any(u):continue
  v=tuple(-2*u[i]*u[j] for i,j in E)
  if not any(v):continue
  b=Q(sum(x*x for x in u));I[v]=min(b,I.get(v,b))
 I=tuple(sorted(I.items()));V=set()
 for sub in combinations(I,3):
  A,b=zip(*sub);z=solve_square(A,b)
  if z is not None and all(dot(v,z)<=c for v,c in I):V.add(z)
 V=sorted(V);N=len(V);center=tuple(sum(v[i] for v in V)/N for i in range(3))
 assert all(dot(v,center)<c for v,c in I)
 pairs={(i,N) for i in range(N)}|{(N,N)}
 for v,c in I:
  face=[i for i,z in enumerate(V) if dot(v,z)==c]
  pairs.update(combinations_with_replacement(face,2))
 assert all((i,i) in pairs for i in range(N))
 return V+[center],sorted(pairs)
def corr(z):
 R=[[Q(int(i==j)) for j in range(3)] for i in range(3)]
 for (i,j),r in zip(E,z):R[i][j]=R[j][i]=r
 return R
def alpha(ds,z):return tuple(sum(row)/d for row,d in zip(corr(z),ds))
def target(ds,z,a):
 R=corr(z);out=[6*(ds[i]+4)*a[i] for i in range(3)]
 for i in range(3):
  for j in range(3):
   if i!=j:out.append(4*(ds[i]+2)*R[i][j]*a[i]+2*ds[j]*a[j])
 out.append(2*sum(ds[i]*a[i]*R[j][l] for i,j,l in [(0,1,2),(1,0,2),(2,0,1)]))
 return tuple(out)
def pair_target(ds,z,w):
 return tuple((a+b)/2 for a,b in zip(target(ds,z,alpha(ds,w)),target(ds,w,alpha(ds,z))))
def atom_features(t):
 return tuple([x**3 for x in t]+[t[i]**2*t[j] for i in range(3) for j in range(3) if i!=j]+[t[0]*t[1]*t[2]])
def atoms(D=16):
 energies=sorted({(Q(i,d),Q(j,d),Q(d-i-j,d)) for d in range(1,D+1) for i in range(d+1) for j in range(d-i+1)})
 return [atom_features(t) for t in energies]
CASES=tuple((d,e,f) for d in range(1,9) for e in range(1,d+1) for f in range(1,e+1) if d+e+f<=10)

def check():
 V,pairs=enclosure();at=atoms();A=np.array(at,float).T;count=0;mx=0;support_rows={}
 print('vertices',len(V)-1,'center 1','face/center pairs',len(pairs),'atoms',len(at),flush=True)
 for ds in CASES:
  supp=[]
  for i,j in pairs:
   b=pair_target(ds,V[i],V[j]);s=linprog(np.zeros(len(at)),A_eq=A,b_eq=np.array(b,float),bounds=(0,None),method='highs')
   assert s.success,(ds,V[i],V[j],s.message)
   ids=tuple(int(i) for i in np.flatnonzero(s.x>1e-8));w=exact_solve([at[i] for i in ids],b)
   supp.append(ids);count+=1;mx=max(mx,len(w))
  support_rows[ds]=supp
  print(ds,'PASS',len(supp),flush=True)
 print('PASS',count,'exact conic identities; max support',mx,flush=True)
 return support_rows
if __name__=='__main__':check()
