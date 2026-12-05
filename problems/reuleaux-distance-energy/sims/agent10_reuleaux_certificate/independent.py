"""Independent interval certificate for Reuleaux distance-energy Q1/Q3.
Exact rational polynomial and integration weights; proposal solve untrusted.
IEEE round-to-nearest + directed nextafter intervals for basic arithmetic.
"""
import os
os.environ.setdefault('OPENBLAS_NUM_THREADS','2')
import numpy as np
from scipy.linalg import lu_factor,lu_solve
from fractions import Fraction as F
from functools import lru_cache
from time import monotonic
import sys
from pathlib import Path
from tempfile import gettempdir
CACHE=Path(os.environ.get("REULEAUX_CACHE",str(Path(gettempdir())/"reuleaux10")))
CACHE.mkdir(parents=True,exist_ok=True)
assert np.finfo(np.float64).nmant==52 and np.finfo(np.longdouble).nmant>=63

def pm(a,b):
 c=[F(0)]*(len(a)+len(b)-1)
 for i,u in enumerate(a):
  for j,v in enumerate(b): c[i+j]+=u*v
 return c

def integ(p): return sum((2*x/F(i+1) for i,x in enumerate(p) if i%2==0),F(0))
def pe(p,x):
 a=F(0)
 for v in reversed(p): a=a*x+v
 return a

def exact(x): return F(*np.asarray(x).reshape(-1)[0].as_integer_ratio())

class IA:
 def __init__(self, dtype):
  self.D=dtype; self.inf=dtype(np.inf)
 def dn(self,x): return np.nextafter(x,-self.inf)
 def up(self,x): return np.nextafter(x,self.inf)
 def pt(self,x):
  a=np.asarray(x,dtype=self.D); return a,a
 def rat(self,q):
  q=F(q); D=self.D
  if D==np.float64: v=D(float(q))
  else: v=D(str(q.numerator))/D(str(q.denominator))
  assert np.isfinite(v)
  l=v;u=v
  while exact(l)>q: l=self.dn(l)
  while exact(u)<q: u=self.up(u)
  return l,u
 def rats(self,a):
  shape=np.shape(a); flat=np.asarray(a,dtype=object).flatten()
  q=np.asarray([self.rat(v) for v in flat],dtype=self.D)
  return q[:,0].reshape(shape),q[:,1].reshape(shape)
 def add(self,a,b): return self.dn(a[0]+b[0]),self.up(a[1]+b[1])
 def sub(self,a,b): return self.dn(a[0]-b[1]),self.up(a[1]-b[0])
 def clamp(self,a): return np.maximum(a[0],0),np.maximum(a[1],0)
 def mul(self,a,b):
  p,q,r,s=a[0]*b[0],a[0]*b[1],a[1]*b[0],a[1]*b[1]
  return self.dn(np.minimum(np.minimum(p,q),np.minimum(r,s))),self.up(np.maximum(np.maximum(p,q),np.maximum(r,s)))
 def posmul(self,a,b):
  assert np.all(a[0]>=0) and np.all(b[0]>=0)
  return self.clamp((self.dn(a[0]*b[0]),self.up(a[1]*b[1])))
 def div(self,a,b):
  assert np.all(b[0]>0)
  return self.mul(a,(self.dn(1/b[1]),self.up(1/b[0])))
 def posdiv(self,a,b):
  assert np.all(a[0]>=0) and np.all(b[0]>0)
  return self.clamp((self.dn(a[0]/b[1]),self.up(a[1]/b[0])))
 def sqrt(self,a):
  assert np.all(a[0]>=0)
  l=np.maximum(0,self.dn(np.sqrt(a[0]))); u=np.where(a[1]==0,0,self.up(np.sqrt(a[1])))
  while np.any((l>0)&(self.up(l*l)>a[0])):
   l=np.where((l>0)&(self.up(l*l)>a[0]),np.maximum(0,self.dn(l)),l)
  while np.any((a[1]>0)&(self.dn(u*u)<a[1])): u=np.where((a[1]>0)&(self.dn(u*u)<a[1]),self.up(u),u)
  return l,u
 def pow3half(self,a): return self.posmul(a,self.sqrt(a))
 def sum(self,a,axis=-1):
  l,u=(np.moveaxis(z,axis,-1) for z in a)
  while l.shape[-1]>1:
   m=l.shape[-1]//2; L=self.dn(l[...,:2*m:2]+l[...,1:2*m:2]); U=self.up(u[...,:2*m:2]+u[...,1:2*m:2])
   if l.shape[-1]%2: L=np.concatenate((L,l[...,-1:]),axis=-1);U=np.concatenate((U,u[...,-1:]),axis=-1)
   l,u=L,U
  return l[...,0],u[...,0]
 def widen(self,a,e):
  e=self.rat(e)[1];return self.dn(a[0]-e),self.up(a[1]+e)
 def absmax(self,a): return np.maximum(abs(a[0]),abs(a[1]))

