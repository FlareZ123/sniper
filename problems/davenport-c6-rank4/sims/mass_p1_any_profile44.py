"""All interior Fourier profiles, including nonminimal ones (Agent 44)."""
import itertools as I
import numpy as np
from functools import lru_cache
from math import prod
from mass_p1_three_exceptions_agent44 import dot,K

@lru_cache(None)
def allprofiles(E):
 U=tuple(t for t in range(4,16)if t not in E)
 return tuple((Q,5-len(Q),tuple(sum(dot(w,t)*(1-2*(t in Q))for t in U)for w in range(16)))for r in range(len(U)+1)for Q in I.combinations(U,r))

@lru_cache(maxsize=12)
def grid_any(E,ns,ts,parity,hit):
 allx=list(I.product(*(range(n+1)for n in ns)))
 X=tuple(x for x in allx if x<=tuple(n-v for n,v in zip(ns,x)))
 assert X[0]==(0,)*len(ns) and any(n%2 for n in ns)
 assert len(X)*2==prod(n+1 for n in ns)
 ws=[w for w in range(16)if hit is None or dot(w,hit)]
 dis=np.array([[sum((n-b if dot(w,t) else b)for n,t,b in zip(ns,ts,j))for w in ws]for j in allx])
 wt=np.array([sum(j)%2 for j in allx]);mats=[];seen=set()
 aps=sorted(allprofiles(E),key=lambda q:(len(q[0])!=2,min(q[2])<0,abs(len(q[0])-2),q[0]))
 for Q,d,G in aps:
  mask=tuple(np.flatnonzero((wt==(parity+len(Q))%2)&(np.min(dis+np.array([G[w]for w in ws]),axis=1)>d)))
  if not mask or mask in seen:continue
  seen.add(mask);js=[allx[i]for i in mask]
  A=np.ones((len(js),len(X)),dtype=np.int64)
  for h,n in enumerate(ns):A*=np.array([[K(n,x[h],j[h])for x in X]for j in js],dtype=np.int64)
  assert np.all(A[:,0]==1)
  A=A[np.argsort(np.count_nonzero(A,axis=1),kind='stable')]
  mats.append((Q,A))
 return np.array(X,dtype=np.int64),tuple(mats)
