import numpy as np
from math import ceil
from fractions import Fraction as F
import random,sys
Q=4096;H=3796;W=2**19
rng=random.Random(42)
it=iter(map(int,open('cores.txt').read().split()));nc=next(it);C=[]
for _ in range(nc):
 i,ng,nt=next(it),next(it),next(it);m=[next(it) for j in range(10)];G=[[next(it) for j in range(10)] for k in range(ng)];T=[tuple(next(it) for j in range(3)) for k in range(nt)];cnt=[next(it) for j in range(56)];C.append((i,m,T,cnt))

def sample(M,m,n):
 bounds=[1 if j==0 else 2 for c in m for j in range(c)];tot=M-sum(bounds)
 if tot<0:return []
 V=[]
 for _ in range(n):
  if _==0:
   x=[M//10+(j<M%10) for j in range(10)]
   if M//10<2:continue
  else:
   z=sorted(rng.sample(range(tot+9),9));y=[-1]+z+[tot+9];x=[bounds[j]+y[j+1]-y[j]-1 for j in range(10)]
  if max(x)>21:continue
  s=0
  for c in m:x[s:s+c]=sorted(x[s:s+c]);s+=c
  V.append(x)
 return V

def low(d):
 return max([0]+[z for z in range(32,H,32) if 20*z*(Q-z)+45*z*z<4*d*(Q-z)**2])
for i,m,T,cnt in C:
 with open(f'weights-{i}.txt','w') as f:
  masks=np.array([[int(s>>j&1) for j in range(10)] for s,k,c in T]);k=np.array([k for s,k,c in T]);cs=np.array([c for s,k,c in T]);mx=0;worst=1000
  for M in range(10,56):
   d=M-6;a=low(d);points=np.array(list(range(a,H,32))+[H]);X=np.array(sample(M,m,120));
   if X.size:
    E=X@masks.T-k;assert E.min()>=0 and E.max()<64
    h=np.zeros((len(X),64),np.int64);np.add.at(h,(np.arange(len(X))[:,None],E),cs)
    for _ in range(6):h=np.cumsum(h,axis=1)
    assert h.min()>=0 and np.all(h[:,0]==1) and np.all(h[:,d:]==0)
    h=h[:,:d];j=np.arange(d);Z=(points[:,None]/Q)**j;norm=h@Z.T;mu=(h*j)@Z.T/norm;S=(h*(j*(j+1)))@Z.T/norm-mu*mu
   else:mu=np.zeros((1,len(points)));S=mu
   intervals=[];l=0
   while l+1<len(points):
    tau=Q**2/(Q-points[l])**2
    B=d+tau-S-0.8
    lo=np.max(mu-np.sqrt(np.maximum(B,0)),axis=0);hi=np.min(mu+np.sqrt(np.maximum(B,0)),axis=0)
    best=None
    for k1 in range(l+1,len(points)):
     L=max(lo[l],lo[k1]);U=min(hi[l],hi[k1]);t=round((L+U)*2)/4
     if np.min(B[:,[l,k1]])<=0 or L>U:break
     if L<=t<=U:best=(k1,t)
    if best is None:
     k1=l+1;t=round((np.median(mu[:,l])+np.median(mu[:,k1]))*2)/4
    else:k1,t=best
    intervals.append((int(points[l]),int(points[k1]),F(t)));l=k1
   # If a profile sample has no common pivot in a long interval, the exact fallback remains complete.
   # Limit to 16 intervals by merging adjacent pairs, with a new midpoint pivot.
   while len(intervals)>16:
    j=min(range(len(intervals)-1),key=lambda j:intervals[j+1][1]-intervals[j][0]);a,b,t=intervals[j];c,e,u=intervals[j+1];intervals[j:j+2]=[(a,e,F(round(float((t+u)*2)),4))]
   mx=max(mx,len(intervals));worst=min(worst,float(np.min(d+Q**2/(Q-points)**2-S)))
   print(d,len(intervals),file=f)
   for a,b,t in intervals:
    print(a,b,int(t*4),file=f);tau=F(Q*Q,(Q-a)**2)
    for z in (a,b):
     row=[ceil(W*F(z,Q)**j*((j-t)**2+j-d-tau+F(1,32))) if j<d else 0 for j in range(64)]
     print(*row,file=f)
 print(i,mx,worst,flush=True)
