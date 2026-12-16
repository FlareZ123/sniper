"""Support-function projection of feasible mixed-column assignment signatures."""
import numpy as np,itertools,json
from scipy.optimize import linprog

class MixedSupport:
 def __init__(self,model):
  self.H=model.H;self.g=model.g;self.m=m=len(model.g);self.a=19-m
  self.edges=list(zip(*np.nonzero(self.g)));self.e=len(self.edges);index={x:i for i,x in enumerate(self.edges)}
  sig=list(itertools.product(*[np.flatnonzero(row).tolist() for row in self.g]));self.C=np.array([[s.count(z) for z in range(m)] for s in sig],dtype=np.int16)
  self.V=np.zeros((len(sig),self.e),dtype=np.int16)
  for i,s in enumerate(sig):
   for b,z in enumerate(s):self.V[i,index[b,z]]=1
  self.G=np.array([self.g[b,z] for b,z in self.edges],dtype=np.int16)
 def support(self,w,H):
  val=self.V@w;order=np.argsort(-val,kind='stable');out=np.full(len(H),-32768,dtype=np.int32);left=np.arange(len(H))
  for j in order:
   if not len(left):break
   ok=(H[left]>=self.C[j]).all(1);out[left[ok]]=int(val[j]);left=left[~ok]
  assert not len(left)
  return out
 def separate(self,x,seen):
  ids=np.flatnonzero(x>1e-8);v=x[ids];H=self.H[ids];n=len(ids);e=self.e
  if not n:return []
  F=(H[:,None,:]>=self.C[None,:,:]).all(2);assert F.any(1).all();A=[];added=set()
  def add(i,j):
   key=(int(i),int(j))
   if key in added:return
   added.add(key);r=np.zeros(e+n);r[:e]=self.V[j];r[e+i]=-1;A.append(r)
  for i,j in enumerate(F.argmax(1)):add(i,j)
  obj=np.r_[-self.G.astype(float),v];bounds=[(-1.,1.)]*e+[(-float(self.m),float(self.m))]*n
  for _ in range(12):
   r=linprog(obj,A_ub=np.array(A),b_ub=np.zeros(len(A)),bounds=bounds,method='highs')
   if not r.success or r.fun>=-1e-8:return []
   w=r.x[:e];sv=self.V@w;vals=np.where(F,sv[None,:],-np.inf);js=vals.argmax(1);p=vals[np.arange(n),js]
   if float(self.G@w-p@v)>1e-7:
    for scale in (10,100,1000):
     wi=np.rint(w*scale).astype(np.int32);rhs=int(self.G@wi);small=self.support(wi,H)
     if rhs-float(small@v)<=1e-7:continue
     weights=np.zeros_like(self.g,dtype=np.int32)
     for (b,z),q in zip(self.edges,wi):weights[b,z]=q
     lab=('mixedsupport',json.dumps(weights.tolist(),separators=(',',':')))
     if lab not in seen:return [(lab,-self.support(wi,self.H),-rhs)]
   old=len(A)
   for i,j in enumerate(js):
    if p[i]>r.x[e+i]+1e-8:add(i,j)
   if len(A)==old:return []
  return []
