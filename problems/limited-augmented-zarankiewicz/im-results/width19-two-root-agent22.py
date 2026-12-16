"""Width 19 sparse endpoint-weight certificates. SciPy only discovers weights.
Every inequality is checked after rationalization using Python integers.
"""
from scipy.optimize import linprog
from scipy.sparse import coo_matrix
from itertools import product
from fractions import Fraction as Q
import math,numpy as np,sys,json

def model(n,k,l,i):
 groups=[(s,ink,inl) for s,ink,inl in [(i,1,1),(k-i,1,0),(l-i,0,1),(n-k-l+i,0,0)] if s]
 g=np.array([x[0] for x in groups],dtype=np.int32);K=tuple(s if ink else 0 for s,ink,inl in groups);d=len(g)
 rows=[r for r in product(*(range(s+1) for s in g)) if 2<=sum(r)<=k and (l==k or sum(r)<=l or r==K)]
 if l==k and i<k:
  rows=[r for r in rows if sum(r)<k or all(sum(r[j] for j in range(d) if groups[j][f])>=i for f in (1,2))]
 ep=[(r,t) for r in rows for t in range(d) if r[t]];idx={e:i for i,e in enumerate(ep)}
 rs=np.array([r for r,t in ep],dtype=np.int32);ts=np.array([t for r,t in ep],dtype=np.int32);eye=np.eye(d,dtype=np.int32);N=len(ep)
 present=np.array([[[any(all(groups[a][f] for a in (t,u,z)) for f in (1,2)) for z in range(d)] for u in range(d)] for t in range(d)],dtype=bool)
 pairs=[]
 for z in range(N):
  S=rs[z];t=ts[z];R=rs[z:];u=ts[z:];j=np.arange(z,N,dtype=np.int32);su=S[u];rt=R[:,t];h=np.maximum(0,S+R-g)
  same=(t==u)
  singleton_t=np.all(S+R<=g+eye[t],axis=1)&(rt>0)
  singleton_u=np.all(S+R<=g+eye[u],axis=1)&(su>0)
  exclusive=(su<g[u])&(rt<g[t])&(~same|(g[t]>=2))
  exclusive &= np.all(h<=np.minimum(S-eye[t],R-eye[u]),axis=1)
  exclusive &= ~np.any((h>0)&present[t,u],axis=1)
  good=singleton_t|singleton_u|exclusive
  pairs.append(np.column_stack((np.full(np.count_nonzero(good),z,dtype=np.int32),j[good])))
 pairs=np.concatenate(pairs,axis=0)
 thresholds=list(range(2*n//3+1,k+1));C=N+len(thresholds);rhs=[];ii=[];jj=[];vv=[]
 for r in rows:
  for t in range(d):
   if not r[t]:continue
   a={idx[r,u]:r[u]-(u==t) for u in range(d) if r[u]};a[C]=-1
   for z,q in enumerate(thresholds):a[N+z]=-(2*sum(r)-n-1 if sum(r)>=q else -(sum(r)-1))
   j=len(rhs);rhs.append(0)
   for z,v in a.items():
    if v:ii.append(j);jj.append(z);vv.append(v)
 return rows,ep,pairs,thresholds,(rhs,ii,jj,vv)

def check(n,k,l,i,weights):
 rows,ep,pairs,thresholds,(rhs,ii,jj,vv)=model(n,k,l,i)
 N=len(ep);C=N+len(thresholds);assert len(weights)==C+1 and all(w>=0 for w in weights)
 D=math.lcm(*(x.denominator for x in weights));Y=[int(x*D) for x in weights]
 M=coo_matrix((vv,(ii,jj)),shape=(len(rhs),C+1)).tocsr()
 assert all(sum(Y[j]*int(x) for j,x in zip(M.indices[M.indptr[r]:M.indptr[r+1]],M.data[M.indptr[r]:M.indptr[r+1]]))<=0 for r in range(len(rhs)))
 assert all(Y[a]+Y[b]>=D for a,b in pairs.tolist())
 return weights[-1]

def bound(n,k,l,i,target=Q(99,17),slack=False):
 rows,ep,pairs,thresholds,(rhs,ii,jj,vv)=model(n,k,l,i);N=len(ep);C=N+len(thresholds)
 obj=np.zeros(C+1)
 if slack: obj[C]=1
 else: obj[:N]=1/N
 p=pairs.shape[0]; rowN=len(rhs)
 ii=np.concatenate((np.array(ii,dtype=np.int32),np.arange(rowN,rowN+p,dtype=np.int32),np.arange(rowN,rowN+p,dtype=np.int32)))
 jj=np.concatenate((np.array(jj,dtype=np.int32),pairs[:,0],pairs[:,1]));vv=np.concatenate((np.array(vv,dtype=np.int32),-np.ones(p,dtype=np.int32),-np.ones(p,dtype=np.int32)))
 rhs=np.concatenate((np.array(rhs,dtype=np.int32),-np.ones(p,dtype=np.int32)))
 M=coo_matrix((vv,(ii,jj)),shape=(len(rhs),C+1)).tocsr()
 r=linprog(obj,A_ub=M,b_ub=rhs,bounds=[(0,None)]*C+[(0,float(target))],method='highs-ipm');assert r.success,r.message
 if slack and r.x[-1]<float(target)-1e-6:
  QD=10**8;y=[Q(math.ceil(max(0,float(x))*QD),QD) for x in r.x];y[-1]=target
 else: y=[Q(float(x)).limit_denominator(10000000) for x in r.x]
 assert all(x>=0 for x in y);D=math.lcm(*(x.denominator for x in y));Y=[int(x*D) for x in y]
 for j,b in enumerate(rhs):assert sum(Y[a]*int(x) for a,x in zip(M.indices[M.indptr[j]:M.indptr[j+1]],M.data[M.indptr[j]:M.indptr[j+1]]))<=int(b)*D
 assert all(Y[a]+Y[b]>=D for a,b in pairs.tolist())
 assert y[-1]<=target
 return y,len(rows),len(ep),len(pairs)
if __name__=='__main__':
 assert __debug__
 if len(sys.argv)>1 and sys.argv[1]=='--check':
  data=json.load(open(sys.argv[2]));data=data if isinstance(data,list) else [data]
  for a in data:
   ans=check(*a['case'],[Q(x) for x in a['weights']]);assert ans<=Q(99,17);print(a['case'],ans,flush=True)
  sys.exit()
 if len(sys.argv)>1:
  k,l=map(int,sys.argv[1:3]);cases=[(k,l,i) for i in map(int,sys.argv[3:])]
 else:
  cases=[(k,k,k) for k in (16,17,18)]
  cases += [(k,k,i) for k in (14,15) for i in range(2*k-19,k)]
  cases += [(k,l,i) for k,l in [(14,12),(14,13),(15,11),(15,12),(15,13),(15,14)] for i in range(k+l-19,l+1)]
 for k,l,i in cases:
  try: y,*counts=bound(19,k,l,i,slack=(k,l,i)==(15,14,12))
  except AssertionError: y,*counts=bound(19,k,l,i,slack=True)
  print(k,l,i,y[-1],counts,flush=True)
  with open('cert_19_%d_%d_%d.json'%(k,l,i),'w') as f:json.dump({'case':[19,k,l,i],'weights':[str(z) for z in y]},f)
