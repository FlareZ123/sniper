#!/usr/bin/env python3
"""Finite twin-period synchronization certificates; exact integer counts."""
from itertools import product
from pathlib import Path
import runpy, random
import numpy as np
refine=runpy.run_path(str(Path(__file__).with_name("large-inverted-cyclic-check-agent21.py")))["refine"]

class Group:
 def __init__(self,dims):
  self.dims=tuple(dims);self.vals=list(product(*(range(d) for d in dims)));self.n=len(self.vals);self.zero=self.vals[0]
  self.ts=[x for x in self.vals[1:] if self.add(x,x)==self.zero]
 def add(self,x,y):return tuple((a+b)%d for a,b,d in zip(x,y,self.dims))
 def neg(self,x):return tuple(-a%d for a,d in zip(x,self.dims))
 def translate(self,U,t):return {self.add(x,t) for x in U}
 def periods(self,U):return {t for t in self.ts if self.translate(U,t)==U}
 def exact_quotient(self,t,k,rng):
  canon=lambda x:min(x,self.add(x,t));C=sorted({canon(x) for x in self.vals});idx={x:i for i,x in enumerate(C)}
  D=np.array([[idx[canon(self.add(self.neg(x),y))] for y in C] for x in C],np.int32)
  for trial in range(5000):
   U=set(rng.sample(C,k));lut=np.array([x in U for x in C],np.uint8)
   nc,it=refine(lut[D])
   if nc==2*len(C):
    V={x for x in self.vals if canon(x) in U};assert self.periods(V)=={t}
    print('exact quotient',self.dims,'t',t,'k',k,'trial',trial,'colors',nc,flush=True)
    return V
  raise AssertionError(('no exact quotient',t,k))
 def inversion_label(self,a,k,rng,forbidden=()):
  f=lambda x:self.add(a,self.neg(x));P=[];seen=set()
  for x in self.vals:
   if x not in seen:
    O={x,f(x)};seen|=O
    if not O.intersection(forbidden):P.append(O)
  for _ in range(5000):
   rng.shuffle(P);U=set()
   for O in P:
    if len(U)+len(O)<=k:U|=O
    if len(U)==k:break
   if len(U)==k and not self.periods(U):return U
  raise AssertionError(('invariant label',a,k))

def check_full(B,beta,v,c,R,W):
 n=B.n;add=B.add;neg=B.neg;z=B.zero
 assert all(beta(beta(x))==x for x in B.vals)
 D={add(beta(x),neg(x)) for x in B.vals};L=D|B.translate(D,v)
 assert beta(c)==c and add(c,c)==z and add(beta(v),v)==z
 assert not R&L and {neg(beta(x)) for x in R}==R
 assert {add(beta(x),add(v,c)) for x in W}==W and not B.periods(W)
 assert n-2*len(W)>2*len(R)
 vals=np.array(B.vals,np.int32);ds=np.array(B.dims);stride=np.r_[np.cumprod(ds[:0:-1])[::-1],1]
 diff=((vals[None,:,:]-vals[:,None,:])%ds)@stride;sm=((vals[None,:,:]+vals[:,None,:])%ds)@stride;smc=((vals[None,:,:]+vals[:,None,:]+c)%ds)@stride
 Rv=np.array([x in R for x in B.vals],np.uint8);F=np.array([x not in W for x in B.vals],np.uint8)
 A=np.block([[Rv[diff],F[sm]],[F[smc],Rv[diff]]]);bmap=np.array([beta(x) for x in B.vals],np.int32)
 sigma=np.r_[(bmap%ds)@stride,n+((bmap+v)%ds)@stride];X=A[:,sigma];assert np.array_equal(X,X.T) and not X.diagonal().any()
 nc,it=refine(A);assert nc==4*n,(nc,4*n)
 print('full cover',4*n,'colors',nc,'iterations',it,'R,W',len(R),len(W),flush=True)

def fixed_case():
 rng=random.Random(501);N=Group((8,4,4));B=Group(N.dims+(2,));z=N.zero
 t=(4,2,0);w=(4,0,0);t2=N.add(t,w)
 W0=N.exact_quotient(w,6,rng);W1=N.exact_quotient(t2,7,rng)
 L0={z,t,w,t2};fixed=set([z]+N.ts);U=L0|{min(fixed-L0)}
 P=[{x,N.neg(x)} for x in N.vals if x<N.neg(x)];rng.shuffle(P)
 for O in P:
  if len(U)>=47:break
  U|=O
 assert len(U)==47 and not N.periods(U)
 R0=set(N.vals)-U;R1=N.inversion_label(t,6,rng)
 assert N.n-2*len(U)>2*len(R1) and len(R0)>len(R1)
 beta=lambda x:N.add(x[:-1],t if x[-1] else z)+(x[-1],)
 R={x+(0,) for x in R0}|{x+(1,) for x in R1};W={x+(0,) for x in W0}|{x+(1,) for x in W1}
 check_full(B,beta,w+(0,),B.zero,R,W)

def inverted_case():
 rng=random.Random(502);N=Group((8,4,4));B=Group((16,8,8));Q=list(product(range(2),repeat=3))
 beta=lambda x:tuple((-a+(d//2)*a)%d for a,d in zip(x,B.dims))
 lift=lambda q,y:tuple(a+2*b for a,b in zip(q,y))
 J=[(0,0,1),(0,1,0),(1,0,0)];R=set();miss=[]
 for q,k in zip(J,(6,7,8)):
  t=tuple((d//2)*a for d,a in zip(N.dims,q));U=N.exact_quotient(t,k,rng);miss.append(len(U));R|={lift(q,y) for y in N.vals if y not in U}
 assert 3*N.n-2*sum(miss)>2*N.n
 W=set();used=set()
 for q in Q:
  a=tuple((b-u)//2 for b,u in zip(beta(q),q))
  for k in range(3,25):
   if k in used:continue
   try:U=N.inversion_label(a,k,rng);break
   except AssertionError:pass
  else:raise AssertionError(q)
  used.add(k);W|={lift(q,y) for y in U}
 check_full(B,beta,B.zero,B.zero,R,W)

if __name__=='__main__':fixed_case();inverted_case()
