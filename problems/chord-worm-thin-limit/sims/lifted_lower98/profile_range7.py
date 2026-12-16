#!/usr/bin/env python3
"""Profile-enhanced exact horizontal lower-bound search for the thin worm.
A98 guide tree is used ONLY to choose initial branches. All exclusions use
new exact rational bounds, never a floating solver status. No old leaf proof
is imported. Run assertions enabled. See companion proof for geometry.
"""
from fractions import Fraction as F
from functools import lru_cache
from math import isqrt, floor, ceil
from pathlib import Path
from collections import Counter
from graph_pool import pool,orient,energy
from midpoint98 import MidBox
import argparse,base64,hashlib,json,zlib,time,os
Q=10**10
GRID=1000

# sqrt floor with exact rational arithmetic.
def sqfloor(x,n=1000000):
 assert x>=0 and n>0
 return F(isqrt((x.numerator*n*n)//x.denominator),n)

def width_cap(T):
 assert F(1,3)<T<F(1,2)
 z=36*(T-F(1,3))**2
 k=0
 while F(k,GRID)**3<z:k+=1
 return min(F(k,GRID),4*T-1)

def primitive(x):return x-F(4,3)*x**3

@lru_cache(maxsize=8192)
def height_cap(T,Wgrid):
 # Wgrid is a *lower* bound on actual W. Each a,b choice is a
 # literal rational chord/parabola/chord lower integral.
 W=F(Wgrid,GRID); H=2*T/W; N=64
 a0=sqfloor((W-1)/4,N)
 for j in range(1,N//2):
  b=F(j,N);a=min(a0,b)
  h=b+2*(T-a*(W+1-4*a*a)/2-primitive(b)+primitive(a))/(1-4*b*b)
  H=min(H,h)
 # round upward to bound denominator growth; retains validity
 return F(ceil(H*10**6),10**6)

def lower_width(T,D):
 # Optional prior exact width-one certificate C1 >= 787/2000.
 # For d<=d0, d*H-d^(3/2)/2 increasing if H^2>=9d0/16.
 H=height_cap(T,GRID);ans=F(0)
 for k in range(1,1+floor(D*GRID)):
  d=F(k,GRID)
  if H>=0 and H*H>=F(9,16)*d and T+H*d-d*sqfloor(d)/2<F(787,2000):ans=d
 return 1+ans

class Model:
 def __init__(self,T,guide=False,use_c1=True):
  G=pool();assert len(G)==83
  if not guide:
   # Additional exact-energy symmetric trapezoid graph family, distinct
   # from the single-layer analytic constraint. All orientations are added.
   for h in map(lambda j:F(j,20),range(2,10)):
    a=2*h*h;g=((F(0),F(0)),(a,h),(1-a,h),(F(1),F(0)))
    if orient(g)[0] not in {orient(q)[0] for q in G}:G.append(g)
  assert all(g[0]==(0,0) and g[-1]==(1,0) and energy(g)<=1 for g in G)
  self.anchor=G[0];self.arrays=[orient(g) for g in G[1:]];self.target=T;self.M=2*T
  self.D=4*T-1 if guide else width_cap(T)
  self.Wlo=F(1) if guide or not use_c1 else lower_width(T,self.D)
  assert self.anchor==tuple(sorted((1-x,y) for x,y in self.anchor))
  assert len(self.arrays[0])==2 and self.arrays[0][0]==tuple(sorted((1-x,y) for x,y in self.arrays[0][1]))
 def restrict(self,A):
  L=max([F(0)]+[a for g,o,a,b in A]);R=min([F(0)]+[b for g,o,a,b in A])
  if L-R>self.D:return None
  ans=tuple((g,o,max(a,L-self.D),min(b,R+self.D)) for g,o,a,b in A)
  if any(a>b for g,o,a,b in ans):return None
  return ans
 def children(self,A,kind,p):
  if kind=='split':
   assert type(p) is int and 0<=p<len(A);g,o,a,b=A[p];assert a<b;m=(a+b)/2
   return [A[:p]+((g,o,a,m),)+A[p+1:],A[:p]+((g,o,m,b),)+A[p+1:]]
  assert kind=='add' and type(p) is int and 0<=p<len(self.arrays) and p not in {g for g,o,a,b in A}
  lo=max([F(0)]+[a for g,o,a,b in A])-self.D;hi=min([F(0)]+[b for g,o,a,b in A])+self.D;assert lo<=hi
  if not A:assert p==0;return [((0,0,lo,hi),)]
  return [A+((p,o,lo,hi),) for o in range(len(self.arrays[p]))]

def guide_leaves(path):
 data=json.loads(Path(path).read_text());m=Model(F(data['target']),guide=True)
 assert F(data['norm'])==m.target
 raw=zlib.decompress(base64.b64decode(data['tree'],validate=True));assert len(raw)==data['nodes'] and hashlib.sha256(raw).hexdigest()==data['sha256']
 stack=[((), '')];count=0
 for t in raw:
  assert stack;A,p=stack.pop();A=m.restrict(A)
  if A is None:assert t==63;continue
  if t==0:
   assert A;yield count,p,A;count+=1
  else:
   assert t!=63;k,j=('add',t-64) if t>=64 else ('split',t-1)
   stack.extend(reversed([(c,p+str(i)) for i,c in enumerate(m.children(A,k,j))]))
 assert not stack and count==data['leaves']

class ProfileBox(MidBox):
 def __init__(self,m,A):
  super().__init__(m,A)
  sh=[(F(0),F(0))]+[(a,b) for g,o,a,b in A]
  self.R=max([F(0)]+[self.s[i]-self.s[j]+min(m.D,bj-ai) for i,(ai,bi) in enumerate(sh) for j,(aj,bj) in enumerate(sh) if i!=j]);assert 0<=self.R<=2*self.rad
  self.w=self.X[-1]-self.X[0]
  self.Wmin=max(m.Wlo,1+max(a for a,b in sh)-min(b for a,b in sh),self.w-self.R)
  self.H=min(2*m.target/self.Wmin,height_cap(m.target,floor(self.Wmin*GRID)))
  self.impossible=self.Wmin>1+m.D or self.H<F(1,2)
  if self.impossible:return
  # Shear slope bound from P anchor and affine sandwich: |alpha| <=
  # (H-P(t))/(1-t) for t<1; P symmetric. Use all exact anchor knots.
  self.alpha=min([self.H]+[(self.H-y)/(1-x) for x,y in m.anchor if x<1]);assert self.alpha>=0
  self.B=m.M+self.rad*self.alpha
  # Discarded thickness area outside rounded knot span. R may overestimate
  # actual expansion; R*H minus the crop lower bound is monotone in R.
  e=self.Wmin+self.R-self.w;assert e>=0
  crop=F(0)
  for a in (F(1,8),F(1,4),F(3,8),F(7,16)):
   k=(self.Wmin-1+4*a*a)/a;t=min(a,e/k)
   crop=max(crop,e*t-k*t*t/2)
  self.penalty=self.R*self.H-crop;self.target=m.target+self.penalty
  # Affine-strip rows and exact mandatory pointwise lower thickness.
  ia,ib=self.n,self.n+1;self.n+=2;self.c += [F(0),F(0)]
  def row(d,b):self.rows.append((tuple(sorted((j,F(v)) for j,v in d.items() if v)),F(b)))
  row({ia:1},self.alpha);row({ia:-1},self.alpha);row({ib:1},0);row({ib:-1},self.H)
  Wmax=1+m.D;left,right=self.X[0],self.X[-1]
  a=sqfloor(m.D/4,128)
  slope=(m.D+4*a*a)/a if a>0 else None
  for j,x in enumerate(self.X):
   row({j:1,ia:-x,ib:-1},self.H)
   row({self.N+j:-1,ia:x,ib:1},0)
   t=min(x-left,right-x)
   h=F(0)
   if t>=m.D:h=max(h,min(F(1,2),sqfloor((t-m.D)/4)))
   if slope is not None:h=max(h,min(a,t/slope))
   if h>0:row({j:-1,self.N+j:1},-h)
 def dual(self,w):
  assert not self.impossible
  res=[Q*k for k in self.c];val=F(0);prev=-1
  for i,v in w:
   assert type(i) is int and type(v) is int and prev<i<len(self.rows) and v>0;prev=i;d,b=self.rows[i];val-=v*b
   for j,k in d:res[j]+=v*k
  return (val-self.B*sum(abs(r) for r in res))/Q-self.penalty
 def solve(self):
  import numpy as np
  from scipy.optimize import linprog
  from scipy.sparse import csr_matrix
  ii=[];vv=[];ptr=[0];rhs=[]
  for d,b in self.rows:ii.extend(j for j,k in d);vv.extend(float(k) for j,k in d);ptr.append(len(ii));rhs.append(float(b))
  mat=csr_matrix((np.array(vv),ii,ptr),shape=(len(self.rows),self.n))
  R=linprog(np.array(self.c,float),A_ub=mat,b_ub=np.array(rhs),bounds=[(-float(self.B),float(self.B))]*self.n,method='highs')
  if R.success:
   w=[(i,k) for i,v in enumerate(R.ineqlin.marginals) if v<0 and (k:=int(round(-float(v)*Q)))>0]
   lb=self.dual(w)
   return R,lb,w if lb>=self.mod.target else None,False
  # Infeasibility is never trusted. Obtain a bounded-variable phase-I dual.
  from scipy.sparse import hstack
  mat2=hstack([mat,csr_matrix(-np.ones((len(self.rows),1)))],format='csr')
  r=linprog(np.r_[np.zeros(self.n),1.],A_ub=mat2,b_ub=np.array(rhs),bounds=[(-float(self.B),float(self.B))]*self.n+[(0,None)],method='highs')
  if r.success:
   w=[(i,k) for i,v in enumerate(r.ineqlin.marginals) if v<0 and (k:=int(round(-float(v)*Q)))>0]
   lb=self.phase(w)
   if lb>0:return R,lb,w,True
  return R,None,None,False
 def phase(self,w):
  res=[F(0)]*self.n;val=F(0);prev=-1
  for i,v in w:
   assert type(i) is int and type(v) is int and prev<i<len(self.rows) and v>0;prev=i;d,b=self.rows[i];val-=v*b
   for j,k in d:res[j]+=v*k
  return (val-self.B*sum(abs(r) for r in res))/Q

# A deterministic exact graph-addition heuristic. The numerical criterion
# proposes only which admissible graph to add; every orientation is branched.
@lru_cache(maxsize=1)
def sample_arrays(T):
 import numpy as np
 from itertools import combinations
 out=[]
 for ors in Model(T).arrays:
  a=[]
  for g in ors:
   t=np.array([float(x) for x,y in g]);y=np.array([float(y) for x,y in g]);i,j,k=map(np.array,zip(*combinations(range(len(t)),3)));c=(t[k]-t[j])/(t[k]-t[i]);d=1-c;e=y[j]-c*y[i]-d*y[k];a.append((t,i,j,k,c,d,e))
  out.append(a)
 return out

def choose_graph(box,R):
 import numpy as np
 X=np.array(box.X,float);u=R.x[:box.N];l=R.x[box.N:2*box.N]
 S=np.linspace(X[0],X[-1]-1,max(2,int(100*max(0,X[-1]-X[0]-1))+1));used={g for g,o,a,b in box.ass};best=-1e30;p=None
 for g,ors in enumerate(sample_arrays(box.mod.target)):
  if g in used:continue
  val=1e30
  for t,i,j,k,c,d,e in ors:
   x=S[:,None]+t[None,:];U=np.interp(x,X,u);L=np.interp(x,X,l);v=np.maximum(e[None,:]-(U[:,j]-c*L[:,i]-d*L[:,k]),-e[None,:]-(c*U[:,i]+d*U[:,k]-L[:,j]));val=min(val,float(v.max(axis=1).min()))
  if val>best:best=val;p=g
 return p,best

def generate_tree(m,A,limit=50000,depth_limit=70):
 stack=[(A,0)];raw=bytearray();leaves=0;low=None;counts=Counter();literal=[]
 while stack:
  A,depth=stack.pop();A=m.restrict(A)
  if len(raw)>=limit or depth>depth_limit:raise RuntimeError(('unfinished',len(raw),len(stack)+1,depth,A))
  if A is None:raw.append(63);counts['empty']+=1;continue
  b=ProfileBox(m,A)
  if b.impossible:raw.append(62);counts['profile']+=1;continue
  R,lb,w,phase=b.solve()
  if w is not None:
   raw.append(61 if phase else 0);counts['phase' if phase else 'dual']+=1;leaves+=1
   if not phase:low=lb if low is None else min(low,lb)
   literal.append(w);continue
  rad=max((d-c for g,o,c,d in A),default=F(0))
  # Add a new witness only when shift rounding is already small and the
  # nominal cover (before penalty) is itself below target. Otherwise split.
  p=None
  if R.success and rad<=F(1,100) and R.fun<float(m.target)+.0001 and len(A)<12:
   p,gap=choose_graph(b,R)
   if gap<=.00005:p=None
  if p is not None:raw.append(64+p);counts['add']+=1;k='add'
  else:
   if rad==0:raise RuntimeError(('unresolved exact shift',A,lb))
   p=max(range(len(A)),key=lambda i:A[i][3]-A[i][2]);assert p<60;raw.append(1+p);counts['split']+=1;k='split'
  stack.extend(reversed([(c,depth+1) for c in m.children(A,k,p)]))
 return bytes(raw),literal,counts,low

def verify_tree(m,A,raw,literal=None):
 stack=[A];leaves=0;low=None;counts=Counter();it=iter(literal) if literal is not None else None
 for t in raw:
  assert stack;A=m.restrict(stack.pop())
  if A is None:assert t==63;counts['empty']+=1;continue
  assert t!=63
  if t in (0,61,62):
   b=ProfileBox(m,A)
   if t==62:assert b.impossible;counts['profile']+=1;continue
   assert not b.impossible
   if it is None:
    R,lb,w,phase=b.solve();assert w is not None and phase==(t==61),(A,t,lb,phase)
   else:
    w=next(it);lb=b.phase(w) if t==61 else b.dual(w)
   if t==61:assert lb>0;counts['phase']+=1
   else:assert lb>=m.target;counts['dual']+=1;low=lb if low is None else min(low,lb)
   leaves+=1
  else:
   assert 1<=t<=60 or t>=64;k,p=('add',t-64) if t>=64 else ('split',t-1);counts[k]+=1;stack.extend(reversed(m.children(A,k,p)))
 assert not stack
 if it is not None:assert next(it,None) is None
 return counts,low

def main():
 p=argparse.ArgumentParser();p.add_argument('--guide',default=str(Path(__file__).with_name('global3625_skeleton.json')));p.add_argument('--target',default='369/1000');p.add_argument('--parts',type=int,default=1);p.add_argument('--part',type=int,default=0);p.add_argument('--out',required=True);p.add_argument('--start',type=int,default=0);p.add_argument('--stop',type=int,default=10**9);p.add_argument('--limit',type=int,default=50000);p.add_argument('--verify',action='store_true');p.add_argument('--no-c1',action='store_true');p.add_argument('--resume',action='store_true');a=p.parse_args();T=F(a.target);m=Model(T,use_c1=not a.no_c1);assert 0<=a.part<a.parts
 assert m.D<=4*F(json.loads(Path(a.guide).read_text())['target'])-1
 print('PROFILE TARGET',T,'width range',m.Wlo,1+m.D,'height cap',height_cap(T,GRID),'part',a.part,a.parts,flush=True)
 mode='verify' if a.verify else 'generate';records={};counts=Counter();low=None;started=time.monotonic();done=0
 if a.verify or a.resume:
  for line in open(a.out):
   r=json.loads(line);idx=r[0];assert idx not in records;records[idx]=r
 out=None if a.verify else open(a.out,'a' if a.resume else 'w')
 for idx,path,A in guide_leaves(a.guide):
  if idx%a.parts!=a.part or idx<a.start or idx>=a.stop:continue
  if idx in records:
   r=records.pop(idx);assert r[1]==path;raw=base64.b64decode(r[2],validate=True);literal=r[3] if len(r)>3 else None
   c,lb=verify_tree(m,A,raw,literal)
  else:
   assert not a.verify,('missing guide leaf',idx)
   try:raw,literal,c,lb=generate_tree(m,A,a.limit)
   except RuntimeError as e:
    print('UNRESOLVED GUIDE',idx,path,e,flush=True);raise
   out.write(json.dumps([idx,path,base64.b64encode(raw).decode(),literal],separators=(',',':'))+'\n');out.flush()
  counts.update(c);low=lb if low is None else min(low,lb) if lb is not None else low;done+=1
  if done%100==0:print(mode,done,'guide leaves',idx,'counts',dict(counts),'min',float(low) if low is not None else None,'time',round(time.monotonic()-started,1),flush=True)
 assert not records
 if out:out.close()
 print('PROFILE',mode.upper(),'PASS',a.part,a.parts,done,dict(counts),'min',low,'seconds',round(time.monotonic()-started,2),flush=True)
if __name__=='__main__':main()