LD=IA(np.longdouble); DB=IA(np.float64)

def poly_horner_interval(p,x,A):
 out=A.pt(np.zeros_like(x[0]))
 for q in reversed(p):out=A.add(A.mul(out,x),A.rat(q))
 return out

@lru_cache(None)
def basis(n):
 # Rationalized Gauss-Legendre nodes; no assumption on numerical proposal accuracy.
 nodes0,w0=np.polynomial.legendre.leggauss(n)
 nodes=[F(round(float(x)*2**48),2**48) for x in nodes0]
 assert len(set(nodes))==n and min(nodes)>-1 and max(nodes)<1
 P=[F(1)]
 for z in nodes:P=pm(P,[-z,F(1)])
 p0=[F(1)];p1=[F(0),F(1)]
 for k in range(1,n):
  q=[F(0)]+[v*F(2*k+1,k+1) for v in p1]
  for i,v in enumerate(p0):q[i]-=v*F(k,k+1)
  p0,p1=p1,q
 lead=p1[-1]
 # |Legendre|<=1 on [-1,1]. Allow factor 16 instead of Chebyshev's 4.
 assert 1/lead+sum(abs(x-y/lead) for x,y in zip(P,p1))<=F(16,2**n)
 L=[]
 for i,z in enumerate(nodes):
  q=[F(1)]
  for j,w in enumerate(nodes):
   if i!=j:q=pm(q,[-w,F(1)])
  d=pe(q,z);L.append([v/d for v in q])
 # Certified Lebesgue constant on a grid; Markov bound fills the intervals.
 grid=LD.pt(np.arange(-8192,8193,dtype=np.longdouble)/8192)
 vals=[poly_horner_interval(p,grid,LD) for p in L]
 leb=LD.sum((np.stack([LD.absmax(v) for v in vals]),)*2,axis=0)[1]
 assert exact(np.max(leb))<12*(1-F((n-1)**2,8192)),(n,np.max(leb))
 G=[[integ(pm(p,q)) for q in L] for p in L]
 W=[integ(p) for p in L]
 print('basis',n,'Lebesgue grid upper',np.max(leb),'monic leading reciprocal',float(1/lead),flush=True)
 return nodes,L,G,W,vals

class Kernel:
 def __init__(self,A):
  self.A=A;self.r=A.sqrt(A.pt(3));self.H=A.sub(A.pt(2),self.r)
 def refl(self,p):
  A=self.A;return A.posdiv(A.clamp(A.sub(A.pt(1),A.posmul(self.r,p))),A.add(self.r,p))
 def jac(self,p):
  A=self.A;v=A.add(self.r,p);return A.posdiv(A.pt(4),A.posmul(v,v))
 def observation(self,p):
  A=self.A;p2=A.posmul(p,p);return p,p2,A.pow3half(A.add(A.pt(1),p2))
 def source(self,q):
  A=self.A;q2=A.posmul(q,q);v=A.clamp(A.sub(A.pt(1),A.posmul(self.r,q)))
  Bc=A.add(v,q2);D=A.posmul(q,v);e=A.clamp(A.sub(self.r,q))
  a=A.posdiv(A.posmul(q2,A.posmul(e,e)),A.posmul(A.pt(8),A.pow3half(A.add(A.pt(1),q2))))
  return Bc,D,q2,a
 def J(self,P,Q):
  A=self.A;p,p2,n=P;a,d,q2,v=Q
  B=A.add(A.add(A.posmul(p2,a),A.posmul(p,d)),q2)
  return A.posdiv(A.posmul(n,v),A.pow3half(B))
 def matrix(self,x,y):
  A=self.A
  def col(v):return tuple(z[:,None] for z in v)
  def row(v):return tuple(z[None,:] for z in v)
  p=A.posmul(self.H,col(x));q=A.posmul(self.H,row(y))
  P=self.observation(p);Pr=self.observation(self.refl(p));Q=self.source(q);Qr=self.source(self.refl(q));j=self.jac(q)
  return A.posmul(self.H,A.add(A.add(self.J(P,Q),self.J(Pr,Q)),A.posmul(j,A.add(self.J(P,Qr),self.J(Pr,Qr)))))

