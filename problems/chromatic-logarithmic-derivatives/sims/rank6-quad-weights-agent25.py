import numpy as np
from math import ceil, sqrt
from fractions import Fraction as F
import random,sys
Q=4096;H=3796;W=2**15
rng=random.Random(42)
it=iter(map(int,open('cores.txt').read().split()));nc=next(it);C=[]
for _ in range(nc):
 i,ng,nt=next(it),next(it),next(it);m=[next(it) for j in range(6)];G=[[next(it) for j in range(9)] for k in range(ng)];T=[tuple(next(it) for j in range(3)) for k in range(nt)];cnt=[next(it) for j in range(56)];C.append((i,m,T,cnt))

def sample(M,m,n):
 mi=[1]+[2]*8 # actual min one per bundle
 bounds=[1 if j==0 else 2 for c in m for j in range(c)]
 tot=M-sum(bounds)
 if tot<0:return []
 V=[]
 for _ in range(n):
  # stars and bars; add balanced and perturbations too
  if _==0:
   x=[M//9+(j<M%9) for j in range(9)]
   if M//9<2:continue
  else:
   z=sorted(rng.sample(range(tot+8),8));y=[-1]+z+[tot+8];x=[bounds[j]+y[j+1]-y[j]-1 for j in range(9)]
  if max(x)>21:continue
  s=0
  for c in m:x[s:s+c]=sorted(x[s:s+c]);s+=c
  V.append(x)
 return V

def low(d):
 return max([0]+[z for z in range(32,H,32) if 20*z*(Q-z)+45*z*z<4*d*(Q-z)**2])

with open('weights.txt','w') as f:
 for M in range(9,56):
  d=M-6;a=low(d);points=np.array(list(range(a,H,32))+[H]);HS=[]
  for i,m,T,cnt in C:
   if not cnt[M]:continue
   X=np.array(sample(M,m,120));
   if X.size==0:continue
   masks=np.array([[int(s>>j&1) for j in range(9)] for s,k,c in T]);k=np.array([k for s,k,c in T]);cs=np.array([c for s,k,c in T]);E=X@masks.T-k
   assert E.min()>=0 and E.max()<64
   h=np.zeros((len(X),64),np.int64)
   np.add.at(h,(np.arange(len(X))[:,None],E),cs)
   for _ in range(6):h=np.cumsum(h,axis=1)
   assert h.min()>=0 and np.all(h[:,0]==1) and np.all(h[:,d:]==0)
   HS.append(h[:,:d])
  if HS:
   h=np.concatenate(HS);j=np.arange(d);Z=(points[:,None]/Q)**j;norm=h@Z.T;mu=(h*j)@Z.T/norm;S=(h*(j*(j+1)))@Z.T/norm-mu*mu
  else:mu=np.zeros((1,len(points)));S=mu
  intervals=[];i=0
  while i+1<len(points):
   tau=Q**2/(Q-points[i])**2
   B=d+tau-S-0.3 # sample margin, not used as evidence
   lo=np.max(mu-np.sqrt(np.maximum(B,0)),axis=0);hi=np.min(mu+np.sqrt(np.maximum(B,0)),axis=0)
   best=None
   for k in range(i+1,len(points)):
    L=max(lo[i],lo[k]);U=min(hi[i],hi[k]);
    if np.min(B[:,[i,k]])<=0 or L>U:break
    best=(k,round((L+U)*2)/4)
   if best is None:
    k=i+1;t=round((np.median(mu[:,i])+np.median(mu[:,k]))*2)/4
   else:k,t=best
   intervals.append((int(points[i]),int(points[k]),F(t)));i=k
  print(M,len(intervals),intervals,'minsample',float(np.min(d+Q**2/(Q-points)**2-S)),flush=True)
  assert len(intervals)<=12
  print(d,len(intervals),file=f)
  for a,b,t in intervals:
   print(a,b,int(t*4),file=f)
   tau=F(Q*Q,(Q-a)**2)
   for z in (a,b):
    row=[ceil(W*F(z,Q)**j*((j-t)**2+j-d-tau+F(1,32))) if j<d else 0 for j in range(64)]
    print(*row,file=f)
