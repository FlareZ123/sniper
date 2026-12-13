# Seven-spoke specialization of the preceding six-spoke rational certificate.
"""Shorted first layer structural gate. Float inverse proposes integer witnesses only."""
from fractions import Fraction as F
from stars import Problem
from refine import cubic_g
from count import h,phi
from short import inv
from itertools import combinations
import numpy as np

def matrix(P,g,edges=None):
 k=len(g);N=7+k
 A=[row+[F(0)]*k for row in P.LD]+[[F(0)]*N for _ in range(k)]
 rem=[r-sum(n) for r,n in g]
 def edge(i,j,w):
  A[i][i]+=w;A[j][j]+=w;A[i][j]-=w;A[j][i]-=w
 for z,(r,n) in enumerate(g):
  for i,q in enumerate(n):
   if q:edge(i,7+z,q*h(P.b[i],r))
 if edges is not None:
  for z,w,m in edges:
   if m:edge(7+z,7+w,m*h(g[z][0],g[w][0]));rem[z]-=m;rem[w]-=m
 s=[(1 if edges is not None else 2)*t*h(r,3) for t,(r,n) in zip(rem,g)];S=sum(s)
 if S:
  for z,t in enumerate(s):
   A[7+z][7+z]+=t
   for w,u in enumerate(s):A[7+z][7+w]-=t*u/S
 return A,rem

def pair0(hh,kk):return (hh+kk-1-kk/hh-hh/kk)/(hh*kk)

def targets(P,g):
 ts=[]
 for i in range(7):ts.append((i,None,P.g[i][0]))
 for z,(r,n) in enumerate(g):
  if any(n[i] and P.b[i]==3 for i in range(7)):
   ts.append((7+z,None,cubic_g(P.d,r,1,3,1)[0]))
  else:
   ts.append((7+z,None,min(P.g[i][0]+(1/h(P.b[i],r))*(F(1,P.b[i])+F(1,r)) for i in range(7) if n[i])))
  for i,q in enumerate(n):
   if q:
    R=1/h(P.b[i],r);ts.append((i,7+z,R*(1-R)))
 for i,j in combinations(range(7),2):
  if P.w[i][j]:R=1/h(P.b[i],P.b[j]);ts.append((i,j,R*(1-R)))
 for i in range(7):
  if P.b[i]!=3:continue
  neigh=[(7+z,r) for z,(r,n) in enumerate(g) if n[i]]+[(j,P.b[j]) for j in range(7) if P.w[i][j]]
  if len(neigh)!=2:continue
  (z,r),(w,s)=neigh;ts.append((z,w,pair0(h(3,r),h(3,s))))
 return ts

def gate(P,g,edges=None,exact=False):
 A,rem=matrix(P,g,edges);N=len(A);ts=targets(P,g)
 if exact:
  Q=inv(A)
  for i,j,t in ts:
   v=Q[i][i] if j is None else Q[i][i]+Q[j][j]-2*Q[i][j]
   if v>=t:return False,(i,j,v,t)
  return True,None
 try:Q=np.linalg.inv(np.array([[float(x) for x in row] for row in A]))
 except np.linalg.LinAlgError:return True,None
 for i,j,t in ts:
  est=Q[i,i] if j is None else Q[i,i]+Q[j,j]-2*Q[i,j]
  if est<float(t)-1e-10:continue
  v=Q[:,i] if j is None else Q[:,i]-Q[:,j]
  w=[int(round(x*10**7)) for x in v];dot=w[i] if j is None else w[i]-w[j]
  den=sum(w[x]*A[x][y]*w[y] for x in range(N) for y in range(N) if w[x] and w[y])
  if den>0 and F(dot*dot)>=t*den:return False,(i,j,tuple(w),t)
 return True,None
