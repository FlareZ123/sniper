from mixed69 import *
from mixed69b import fail
from itertools import product,groupby,combinations_with_replacement
from math import prod,lcm
import numpy as np
MOD=1000000007

def mobius(n):
 return 0 if any(a>1 for p,a in factor(n)) else (-1)**len(factor(n))

def representatives(G):
 P=[]
 for q,grp in groupby(G):
  length=len(list(grp));p,a=factor(q)[0]
  P.append(list(combinations_with_replacement([0]+[p**i for i in range(a)],length)))
 for blocks in product(*P):
  b=sum(blocks,())
  if any(b):yield b

def weights(n,k,E):
 D=divisors(E); out={}
 for d in D:
  W={}
  for l in range(0,(k-1)//d+1):
   K=k-d*l
   w=sum(mobius(q//d)*(-1)**(d*l//q)*C(n//q,d*l//q) for q in D if q%d==0 and d*l%q==0)
   if w:W[K]=w%MOD
  out[d]=W
 return out

def certify(G,k,fs,skip_resonance=True):
 n=prod(G);E=lcm(*G);D=divisors(E);W=weights(n,k,E)
 X=np.array(list(product(*(range(q) for q in G))),dtype=np.int64)
 quot={}; scales={};proj={}
 for d in D:
  ds=np.array([gcd(d,q) for q in G],dtype=np.int64)
  sc=np.array([prod(ds[i+1:]) for i in range(len(ds))],dtype=np.int64)
  quot[d]=ds;scales[d]=sc;proj[d]=(X%ds)@sc
 gsc=np.array([prod(G[i+1:]) for i in range(len(G))],dtype=np.int64)
 tr={};tested=0;ys=0
 for b0 in representatives(G):
  b=np.array(b0,dtype=np.int64);bid=int(b@gsc)
  pidx=[i for i,q in enumerate(G) if q%3==0]
  active=np.ones(n,dtype=bool)
  if skip_resonance and k%3==2 and len(pidx)==1 and b[pidx[0]]%3:
   active=(2*X[:,pidx[0]]+b[pidx[0]])%3!=0
  tested+=int(active.sum())
  ref=None
  order=sorted(range(n),key=lambda j:(np.count_nonzero(X[j]),sum(int(v) for v in X[j]),j))
  for yi in order:
   if yi in (0,bid):continue
   y=X[yi];F=np.zeros(n,dtype=np.int64);ys+=1
   for d in D:
    if not W[d]:continue
    ds=quot[d];sc=scales[d];m=int(prod(ds));Z=np.zeros(m,dtype=np.int64)
    for K,w in W[d].items():
     for t in range(1,K+1):
      v=((t*y+np.arange(K-t+1)[:,None]*b)%ds)@sc
      cnt=np.bincount(v,minlength=m)
      Z=(Z+w*cnt)%MOD
    F=(F+m*Z[proj[d]])%MOD
   if ref is None:ref=F
   else:active &= F==ref
   if not active.any():break
  if active.any():tr[b0]=X[active].tolist()
 return tested,ys,tr

if __name__=='__main__':
 total=0;ny=0;count=0
 for h,k in gen():
  j,c=scalar(h,k)
  if not fail(h,k,j,c):continue
  for G in structures(3*h):
   j,c=exact_bounds(3*h,k,G);fs=fail(h,k,j,c)
   if not fs:continue
   count+=1
   T,Y,R=certify(G,k,fs);total+=T;ny+=Y
   print(G,k,fs,T,Y,'survivors',R,flush=True)
   assert not R
 assert (count,total,ny)==(56,178010,2566)
 print('PASS',count,total,ny)
