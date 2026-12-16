"""Vectorized exact-integer degree relaxation; identical inequalities to p5_geom."""
from order24_p5_h import *
import numpy as np
class DegreeFilter:
 def __init__(self,E,caps,ds,qs,N):
  self.E=E;self.caps=caps;self.ds=ds;self.qs=qs;self.N=N;self.d=np.array([d for d,p in ds],dtype=np.int16);self.q=np.array([(q+2*w)//2 for q,w in qs],dtype=np.int16);self.l=self.d+self.q
  groups=C.defaultdict(list);self.prof={}
  for i,(d,p) in enumerate(ds):groups[id(p)].append(i);self.prof[id(p)]=p
  self.groups={k:np.array(v,dtype=np.int32) for k,v in groups.items()}
  self.prefix={k:tuple((np.array([0,*I.accumulate(x)],dtype=np.int16),M) for x,M in p) for k,p in self.prof.items()}
  self.marks=[[u for e in E if v in e for u in e if u!=v] for v in range(len(qs))]
 def __call__(self,H,a,tris,cols):
  E,caps,ds,qs,N=self.E,self.caps,self.ds,self.qs,self.N;n=len(a);h=np.array([x.bit_count() for x in a],dtype=np.int16);s=len(cols);counts=C.Counter(e for t in tris for e in I.combinations(t,2))
  dup=sum(sum(abs(x[i]*y[i]) for x,y in I.combinations(cols,2)) for i,e in enumerate(E) if not counts[e]);s_v=np.array([sum(caps[e]-2 for e in E if all(a[v]>>u&1 for u in e)) for v in range(n)],dtype=np.int16)
  d,l=self.d,self.l;A=d-h;mxM=23-d-l-s_v;ok=np.all(A>=0,axis=1)&np.all(A<=N,axis=1)&np.all(mxM>=0,axis=1)
  for v,(q,w) in enumerate(qs):
   if (q,w)==(2,0):
    x,y=self.marks[v]
    if a[x]>>y&1:ok&=d[:,v]!=7
   if (q,w)==(2,1):
    x,y=[u for u in self.marks[v] if caps[edge(u,v)]==3]
    if not(a[x]>>y&1):ok&=d[:,v]!=9
  if not np.any(ok):return -1,[]
  adj=np.array([[int(a[v]>>u&1) for u in range(n)] for v in range(n)],dtype=np.int16);target=23+3*l+s_v-d@adj.T;best=np.full(len(ds),-1,dtype=np.int16)
  for key,indices in self.groups.items():
   ids=indices[ok[indices]]
   if not len(ids):continue
   aa=A[ids];tt=target[ids];mm=mxM[ids];bb=np.full(len(ids),-1,dtype=np.int16)
   for pre,M in self.prefix[key]:
    lo=pre[aa];hi=pre[-1]-pre[N-aa];mn=np.maximum(0,tt-hi)
    yes=np.all(tt>=lo,axis=1)&np.all(mn<=np.minimum(M,mm),axis=1)&(np.sum(mn,axis=1)<=2*M)
    bb[yes]=np.maximum(bb[yes],M)
   best[ids]=bb
  ids=np.flatnonzero(best>=0)
  if not len(ids):return -1,[]
  U=int(np.max(best[ids]+np.sum(A[ids]**2*(s-1)//(2*s),axis=1)-dup))
  return U,[(ds[i][0],int(best[i])) for i in ids]

