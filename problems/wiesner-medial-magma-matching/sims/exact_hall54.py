"""Exact marginal AA-degree intervals via capacitated mixed-column matching."""
import numpy as np

class ExactHall:
 def __init__(self,model):
  H=model.H;g=model.g;m=len(g);a=19-m;self.H=H;self.m=m;self.a=a;self.g=g
  p=1<<m;allmask=p-1;U=np.array([[int(bool(u>>z&1)) for z in range(m)] for u in range(p)],dtype=np.int16)
  s=np.count_nonzero((g>0)@U.T,axis=0).astype(np.int16)
  S=(H@U.T).T.astype(np.int16);R=np.empty_like(S)
  # max number of mixed assignments in U = min_T H(T)+s(U minus T).
  for u in range(p):
   R[u]=s[u];t=u
   while t:
    np.minimum(R[u],S[t]+s[u^t],out=R[u]);t=(t-1)&u
  assert (R[allmask]==m).all()
  self.D=S-R;self.E=S-m+R[np.arange(p)^allmask]
  assert (self.D>=0).all() and (self.D<=self.E).all() and (self.E<=a).all()
  self.rank=[]
  for z in range(m):
   for l in range(1,20):
    k=int(model.maxN[z,l])
    if 0<k<a and (H[:,z]>=l).any():self.rank.append((z,l,k))
 def separate(self,x,seen,limit=32):
  H=self.H;ids=np.flatnonzero(x>1e-8);h=H[ids];v=x[ids];t=len(h)
  if not t:return []
  D=self.D[:,ids];E=self.E[:,ids];d=D*v;cap={k:np.minimum(E,k)@v for k in set(r[2] for r in self.rank)};cand=[]
  for z,l,k in self.rank:
   lhs=d[:,h[:,z]>=l].sum(1);gap=lhs-cap[k]
   for u in np.argsort(-gap)[0:3]:
    if gap[u]<=1e-7:break
    lab=('degree',z,l,k,int(u))
    if lab not in seen:cand.append((float(gap[u]),lab))
  ii,jj=np.tril_indices(t);W=np.minimum(h[ii],h[jj]);W=np.unique(W[W.sum(1)>=10],axis=0)
  demand=np.maximum(D-1,0)*v;receive=(E>0)*v
  for off in range(0,len(W),128):
   w=W[off:off+128];P=(h[None,:,:]>=w[:,None,:]).all(2);N=np.minimum(h[None,:,:],w[:,None,:]).sum(2)<=9
   gaps=P.astype(float)@demand.T-N.astype(float)@receive.T
   for i in range(len(w)):
    for u in np.argsort(-gaps[i])[:2]:
     if gaps[i,u]<=1e-7:break
     lab=('exacthall',*map(int,w[i]),int(u))
     if lab not in seen:cand.append((float(gaps[i,u]),lab))
  out=[]
  for gap,lab in sorted(cand,key=lambda q:-q[0])[:limit]:
   if lab[0]=='degree':
    _,z,l,k,u=lab;row=(H[:,z]>=l)*self.D[u]-np.minimum(self.E[u],k)
   else:
    w=lab[1:-1];u=lab[-1];P=(H>=w).all(1);N=np.minimum(H,w).sum(1)<=9;row=P*np.maximum(self.D[u]-1,0)-N*(self.E[u]>0)
   out.append((lab,row,0))
  return out
