#!/usr/bin/env python3
"""Exact symbolic carry tables and normalized quinary marginal checks."""
import numpy as np
from collections import defaultdict
from itertools import product

def carry_tables():
 # monomials (coefficient, v-degree, s-degree, a-degree, b-degree)
 spec=[[(2,2,0,0,0),(3,1,0,0,0),(-1,0,4,1,0),(-1,0,3,0,1)],
       [(2,2,0,0,0),(3,1,0,0,0),(-2,0,0,0,0),(1,0,4,1,0),(1,0,3,0,1)],
       [(3,3,0,0,0),(3,2,0,0,0),(2,1,0,0,0),(2,0,0,0,0),(-1,0,4,1,0),(-1,0,3,0,1)],
       [(3,3,0,0,0),(3,2,0,0,0),(2,1,0,0,0),(1,0,4,1,0),(1,0,3,0,1)]]
 diagonal=[{(0,1):{(2,0):4},(0,2):{(3,0):2},(1,0):{(1,0):3}},
           {(0,1):{(2,0):1},(0,2):{(3,0):3},(1,0):{(1,0):2}},
           {(0,1):{(2,0):1},(0,2):{(3,0):3},(1,0):{(1,0):4},(1,1):{(2,0):4}},
           {(0,1):{(2,0):4},(0,2):{(3,0):2},(1,1):{(2,0):4}}]
 order0={(0,1),(2,1),(3,1),(3,2)};order1={(1,0),(2,1),(3,1)}
 for i,terms in enumerate(spec):
  coeff=defaultdict(lambda:defaultdict(int))
  for z in product(terms,repeat=4):
   v,s,a,b=(sum(x[j] for x in z)for j in range(1,5));co=1
   for x in z:co*=x[0]
   coeff[v,s][a,b]=(coeff[v,s][a,b]+co)%5
  states=list(product(range(2 if i<2 else 3),range(4)))
  for c,d in states:
   for e,f in states:
    C={k:v for k,v in coeff[2+5*e-c,4+5*f-d].items()if v}
    if c==e and d==f:assert C==diagonal[i].get((c,d),{}),(i,c,d,C)
    elif C:
     assert e<c or (c==e==0 and (d,f)in order0) or (c==e==1 and (d,f)in order1),(i,c,d,e,f,C)
 print('Four exact symbolic carry tables PASS',flush=True)

class Field:
 def __init__(self,r,p):
  self.r=r;self.q=q=5**r;self.pw=pw=5**np.arange(r,dtype=np.int64);self.x=np.arange(q,dtype=np.int64);self.D=(self.x[:,None]//pw)%5;self.p=np.array(p,dtype=np.int64)
  self.sq=self.mul(self.x,self.x);self.cube=self.mul(self.sq,self.x);self.four=self.mul(self.sq,self.sq);self.eta=np.full(q,-1,dtype=np.int64);self.eta[0]=0;self.eta[self.sq[1:]]=1
  assert len(set(self.sq[1:].tolist()))==(q-1)//2 and len(set(self.cube.tolist()))==q
  # r=1 or prime; verify the specified monic polynomial by Rabin's test.
  if r>1:
   assert all((sum(int(c)*pow(a,j,5)for j,c in enumerate(p))+pow(a,r,5))%5!=0 for a in range(5))
   assert self.pow(5,q)==5
 def add(self,a,b):return ((self.D[a]+self.D[b])%5)@self.pw
 def neg(self,a):return ((-self.D[a])%5)@self.pw
 def mul(self,a,b):
  A,B=np.broadcast_arrays(self.D[a],self.D[b]);Z=np.zeros_like(A);X=A.copy()
  for j in range(self.r):
   Z=(Z+X*B[...,j,None])%5
   if j+1<self.r:
    Y=np.zeros_like(X);Y[...,1:]=X[...,:-1];X=(Y-X[...,-1,None]*self.p)%5
  return Z@self.pw
 def pow(self,a,n):
  z=1
  while n:
   if n&1:z=self.mul(z,a)
   n//=2
   if n:a=self.mul(a,a)
  return z

def run(r,p):
 F=Field(r,p);q=F.q;x=F.x;eta=F.eta;neg=F.neg(x);om=F.add(1,neg)
 fp=F.add(F.cube[om],F.neg(F.cube));fm=F.neg(F.add(F.cube[om],F.cube))
 Dp=np.zeros(q,dtype=np.int64);Dm=Dp.copy();np.add.at(Dp,fp,eta);np.add.at(Dm,fm,eta)
 dp=Dp-Dp[neg];dm=Dm-Dm[neg];E=eta[om]-eta[F.add(1,x)];R1=(-2*dp-3*dm)//6;R3=(-3*E-dp)//6
 assert np.all(6*R1==-2*dp-3*dm) and np.all(6*R3==-3*E-dp)
 bb=x if r<=5 else np.random.default_rng(42).integers(q,size=30);bb=np.unique(np.r_[bb,[0,1,2,3,4]])
 ds=F.mul(2,F.sq);good=[]
 for b in bb:
  d=F.add(b,ds);P1=R1[d].sum();P3=R3[d].sum()
  assert (P1==P3==0)==(b==0)
  cdm=np.sum(eta[F.add(x,F.neg(b))]*dm);norm=F.pow(b,(q-1)//4);assert (cdm+2*norm)%5==0
  if P1==P3==0:good.append(int(b))
 # Scale to w=1 if w!=0 and t arbitrary; w=0 t=0,1,2 suffice.
 ts=x if r<=5 else np.unique(np.r_[np.random.default_rng(43).integers(q,size=30),[0,1,2,3,4]])
 vals=[]
 for w,tt in [(1,ts),(0,[0,1,2])]:
  for t in tt:
   a=F.mul(2,F.sq[t]);b=F.mul(3,w);d=F.add(4,F.add(F.mul(a,F.four[1:]),F.mul(b,F.cube[1:])))
   es=int(E[d].sum());ds1=int(dp[d].sum());ds2=int(dm[d].sum());et=int(eta[t]);kap=pow(2,r,5)
   assert (es-(1-kap*et))%5==0,(r,t,w,es)
   assert (ds2-((1+et)if t else 3))%5==0,(r,t,w,ds2)
   assert (ds1-((-1+(2+kap)*et)if t else 2))%5==0,(r,t,w,ds1)
   z1=int(R1[d].sum()-et);z3=int(R3[d].sum());assert z1!=0 or z3!=0,(r,t,w,z1,z3)
   vals.append((z1,z3))
 print('r',r,'q',q,'pair tested',len(bb),'valid',good,'second-third tested',len(vals),'all fail PASS',flush=True)

if __name__=='__main__':
 carry_tables();run(1,[0]);run(3,[1,1,0]);run(5,[4,4,0,0,0]);run(7,[1,1,0,0,0,0,0])
