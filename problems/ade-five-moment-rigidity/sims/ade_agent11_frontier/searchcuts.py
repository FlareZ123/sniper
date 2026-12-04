import json,ctypes,os,sys,math,time
import numpy as np
from scipy.optimize import linprog
from numpy.ctypeslib import ndpointer
C=json.load(open('columns.json')); N=319
r=np.array([v[2] for v in C],dtype=np.int32); fam=np.array([v[1] for v in C]); hs=np.array([v[0] for v in C]); raw=[v[3][1:] for v in C]; M=np.array(raw,dtype=float); de=fam!='A'; ae=fam!='D'; ahi=(fam=='A')&(r>=29)
L=ctypes.CDLL('./oracle.so'); ptr=ndpointer(flags='C_CONTIGUOUS');L.support.argtypes=[ctypes.c_int]*3+[ptr]*6;L.support.restype=ctypes.c_double

def intdp(rank,weight,bonus,budget):
 old=[None]*(budget+1);old[0]=0
 for k,w,b in zip(rank,weight,bonus):
  if k>budget:continue
  cur=old[:];used=[None]*(budget+1)
  for s in range(k,budget+1):
   x=old[s-k];y=used[s-k]
   if x is not None:x+=w+b
   if y is not None:y+=w
   if x is None:x=y
   elif y is not None:x=max(x,y)
   used[s]=x
   if x is not None:cur[s]=x if cur[s] is None else max(cur[s],x)
  old=cur
 return old

def exact(i,c,w,V):
 # Convert numeric normalized coordinates back into exact integer coefficients.
 # 10^48 is ample, but no correctness relies on the quality of approximation.
 scale=10**48
 from fractions import Fraction
 f=[round(Fraction(float(x))*scale) for x in V@w[:8]]
 lam,mu,nu,eta=[max(0,round(Fraction(float(x))*scale/d)) for x,d in zip(w[8:],[319,319,7,1])]
 v=[sum(x*y for x,y in zip(f,row)) for row in raw[:i+1]]
 costs=[lam*int(r[j])*int(de[j])+mu*int(r[j])*int(ae[j]) for j in range(i)]
 bonus=[nu*int(de[j])+eta*int(ahi[j]) for j in range(i)]
 p=N-c*int(r[i]);q=N
 a=intdp(list(map(int,r[:i])),[x+y for x,y in zip(v,costs)],bonus,p)
 b=intdp(list(map(int,r[:i])),[-x+y for x,y in zip(v,costs)],bonus,q)
 best=max(a[p-u]+b[q-u] for u in range(min(p,q)+1) if a[p-u] is not None and b[q-u] is not None)
 target=-c*v[i]+lam*(206-c*int(r[i])*int(de[i]))+mu*(301-c*int(r[i])*int(ae[i]))+nu*(7-int(de[i]))+eta*(1-int(ahi[i]))
 if target>best:return [i,c,f,[lam,mu,nu,eta],str(target-best)]
 return None

def solve(i,c,maxit=80):
 # Allow a different SVD basis for each highest root. Rank coordinate is redundant.
 p=N-c*int(r[i]);q=N
 if p<0:return None,0
 # Continuous mass-rate whitening. This is purely a proposal heuristic.
 X=M[:i+1]/r[:i+1,None];s=np.maximum(1,np.max(np.abs(X),axis=0));Y=X/s
 _,sv,vt=np.linalg.svd(Y,full_matrices=False)
 if len(sv)<8 or sv[-1]<1e-14:return None,0
 V=(vt.T/sv)/s[:,None];Z=(M[:i+1]@V)/319;V=V/319
 a=r[:i]*de[:i]/319;b=r[:i]*ae[:i]/319;bb=de[:i]/7;dd=ahi[:i].astype(float)
 target=np.r_[-c*Z[i],(206-c*r[i]*de[i])/319,(301-c*r[i]*ae[i])/319,(7-int(de[i]))/7,1-int(ahi[i])]
 # Cast booleans to ints explicitly for numpy recent versions.
 cp=np.zeros(i,dtype=np.int32);cq=np.zeros(i,dtype=np.int32)
 def oracle(w):
  base=Z[:i]@w[:8];cost=w[8]*a+w[9]*b;bonus=w[10]*bb+w[11]*dd
  val=L.support(i,p,q,r[:i],np.ascontiguousarray(base+cost),np.ascontiguousarray(-base+cost),np.ascontiguousarray(bonus),cp,cq)
  feat=np.r_[(cp-cq)@Z[:i],(cp+cq)@a,(cp+cq)@b,((cp>0).astype(int)+(cq>0).astype(int))@bb,((cp>0).astype(int)+(cq>0).astype(int))@dd]
  assert abs(val-w@feat)<1e-6*(1+abs(val)), (val,w@feat)
  return val,feat
 cuts=[]
 for w in [np.zeros(12),np.r_[np.zeros(8),np.ones(4)],np.r_[np.ones(8),np.ones(4)],np.r_[-np.ones(8),np.ones(4)]]:
  _,feat=oracle(w);cuts.append(np.r_[feat-target,1])
 for it in range(maxit):
  lp=linprog(np.r_[np.zeros(12),-1.],A_ub=np.asarray(cuts),b_ub=np.zeros(len(cuts)),bounds=[(-1,1)]*8+[(0,1)]*4+[(None,None)],method='highs')
  if not lp.success or lp.x[-1]<1e-8:return None,it+1
  w=lp.x[:12];val,feat=oracle(w);gap=w@target-val
  if gap>1e-8:
   cert=exact(i,c,w,V)
   if cert:return cert,it+1
  cuts.append(np.r_[feat-target,1])
 return None,maxit

if __name__=='__main__':
 lo=int(sys.argv[1]);hi=int(sys.argv[2]);out=sys.argv[3];maxit=int(sys.argv[4]) if len(sys.argv)>4 else 80
 start=time.time();total=hits=0
 for i in range(len(C)-1,-1,-1):
  if not lo<=hs[i]<=hi:continue
  count=0
  for c in range(1,N//r[i]+1):
   cert,it=solve(i,c,maxit);total+=1
   if cert:
    count+=1;hits+=1;open(out+'.jsonl','a').write(json.dumps(cert)+'\n')
  print('ROOT',i,C[i][:3],count,N//r[i],'elapsed',round(time.time()-start,1),flush=True)
 print('DONE',total,hits,flush=True)
