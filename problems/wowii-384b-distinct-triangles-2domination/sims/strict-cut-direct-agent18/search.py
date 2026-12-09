import strict16 as v
from itertools import product,combinations
from math import prod
import numpy as np
from scipy.optimize import linprog
import json,sys,time

def solve(K,p,case=()):
 N=v.sizes(K,p);O=list(v.opts(K,p,case));n=len(O)
 if any(N[j] and all(o[0]!=j for o in O) for j in range(6)):return [],None
 keys=[('inc',x,y,s) for x,y in combinations(range(6),2) if N[x] and N[y] for s in (-1,1)]
 if case and case[0]=='R':keys += [('shared',s) for s in (-1,1)]
 keys += [('hall',x) for x in range(2,2*K+1)]+[('flex',s,z) for s in (0,1) for z in range(1,(K+1)//2+1)] + [('guard',s) for s in (0,1)] + [('tribudget',*x) for x in product((0,1),repeat=3)]
 E=np.array([[int(o[0]==j) for o in O]+[0] for j in range(6) if N[j]])
 bE=np.array([N[j] for j in range(6) if N[j]])
 A=[];B=[];D=[]
 def addkey(key):
  vv=[v.row(K,p,case,key,o) for o in O];x=np.array([a for a,b in vv],dtype=np.int64);b=vv[0][1];assert all(y==b for a,y in vv)
  scale=max(1,int(np.max(abs(x))),abs(b)//K)
  A.append(x);B.append(b);D.append(scale)
 for key in keys:addkey(key)
 M0=len(keys)
 def opt(active):
  F=np.array(A)/np.array(D)[:,None];R=np.array(B)/np.array(D)
  f=F[active];r=R[active];cost=np.zeros(n+1);cost[-1]=-1
  res=linprog(cost,A_ub=np.c_[-f,np.ones(len(f))],b_ub=-r,A_eq=E,b_eq=bE,bounds=[(0,None)]*n+[(None,None)],method='highs')
  if not res.success:raise RuntimeError(res.message)
  if res.x[-1]<-1e-8:
   y=-res.ineqlin.marginals/np.array(D)[active]
   for scale in [10**9,10**11,10**13,10**15]:
    ys=[(keys[i],int(round(w*scale))) for i,w in zip(active,y) if int(round(w*scale))>0]
    try:v.verify(K,p,case,ys);return ys,res.x[-1],None
    except AssertionError:pass
   raise RuntimeError(('rounding failed',res.x[-1]))
  return None,res.x[-1],F@res.x[:n]-R
 active=list(range(M0));cert,info,slack=opt(active)
 if cert is not None:return cert,info
 # Add fixed and adaptive samples only for profiles not excluded by structural constraints.
 for q in product(*(range(x+1) for x in N)):
  if sum(q)<K-3 or sum(q)>K+2:continue
  keys.append(('sample',q));addkey(keys[-1])
 for s in (0,1):
  X=N[3*s:3*s+3];Y=N[3*(1-s):3*(1-s)+3]
  for r in product(*(range(x+1) for x in X)):
   if sum(r)<1:continue
   for w in product(*(range(x+1) for x in Y)):
    if sum(w)>=sum(r):continue
    keys.append(('adapt',s,r,w));addkey(keys[-1])
 for z in range(50):
  cert,info,slack=opt(active)
  if cert is not None:return cert,info
  bad=[i for i in np.argsort(slack)[:100] if i not in active and slack[i]<-1e-8]
  if not bad:return None,(info,len(O),len(keys))
  active+=bad[:20]
 return None,('iteration limit',)

if __name__=='__main__':
 K=int(sys.argv[1]);out=[];fail=[]
 ps=list(v.profiles(K));
 if len(sys.argv)>2:ps=[tuple(map(int,sys.argv[2].split(',')))];
 for p in ps:
  t=time.monotonic();cert,info=solve(K,p)
  if cert is not None:out.append([K,p,(),cert]);print('PASS',p,info,len(cert),round(time.monotonic()-t,2),flush=True)
  else:fail.append(p);print('FAIL',p,str(info)[:350],round(time.monotonic()-t,2),flush=True)
  json.dump(out,open(f'certs{K}.json','w'));json.dump(fail,open(f'fail{K}.json','w'));v.distribution.cache_clear()
 print('RESIDUE',fail,flush=True)
