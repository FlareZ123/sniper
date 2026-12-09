"""Exact principal-submatrix spectral disjunctions for a-gap resolvent."""
from agap4 import *
from itertools import combinations
def exact_split(base,V,q,S,u,scale=10**9,d=6):
 q=tuple(map(F,q));u=tuple(map(F,u));S=tuple(S)
 assert len(u)==len(S) and all(t>0 for t in u) and len(set(S))==len(S)
 A=resolvent(base,q,d)
 if A is None:return None
 v=dict(zip(S,u));rows=[]
 for i in S:
  r=[int(scale*prod(q[k] for k in info(w)[1])*A[i][info(w)[0]]*v[info(w)[2]]/v[i]) if info(w)[2] in v else 0 for w in V]
  rows.append((tuple(r),scale,('a-gap-disj',tuple(map(str,q)),S,tuple(map(str,u)),i)))
 return rows
def proposals(P,seed=4411,limit=10,bank=True):
 rng=np.random.default_rng(seed);k=2*P.d-1;Q=P.bank(rng,nrand=5) if bank else []
 starts=[np.ones(k)/k]+[rng.dirichlet(np.ones(k)*a) for a in (.3,1,3)]
 if Q:starts.extend([q/max(np.sum(q),1e-15) for q in sorted(Q,key=lambda q:-P.rho(q))[:3]])
 for p in starts:
  res=minimize(lambda q:-P.rho(q),p,bounds=[(0,1)]*k,constraints=[{'type':'eq','fun':lambda q:q.sum()-1}],method='SLSQP',options={'maxiter':45,'ftol':1e-8})
  q=np.maximum(0,res.x);q=q/q.sum();Q.extend([q,q*.999,q*.99])
 best=[]
 for q in Q:
  if P.rho(q)<=1+1e-6:continue
  K,TB,TX=P.mat(q);B=K@TB
  if max(abs(np.linalg.eigvals(B)))>=1-1e-10:continue
  A=np.linalg.inv(P.eye-B)@K;N=np.maximum(0,A@TX)
  for s in range(1,P.d+1):
   candidates=[]
   for S in combinations(range(P.d),s):
    Z=N[np.ix_(S,S)];vals,vec=np.linalg.eig(Z);j=np.argmax(abs(vals));rho=abs(vals[j]);u=np.abs(vec[:,j]);u=u/max(u)
    if rho<=1+1e-6 or min(u)<=1e-8:continue
    v=min((Z@u)/u)
    if v>1+1e-6:candidates.append((v,q,S,u))
   if candidates:best.extend(candidates);break
 best.sort(key=lambda t:(len(t[2]),-t[0]));out=[];seen=set()
 for val,q,S,u in best[:max(100,limit*8)]:
  den=10**7;qr=tuple(F(int(max(0,z)*den),den) for z in q);ur=tuple(F(max(1,int(z*den)),den) for z in u)
  rr=exact_split(P.base,P.V,qr,S,ur,d=P.d)
  if rr is None or min(np.dot(r,P.x)-b for r,b,tag in rr)<=10:continue
  key=tuple((r,b) for r,b,tag in rr)
  if key in seen:continue
  seen.add(key);out.append((val,rr))
  if len(out)>=limit:break
 return out
