"""Numerical adversarial Sobolev-graph oracle (heuristic only).
Outputs rational, exact-energy-checked PL witnesses for the rigorous tree.
"""
from fractions import Fraction as F
from itertools import combinations
from graph_pool import safe,energy

class WitnessOracle:
 def __init__(self,M=24):
  import numpy as np
  from scipy.linalg import null_space
  self.M=M;self.x=np.arange(M+1)/M;self.B=null_space(np.ones((1,M)))
  self.F=np.vstack([np.zeros((1,M-1)),np.cumsum(self.B,axis=0)/np.sqrt(M)])
  self.F[-1]=0
  I=np.arange(M+1);self.i,self.j,self.k=map(np.array,zip(*combinations(I,3)));self.a=(self.k-self.j)/(self.k-self.i);self.b=1-self.a
  self.V=[]
  for rev in (False,True):
   for s in (1,-1):
    V=self.F[::-1] if rev else self.F;V=s*V;D=V[self.j]-self.a[:,None]*V[self.i]-self.b[:,None]*V[self.k]
    self.V.append(np.vstack([D,-D]))
  self.V=np.array(self.V)
 def search(self,points,seeds=(),rounds=8,random=3):
  import numpy as np
  from scipy.spatial import ConvexHull
  from scipy.optimize import minimize
  h=ConvexHull(points);vv=points[h.vertices];a=int(np.argmin(vv[:,0]));b=int(np.argmax(vv[:,0]));v=np.roll(vv,-a,axis=0);bb=(b-a)%len(v);L=v[:bb+1];U=np.concatenate([v[bb:],v[:1]])[::-1]
  left=vv[:,0].min();right=vv[:,0].max();S=np.linspace(left,right-1,max(1,int((right-left-1)*96)+1));Y=self.x+S[:,None]
  # Correct interpolation at vertical hull edges by choosing respective extreme.
  def interp(chain,upper):
   x=[];y=[]
   for a,b in chain:
    if x and abs(a-x[-1])<1e-12:y[-1]=max(y[-1],b) if upper else min(y[-1],b)
    else:x.append(a);y.append(b)
   return np.interp(Y,x,y)
  UU=interp(U,True);LL=interp(L,False);H=UU[:,self.j]-self.a*LL[:,self.i]-self.b*LL[:,self.k];K=self.a*UU[:,self.i]+self.b*UU[:,self.k]-LL[:,self.j];T=np.concatenate([H,K],axis=1)
  n=self.M-1;opts=len(S)*4
  def evaluate(z,active=False):
   v=np.einsum('otd,d->ot',self.V,z);delta=v[:,None,:]-T[None,:,:];ii=delta.argmax(axis=2);best=float(delta.max(axis=2).min())
   if not active:return best
   A=self.V[np.arange(4)[:,None],ii].reshape(opts,n);b=np.broadcast_to(T,(4,*T.shape))[np.arange(4)[:,None],np.arange(len(S))[None,:],ii].reshape(opts)
   return best,A,b
  Z=[]
  for g in seeds:
   f=np.interp(self.x,[float(x) for x,y in g],[float(y) for x,y in g]);z=self.B.T@(np.diff(f)*np.sqrt(self.M));norm=np.linalg.norm(z)
   if norm>0:Z.append(z/norm)
  rng=np.random.default_rng(81531)
  # Bridge-like starts rather than high-frequency random starts.
  for _ in range(random):
   t=rng.integers(0,len(self.V[0]));s=rng.integers(0,len(self.V[0]));z=self.V[0,t]+self.V[0,s];norm=np.linalg.norm(z)
   if norm:Z.append(z/norm)
  best=-np.inf;bestz=None
  for z in Z:
   for it in range(rounds):
    m,A,b=evaluate(z,True)
    if m>best:best=m;bestz=z.copy()
    mat=np.column_stack([A,-np.ones(opts)])
    R=minimize(lambda x:-x[-1],np.r_[z,m-1e-8],jac=lambda x:np.r_[np.zeros(n),-1.],constraints=[{'type':'ineq','fun':lambda x:mat@x-b,'jac':lambda x:mat},{'type':'ineq','fun':lambda x:1-x[:-1]@x[:-1],'jac':lambda x:np.r_[-2*x[:-1],0.]}],method='SLSQP',options={'maxiter':80,'ftol':1e-10})
    z1=R.x[:-1];norm=np.linalg.norm(z1)
    if norm>1:z1=z1/norm
    m1=evaluate(z1)
    if m1>best:best=m1;bestz=z1.copy()
    if m1<=m+1e-7:break
    z=z1
  if bestz is None:return None,-np.inf
  f=self.F@bestz
  # Simplify exact interpolant at near-collinear sampled vertices. Energy of
  # interpolation across omitted knots can only decrease before rounding.
  def simplify(a,b):
   if b<=a+1:return [a,b]
   ii=np.arange(a+1,b);v=np.abs(f[ii]-(f[a]+(f[b]-f[a])*(ii-a)/(b-a)));q=int(np.argmax(v));j=int(ii[q])
   if v[q]<1e-5:return [a,b]
   return simplify(a,j)[:-1]+simplify(j,b)
  knots=simplify(0,self.M);g=safe([(F(i,self.M),F(round(float(f[i])*100000),100000)) for i in knots]);assert g[0]==(0,0) and g[-1]==(1,0) and energy(g)<=1
  return g,best
