"""Exact finite-support a-gap source and resolvent minorant cuts."""
from fractions import Fraction as F
from itertools import product,combinations
from functools import lru_cache
from math import prod
import numpy as np
from scipy.optimize import minimize
@lru_cache(None)
def info(w):
 p=w.split('b');assert len(p)>=2 and all(set(t)<={'a'} for t in p)
 return len(p[0]),tuple(map(len,p[1:-1])),len(p[-1])
def mat_exact(words,q,d=6):
 K=[[q[i+j] for j in range(d)] for i in range(d)]
 M=[[F(0) for _ in range(d)] for _ in range(d)]
 for w in words:
  l,g,r=info(w);gam=prod(q[k] for k in g)
  for i in range(d):M[i][r]+=K[i][l]*gam
 return M,K
def inverse(M):
 n=len(M);A=[[F(M[i][j]) for j in range(n)]+[F(i==j) for j in range(n)] for i in range(n)]
 for j in range(n):
  k=next((k for k in range(j,n) if A[k][j]),None)
  if k is None:return None
  A[j],A[k]=A[k],A[j];v=A[j][j];A[j]=[x/v for x in A[j]]
  for k in range(n):
   if k==j:continue
   v=A[k][j]
   if v:A[k]=[x-v*y for x,y in zip(A[k],A[j])]
 return [r[n:] for r in A]
def mul(A,B):return [[sum(x*y for x,y in zip(r,c)) for c in zip(*B)] for r in A]
def resolvent(base,q,d=6):
 assert len(q)==2*d-1 and all(v>=0 for v in q) and sum(q)<=1
 B,K=mat_exact(base,q,d);I=[[F(i==j)-B[i][j] for j in range(d)] for i in range(d)];R=inverse(I)
 if R is None or any(v<0 for r in R for v in r):return None
 assert mul(I,R)==[[F(i==j) for j in range(d)] for i in range(d)]
 return mul(R,K)
def exact_minorant_row(base,V,q,u,scale=10**9,d=6):
 q=tuple(map(F,q));u=tuple(map(F,u));assert all(v>=0 for v in u) and any(u)
 A=resolvent(base,q,d)
 if A is None:return None
 v=[min(A[i][j]/u[i] for i in range(d) if u[i]) for j in range(d)]
 assert all(u[i]*v[j]<=A[i][j] for i,j in product(range(d),repeat=2))
 return [int(scale*prod(q[k] for k in info(w)[1])*u[info(w)[2]]*v[info(w)[0]]) for w in V],scale
class Proposer:
 def __init__(self,base,V,x,d=6):
  self.base=base;self.V=V;self.x=np.array(x);self.d=d;self.W=base+V;self.z=np.r_[np.ones(len(base)),self.x]
  self.l=np.array([info(w)[0] for w in self.W]);self.r=np.array([info(w)[2] for w in self.W]);self.g=np.array([[(info(w)[1].count(k)) for k in range(2*d-1)] for w in self.W],dtype=int)
  self.l2=self.l[len(base):];self.r2=self.r[len(base):]
  self.idx=np.add.outer(np.arange(d),np.arange(d));self.eye=np.eye(d)
  self.masks=np.array([[bool(mask>>i&1) for i in range(d)] for mask in range(1,1<<d)],dtype=bool)
 def mat(self,q):
  K=q[self.idx];gam=np.prod(q**self.g,axis=1)*self.z
  TB=np.zeros((self.d,self.d));TX=TB.copy();n=len(self.base)
  np.add.at(TB,(self.l[:n],self.r[:n]),gam[:n]);np.add.at(TX,(self.l[n:],self.r[n:]),gam[n:]);return K,TB,TX
 def rho(self,q):
  K,TB,TX=self.mat(q);return max(abs(np.linalg.eigvals(K@(TB+TX))))
 def bank(self,rng,nrand=15):
  k=2*self.d-1;ans=[]
  for p in np.linspace(.2,.9,8):ans.append((1-p)*p**np.arange(k))
  for i,j in combinations(range(k),2):
   for e in (.2,.5,.8):
    q=np.zeros(k);q[i]=e*.999;q[j]=(1-e)*.999;ans.append(q)
  for i in range(k):
   q=np.zeros(k);q[i]=.999;ans.append(q)
  for _ in range(nrand):ans.append(rng.dirichlet(np.ones(k)*.4)*.999)
  return ans
