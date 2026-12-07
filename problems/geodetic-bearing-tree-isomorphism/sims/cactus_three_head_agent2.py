"""Finite exact convex certificate for the odd-cactus entropy upper bound.
SciPy finds mixture witnesses; ONLY integer inequalities accept witnesses.
"""
from functools import lru_cache
from itertools import combinations_with_replacement
from math import comb,isqrt
import numpy as np
from scipy.optimize import linprog
import json,sys,time
S=10**14
L=()
def P(t,s):return tuple(sorted((t,s)))
def U(t):return (t,)
@lru_cache(None)
def size(t):return 1+sum(map(size,t))
@lru_cache(None)
def trees(n):
 if n==1:return (L,)
 out={U(t) for t in trees(n-1)}
 for i in range(1,(n-1)//2+1):
  for t in trees(i):
   for s in trees(n-1-i):out.add(P(t,s))
 return tuple(sorted(out))
@lru_cache(None)
def ab(t):
 if not t:return 1,(1,)
 if len(t)==1:
  a,b=ab(t[0]);return a,(a,)+b
 s,t=t;a,b=ab(s);c,e=ab(t);m=max(len(b),len(e));b=b+(0,)*(m-len(b));e=e+(0,)*(m-len(e))
 if s==t:return comb(a+1,2)+sum(comb(z+1,2) for z in b),(0,)+tuple(a*z for z in b)
 return a*c+sum(z*y for z,y in zip(b,e)),(0,)+tuple(c*z+a*y for z,y in zip(b,e))
def up(a,b):return (a+b-1)//b
def root(a):r=isqrt(a);return r+(r*r<a)
def dot(x,y):return sum(a*b for a,b in zip(x,y))
class Check:
 def __init__(self,data):
  self.p,self.q=data['lambda'];self.K=data['K'];self.H=data['H'];self.V=tuple(tuple(tuple(v) for v in x) for x in data['V']);self.S=data['scale'];self.n=0;self.mixn=0;self.cache=set();self.witness={};self.fail=[]
  self.E=sorted({t for n in range(1,8) for t in trees(n)},key=lambda t:(size(t),t))
  assert len(self.E)==47
  for children in data['extra']:
   assert all(0<=i<len(self.E) for i in children) and len(children) in (1,2)
   t=tuple(sorted(self.E[i] for i in children));assert t not in self.E;self.E.append(t)
  self.eset=set(self.E)
  assert len(self.V)==self.H+1
  self.npV=tuple(np.array(v,dtype=float)/self.S for v in self.V)
  for h,vs in enumerate(self.V):
   assert vs
   for v in vs:
    assert len(v)==self.K+2 and all(isinstance(z,int) and z>=0 for z in v) and v[0]<=self.S and not any(v[1:min(h,self.K+1)])
 def state(self,t):return min(self.H,next(i for i,z in enumerate(ab(t)[1]) if z))
 @lru_cache(None)
 def normal(self,t):
  a,b=ab(t);m=size(t)+1;D=self.p**m;N=self.S*self.q**m;b=b+(0,)*max(0,self.K+2-len(b));return up(a*N,D),tuple(up(i*N,D) for i in b)
 def exact(self,t):
  a,b=ab(t);m=size(t)+1;D=self.p**m;N=self.S*self.q**m;b=b+(0,)*max(0,self.K+2-len(b));return (up(a*N,D),*(up(i*N,D) for i in b[1:self.K+1]),up(root(sum(i*i for i in b[self.K+1:])*N*N),D))
 def unary(self,h,v):
  a,*f,x=v;return tuple(up(z*self.q,self.p) for z in (a,a*(h==0),*f[:-1],root(f[-1]**2+x*x)))
 def leaf(self,h,v):
  a,*f,x=v;A=(1+(h==0))*a;return tuple(up(z*self.q**2,self.p**2) for z in (A,A,*f[:-1],root(f[-1]**2+x*x)))
 def pair(self,h,j,v,w):
  a,*f,x=v;c,*g,y=w;ac=a*c;R=((1+(h==0)*(j==0))*ac+dot(f,g)+x*y,((h==0)+(j==0))*ac,*(c*u+a*z for u,z in zip(f[:-1],g[:-1])),root((c*f[-1]+a*g[-1])**2+(c*x+a*y)**2));return tuple(up(z,self.S) for z in R)
 def mixed(self,h,v,t):
  a,*f,x=v;c,e=self.normal(t);g=e[1:self.K+1];j=self.state(t);F2=sum(z*z for z in e[self.K+1:]);D=root(sum(z*z for z in e[max(self.K+1,h):]));ac=a*c
  R=((1+(h==0)*(j==0))*ac+dot(f,g)+D*x,((h==0)+(j==0))*ac,*(c*u+a*z for u,z in zip(f[:-1],g[:-1])),root((c*f[-1]+a*g[-1])**2+c*c*x*x+F2*a*a+2*c*a*D*x));return tuple(up(z,self.S) for z in R)
 def member(self,h,w,tag):
  self.n+=1;assert len(w)==self.K+2 and not any(w[1:min(h,self.K+1)]),(h,w,tag)
  if (h,w) in self.cache:return
  self.cache.add((h,w));vs=self.V[h];D=10**12
  if any(all(x>=y for x,y in zip(v,w)) for v in vs):return
  # Maximize uniform relative slack using floating point to FIND a witness.
  # Correctness is completely independent of numerical LP accuracy.
  W=np.array(w,dtype=float)/self.S;V=self.npV[h];active=W>0;A=(V[:,active]/W[active]).T
  # Avoid huge coefficient ratios by using absolute slack on each scaled row.
  # For minuscule target entries use a conservative constant scale.
  W=np.array(w,dtype=float)/self.S;active=W>0;den=np.maximum(W[active],1e-5);A=V[:,active].T/den[:,None];b=W[active]/den
  m=len(vs);C=np.zeros(m+1);C[-1]=-1;Aub=np.c_[-A,b];eq=np.r_[np.ones(m),0.][None,:]
  res=linprog(C,A_ub=Aub,b_ub=-b,A_eq=eq,b_eq=[1.],bounds=[(0,None)]*m+[(0,1)],method='highs',options={'primal_feasibility_tolerance':1e-10,'dual_feasibility_tolerance':1e-10})
  if not res.success:raise AssertionError(('no witness',h,w,tag,res.message))
  weights=[max(0,int(np.floor(z*D))) for z in res.x[:-1]]
  # Reserve unused mass at the origin.
  if sum(weights)>D:
   i=max(range(m),key=lambda j:weights[j]);weights[i]-=sum(weights)-D
  if not (all(z>=0 for z in weights) and sum(weights)<=D and all(sum(weights[i]*vs[i][k] for i in range(m))>=D*w[k] for k in range(len(w)))):
   print('FAIL',h,w,tag,'slack',res.x[-1], 'errors',[sum(weights[i]*vs[i][k] for i in range(m))-D*w[k] for k in range(len(w))],flush=True);raise AssertionError('rational witness invalid')
  self.mixn+=1;self.witness[(h,w)]=tuple((i,z) for i,z in enumerate(weights) if z)
 def run(self):
  for t in self.E:assert self.normal(t)[0]<=self.S
  for t in [U(t) for t in self.E]+[P(t,s) for t,s in combinations_with_replacement(self.E,2)]:
   if t not in self.eset:self.member(self.state(t),self.exact(t),('exact',size(t)))
  print('exception outputs',self.n,'LP',self.mixn,flush=True)
  for h,vs in enumerate(self.V):
   for v in vs:
    self.member(0,self.unary(h,v),('unary',h,v));self.member(1,self.leaf(h,v),('leaf',h,v))
    for t in self.E[1:]:self.member(min(self.H,1+min(h,self.state(t))),self.mixed(h,v,t),('mixed',h,v,size(t)))
    for j in range(h+1):
     for w in self.V[j]:self.member(min(self.H,1+j),self.pair(h,j,v,w),('pair',h,j,v,w))
   print('state',h,'tests',self.n,'LP',self.mixn,flush=True)
  print('PASS',self.n,'compositions',self.mixn,'exact nontrivial mixtures',len(self.E),'exceptions',sum(map(len,self.V)),'generators',flush=True)
if __name__=='__main__':
 data=json.load(open(sys.argv[1]));C=Check(data);C.run()
 if len(sys.argv)>2:
  import gzip
  with gzip.open(sys.argv[2],'wt') as f:json.dump([[h,list(w),list(p)] for (h,w),p in C.witness.items()],f,separators=(',',':'))
