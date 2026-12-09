"""Two known present masks, unique maximum mask, exact rational certificates."""
from scipy.optimize import linprog
from scipy.sparse import coo_matrix
from itertools import product,combinations_with_replacement
from fractions import Fraction as Q
import math,numpy as np,sys,time

def bound(n,k,l,i):
 groups=[(s,ink,inl) for s,ink,inl in [(i,1,1),(k-i,1,0),(l-i,0,1),(n-k-l+i,0,0)] if s]
 g=tuple(x[0] for x in groups);K=tuple(s if ink else 0 for s,ink,inl in groups);d=len(g)
 rows=[r for r in product(*(range(s+1) for s in g)) if 2<=sum(r)<k or r==K]
 ep=[(r,t) for r in rows for t in range(d) if r[t]];idx={e:i for i,e in enumerate(ep)}
 def comp(x,y):
  S,t=x;R,u=y
  if t==u:
   if all(S[z]+R[z]<=g[z]+(z==t) for z in range(d)):return True
   if g[t]<2:return False
  else:
   if R[t] and all(S[z]+R[z]<=g[z]+(z==t) for z in range(d)):return True
   if S[u] and all(S[z]+R[z]<=g[z]+(z==u) for z in range(d)):return True
  if S[u]>=g[u] or R[t]>=g[t]:return False
  for z in range(d):
   h=max(0,S[z]+R[z]-g[z])
   if h>min(S[z]-(z==t),R[z]-(z==u)):return False
   if h and any(all(groups[a][f] for a in (t,u,z)) for f in (1,2)):return False
  return True
 thresholds=list(range(2*n//3+1,k+1));N=len(ep);C=N+len(thresholds);rhs=[];ii=[];jj=[];vv=[]
 def add(a,b):
  j=len(rhs);rhs.append(b)
  for i,v in a.items():
   if v:ii.append(j);jj.append(i);vv.append(v)
 for i,j in combinations_with_replacement(range(N),2):
  if comp(ep[i],ep[j]):add({i:-2} if i==j else {i:-1,j:-1},-1)
 for r in rows:
  for t in range(d):
   if not r[t]:continue
   a={idx[r,u]:r[u]-(u==t) for u in range(d) if r[u]};a[C]=-1
   # sum(w endpoints) - lambda*g(s) <= C, with sum g(s)<=0.
   for z,q in enumerate(thresholds):a[N+z]=-(2*sum(r)-n-1 if sum(r)>=q else -(sum(r)-1))
   add(a,0)
 M=coo_matrix((vv,(ii,jj)),shape=(len(rhs),C+1)).tocsr();obj=np.zeros(C+1);obj[-1]=1
 r=linprog(obj,A_ub=M,b_ub=rhs,bounds=(0,None),method='highs');assert r.success,r.message
 y=[Q(float(x)).limit_denominator(10000000) for x in r.x];assert all(x>=0 for x in y);D=math.lcm(*(x.denominator for x in y));Y=[int(x*D) for x in y]
 for j,b in enumerate(rhs):assert sum(Y[i]*int(x) for i,x in zip(M.indices[M.indptr[j]:M.indptr[j+1]],M.data[M.indptr[j]:M.indptr[j+1]]))<=b*D
 return y[-1],len(rows),len(ep),len(rhs)
if __name__=='__main__':
 assert __debug__
 n,k,l=16,12,11;s=time.time();expected=[Q(47,10),Q(11441,2464),Q(6977,1515),Q(2666,573),Q(143,30)]
 for i,v in zip(range(k+l-n,l+1),expected):
  r=bound(n,k,l,i);assert r[0]==v and v<Q(135,28);print(n,k,l,i,r,'time',time.time()-s,flush=True)
