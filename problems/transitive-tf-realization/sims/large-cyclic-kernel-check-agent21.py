#!/usr/bin/env python3
"""Exact finite certificates for arbitrary-section cyclic kernel lifting."""
from itertools import product
from pathlib import Path
import runpy
import random
import numpy as np
helper=runpy.run_path(str(Path(__file__).with_name('large-inverted-cyclic-check-agent21.py')))
canon,aper,refine=(helper[s] for s in ('canon','aper','refine'))

def run(mods,m,t,beta,c,v,sign,seed):
 rng=random.Random(seed);dims=mods+(m*t,);qdims=mods+(t,)
 B=list(product(*(range(d) for d in dims)));Q=list(product(*(range(d) for d in qdims)));n=len(B);h=len(Q)
 zero=(0,)*len(dims)
 add=lambda x,y:tuple((a+b)%d for a,b,d in zip(x,y,dims))
 neg=lambda x:tuple(-a%d for a,d in zip(x,dims))
 psi=lambda x:neg(beta(x));theta=lambda x:add(beta(x),add(v,c))
 qmap=lambda x:x[:-1]+(x[-1]%t,)
 fine=lambda x:x[-1]//t
 qa=lambda x,y:tuple((a+b)%d for a,b,d in zip(x,y,qdims))
 assert all(beta(beta(x))==x for x in B)
 assert beta(c)==c and add(c,c)==zero and add(beta(v),v)==zero
 assert beta(zero[:-1]+(t,))==zero[:-1]+((sign*t)%(m*t),)
 D={add(beta(x),neg(x)) for x in B};L=D|{add(v,x) for x in D};K={x for x in B if psi(x)==x}
 assert L<=K
 if K==L and n//len(K)<=2:return 'excluded'
 Pbar={x:qmap(psi(x)) for x in Q};Tbar={x:qmap(theta(x)) for x in Q}
 Pa={x:fine(psi(x)) for x in Q};Ta={x:fine(theta(x)) for x in Q}
 def labels(bar,off,forbidden,heavy=None):
  out={} if heavy is None else {zero:heavy};seen=set() if heavy is None else {canon(heavy,m)}
  for x in Q:
   if x in out:continue
   y=bar[x];a=off[x]
   assert off[y]==a
   for _ in range(100000):
    k=rng.randrange(3,min(8,m//2-1)+1)
    if x==y:
     vis=set();orbs=[]
     for z in range(m):
      if z in vis:continue
      P={z,(a-z)%m};vis|=P
      if not P&forbidden.get(x,set()):orbs.append(P)
     rng.shuffle(orbs);U=set()
     for P in orbs:
      if len(U)+len(P)<=k:U|=P
      if len(U)==k:break
     if len(U)!=k:continue
    else:U=set(rng.sample([z for z in range(m) if z not in forbidden.get(x,set())],k))
    V={(a-z)%m for z in U};cu,cv=canon(U,m),canon(V,m)
    if not aper(U,m) or U&forbidden.get(x,set()) or V&forbidden.get(y,set()):continue
    if cu in seen or cv in seen or (x!=y and cu==cv) or (x==y and U!=V):continue
    out[x]=U;out[y]=V;seen|={cu,cv};break
   else:raise AssertionError(('labels',x,bar))
  assert len(seen)==h
  return out
 if sign==1:
  H0={fine(x) for x in L if qmap(x)==zero}
  s=16 if h==2 else 4
  T=H0|{z%m for z in range(-s,s+1)}
  assert aper(T,m)
  R=labels(Pbar,Pa,{x:{fine(y) for y in L if qmap(y)==x} for x in Q},set(range(m))-T)
  W={};s=5;even=2
  for x in Q:
   if x in W:continue
   y=Tbar[x];a=Ta[x]
   assert (Ta[y]+a)%m==0
   if x!=y or not a:
    assert m>4*s+4
    U=set(range(s-1))|{2*s-1};A0=np.array([[(b-a0)%m in U for b in range(m)] for a0 in range(m)],np.uint8)
    assert refine(A0)[0]==2*m
    W[x]=U;W[y]={(z+a)%m for z in U};s+=2
   else:
    assert a==m//2
    W[x]=set(range(even//2))|{z+m//2 for z in range(even//2)};even+=2
  assert m-2*len(T)>h*max(len(R[x]) for x in Q if x!=zero)
  j=0
 else:
  assert all(zero[:-1]+(t*y,) in D for y in range(m))
  Lb={qmap(x) for x in L};Kb={qmap(x) for x in K};P={x for x in Q if Pbar[x]==x}
  bad=None
  if Kb-Lb:J={min(Kb-Lb)}
  else:
   pairs=[{x,Pbar[x]} for x in Q if x<Pbar[x]]
   if P-Kb:
    bad=min(P-Kb);J=pairs[0]|{bad}
   else:
    J=next((A for A in pairs if all({qa(x,z) for x in A}!=A for z in Q if z!=zero)),None)
    if J is None:J=next(A|B0 for i,A in enumerate(pairs) for B0 in pairs[i+1:] if all({qa(x,z) for x in A|B0}!=A|B0 for z in Q if z!=zero))
  j=len(J);assert not J&Lb and {Pbar[x] for x in J}==J
  assert all({qa(x,z) for x in J}!=J for z in Q if z!=zero)
  W=labels(Tbar,Ta,{})
  s=5
  if j>1 and h==2*j:
   while j*s<=sum(map(len,W.values())):s+=2
  assert m>4*s+4
  E=set(range(s-1))|{2*s-1};A0=np.array([[(b-a)%m in E for b in range(m)] for a in range(m)],np.uint8);assert refine(A0)[0]==2*m
  U=E if j==1 else set(range(m))-E
  R={x:set() for x in Q};used=set()
  for x in sorted(J):
   if x in used:continue
   y=Pbar[x];a=Pa[x]
   if x==bad:
    R[x]=set(range(m))-(set(range((s+1)//2))|{z+m//2 for z in range((s+1)//2)})
   else:
    if x==y:assert a==0
    R[x]=U;R[y]={(z+a)%m for z in U}
   used|={x,y}
  if j>1:assert j*(m-2*(s+1))>(j-1)*m
 assert h*m-2*sum(map(len,W.values()))>2*sum(map(len,R.values()))
 assert all(0<len(w)<m/2 for w in W.values())
 Rset={x for x in B if fine(x) in R[qmap(x)]};Wset={x for x in B if fine(x) in W[qmap(x)]}
 assert {psi(x) for x in Rset}==Rset and not Rset&L
 assert {theta(x) for x in Wset}==Wset
 assert all({add(x,z) for x in Wset}!=Wset for z in B if z!=zero)
 vals=np.array(B,np.int32);ds=np.array(dims);stride=np.r_[np.cumprod(ds[:0:-1])[::-1],1]
 Rv=np.array([x in Rset for x in B],np.uint8);F=np.array([x not in Wset for x in B],np.uint8)
 bmap=np.array([beta(x) for x in B],np.int32);cf=np.array(c);vf=np.array(v)
 diff=((vals[None,:,:]-vals[:,None,:])%ds)@stride;sm=((vals[None,:,:]+vals[:,None,:])%ds)@stride;smc=((vals[None,:,:]+vals[:,None,:]+cf)%ds)@stride
 A=np.block([[Rv[diff],F[sm]],[F[smc],Rv[diff]]]);sigma=np.r_[(bmap%ds)@stride,n+((bmap+vf)%ds)@stride]
 X=A[:,sigma];assert np.array_equal(X,X.T) and not X.diagonal().any()
 nc,it=refine(A);assert nc==4*n,(dims,sign,j,nc,4*n)
 print('dims',dims,'m',m,'index',h,'sign',sign,'j',j,'cover',4*n,'colors',nc,'iterations',it,flush=True)
 return j

if __name__=='__main__':
 q=128;assert run((2,),64,2,lambda x:(x[0],(1+q//2)*x[1]%q),(0,0),(1,q//2),1,401)==0
 q=128;assert run((4,),64,2,lambda x:(x[0],(-1+q//2)*x[1]%q),(0,0),(2,0),-1,402)==3
 assert run((4,),64,2,lambda x:(x[0],(-1+q//2)*x[1]%q),(0,q//2),(0,2),-1,403)==1
 assert run((4,),64,2,lambda x:(-x[0]%4,(-1+q//2)*x[1]%q),(0,0),(1,0),-1,404)=='excluded'
 q=128;assert run((2,),128,1,lambda x:(x[0],(x[1]+q//2*x[0])%q),(0,0),(1,q//4),1,405)==0
 q=128;assert run((2,),64,2,lambda x:((x[0]+x[1])%2,x[1]),(1,0),(0,q//2),1,406)==0
 q=128;assert run((4,),64,2,lambda x:(x[0],(-x[1]+q//4*x[0])%q),(0,0),(0,1),-1,407)==3
 q=128;assert run((2,),32,4,lambda x:((x[0]+x[1])%2,-x[1]%q),(0,0),(0,0),-1,408)==1
