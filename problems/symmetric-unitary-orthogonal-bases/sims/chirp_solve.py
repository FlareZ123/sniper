"""Non-certifying numerical center search. Proof uses verify_chirp.py."""
import numpy as np
import scipy.linalg as sl
from scipy.optimize import least_squares
import sys,time
class System:
 def __init__(self,n):
  self.n=n;self.h=(n-1)//2;self.m=self.h+1;h=self.h;m=self.m
  ds=np.arange(m);i=np.arange(m);w=np.ones(m);w[1:]=2
  self.T=np.cos(2*np.pi*np.outer(ds,ds)/n)*w/n
  self.C=np.exp(2j*np.pi*((np.outer(i,ds*ds)*m)%n)/n)*np.sqrt(w)
  self.I,self.J=np.triu_indices(m,1);self.N=m*h
  self.colsI=self.I[:,None]*h+np.arange(h);self.colsJ=self.J[:,None]*h+np.arange(h)
  self.rr=np.arange(len(self.I))[:,None]
 def eval(self,x,jac=False):
  h=self.h;m=self.m
  mu=np.ones((m,m),complex);mu[:,1:]=np.exp(1j*x.reshape(m,h))
  R=(mu@self.T.T)*self.C
  E=R@R.conj().T
  z=E[self.I,self.J];f=np.concatenate((z.real,z.imag))
  if not jac:return f
  deriv=(1j*mu[:,1:,None])*(self.T[:,1:].T[None,:,:])*(self.C[:,None,:])
  Z=deriv@R.conj().T
  di=Z[self.I,:,self.J];dj=Z[self.J,:,self.I].conj()
  A=np.zeros((self.N,self.N));rr=self.rr;L=len(self.I)
  A[rr,self.colsI]=di.real;A[rr,self.colsJ]=dj.real
  A[rr+L,self.colsI]=di.imag;A[rr+L,self.colsJ]=dj.imag
  return f,A
 def solve(self,seed,steps=400):
  rng=np.random.default_rng(seed);x=rng.uniform(-np.pi,np.pi,self.N);t=time.monotonic()
  # Newton with line-search on L2 norm; fall back to damped Gauss-Newton when needed
  for it in range(steps):
   f,A=self.eval(x,True);err=np.linalg.norm(f);mx=np.max(np.abs(f))
   if it%20==0 or mx<1e-10:print(self.n,seed,it,'residual',err,mx,'sec',time.monotonic()-t,flush=True)
   if mx<2e-14:return (x+np.pi)%(2*np.pi)-np.pi
   dx=sl.solve(A,-f,assume_a='gen',check_finite=False)
   a=1.;ok=False
   for ls in range(22):
    xx=x+a*dx;ee=np.linalg.norm(self.eval(xx))
    if ee<err*(1-1e-4*a):x=xx;ok=True;break
    a*=.5
   if not ok or a<1e-5:
    # damped normal-equation step (small matrix, positive-definite)
    G=A.T@A;b=-A.T@f
    for lam in (1e-5,1e-4,.001,.01,.1,1.):
     dx=sl.solve(G+lam*np.eye(self.N),b,assume_a='pos',check_finite=False)
     a=1.
     for ls in range(12):
      xx=x+a*dx
      if np.linalg.norm(self.eval(xx))<err:x=xx;ok=True;break
      a*=.5
     else:continue
     break
    else:return None
   x=(x+np.pi)%(2*np.pi)-np.pi
  return None
if __name__=='__main__':
 n=int(sys.argv[1]);seed=int(sys.argv[2]) if len(sys.argv)>2 else 1
 S=System(n)
 for sd in range(seed,seed+20):
  x=S.solve(sd)
  if x is not None:
   f,A=S.eval(x,True);B=sl.inv(A,check_finite=False)
   print('SOLVED',n,sd,'res',np.max(abs(f)),'beta',np.max(np.sum(abs(B),axis=1)),'maxB',np.max(abs(B)),flush=True)
   np.save(f'chirp{n}.npy',x);break
