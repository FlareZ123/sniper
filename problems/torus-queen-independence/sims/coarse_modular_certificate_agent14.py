"""Exact modular obstruction for coarse supports of size at most two.

Requires Python 3, numpy, numba. All matrix and kernel arithmetic is integer.
Run python3 coarse_modular_certificate_agent14.py.
"""
import itertools, math, collections
import numpy as np
from numba import njit

D=[v for v in itertools.product([-1,0,1],repeat=3) if next((x for x in v if x),0)==1]
H=collections.defaultdict(set)
for i,j in itertools.combinations(range(13),2):
 a,b=D[i],D[j];c=(a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0]);g=math.gcd(*c);c=tuple(x//g for x in c);c=tuple(-x for x in c) if next(x for x in c if x)<0 else c;H[c].update([i,j])
H={h:sorted(ds) for h,ds in sorted(H.items())}
assert sum(len(ds)-1 for ds in H.values())==47

@njit
def inv(a,m):
 t=0; newt=1; r=m; newr=a
 while newr:
  q=r//newr;t,newt=newt,t-q*newt;r,newr=newr,r-q*newr
 return t%m

@njit
def solve(A,p,exp):
 """Eliminate unit pivots; after all pivots, remaining rows are divisible by p.
 Divide each remaining row by p and repeat, preserving the free unknowns.
 Every operation preserves solution set or is necessary implication.
 """
 N,M=A.shape
 cur=0; cols=np.arange(M-1); hist=np.zeros(exp,np.int64)
 mod=p**exp
 for phase in range(exp):
  start=cur
  for j0 in range(start,M-1):
   j=cols[j0]
   r=-1
   for i in range(cur,N):
    if A[i,j]%p!=0:
     r=i;break
   if r<0:continue
   for k in range(M):
    x=A[cur,k];A[cur,k]=A[r,k];A[r,k]=x
   a=inv(A[cur,j],mod)
   for k in range(M):A[cur,k]=(A[cur,k]*a)%mod
   for i in range(cur+1,N):
    a=A[i,j]
    if a:
     for k0 in range(cur,M-1):
      k=cols[k0];A[i,k]=(A[i,k]-a*A[cur,k])%mod
     A[i,M-1]=(A[i,M-1]-a*A[cur,M-1])%mod
   cols[cur],cols[j0]=cols[j0],cols[cur]
   cur+=1
   if cur==N:break
  hist[phase]=cur-start
  for i in range(cur,N):
   for j0 in range(cur,M-1):
    j=cols[j0]
    if A[i,j]%p!=0:raise ValueError('nonunit coeff')
   if A[i,M-1]%p!=0:return False,hist,phase,i
   for j0 in range(cur,M-1):
    A[i,cols[j0]]//=p
   A[i,M-1]//=p
  mod//=p
 return True,hist,exp,-1

def kernel(p,V):
 n=p*p;m=n-p
 assert len(V)==p+1 and len(set(tuple(x%p for x in v) for v in V))==p+1
 for a,b in itertools.combinations(V,2):
  diff=tuple(abs(x-y) for x,y in zip(a,b))
  t=max(diff)
  assert t%p and all(x in (0,t) for x in diff)
 A=np.zeros((m+1,n,n,n),dtype=np.int64);A[0,0,0,0]=1
 for z in V:
  for k in range(1,m+1):A[k]+=np.roll(A[k-1],z,axis=(0,1,2))
 G=A[m];assert int(G.sum())==math.comb(n,p);return G

class Model:
 def __init__(self,p,V):
  self.p=p;self.n=n=p*p;self.G=G=kernel(p,V);self.B=B=math.comb(n,p);assert 35*B%n==0;self.CB=35*B//n
  self.X=X=np.array(list(itertools.product(range(n),repeat=3)),dtype=np.int64)
  self.K=np.array(list(itertools.product(range(p),repeat=2)),dtype=np.int64)
  self.ge=[];self.gh={};self.pivot=[];self.js=[]
  for e in D:
   i=next(i for i,x in enumerate(e) if x);js=[j for j in range(3) if j!=i];self.pivot.append(i);self.js.append(js)
   Y=(X[:,js]-X[:,i,None]*np.array(e)[js])%n
   a=np.zeros(n*n,dtype=np.int64);np.add.at(a,Y[:,0]*n+Y[:,1],G.ravel());a=a.reshape(n,n);assert int(a.sum())==B;self.ge.append(a)
  for h,ds in H.items():
   Y=X@np.array(h)%n;a=np.zeros(n,dtype=np.int64);np.add.at(a,Y,G.ravel());assert int(a.sum())==B;self.gh[h]=a
 def system(self,points,coarses,highs=None):
  p,n=self.p,self.n;points=np.array(points,dtype=np.int64);k=len(points);mod=n*n
  ys=[];cs=[];gr=[];offset=[0]
  for e,i,js in zip(D,self.pivot,self.js):
   t=(points[:,js]-points[:,i,None]*np.array(e)[js])%p;Y=np.unique(t,axis=0);q=(Y[:,None,:]+p*self.K[None,:,:]).reshape(-1,2)
   a=np.zeros((len(q),3),dtype=np.int64);a[:,js]=q;ys.append(a);cs.append(q);gr.append(t);offset.append(offset[-1]+len(q))
  m=offset[-1]+k
  rows=[]
  for e in range(13):
   for t in np.unique(gr[e],axis=0):
    r=np.zeros(m+1,dtype=np.int64);r[offset[e]:offset[e+1]]=np.all(cs[e]%p==t,axis=1);r[offset[-1]:m]=-np.all(gr[e]==t,axis=1).astype(np.int64);rows.append(r)
  for h,ds in H.items():
   q=[ys[e]@np.array(h)%n for e in ds]
   e0=ds[0]
   for j,e in enumerate(ds[1:],1):
    for t in range(n):
     r=np.zeros(m+1,dtype=np.int64);r[offset[e0]:offset[e0+1]]=q[0]==t;r[offset[e]:offset[e+1]]=-(q[j]==t).astype(np.int64)
     if np.any(r):rows.append(r)
  base=len(rows)
  if highs is None:highs=np.array(list(itertools.product(range(p),repeat=3)),dtype=np.int64)
  for a in coarses:
   X=np.array(a,dtype=np.int64)+p*highs
   A=np.zeros((len(X),m+1),dtype=np.int64)
   for e,i,js in zip(range(13),self.pivot,self.js):
    q=(X[:,js]-X[:,i,None]*np.array(D[e])[js])%n;d=(q[:,None,:]-cs[e][None,:,:])%n
    A[:,offset[e]:offset[e+1]]=n*self.ge[e][d[:,:,0],d[:,:,1]]
   for h,ds in H.items():
    e=ds[0];q=X@np.array(h)%n;s=ys[e]@np.array(h)%n
    A[:,offset[e]:offset[e+1]]-=(len(ds)-1)*self.gh[h][(q[:,None]-s[None,:])%n]
   A[:,offset[-1]:m]=self.CB;A[:,-1]=n*self.B
   rows.extend(A)
  A=np.asarray(rows,dtype=np.int64)%mod
  return A,base

def norm(v,p):
 v=tuple(x%p for x in v);i=next((x for x in v if x),0);return tuple(x*pow(i,-1,p)%p for x in v)
def reps(p):
 allv={norm(v,p) for v in itertools.product(range(p),repeat=3) if any(v)};out=[]
 while allv:
  v=min(allv);out.append(v)
  orb={norm(tuple(x*s for x,s in zip(w,sg)),p) for w in itertools.permutations(v) for sg in itertools.product([-1,1],repeat=3)};allv-=orb
 return out

def selected_kernels(p):
 C=list(itertools.product([-1,1],repeat=3))
 if p==5:return [list(itertools.product([0,1],repeat=3))[:6],C[:6]]
 return [C,C[:7]+[(0,0,0)]]

def certificate_models(p):
 return [Model(p,V) for V in selected_kernels(p)]

def certificate(models,points,count=64,high_count=3):
 p=models[0].p
 coarse=list(itertools.product(range(p),repeat=3))
 coarse=[coarse[(17*i+11)%p**3] for i in range(count)]
 high=np.array([(0,0,0),(1,2,3),(3,1,2),(4,2,0),(1,4,3)])[:high_count]
 blocks=[]
 for i,model in enumerate(models):
  A,base=model.system(points,coarse,high)
  blocks.append(A if i==0 else A[base:])
 A=np.vstack(blocks);shape=A.shape
 return shape,solve(A,p,4)

if __name__=='__main__':
 for p in (5,7):
  models=certificate_models(p)
  for v in [(0,0,0)]+reps(p):
   points=[(0,0,0)] if v==(0,0,0) else [(0,0,0),v]
   shape,(ok,hist,phase,row)=certificate(models,points)
   print(p,v,shape,hist.tolist(),phase,row,flush=True)
   assert not ok,(p,v)
 print('PASS: all coarse supports of size at most two excluded')
