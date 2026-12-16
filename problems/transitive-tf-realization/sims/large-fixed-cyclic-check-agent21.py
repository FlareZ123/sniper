#!/usr/bin/env python3
"""Finite exact certificates for the fixed cyclic-factor construction."""
from itertools import product
from pathlib import Path
import runpy
import random
import numpy as np
helper=runpy.run_path(str(Path(__file__).with_name('large-inverted-cyclic-check-agent21.py')))
canon,aper,refine=(helper[s] for s in ('canon','aper','refine'))

def example(mods,beta0,c0,v0,q,cq,vq,seed):
 rng=random.Random(seed)
 Q=list(product(*(range(d) for d in mods)));h=len(Q);zero=(0,)*len(mods)
 add=lambda x,y:tuple((a+b)%d for a,b,d in zip(x,y,mods))
 neg=lambda x:tuple(-a%d for a,d in zip(x,mods))
 psi=lambda x:neg(beta0(x));th=lambda x:add(beta0(x),add(v0,c0))
 D={add(beta0(x),neg(x)) for x in Q}
 T={0,q//2,1,q-1} if vq==q//2 and v0 in D else {0}
 R={zero:set(range(q))-T};seen={canon(R[zero],q)}
 for x in Q:
  if x in R:continue
  y=psi(x)
  for it in range(100000):
   k=rng.randrange(3,9)
   if x==y:
    if k%2:continue
    U=set()
    for z in rng.sample(range(1,q//2),k//2):U|={z,q-z}
   else:U=set(rng.sample([z for z in range(q) if z not in (0,q//2)],k))
   V={-z%q for z in U};a,b=canon(U,q),canon(V,q)
   if not aper(U,q) or a in seen or b in seen or (x!=y and a==b):continue
   R[x]=U;R[y]=V;seen|={a,b};break
  else:raise AssertionError('R labels')
 assert len(seen)==h
 w=(vq+cq)%q;W={};s=5;even=2
 for x in Q:
  if x in W:continue
  y=th(x)
  if x!=y or not w:
   assert q>4*s+4
   U=set(range(s-1))|{2*s-1}
   A0=np.array([[(b-a)%q in U for b in range(q)] for a in range(q)],np.uint8)
   assert refine(A0)[0]==2*q
   W[x]=U;W[y]={(z+w)%q for z in U};s+=2
  else:
   W[x]=set(range(even//2))|{z+q//2 for z in range(even//2)};even+=2
 assert all(W[th(x)]=={(z+w)%q for z in W[x]} for x in Q)
 assert all(R[psi(x)]=={-z%q for z in R[x]} for x in Q)
 assert all(0 not in R[x] for x in D)
 assert all(vq not in R[add(v0,x)] for x in D)
 assert h*q-2*sum(map(len,W.values()))>2*sum(map(len,R.values()))
 assert q-2*len(T)>h*max(len(R[x]) for x in Q if x!=zero)
 assert all(0<len(w0)<q/2 for w0 in W.values())
 assert all(any({(z+a)%q for z in W[x]}!=W[add(x,t)] for x in Q) for t in Q for a in range(q) if t!=zero or a)
 B=list(product(*(range(d) for d in mods),range(q)));n=len(B)
 vals=np.array(B,np.int32);ds=np.array(mods+(q,));stride=np.r_[np.cumprod(ds[:0:-1])[::-1],1]
 Rv=np.array([x[-1] in R[x[:-1]] for x in B],np.uint8);F=np.array([x[-1] not in W[x[:-1]] for x in B],np.uint8)
 bmap=np.array([beta0(x[:-1])+(x[-1],) for x in B],np.int32);cf=np.array(c0+(cq,));vf=np.array(v0+(vq,))
 diff=((vals[None,:,:]-vals[:,None,:])%ds)@stride;sm=((vals[None,:,:]+vals[:,None,:])%ds)@stride;smc=((vals[None,:,:]+vals[:,None,:]+cf)%ds)@stride
 A=np.block([[Rv[diff],F[sm]],[F[smc],Rv[diff]]]);sigma=np.r_[(bmap%ds)@stride,n+((bmap+vf)%ds)@stride]
 X=A[:,sigma];assert np.array_equal(X,X.T) and not X.diagonal().any()
 nc,it=refine(A);assert nc==4*n,(mods,q,w,nc,4*n)
 print('mods',mods,'q',q,'square',c0,cq,'shift',v0,vq,'w',w,'cover',4*n,'colors',nc,'iterations',it,flush=True)

if __name__=='__main__':
 for c0,v0,cq,vq in [((0,),(0,),0,0),((2,),(1,),0,32),((0,),(1,),32,0),((2,),(2,),32,32)]:
  example((4,),lambda x:(-x[0]%4,),c0,v0,64,cq,vq,301)
 example((2,2),lambda x:(x[0]^x[1],x[1]),(0,0),(1,0),64,0,32,302)
 example((2,2,2),lambda x:(x[0]^x[1],x[1],x[2]),(0,0,0),(0,0,1),128,0,64,303)
