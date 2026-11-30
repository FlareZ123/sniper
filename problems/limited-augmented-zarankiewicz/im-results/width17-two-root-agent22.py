"""Width 17 two-root endpoint-weight certificates; exact integer replay of LP weights.
Run python width17-two-root-agent22.py [k l i ...].
"""
from scipy.optimize import linprog
from scipy.sparse import coo_matrix
from itertools import product,combinations_with_replacement
from fractions import Fraction as Q
import math,numpy as np,sys

def bound(n,k,l,i):
 groups=[(s,ink,inl) for s,ink,inl in [(i,1,1),(k-i,1,0),(l-i,0,1),(n-k-l+i,0,0)] if s]
 g=tuple(x[0] for x in groups);K=tuple(s if ink else 0 for s,ink,inl in groups);d=len(g)
 rows=[r for r in product(*(range(s+1) for s in g)) if 2<=sum(r)<=k and (l==k or sum(r)<=l or r==K)]
 # Used only when all distinct maximum masks meet in at least k-1.
 if l==k and i==k-1:
  rows=[r for r in rows if sum(r)<k or all(sum(r[j] for j in range(d) if groups[j][f])>=k-1 for f in (1,2))]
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
 pairs=np.array([(i,j) for i,j in combinations_with_replacement(range(N),2) if comp(ep[i],ep[j])],dtype=np.int32)
 for r in rows:
  for t in range(d):
   if not r[t]:continue
   a={idx[r,u]:r[u]-(u==t) for u in range(d) if r[u]};a[C]=-1
   for z,q in enumerate(thresholds):a[N+z]=-(2*sum(r)-n-1 if sum(r)>=q else -(sum(r)-1))
   add(a,0)
 active=set();obj=np.zeros(C+1);obj[-1]=1
 for step in range(100):
  M=coo_matrix((vv,(ii,jj)),shape=(len(rhs),C+1)).tocsr()
  r=linprog(obj,A_ub=M,b_ub=rhs,bounds=(0,None),method='highs');assert r.success,r.message
  viol=1-r.x[pairs[:,0]]-r.x[pairs[:,1]]
  bad=np.flatnonzero(viol>1e-8)
  if not len(bad):break
  best={}
  for z in bad[np.argsort(-viol[bad])[:max(1000,N*2)]]:
   i,j=map(int,pairs[z])
   if i not in best:best[i]=int(z)
   if j not in best:best[j]=int(z)
  for z in set(best.values()):
   if z in active:continue
   active.add(z);i,j=map(int,pairs[z]);add({i:-2} if i==j else {i:-1,j:-1},-1)
 else:raise RuntimeError('iterations')
 y=[Q(float(x)).limit_denominator(10000000) for x in r.x];assert all(x>=0 for x in y);D=math.lcm(*(x.denominator for x in y));Y=[int(x*D) for x in y]
 for j,b in enumerate(rhs):assert sum(Y[i]*int(x) for i,x in zip(M.indices[M.indptr[j]:M.indptr[j+1]],M.data[M.indptr[j]:M.indptr[j+1]]))<=b*D
 assert all(Y[i]+Y[j]>=D for i,j in pairs.tolist())
 return y[-1],len(rows),len(ep),len(rhs)+len(pairs)
if __name__=='__main__':
 assert __debug__
 if len(sys.argv)>1:
  k,l=map(int,sys.argv[1:3]);cases=[(k,l,i) for i in map(int,sys.argv[3:])]
 else:
  cases=[(k,k,k) for k in (14,15,16)]
  cases += [(k,k,i) for k in (12,13) for i in range(2*k-17,k)]
  cases += [(k,l,i) for k,l in [(12,11),(13,11),(13,12)] for i in range(k+l-17,l+1)]
 for k,l,i in cases:
  ans=bound(17,k,l,i);assert ans[0]<=Q(165,32),(k,l,i,ans)
  print(k,l,i,ans,flush=True)
