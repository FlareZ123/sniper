"""Capacitated matching upper bounds for arbitrary mixed-column/color rectangles."""
import numpy as np

class MixedMatch:
 def __init__(self,model):
  H=model.H;g=model.g;m=len(g);a=19-m;self.H=H;self.m=m;self.a=a;self.g=g
  p=1<<m;U=np.array([[int(bool(u>>z&1)) for z in range(m)] for u in range(p)],dtype=np.int16)
  self.S=(H@U.T).T.astype(np.int16);G=g@U.T
  supp=np.array([sum(1<<int(b) for b in np.flatnonzero(G[:,u]>0)) for u in range(p)],dtype=np.int16)
  pop=np.array([u.bit_count() for u in range(p)],dtype=np.int16);self.tests=[]
  for u in range(1,p-1):
   if u.bit_count()<2:continue
   T=np.array([t for t in range(p) if t&~u==0],dtype=np.int16)
   order=np.argsort(-G[:,u],kind='stable');Q=0;qs=set()
   for b in order:
    if G[b,u]>0:Q|=1<<int(b);qs.add(Q)
   qs.update(Q^(1<<b) for b in range(m) if Q>>b&1)
   for q in sorted(qs):
    if q.bit_count()<2:continue
    c=pop[supp[u^T]&q];rhs=int(sum(G[b,u] for b in range(m) if q>>b&1));lab=('mixedmatch',q,u)
    self.tests.append((lab,T,c,rhs))
 def separate(self,x,seen,limit=32):
  ids=np.flatnonzero(x>1e-8);v=x[ids];S=self.S[:,ids];out=[];cand=[]
  for lab,T,c,rhs in self.tests:
   if lab in seen:continue
   r=np.min(S[T]+c[:,None],axis=0);gap=rhs-float(r@v)
   if gap>1e-7:cand.append((gap,lab,T,c,rhs))
  for gap,lab,T,c,rhs in sorted(cand,key=lambda q:-q[0])[:limit]:
   row=-np.min(self.S[T]+c[:,None],axis=0);out.append((lab,row,-rhs))
  return out
