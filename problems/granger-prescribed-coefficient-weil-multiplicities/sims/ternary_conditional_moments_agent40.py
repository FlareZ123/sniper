#!/usr/bin/env python3
"""Exact conditional-moment/Fourier certificates; requires numpy.
Run python ternary_conditional_moments_agent40.py 1 2 3 4 5 6 9 12.
"""
import numpy as np, sys, time
from collections import defaultdict

def digits(a,r): return [(a//3**i)%3 for i in range(r)]
def rem(a,b):
 a=a[:]; n=len(b)-1
 for j in range(len(a)-1,n-1,-1):
  c=a[j]%3
  if c:
   for i in range(n+1): a[j-n+i]=(a[j-n+i]-c*b[i])%3
 return a[:n]
def primes(n):
 ps=[];p=2
 while p*p<=n:
  if n%p==0:
   ps.append(p)
   while n%p==0:n//=p
  p+=1
 if n>1:ps.append(n)
 return ps

def primitive_poly(r):
 if r==1:return [1,1]
 q=3**r
 for a in range(1,q):
  p=digits(a,r)+[1]
  if not p[0] or not all(any(rem(p,digits(b,j)+[1])) for j in range(1,r//2+1) for b in range(3**j)):continue
  def mul(a,b):
   z=[0]*(2*r-1)
   for i,x in enumerate(a):
    for j,y in enumerate(b):z[i+j]+=x*y
   return [x%3 for x in rem(z,p)]
  def powt(n):
   z=[1]+[0]*(r-1);t=[0,1]+[0]*(r-2)
   while n:
    if n&1:z=mul(z,t)
    t=mul(t,t);n//=2
   return z
  if all(powt((q-1)//l)!=[1]+[0]*(r-1) for l in primes(q-1)):return p
 raise AssertionError('no primitive polynomial')

class Field:
 def __init__(self,r):
  self.r=r;self.q=q=3**r;self.xs=xs=np.arange(q,dtype=np.int64);self.pw=pw=3**np.arange(r,dtype=np.int64)
  self.ds=ds=((xs[:,None]//pw[None,:])%3).astype(np.int8);self.p=p=primitive_poly(r)
  exp=np.empty(q-1,dtype=np.int64);v=1;lower=q//3
  nz=[(i,(-p[i])%3) for i in range(r) if p[i]]
  for i in range(q-1):
   exp[i]=v;c=v//lower;v=(v%lower)*3
   if c:
    for j,d in nz:
     u=(v//int(pw[j]))%3;v+=((u+c*d)%3-u)*int(pw[j])
  assert v==1 and len(set(exp.tolist()))==q-1
  self.exp=exp; self.log=log=np.full(q,-1,dtype=np.int64);log[exp]=np.arange(q-1)
  self.sq=self.pow(xs,2);self.cube=self.pow(xs,3);self.inv=self.pow(xs,q-2);self.neg=self.add(xs,xs)
  z=xs.copy();tr=ds.copy().astype(np.int16)
  for _ in range(r-1):z=self.cube[z];tr+=ds[z]
  assert np.all(tr[:,1:]%3==0)
  self.tr=tr[:,0]%3
  self.dual=dual=np.zeros(q,dtype=np.int64)
  for i,e in enumerate(pw):dual+=pw[i]*self.tr[self.mul(xs,e)]
  assert len(set(dual.tolist()))==q
  f=np.zeros(q,dtype=np.int64)
  for i,e in enumerate(pw):
   for j in range(2):
    y=np.arange(j*e,(j+1)*e,dtype=np.int64)
    cross=self.add(self.mul(self.sq[y],e),self.mul(y,self.sq[e]))
    f[y+e]=(f[y]+self.tr[e]+3*self.tr[cross])%9
  assert np.all(f%3==self.tr) and np.all(f[self.neg]==(-f)%9)
  # Adjust to a Frobenius-invariant refinement, possible by the canonical Witt lift.
  ss=np.ones(q,bool)
  for e in pw:
   delta=self.add(self.cube[e],self.neg[e]);ss&=((f[self.cube[e]]-f[e]+3*self.tr[self.mul(xs,delta)])%9==0)
  s=xs[ss][0];f=(f+3*self.tr[self.mul(xs,s)])%9
  assert np.all(f[self.cube]==f)
  self.f=f
  self.eta=np.ones(q,dtype=np.int64);self.eta[1:]=1-2*(log[1:]%2);self.eta[0]=0
 def add(self,a,b):return ((self.ds[a]+self.ds[b])%3)@self.pw
 def mul(self,a,b):return np.where((a==0)|(b==0),0,self.exp[(self.log[a]+self.log[b])%(self.q-1)])
 def pow(self,a,n):return np.where(a==0,0,self.exp[(self.log[a]*n)%(self.q-1)])

def rot(a):
 n=a.shape[-1]//2;u=a[...,:n];v=a[...,n:];return np.concatenate([-v,u-v],axis=-1)
def rot2(a):
 n=a.shape[-1]//2;u=a[...,:n];v=a[...,n:];return np.concatenate([v-u,-u],axis=-1)
def fft(arr,r):
 arr=arr.copy();q,d=arr.shape
 for i in range(r):
  step=3**i;b=arr.reshape(q//(3*step),3,step,d);a0=b[:,0,:,:].copy();a1=b[:,1,:,:].copy();a2=b[:,2,:,:].copy()
  b[:,0,:,:]=a0+a1+a2;b[:,1,:,:]=a0+rot(a1)+rot2(a2);b[:,2,:,:]=a0+rot2(a1)+rot(a2)
 return arr

def basis(exp):
 n=len(exp);a=np.zeros((n,6),dtype=np.int64);j=np.arange(n);m=exp<6;a[j[m],exp[m]]=1;m=~m;a[j[m],exp[m]-6]=-1;a[j[m],exp[m]-3]=-1;return a

def embed(G,ex,eta):
 a=np.zeros((len(G),6),dtype=np.int64);j=np.arange(len(G));p=ex//3;res=ex%3
 for k,R in enumerate([G,rot(G),rot2(G)]):
  m=p==k;a[j[m],res[m]]=R[m,0]*eta[m];a[j[m],res[m]+3]=R[m,1]*eta[m]
 return a

def run(r):
 start=time.time();F=Field(r);q=F.q;xs=F.xs;A=fft(basis(F.f),r)[F.dual];groups=defaultdict(list)
 for i,v in enumerate(A):groups[tuple(v)].append(i)
 print('r',r,'q',q,'p',F.p,'A_groups',len(groups),'setup_sec',round(time.time()-start,2),flush=True)
 # Frobenius-invariant refinement differs from canonical by a prime-field linear twist.
 t1=np.zeros(q,dtype=np.int64);t2=t1.copy();t3=t1.copy();x=xs.copy()
 for _ in range(r):
  t3=F.add(t3,F.mul(t2,x));t2=F.add(t2,F.mul(t1,x));t1=F.add(t1,x);x=F.cube[x]
 J=F.add(t3,F.tr[F.pow(xs,4)])
 assert all(len(set(F.tr[g]))==1 and len(set(F.tr[F.sq[g]]))==1 and len(set(J[g]))==1 for g in groups.values())
 good=np.zeros(q,bool);x=xs.copy();plus=F.add(xs,1);minus=F.add(xs,2)
 for j in range(1,r):x=F.cube[x];good|=(x==plus)|(x==minus)
 sign=(F.eta==F.eta[plus])&(F.eta==F.eta[minus]);assert np.all(sign[good]);rat=np.all(A[:,1:]==0,axis=1)
 if r%3==0:
  assert np.all(F.tr[rat]==0) and np.all(F.tr[F.sq[rat]]==(-(r//3))%3)
 print('Frob_good',sum(good),'sign_bound',sum(sign),'A_rat',sum(rat),'pair_rat_sign',sum(rat[F.neg]&sign),flush=True)
 # Exhaustively test outsiders passing the necessary sign filter.
 ex0=(-F.f)%9;ex1=(ex0+3*F.tr[F.inv])%9;eta_pair=np.ones(q,dtype=np.int64);eta_pair[0]=0
 candidates=[sign&~good,sign&~good,sign&~good];spec=[(ex0,eta_pair),(ex0,F.eta),(ex1,F.eta)]
 sorted_groups=sorted(groups.values(),key=lambda g:(len(g),g[0]));ng=0
 for gs in sorted_groups:
  I=np.zeros((q,2),dtype=np.int64);I[gs,0]=1;G=fft(I,r)[F.dual[F.neg]]
  ng+=1
  for j,(ex,eta) in enumerate(spec):
   if not np.any(candidates[j]):continue
   H=fft(embed(G,ex,eta),r);ix=xs[candidates[j]];v=H[F.dual[ix]]
   candidates[j][ix]=np.all(v[:,[1,2,4,5]]==0,axis=1)
  if ng<=5 or ng%20==0 or not any(np.any(c) for c in candidates):print('groups_checked',ng,'outsiders_remaining',[int(sum(c)) for c in candidates],'elapsed_sec',round(time.time()-start,2),flush=True)
  if not any(np.any(c) for c in candidates):break
 assert not any(np.any(c) for c in candidates), 'unexpected valid outsider (investigate)'
 assert np.all(rat[F.neg[good]])
 for j,c in enumerate(candidates):print('result',j,'valid_count',int(sum(good)+sum(c)),'unexpected_good',xs[c][:100].tolist(),flush=True)
 print('DONE',r,round(time.time()-start,2),flush=True)

if __name__=='__main__':
 for r in map(int,sys.argv[1:] or [1,2,3,4,5,6,9,12]):run(r)
