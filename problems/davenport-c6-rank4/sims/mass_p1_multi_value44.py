"""Shared exact count-grid routines for the mass-p+1 multiple-scalar frontier."""
import itertools as I
from functools import lru_cache
from math import prod
import numpy as np
from mass_p1_three_exceptions_agent44 import dot,K,profiles,modbad,dual,primes
from mass_p1_four_exceptions_agent44 import symmetries as _symmetries

@lru_cache(None)
def symmetries(E):return _symmetries(E)
def comps(n,k):
 if k==1:yield(n,);return
 for a in range(n+1):
  for b in comps(n-a,k-1):yield(a,)+b
@lru_cache(maxsize=40)
def grid(E,ns,ts,parity,hit):
 allx=list(I.product(*(range(n+1)for n in ns)))
 X=tuple(x for x in allx if x<=tuple(n-v for n,v in zip(ns,x)))
 assert X[0]==(0,)*len(ns) and any(n%2 for n in ns)
 assert len(X)*2==prod(n+1 for n in ns)
 J=[j for j in allx if sum(j)%2==parity]
 ws=[w for w in range(16)if hit is None or dot(w,hit)]
 dis=np.array([[sum((n-b if dot(w,t) else b)for n,t,b in zip(ns,ts,j))for w in ws]for j in J])
 mats=[];seen=set()
 for Q,G in profiles(E):
  mask=tuple(np.flatnonzero(np.min(dis+np.array([G[w]for w in ws]),axis=1)>3))
  if not mask or mask in seen:continue
  seen.add(mask);js=[J[i]for i in mask]
  A=np.ones((len(js),len(X)),dtype=np.int64)
  for h,n in enumerate(ns):A*=np.array([[K(n,x[h],j[h])for x in X]for j in js],dtype=np.int64)
  assert np.all(A[:,0]==1)
  A=A[np.argsort(np.count_nonzero(A,axis=1),kind='stable')]
  mats.append((Q,A))
 return np.array(X,dtype=np.int64),tuple(mats)
def exact_min(As,inds,pmin=11):
 for Q,A in As:
  M=A[:,inds]
  if np.any(np.all(M==0,axis=1)):return 1,1,()
  if not modbad(M):continue
  dc=dual(M)
  if dc is None:continue
  rhs,n=dc;exc=tuple(p for p in primes(rhs)if p>=pmin)
  if all(any(dual(B[:,inds],p)for _,B in As if p>=2**31 or modbad(B[:,inds],p))for p in exc):return rhs,n,exc
 return None
