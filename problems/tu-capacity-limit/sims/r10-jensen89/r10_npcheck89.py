"""Exact bounded-int64 acceleration for R10 polynomial PSD checks."""
import itertools as I,math,sys
from functools import lru_cache
import numpy as np
from r10_poly89 import RADIX,SCALE,psd,check,der,exps

@lru_cache(maxsize=None)
def codes(n):
 c=np.array(sorted(sum(v*RADIX**i for i,v in enumerate(e)) for d in range(9) for e in exps(n,d)),dtype=np.int64)
 # for n<=6 the direct lookup fits comfortably. for larger n use searchsorted
 lookup=None
 if int(c[-1])<10_000_000:
  lookup=np.full(int(c[-1])+1,-1,dtype=np.int32);lookup[c]=np.arange(len(c),dtype=np.int32)
 return c,lookup

def packed(p):
 return np.array(list(p),dtype=np.int64),np.array(list(p.values()),dtype=np.int64)
def addproduct(out,a,b,sign,co,lookup):
 if not len(a[0]) or not len(b[0]):return
 e=(a[0][:,None]+b[0][None,:]).ravel();v=(a[1][:,None]*b[1][None,:]).ravel()
 idx=lookup[e] if lookup is not None else np.searchsorted(co,e)
 assert np.all(idx>=0) and np.all(co[idx]==e)
 np.add.at(out,idx,sign*v)

def check_batch_psd(M):
 # Check each member, exact integer Schur complements. Bound arithmetic
 # BEFORE products; exceptional large matrices use arbitrary Python ints.
 while len(M) and M.shape[1]:
  n=M.shape[1];di=np.diagonal(M,axis1=1,axis2=2)
  if np.any(di<0):return False
  nz=np.any(di>0,axis=1)
  if np.any(M[~nz]):return False
  M=M[nz]
  if not len(M):return True
  g=np.gcd.reduce(np.abs(M).reshape(len(M),-1),axis=1)
  M=M//g[:,None,None]
  big=np.max(np.abs(M),axis=(1,2))>1_000_000_000
  for m in M[big]:
   if not psd([[int(v) for v in r] for r in m]):return False
  M=M[~big]
  if not len(M):return True
  piv=np.argmax(np.diagonal(M,axis1=1,axis2=2)>0,axis=1)
  out=[]
  for p in range(n):
   X=M[piv==p]
   if not len(X):continue
   ix=[i for i in range(n) if i!=p];a=X[:,p,p];c=X[:,ix,p];B=X[:,ix][:,:,ix]
   out.append(a[:,None,None]*B-c[:,:,None]*c[:,None,:])
  M=np.concatenate(out,axis=0)
 return True

def checknp(P,n):
 if any(c<0 for c in P.values()):return False,'negative coefficient'
 if P[0]!=SCALE:return False,'constant'
 # l1 bound on each Hessian coefficient and all intermediate additions.
 if 45*sum(P.values())**2>=2**62:return check(P,n)
 co,lookup=codes(n);p=packed(P);g0=[der(P,i) for i in range(n)];g=[packed(q) for q in g0]
 M=np.zeros((len(co),n,n),dtype=np.int64)
 for i,j in I.combinations_with_replacement(range(n),2):
  out=np.zeros(len(co),dtype=np.int64)
  addproduct(out,g[i],g[j],1,co,lookup);addproduct(out,p,packed(der(g0[i],j)),-1,co,lookup)
  M[:,i,j]=M[:,j,i]=out
 M=M[np.any(M!=0,axis=(1,2))]
 if not check_batch_psd(M):return False,'matrix not PSD'
 return True,len(M)

if __name__=='__main__':
 import pickle,time
 P=pickle.load(open('/tmp/r10_unique89.pickle','rb'));t=time.time();tot=0
 for (n,key) in P:
  q=dict(key);a=checknp(q,n);b=check(q,n);assert a==b,(a,b);tot+=a[1]
 print('uncapped agreement',len(P),tot,'elapsed',time.time()-t)
 P=pickle.load(open('/tmp/r10cap1/cache.pickle','rb'));t=time.time();tot=0
 for (n,key),b in P.items():
  a=checknp(dict(key),n);assert a==b,(n,a,b);tot+=a[1]
 print('capped cache agreement',len(P),tot,'elapsed',time.time()-t)
