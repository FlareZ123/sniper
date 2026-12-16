# Compute homogeneous multi-assignment local conservation spaces mod prime.
from itertools import product
import numpy as np
import runpy
from pathlib import Path
T=runpy.run_path(str(Path(__file__).with_name('nearhalf-bundles-agent21.py')))['Tests']

def kernel(h,k,p,affine=False):
 m=lambda x:(2*h-x)%(2*h+1)-h
 L=list(product(range(-h,h+1),repeat=k));I={x:i for i,x in enumerate(L)};n=len(L)
 Q=[(0,0,0)]+[tuple(r if i==j else -r for i in range(3)) for r in range(1,h+1) for j in range(3)]
 # incremental dense mod p elimination, rows sparse initially. For both sides, mated row sets.
 basis={}
 for c in (0,1):
  for rows in product(Q,repeat=k):
   v=np.zeros(n+2*affine,dtype=np.int64)
   for x in zip(*rows):v[I[tuple(map(m,x)) if c else x]]+=1
   if affine:v[n+c]=1
   v%=p
   for j in sorted(basis):
    if v[j]:v=(v-v[j]*basis[j])%p
   nz=np.flatnonzero(v)
   if len(nz):
    j=int(nz[0]);basis[j]=v*pow(int(v[j]),-1,p)%p
 free=sorted(set(range(n+2*affine))-set(basis));K=np.zeros((n+2*affine,len(free)),dtype=np.int64)
 for i,j in enumerate(free):K[j,i]=1
 for j in sorted(basis,reverse=True):K[j]=-(basis[j]@K)%p
 return I,K

def boundary(I,h,colors,E,W,affine=False):
 m=lambda x:(2*h-x)%(2*h+1)-h
 v=np.zeros(len(I)+2*affine,dtype=np.int64)
 words=[tuple(x for g in row for x in E[g]) for row in W]
 colors=colors*len(W[0]);assert len(colors)==len(words[0]);
 for col,x in zip(colors,zip(*words)):
  v[I[tuple(map(m,x)) if col else x]]+=(-1 if col else 1)
 return v
if __name__=='__main__':
 for p in (2,3,5,7,101):
  for k in (3,4):
   I,K=kernel(2,k,p);print('p,k,dim',p,k,K.shape[1],flush=True)
   assert K.shape[1]==({2:{3:18,4:32},3:{3:7,4:13}}.get(p,{3:6,4:12})[k])
   if k==3:
    E=((0,-2,1,-2),(-2,0,-2,1));W=((1,0,0),(0,1,0),(0,0,1))
    v=boundary(I,2,(0,1,0,1),E,W)
    assert not any(v@K%p);print('fanout clause',v@K%p,flush=True)
   else:
    W=((2,2,2),(1,0,0),(0,1,0),(0,0,1))
    for colors in [(0,1,0,1),(0,0,1,1)]:
     _,enc=T(2,colors).uniform();remain=[E for E in enc if not any(boundary(I,2,colors,E,W)@K%p)]
     assert len(remain)==len(enc);print('uniform fourrail',colors,len(remain),'of',len(enc),flush=True)
