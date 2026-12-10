"""Independent tilted-rounding lower-bound subroutine for the hybrid engine.
This is the A98 2026-12-08 adaptive idea with the current expanded graph pool,
current target, stronger interval width bound and exact bounded-variable dual.
"""
from fractions import Fraction as F
Q=10**9

class MidBox:
 def __init__(self,mod,ass):
  self.mod=mod;self.ass=ass;self.graphs=[mod.anchor]+[mod.arrays[g][o] for g,o,a,b in ass];self.s=[F(0)]+[(a+b)/2 for g,o,a,b in ass];self.rad=max([F(0)]+[(b-a)/2 for g,o,a,b in ass]);self.X=sorted({x+s for g,s in zip(self.graphs,self.s) for x,y in g});N=len(self.X);self.N=N;self.n=2*N+2*len(ass);ix={x:j for j,x in enumerate(self.X)};self.c=[F(0)]*self.n;self.rows=[]
  L=max([F(0)]+[a for g,o,a,b in ass]);R=min([F(0)]+[b for g,o,a,b in ass]);Wmin=1+max(F(0),L-R,self.X[-1]-self.X[0]-1-2*self.rad);self.H=mod.M/Wmin
  self.target=mod.target+2*self.rad*self.H
  # Anchored ordinary vertical span <= 2A; after tilted rounding each ordinate
  # lies within [-2A-dH,2A+dH].
  self.B=mod.M+self.rad*self.H
  def row(d,b):self.rows.append((tuple(sorted((j,F(v)) for j,v in d.items() if v)),F(b)))
  for j in range(N-1):
   d=(self.X[j+1]-self.X[j])/2;self.c[j]+=d;self.c[j+1]+=d;self.c[N+j]-=d;self.c[N+j+1]-=d
  for j in range(1,N-1):
   a=self.X[j]-self.X[j-1];b=self.X[j+1]-self.X[j];row({j-1:b,j:-(a+b),j+1:a},0);row({N+j-1:-b,N+j:a+b,N+j+1:-a},0)
  for j in (0,N-1):row({j:-1,N+j:1},0)
  for x,y in self.graphs[0]:j=ix[x];row({j:-1},-y);row({N+j:1},y)
  for i,(g,s) in enumerate(zip(self.graphs[1:],self.s[1:])):
   e=2*N+2*i
   for t,y in g:
    j=ix[t+s];row({j:-1,e:1-t,e+1:t},-y);row({N+j:1,e:-(1-t),e+1:-t},y)
 def dual(self,w):
  res=[Q*k for k in self.c];val=F(0);prev=-1
  for i,v in w:
   assert type(i) is int and type(v) is int and prev<i<len(self.rows) and v>0;prev=i;d,b=self.rows[i];val-=v*b
   for j,k in d:res[j]+=v*k
  val-=self.B*sum(abs(r) for r in res);return val/Q
 def solve(self):
  import numpy as np
  from scipy.optimize import linprog
  from scipy.sparse import csr_matrix
  ii=[];vv=[];ptr=[0];rhs=[]
  for d,y in self.rows:ii.extend(j for j,k in d);vv.extend(float(k) for j,k in d);ptr.append(len(ii));rhs.append(float(y))
  R=linprog(np.array(self.c,float),A_ub=csr_matrix((np.array(vv),ii,ptr),shape=(len(self.rows),self.n)),b_ub=np.array(rhs),bounds=[(-float(self.B),float(self.B))]*self.n,method='highs')
  assert R.success,(R.status,R.message,self.ass)
  if R.fun>=float(self.target)-1e-8:
   w=[(i,max(0,int(round(-float(v)*Q)))) for i,v in enumerate(R.ineqlin.marginals) if v<0];w=[(i,v) for i,v in w if v];lb=self.dual(w)
   if lb>=self.target:return R,lb-2*self.rad*self.H,w
  return R,None,None
 def actual_points(self,sol):
  import numpy as np
  out=[[float(x),float(y)] for x,y in self.graphs[0]]
  for i,(g,s) in enumerate(zip(self.graphs[1:],self.s[1:])):
   e=2*self.N+2*i
   out += [[float(t+s),float(y)+(1-float(t))*sol[e]+float(t)*sol[e+1]] for t,y in g]
  return np.array(out)
