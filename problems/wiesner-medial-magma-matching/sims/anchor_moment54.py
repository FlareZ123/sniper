"""Weighted common-anchor moment inequalities for histogram populations.
Search uses 0/1 anchor families with pairwise disjoint sets of size-9 supersets.
"""
import numpy as np,math,itertools,json
from functools import lru_cache
from nonheavy_profiles54 import comps

@lru_cache(maxsize=2)
def prepare(m):
 # Include a slack coordinate: all m-vectors of total mass at most 19.
 A=np.array(list(comps(19,m+1)),dtype=np.int16)[:,:m];n=len(A);mass=A.sum(1);C=np.zeros((20+m,m+1),dtype=np.int32)
 for i in range(len(C)):
  for k in range(min(i,m)+1):C[i,k]=math.comb(i,k)
 def rank(B):
  rem=np.full(len(B),19,dtype=np.int32);r=np.zeros(len(B),dtype=np.int32)
  for z in range(m):
   k=m-z;r+=C[rem+k,k]-C[rem-B[:,z]+k,k];rem-=B[:,z]
  return r
 assert np.array_equal(rank(A),np.arange(n))
 # For a zeta sum, h-e_z has smaller lex index. Group by coordinate level.
 steps=[]
 for z in range(m):
  q=[]
  for l in range(1,20):
   ix=np.flatnonzero(A[:,z]==l).astype(np.int32);B=A[ix].copy();B[:,z]-=1;q.append((ix,rank(B)))
  steps.append(q)
 keep=np.flatnonzero((mass>0)&(mass<=9)).astype(np.int32);W=A[keep];u9=W[W.sum(1)==9];umap=[]
 # Packed supersets of mass 9 for each anchor. Used only for finding valid families.
 for i in range(0,len(W),256):
  q=(u9[None,:,:]>=W[i:i+256,None,:]).all(2);umap.append(np.packbits(q,axis=1,bitorder='little'))
 masks=np.concatenate(umap);size=np.unpackbits(masks,axis=1).sum(1).astype(np.int32)
 return A,keep,W,u9,masks,size,steps,rank

class AnchorMoments:
 def __init__(self,m,H):
  self.m=m;self.a=19-m;self.H=H;self.A,self.keep,self.W,self.u9,self.masks,self.size,self.steps,rank=prepare(m);self.idx=rank(H);self.mass=self.W.sum(1)
 def separate(self,x,seen):
  ids=np.flatnonzero(x>1e-8);h=self.H[ids];v=x[ids];W=self.W;N=np.empty(len(W))
  for i in range(0,len(W),512):N[i:i+512]=(h[None,:,:]>=W[i:i+512,None,:]).all(2)@v
  k=np.maximum(np.floor(N+1e-8).astype(np.int32),0);value=k*N-k*(k+1)/2;good=np.flatnonzero(value>1e-8);C2=self.a*(self.a-1)//2
  if not len(good):return []
  out=[];families=[]
  # The full set of mass-9 anchors has capacity B=1.
  ix=good[self.mass[good]==9]
  if value[ix].sum()>C2+1e-7:families.append(ix)
  # Greedy weighted set-packing of arbitrary anchors; each pair of rows may
  # contribute to at most one chosen anchor. Try several cost normalizations.
  for exponent in (0.,0.5,1.):
   order=good[np.argsort(-value[good]/self.size[good]**exponent)];used=np.zeros(self.masks.shape[1],dtype=np.uint8);chosen=[];s=0.
   for i in order:
    if np.any(used&self.masks[i]):continue
    used|=self.masks[i];chosen.append(int(i));s+=value[i]
   if s>C2+1e-7:families.append(np.array(chosen,dtype=np.int32))
  for ix in families:
   ix=np.sort(ix);records=[[W[i].tolist(),int(k[i])] for i in ix];lab=('anchormoment',json.dumps(records,separators=(',',':')))
   if lab in seen:continue
   # Exact row coefficient is a multidimensional prefix sum of the weights k.
   c=np.zeros(len(self.A),dtype=np.int32);c[self.keep[ix]]=k[ix]
   for q in self.steps:
    for i,j in q:c[i]+=c[j]
   row=c[self.idx];b=C2+int(np.sum(k[ix]*(k[ix]+1)//2));assert row.max()<32768
   if float(x@row)>b+1e-7:out.append((lab,row,b))
  return out
