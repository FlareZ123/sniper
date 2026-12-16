"""Exact support-group event dual certificates. All decisions use integers/Fraction."""
from fractions import Fraction as Q
from math import comb,factorial,lcm
from itertools import combinations
from functools import lru_cache
from multicolor_tv_operator_agent53 import repcols,types,fall,comps,support,col,typ
import numpy as np

@lru_cache(None)
def local_f(k,n,a):
 S=support(a);perm=sorted(S,key=lambda i:(a[i],i));b=tuple(a[i] for i in perm);f=get_reps(k,n)[b]
 return {tuple(z[perm.index(i)] if i in perm else 0 for i in range(len(a))):v for z,v in f.items()}
@lru_cache(None)
def get_reps(k,n):return repcols(k,n)

def group(k,n,s,steps=128):
 c=k;L=[a for a in comps(k,c) if all(a[:s])];B=[a for a in L if not any(a[s:])];assert len(B)==comb(k-1,s-1)
 idx={a:i for i,a in enumerate(L)};dim=len(L);denT=factorial(k)*n**k
 assert 0<denT<2**62
 T=np.zeros((dim,dim),dtype=np.int64)
 for i,a in enumerate(L):
  for b,p in col(k,n,a).items():
   if b in idx:
    x=p*denT;assert x.denominator==1 and 0<=x<=denT;T[i,idx[b]]=int(x)
 W=[[local_f(k,n,a).get(b,Q(0)) for b in B] for a in L];denW=lcm(*(x.denominator for row in W for x in row));W=np.array([[int(v*denW) for v in row] for row in W],dtype=object)
 # exact event masks and numerator w, no floating arithmetic
 masks=np.array([[int(m>>j&1) for m in range(1<<len(B))] for j in range(len(B))],dtype=object)
 W=W@masks
 # choose fixed integer grid small enough to certify int64 nonoverflow
 H=1<<min(36,(2**60//denT).bit_length()-1)
 if H<2**16:raise ValueError('grid too coarse')
 initial=[[max(0,(-x*H+denW-1)//denW) for x in row] for row in W]
 assert (max(map(max,initial))+1)*denT<2**62
 D=np.array(initial,dtype=np.int64)
 assert np.min(D)>=0
 rowsums=[sum(map(int,row)) for row in T]
 gap=denT-max(rowsums);assert gap>0
 def apply(D):
  assert (int(D.max())+1)*denT<2**62
  return (T@D+denT-1)//denT
 for _ in range(steps):
  E=np.maximum(D,apply(D))
  if np.array_equal(E,D):break
  D=E
 R=np.maximum(0,apply(D)-D).max(axis=0)
 offs=[(int(z)*denT+gap-1)//gap for z in R]
 assert (int(D.max())+max(offs)+1)*denT<2**62
 offsets=np.array(offs,dtype=np.int64)
 D+=offsets[None,:]
 assert np.all(D>=apply(D))
 Y=W*H+D.astype(object)*denW
 assert min(map(int,Y.flat))>=0
 maxima={a:Q(int(z),denW*H) for a,z in zip(L,Y.max(axis=1))}
 return maxima,(dim,len(B),H,int(offsets.max()))

def verify(k,n):
 G={}
 for s in range(2,k+1):
  G[s],info=group(k,n,s)
  print('GROUP',k,n,s,info,flush=True)
 vals={}
 for a in types(k):
  c=len(a);v=0
  for s in range(2,c+1):
   for S in combinations(range(c),s):
    z=tuple(a[i] for i in S)+tuple(a[i] for i in range(c) if i not in S)+(0,)*(k-c)
    v+=G[s][z]
  vals[a]=v
 best=max(vals.values());print('BOUND',k,n,str(best),float(best),'type',max(vals,key=vals.get),flush=True)
 return best

if __name__=='__main__':
 import sys,time
 k=int(sys.argv[1]);ns=list(map(int,sys.argv[2:]))
 expected={(4,4),(5,6),(5,7),(5,8),(5,9),(6,13),(6,14),(6,15)}
 for n in ns:
  t=time.time();best=verify(k,n)
  if (k,n) in expected:assert best<1
  print('time',time.time()-t,flush=True)