def num_kernel(x,y,dtype=np.float64):
 r=np.sqrt(dtype(3));H=2-r;p=H*np.asarray(x,dtype=dtype)[:,None];q=H*np.asarray(y,dtype=dtype)[None,:]
 def refl(a):return (1-r*a)/(r+a)
 def J(a,b):
  B=a*a*(1-r*b+b*b)+a*b*(1-r*b)+b*b
  return b*b*(r-b)**2*(1+a*a)**dtype(1.5)/(8*(1+b*b)**dtype(1.5)*B**dtype(1.5))
 return H*(J(p,q)+J(refl(p),q)+4/(r+q)**2*(J(p,refl(q))+J(refl(p),refl(q))))

class Solver:
 def __init__(self,n,delta,A):
  self.n=n;self.d=F(delta);self.A=A;self.K=Kernel(A)
  self.nodes,self.L,self.G,self.W,self.grid=basis(n)
  e=[self.d]
  while e[-1]<1:e.append(min(F(1),F(5,4)*e[-1]))
  self.e=e;self.mid=[(a+b)/2 for a,b in zip(e[:-1],e[1:])];self.rad=[(b-a)/2 for a,b in zip(e[:-1],e[1:])]
  self.x=[m+r*z for m,r in zip(self.mid,self.rad) for z in self.nodes]
  self.xi=A.rats(self.x);self.xf=np.asarray([float(x) for x in self.x]);self.Gf=np.asarray(self.G,dtype=float);self.rf=np.asarray(self.rad,dtype=float)
  self.C=len(self.mid);self.N=len(self.x);self.sq=np.sqrt(self.xf)
  self.radI=A.rats(self.rad);self.GI=A.rats(self.G)
  print('solver',n,delta,self.C,self.N,flush=True)
 def proposal_matrix(self):
  M=np.empty((self.N,self.N),dtype=float)
  for i in range(0,self.N,64):
   j=min(self.N,i+64); v=num_kernel(self.xf[i:j],self.xf).reshape(-1,self.C,self.n)
   M[i:j]=(v@self.Gf*self.rf[None,:,None]).reshape(j-i,self.N)
  return M
 def proposal(self):
  t=monotonic();M=self.proposal_matrix();print('matrix built',monotonic()-t,flush=True)
  if self.N<=2000:
   self.M=M;M=M.copy();M.flat[::self.N+1]+=1;self.lu=lu_factor(M)
   h=lu_solve(self.lu,np.ones(self.N)).astype(self.A.D)
   if self.A.D==np.longdouble:
    gf=(self.GI[0]+self.GI[1])/2;rf=(self.radI[0]+self.radI[1])/2;xf=(self.xi[0]+self.xi[1])/2
    for _ in range(3):
     w=(h.reshape(self.C,self.n)@gf)*rf[:,None];res=np.empty(self.N,dtype=np.longdouble)
     for i in range(0,self.N,64):
      j=min(self.N,i+64);res[i:j]=1-h[i:j]-num_kernel(xf[i:j],xf,np.longdouble)@w.flatten()
     h+=lu_solve(self.lu,res.astype(float)).astype(np.longdouble)
   return h
  h=np.ones(self.N)
  for k in range(300):
   g=1-M@h;er=np.max(abs(g-h)*self.sq);ue=np.max(abs(g-h));h=g
   if k%20==0:print('iterate',k,er,ue,flush=True)
   if ue<1e-13:break
  del M
  return h.astype(self.A.D)
 def weights(self,h):
  A=self.A;zz=h.reshape(self.C,self.n);v=A.mul(A.pt(zz[:,None,:]),(self.GI[0][None,:,:],self.GI[1][None,:,:]));v=A.sum(v);v=A.mul(v,(self.radI[0][:,None],self.radI[1][:,None]));return tuple(z.flatten() for z in v)
 def apply(self,x,w):
  A=self.A;return A.sum(A.mul(self.K.matrix(x,self.xi),tuple(v[None,:] for v in w)))
 def verify(self,h):
  A=self.A;n=self.n;assert np.all(np.isfinite(h))
  zz=h.reshape(self.C,n);base=zz[:,0];di=A.sub(A.pt(zz),A.pt(base[:,None]));dm=np.max(A.absmax(di),axis=1)
  sup=A.up(abs(base)+A.up(12*dm));print('candidate sup',np.max(sup),flush=True);assert np.max(sup)<2
  w=self.weights(h);mr=A.D(0);t=monotonic()
  for i in range(0,self.N,64):
   j=min(self.N,i+64);x=tuple(v[i:j] for v in self.xi);res=A.sub(A.add(A.pt(h[i:j]),self.apply(x,w)),A.pt(1));v=A.posmul((A.absmax(res),)*2,A.sqrt(x));mr=max(mr,np.max(v[1]))
   if i%1024==0: print('residual block',i,'max',mr,'sec',monotonic()-t,flush=True)
  # Cauchy interpolation with monic node product <=16/2^n:
  # R/(R-r)<=9/7<2, r/(R-r)<=2/7, hence <=32 A/7^n.
  b=exact(mr)+F(8,5)*F(131072,7**n)
  res=F(6,5)*(12*b+F(32*201,7**n))
  if self.d<F(1,10**20):
   assert self.d<=F(1,10**32) and self.d>=F(1,10**40)
   # log(1/d)<100, sqrt(d)<=10^-16. Tail weighted residual <=6.23e-14.
   res=max(res,F(623,10**18) if self.d<=F(1,10**36) else F(623,10**16))
  err=F(8,3)*res
  print('verified weighted error',float(err),'node bound',mr,'elapsed',monotonic()-t,flush=True)
  return err,w,sup
 def positivity(self,h,err):
  assert self.d>F(1,37**2)
  A=LD;zz=h.reshape(self.C,self.n).astype(np.longdouble);base=zz[:,0];di=A.sub(A.pt(zz),A.pt(base[:,None]));dm=np.max(A.absmax(di),axis=1)
  G=tuple(np.stack([v[k] for v in self.grid]) for k in (0,1));mins=[]
  for i in range(self.C):
   a=A.sum(A.mul(tuple(v[i,:,None] for v in di),G),axis=0);a=A.add(A.pt(base[i]),a)
   variation=A.up(A.up(A.up(12*dm[i])*(self.n-1)**2)/8192)
   mins.append(A.dn(np.min(a[0])-variation))
  lower=exact(min(mins))-37*err
  print('continuum h lower',float(lower),flush=True);return lower

if __name__=='__main__':
 kind=sys.argv[1] if len(sys.argv)>1 else 'free'
 n=int(sys.argv[2]) if len(sys.argv)>2 else (32 if kind=='free' else 28)
 d=F(sys.argv[3]) if len(sys.argv)>3 else (F('0.0007708517254161') if kind=='free' else F(1,10**36))
 A=LD if kind=='free' else DB
 s=Solver(n,d,A);h=s.proposal();er,w,sup=s.verify(h)
 if kind=='free': assert s.positivity(h,er)>0
 np.savez(CACHE/(kind+'_'+str(n)+'_'+str(float(d))+'.npz'),h=h,err_num=str(er.numerator),err_den=str(er.denominator))
 print('DONE',kind,n,d,float(er),flush=True)
