#!/usr/bin/env python3
"""Three independent standard blocks: exact rational conic coverage.
SciPy/HiGHS proposes supports only. Every accepted target is verified by Fraction
elimination. The independent replay verifier checks the entire geometric cover.
"""
from fractions import Fraction as Q
from itertools import product,combinations,combinations_with_replacement
from math import gcd
from functools import reduce
import numpy as np
from scipy.optimize import linprog
from functools import lru_cache

E=((0,1),(0,2),(1,2))
def dot(x,y):return sum(a*b for a,b in zip(x,y))
def exact_solve(cols,target):
 k=len(cols)
 a=[[Q(col[i]) for col in cols]+[Q(target[i])] for i in range(len(target))]
 pivot=0
 for j in range(k):
  r=next((r for r in range(pivot,len(a)) if a[r][j]),None)
  assert r is not None,('dependent columns',j)
  a[pivot],a[r]=a[r],a[pivot]
  v=a[pivot][j];a[pivot]=[x/v for x in a[pivot]]
  for r in range(len(a)):
   if r==pivot:continue
   v=a[r][j]
   if v:a[r]=[x-v*y for x,y in zip(a[r],a[pivot])]
  pivot+=1
 assert all(not row[-1] for row in a[k:]),('inconsistent system',a[k:])
 w=tuple(row[-1] for row in a[:k])
 assert all(x>0 for x in w),('nonpositive weight',w)
 assert all(sum(x*col[i] for x,col in zip(w,cols))==target[i] for i in range(len(target)))
 return w

def rrange(n):
 return Q(n,(n//2)*(n-n//2))-Q(3,n),Q(n*n-3*n+3,n*(n-1))
@lru_cache(None)
def profiles(n,B=2,extra=False):
 if n<=3:return [(Q(0),Q(0),Q(0))]
 p=set()
 for x in combinations_with_replacement(range(-B,B+1),n):
  if sum(x) or not any(x):continue
  g=reduce(gcd,x);x=tuple(a//g for a in x)
  p.add(min(x,tuple(-a for a in x[::-1])))
 for i in range(1,n):
  x=tuple(sorted((-(n-i),)*i+(i,)*(n-i)))
  g=reduce(gcd,x);x=tuple(a//g for a in x)
  p.add(min(x,tuple(-a for a in x[::-1])))
 if n==6 and extra:p.add((-4,-4,1,1,1,5))
 return sorted({shape_mom(x,n) for x in p})
def shape_mom(x,n):
 assert len(x)==n and sum(x)==0 and any(x)
 t,u,r,c=(sum(a**j for a in x) for j in (2,3,4,6))
 return Q(r,t*t),Q(c,t**3),Q(u*u,t**3)

# n=1 interpreted as abstract radial 1 dimension? here n=width, n>=2.
def features(ns):
 out=[];k=len(ns)
 for i,n in enumerate(ns):
  out.append(('pure',i))
  if n>=4:out.extend([('shape',i),('cube',i)])
  if n>=6:out.append(('six',i))
 for i,j in product(range(k),repeat=2):
  if i==j:continue
  out.append(('mix',i,j))
  if ns[i]>=4:out.append(('mixshape',i,j))
 out.extend(('triple',i,j,l) for i,j,l in combinations(range(k),3))
 return out

def atom_features(F,t,sh):
 o=[]
 for f in F:
  i=f[1]
  if f[0]=='pure':a=t[i]**3
  elif f[0]=='shape':a=t[i]**3*sh[i][0]
  elif f[0]=='cube':a=t[i]**3*sh[i][2]
  elif f[0]=='six':a=t[i]**3*sh[i][1]
  elif f[0]=='mix':a=t[i]**2*t[f[2]]
  elif f[0]=='mixshape':a=t[i]**2*t[f[2]]*sh[i][0]
  elif f[0]=='triple':a=t[i]*t[f[2]]*t[f[3]]
  else:raise ValueError(f)
  o.append(a)
 return tuple(o)

@lru_cache(None)
def energies(k,D=12):
 def comp(d,k):
  if k==1:yield (d,);return
  for i in range(d+1):
   for rest in comp(d-i,k-1):yield (i,)+rest
 return sorted({tuple(Q(i,d) for i in c) for d in range(1,D+1) for c in comp(d,k)})

def atoms(ns,D=12,B=2):
 F=features(ns);extra=ns==(6,4,2);p=[profiles(n,B,extra) for n in ns];out={}
 tt=list(energies(len(ns),D))
 if extra:tt=sorted(set(tt)|{(Q(1,16),Q(15,16),Q(0)),(Q(9,14),Q(5,14),Q(0)),(Q(5,16),Q(3,16),Q(1,2)),(Q(15,16),Q(1,16),Q(0)),(Q(10,13),Q(3,13),Q(0))})
 for t in tt:
  for sh in product(*(a if b else a[:1] for a,b in zip(p,t))):
   out[atom_features(F,t,sh)]=None
 return list(out)

def det_target(ns,F,z,r,a,w):
 R=[[Q(0) for _ in ns] for _ in ns]
 for (i,j),v in zip(E,z):R[i][j]=R[j][i]=v
 for i in range(3):R[i][i]=w[i]-sum(R[i])
 d=[n-1 for n in ns];o=[]
 for f in F:
  i=f[1];n=ns[i];x=R[i][i]
  if f[0]=='pure':v=6*(d[i]+4)*a[i]*x
  elif f[0]=='shape':v=((2*d[i]+16)*r[i]+Q(12*d[i],n))*a[i]*x
  elif f[0]=='cube':v=18*(r[i]-Q(1,n))*a[i]*x
  elif f[0]=='six':v=Q(30*d[i],n)*r[i]*a[i]*x
  elif f[0]=='mix':
   j=f[2];v=4*(d[i]+2)*R[i][j]*a[i]+2*d[j]*a[j]*x
  elif f[0]=='mixshape':
   j=f[2];v=Q(12*d[i],n)*R[i][j]*a[i]+2*d[j]*r[i]*a[j]*x
  elif f[0]=='triple':
   j,l=f[2:];v=2*(a[i]*d[i]*R[j][l]+a[j]*d[j]*R[i][l]+a[l]*d[l]*R[i][j])
  else:raise ValueError(f)
  o.append(v)
 return tuple(o)

def cross(a,b):return (a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0])

def poly_clip(I,upper):
 J=[]
 for i,u in enumerate(upper):
  J.append((tuple(-int(i==j) for j in range(3)),Q(0)))
  J.append((tuple(int(i==j) for j in range(3)),Q(u)))
 V=set(product(*[(Q(0),Q(u)) for u in upper]))
 for a,b in I:
  ds={v:dot(a,v)-b for v in V}
  if max(ds.values())<=0:continue
  left=[v for v in V if ds[v]<0];right=[v for v in V if ds[v]>0]
  # crossing edges have two independent active common prior hyperplanes
  active={v:{j for j,(u,c) in enumerate(J) if dot(u,v)==c} for v in V}
  new={v for v in V if ds[v]<=0}
  for v in left:
   for w in right:
    common=active[v]&active[w]
    if not any(any(cross(J[j][0],J[k][0])) for j,k in combinations(common,2)):continue
    t=ds[w]/(ds[w]-ds[v]);x=tuple(t*p+(1-t)*q for p,q in zip(v,w))
    assert dot(a,x)==b
    new.add(x)
  assert new
  V=new;J.append((a,b))
 V=sorted(V);assert all(dot(a,v)<=b for a,b in I for v in V)
 return V

from scipy.optimize import linprog
from scipy.sparse import csr_matrix, block_diag, vstack, hstack
import json,sys,time,os

EPS=Q(1,1000)
OPTS={'primal_feasibility_tolerance':1e-9,'dual_feasibility_tolerance':1e-9}

def geometry(ns,P):
 ds=[n-1 for n in ns];M=sum(ds);w=tuple(Q(d,M) for d in ds);I={}
 for i in range(3):I[tuple(-int(i==j) for j in range(3))]=Q(0)
 for u in [(0,a,b) for a,b in product(range(-P,P+1),repeat=2) if gcd(a,b)==1]:
  v=tuple((u[i]-u[j])**2 for i,j in E)
  b=sum(x*y*y for x,y in zip(w,u))-dot(w,u)**2
  I[v]=min(b,I.get(v,b))
 I=tuple(sorted(I.items(),key=lambda x:sum(x[0])))
 V=poly_clip(I,[min(w[i],w[j]) for i,j in E]);N=len(V);center=tuple(w[i]*w[j]/2 for i,j in E);V.append(center)
 assert all(dot(v,center)<c for v,c in I)
 active={i:{j for j,(u,c) in enumerate(I) if dot(u,z)==c} for i,z in enumerate(V[:N])}
 cells=[]
 for j,(v,c) in enumerate(I):
  face=[i for i in range(N) if j in active[i]]
  if len(face)<3:continue
  base=face[0]
  for a,b in combinations(face[1:],2):
   common=active[a]&active[b]
   if any(any(cross(v,I[k][0])) for k in common if k!=j):cells.append((N,base,a,b))
 assert all(len(set(c))==4 for c in cells)
 return V,cells,w

def affine_exact(A,b,guess):
 """Solve rational linear equations, setting free vars to rational guess."""
 a=[list(map(Q,r))+[Q(v)] for r,v in zip(A,b)];k=len(guess);piv=[];p=0
 for j in range(k):
  r=next((r for r in range(p,len(a)) if a[r][j]),None)
  if r is None:continue
  a[p],a[r]=a[r],a[p];v=a[p][j];a[p]=[x/v for x in a[p]]
  for r in range(len(a)):
   if r==p:continue
   v=a[r][j]
   if v:a[r]=[x-v*y for x,y in zip(a[r],a[p])]
  piv.append(j);p+=1
 assert all(not row[-1] for row in a[p:]),'inconsistent alpha constraints'
 x=list(guess);free=set(range(k))-set(piv)
 for i,j in enumerate(piv):x[j]=a[i][-1]-sum(a[i][l]*x[l] for l in free)
 assert all(dot(row,x)==v for row,v in zip(A,b))
 return x

class Search:
 def __init__(self,ns,D=12,B=2,P=8):
  self.ns=ns;self.D=D;self.B=B;self.P=P;self.F=features(ns);self.V,self.cells,self.w=geometry(ns,P);self.N=len(self.V)-1
  self.at=atoms(ns,D,B);self.A=np.array(self.at,float).T;self.As=csr_matrix(self.A);self.AT=csr_matrix(self.A.T);self.obj=np.zeros(len(self.at));self.rr=list(product(*[rrange(n) if n>=4 else (Q(0),) for n in ns]))
  self.M={};self.MQ={};self.done={};self.cuts={};self.nsolve=0;self.mx=0;self.found=[]
  self.scale=tuple(self.w[i]*self.w[j] for i,j in E)
 def matrix(self,key):
  if key not in self.M:
   z,r=key;C=tuple(det_target(self.ns,self.F,z,r,[Q(k==j) for k in range(3)],self.w) for j in range(3));self.MQ[key]=C;self.M[key]=np.array(C,float).T
  return self.M[key]
 def target(self,key,a):
  z,r=key;return det_target(self.ns,self.F,z,r,a,self.w)
 def solve_target(self,key,a,cut=True):
  cache=(key,a)
  if cache in self.done:return self.done[cache],None
  M=self.matrix(key);bq=self.target(key,a);b=np.array(bq,float)
  # rows scaled to avoid loss of small moments (but zero rows stay bounded)
  scale=1/np.maximum(np.abs(b),1e-4)
  A=self.As.multiply(scale[:,None]);s=linprog(self.obj,A_eq=A,b_eq=b*scale,bounds=(0,None),method='highs-ds',options=OPTS);self.nsolve+=1
  if s.success:
   for eps in (1e-9,1e-11,0):
    ids=tuple(int(i) for i in np.flatnonzero(s.x>eps))
    try:w=exact_solve([self.at[i] for i in ids],bq)
    except AssertionError:continue
    self.done[cache]=ids;self.mx=max(self.mx,len(ids));return ids,None
  if not cut:return None,None
  f=linprog(b,A_ub=-self.AT,b_ub=np.zeros(len(self.at)),bounds=(-1,1),method='highs-ds',options=OPTS)
  if not f.success or f.fun>=-1e-11:return None,None
  c=f.x@M;self.cuts.setdefault(key,[]).append(c)
  return None,c
 def rational(self,a,den=100000):
  aa=[Q(round(float(x)*den),den) for x in a[:2]];aa.append(1-sum(aa));return tuple(aa)
 def weights(self,cuts):
  if not cuts:return (Q(1,3),)*3
  A=np.array(cuts);A=A/np.maximum(np.linalg.norm(A,axis=1)[:,None],1e-14)
  s=linprog([0,0,0,-1],A_ub=np.c_[-A,np.ones(len(A))],b_ub=np.zeros(len(A)),A_eq=[[1,1,1,0]],b_eq=[1],bounds=[(float(EPS),None)]*3+[(None,None)],method='highs-ds',options=OPTS)
  if not s.success or s.x[-1]<-1e-9:return None
  return self.rational(s.x[:3],10**8)
 def common(self,vertices,initial=None,maxtrials=50):
  keys=[(z,r) for z in vertices for r in self.rr];cuts=[c for key in keys for c in self.cuts.get(key,[])];a=initial or self.weights(cuts);seen=set()
  for trial in range(maxtrials):
   if a is None or min(a)<=0 or a in seen:return None
   seen.add(a);bad=None
   for key in keys:
    ids,c=self.solve_target(key,a)
    if ids is None:
     if c is None:return None
     cuts.append(c);bad=key;break
   if bad is None:return a
   keys.remove(bad);keys.insert(0,bad);a=self.weights(cuts)
  return None
 def joint_exact(self,keys,s,offsets):
  # The numerical joint BFS uses alpha=beta+EPS, beta>=0, sum alpha=1.
  beta=s.x[-3:];active=tuple(i for i,v in enumerate(beta) if v>1e-10)
  assert active
  Aeq=[tuple(Q(1) for i in active)];beq=[1-3*EPS];elims=[]
  for k,key in enumerate(keys):
   n0,n1=offsets[k:k+2];ids=tuple(int(i) for i in np.flatnonzero(s.x[n0:n1]>1e-10));N=len(ids);assert N
   C=self.MQ[key];L=len(self.F)
   a=[[self.at[j][i] for j in ids]+[-C[j][i] for j in active]+[EPS*sum(C[j][i] for j in range(3))] for i in range(L)]
   for j in range(N):
    r=next((r for r in range(j,L) if a[r][j]),None);assert r is not None,'dependent support'
    a[j],a[r]=a[r],a[j];v=a[j][j];a[j]=[x/v for x in a[j]]
    for r in range(L):
     if r==j:continue
     v=a[r][j]
     if v:a[r]=[x-v*y for x,y in zip(a[r],a[j])]
   for row in a[N:]:
    Aeq.append(tuple(row[N:-1]));beq.append(row[-1])
   elims.append((ids,a[:N]))
  bg=tuple(Q(float(beta[j])).limit_denominator(10**8) for j in active)
  bv=affine_exact(Aeq,beq,bg);assert all(v>=0 for v in bv)
  alpha=[EPS]*3
  for j,v in zip(active,bv):alpha[j]+=v
  alpha=tuple(alpha);assert sum(alpha)==1 and min(alpha)>0
  for key,(ids,rows) in zip(keys,elims):
   N=len(ids);weights=[row[-1]-dot(row[N:-1],bv) for row in rows];assert all(v>=0 for v in weights),'negative exact joint weight'
   ids=tuple(j for j,v in zip(ids,weights) if v>0)
   assert ids;exact_solve([self.at[j] for j in ids],self.target(key,alpha));self.done[key,alpha]=ids;self.mx=max(self.mx,len(ids))
  return alpha
 def joint(self,vertices):
  keys=[(z,r) for z in vertices for r in self.rr];N=len(self.at);L=len(self.F);K=len(keys);C=[self.matrix(k) for k in keys]
  # The same alpha is used at every corner, but each corner has its own nonnegative atom weights.
  left=block_diag([self.As]*K,format='csr');right=csr_matrix(-np.vstack(C));Aeq=hstack([left,right],format='csr')
  Aeq=vstack([Aeq,csr_matrix(([1.,1.,1.],([0,0,0],[N*K,N*K+1,N*K+2])),shape=(1,N*K+3))],format='csr')
  rhs=np.r_[np.concatenate([float(EPS)*M.sum(axis=1) for M in C]),float(1-3*EPS)]
  scale=1/np.maximum(np.abs(rhs),1e-5);Aeq=Aeq.multiply(scale[:,None]);rhs=rhs*scale
  for choice in range(3):
   obj=np.zeros(N*K+3);obj[N*K+choice]=-1
   s=linprog(obj,A_eq=Aeq,b_eq=rhs,bounds=(0,None),method='highs-ds',options=OPTS);self.nsolve+=1
   if not s.success:continue
   a=self.rational(s.x[-3:]+float(EPS),10**8)
   if all(self.solve_target(key,a,cut=False)[0] is not None for key in keys):return a
   try:return self.joint_exact(keys,s,[i*N for i in range(K+1)])
   except AssertionError as e:print('joint exact failure',e,flush=True)
  return None
 def split(self,verts):
  a,b=max(combinations(range(4),2),key=lambda p:sum(((verts[p[0]][i]-verts[p[1]][i])/self.scale[i])**2 for i in range(3)))
  mid=tuple((u+v)/2 for u,v in zip(verts[a],verts[b]));c=list(verts);d=list(verts);c[a]=mid;d[b]=mid;return tuple(c),tuple(d)
 def run(self,global_first=True,maxdepth=10):
  print('START',self.ns,'V',self.N,'cells',len(self.cells),'atoms',len(self.at),'shape corners',len(self.rr),'P',self.P,'D',self.D,flush=True)
  if global_first:
   a=self.common(self.V[:-1],maxtrials=80)
   if a is not None:
    print('GLOBAL PASS',a,'solves',self.nsolve,'max support',self.mx,flush=True);self.found.append((tuple(self.V[:-1]),a));return True
   print('GLOBAL fail; adaptive tetrahedra',flush=True)
  todo=[(tuple(self.V[i] for i in cell),0,k) for k,cell in enumerate(self.cells)][::-1];leaves=0;split=0;initial=(Q(1,3),)*3;fail=[]
  while todo:
   verts,depth,k=todo.pop();a=self.common(verts,initial,maxtrials=30)
   if a is None:a=self.joint(verts)
   if a is None:
    if depth>=maxdepth:
     print('FAIL CELL',k,depth,verts,flush=True);fail.append((verts,depth,k));continue
    c,d=self.split(verts);todo.extend([(d,depth+1,k),(c,depth+1,k)]);split+=1;print('SPLIT',k,'depth',depth,'pending',len(todo),'leaves',leaves,flush=True)
   else:
    leaves+=1;initial=a;self.found.append((verts,a))
    if leaves%20==0 or depth:print('PASS CELL',k,'depth',depth,'leaves',leaves,'pending',len(todo),'solves',self.nsolve,flush=True)
  print('RESULT',self.ns,'leaves',leaves,'splits',split,'fail',len(fail),'solves',self.nsolve,'max support',self.mx,flush=True)
  return not fail
 def save(self,path):
  def fq(q):return str(q)
  # Store exact rational cell geometry and one common alpha, with exact-support ids.
  out={'ns':self.ns,'D':self.D,'B':self.B,'P':self.P,'features':len(self.F),'atoms':len(self.at),'cells':[]}
  for verts,a in self.found:
   out['cells'].append({'v':[[fq(x) for x in z] for z in verts],'a':[fq(x) for x in a],'support':[list(self.done[(z,r),a]) for z in verts for r in self.rr]})
  with open(path,'w') as f:json.dump(out,f,separators=(',',':'))

class ShapeSearch(Search):
 def run(self,global_first=True,maxdepth=12):
  box=tuple(rrange(n) if n>=4 else (Q(0),) for n in self.ns);self.fullbox=box
  print('START',self.ns,'V',self.N,'cells',len(self.cells),'atoms',len(self.at),'shape corners',len(self.rr),'P',self.P,'D',self.D,flush=True)
  if global_first:
   a=self.common(self.V[:-1],maxtrials=80)
   if a is not None:
    print('GLOBAL PASS',a,'solves',self.nsolve,'max support',self.mx,flush=True);self.found.append((tuple(self.V[:-1]),box,a));return True
   print('GLOBAL fail; adaptive tetrahedra x shape boxes',flush=True)
  todo=[(tuple(self.V[i] for i in cell),box,0,k) for k,cell in enumerate(self.cells)][::-1];leaves=0;split=0;initial=(Q(1,3),)*3;fail=[]
  while todo:
   verts,box,depth,k=todo.pop();self.rr=list(product(*box));a=self.common(verts,initial,maxtrials=25)
   if a is None and (len(self.at)*len(self.rr)*len(verts)<=150000 or depth>=3):a=self.joint(verts)
   if a is None:
    if depth>=maxdepth:
     print('FAIL CELL',k,depth,verts,box,flush=True);fail.append((verts,box,depth,k));continue
    # Compare longest covariance edge and longest shape interval in normalized units.
    zs=max(sum(((verts[a][i]-verts[b][i])/self.scale[i])**2 for i in range(3)) for a,b in combinations(range(4),2));rs=[((b[-1]-b[0])/(f[-1]-f[0]))**2 if len(f)>1 else Q(0) for b,f in zip(box,self.fullbox)];i=max(range(3),key=lambda j:rs[j]);
    if rs[i]>=zs/2 and rs[i]>0:
     c=list(box);d=list(box);m=sum(box[i])/2;c[i]=(box[i][0],m);d[i]=(m,box[i][1]);todo.extend([(verts,tuple(d),depth+1,k),(verts,tuple(c),depth+1,k)]);kind='shape '+str(i)
    else:
     c,d=self.split(verts);todo.extend([(d,box,depth+1,k),(c,box,depth+1,k)]);kind='corr'
    split+=1;print('SPLIT',k,'depth',depth,kind,'pending',len(todo),'leaves',leaves,flush=True)
   else:
    leaves+=1;initial=a;self.found.append((verts,box,a))
    if leaves%20==0 or depth:print('PASS CELL',k,'depth',depth,'leaves',leaves,'pending',len(todo),'solves',self.nsolve,flush=True)
  print('RESULT',self.ns,'leaves',leaves,'splits',split,'fail',len(fail),'solves',self.nsolve,'max support',self.mx,flush=True)
  return not fail
 def save(self,path):
  out={'ns':self.ns,'D':self.D,'B':self.B,'P':self.P,'features':len(self.F),'atoms':len(self.at),'cells':[]}
  for verts,box,a in self.found:
   out['cells'].append({'v':[[str(x) for x in z] for z in verts],'box':[[str(x) for x in b] for b in box],'a':[str(x) for x in a],'support':[list(self.done[(z,r),a]) for z in verts for r in product(*box)]})
  with open(path,'w') as f:json.dump(out,f,separators=(',',':'))

# Full cases: all sorted width triples n>=m>=l>=2, n+m+l<=12 with n>=4.
# Triples with n<=3 follow from the independent radial/H3 theorem.
CASES=tuple((n,m,l) for n in range(4,9) for m in range(2,n+1) for l in range(2,m+1) if n+m+l<=12)
SMALL={(4,2,2),(4,4,2),(4,4,4),(5,3,3)}
ANGULAR={(6,3,3),(6,4,2)}
def case_parameters(ns):return (8,2,4) if ns in SMALL else (12,2,8)
def box_for(ns):return tuple(rrange(n) if n>=4 else (Q(0),) for n in ns)
def split_corr(verts,scale):
 a,b=max(combinations(range(4),2),key=lambda p:sum(((verts[p[0]][i]-verts[p[1]][i])/scale[i])**2 for i in range(3)))
 mid=tuple((u+v)/2 for u,v in zip(verts[a],verts[b]));c=list(verts);d=list(verts);c[a]=mid;d[b]=mid;return tuple(c),tuple(d)
def split_cell(verts,box,fullbox,scale,angular):
 if angular:
  zs=max(sum(((verts[a][i]-verts[b][i])/scale[i])**2 for i in range(3)) for a,b in combinations(range(4),2));rs=[((b[-1]-b[0])/(f[-1]-f[0]))**2 if len(f)>1 else Q(0) for b,f in zip(box,fullbox)];i=max(range(3),key=lambda j:rs[j])
  if rs[i]>=zs/2 and rs[i]>0:
   c=list(box);d=list(box);m=sum(box[i])/2;c[i]=(box[i][0],m);d[i]=(m,box[i][1]);return ((verts,tuple(c)),(verts,tuple(d)))
 c,d=split_corr(verts,scale);return ((c,box),(d,box))

def verify(ns,path):
 with open(path) as f:data=json.load(f)
 D,B,P=case_parameters(ns);assert tuple(data['ns'])==ns and (data['D'],data['B'],data['P'])==(D,B,P)
 F=features(ns);V,cells,w=geometry(ns,P);at=atoms(ns,D,B);assert data['features']==len(F) and data['atoms']==len(at)
 fullbox=box_for(ns);scale=tuple(w[i]*w[j] for i,j in E);found={};count=0;mx=0
 for c in data['cells']:
  verts=tuple(tuple(map(Q,z)) for z in c['v']);box=tuple(tuple(map(Q,b)) for b in c['box']) if 'box' in c else fullbox
  assert len(box)==3 and all(len(b)==len(f) and f[0]<=b[0]<=b[-1]<=f[-1] for b,f in zip(box,fullbox))
  a=tuple(map(Q,c['a']));assert len(a)==3 and min(a)>0 and sum(a)==1
  keys=[(z,r) for z in verts for r in product(*box)];assert len(keys)==len(c['support'])
  for (z,r),ids in zip(keys,c['support']):
   assert ids and len(set(ids))==len(ids) and all(0<=i<len(at) for i in ids)
   exact_solve([at[i] for i in ids],det_target(ns,F,z,r,a,w));count+=1;mx=max(mx,len(ids))
  assert (verts,box) not in found;found[verts,box]=True
 # A one-cell global certificate uses all extreme vertices, not the center.
 whole=(tuple(V[:-1]),fullbox)
 if whole in found:assert len(found)==1
 else:
  todo=[(tuple(V[i] for i in c),fullbox,0) for c in cells]
  while todo:
   verts,box,depth=todo.pop()
   if (verts,box) in found:del found[verts,box];continue
   assert depth<10,('uncovered cell',ns,verts,box)
   todo.extend((v,b,depth+1) for v,b in split_cell(verts,box,fullbox,scale,ns in ANGULAR))
  assert not found,('unused cells',ns,len(found))
 print('EXACT REPLAY',ns,'cells',len(data['cells']),'identities',count,'max support',mx,flush=True)
 return len(data['cells']),count,mx

def filename(ns):return ('shape_cert' if ns in ANGULAR else 'cert')+'-'.join(map(str,ns))+'.json'
if __name__=='__main__':
 import argparse
 p=argparse.ArgumentParser();p.add_argument('ns',nargs='*',type=int);p.add_argument('--verify-only',action='store_true');p.add_argument('--directory',default='.');args=p.parse_args()
 cases=[tuple(args.ns)] if args.ns else CASES;total=[0,0,0]
 for ns in cases:
  assert ns in CASES;path=os.path.join(args.directory,filename(ns))
  if not args.verify_only:
   D,B,P=case_parameters(ns);s=(ShapeSearch if ns in ANGULAR else Search)(ns,D,B,P);assert s.run(maxdepth=10);s.save(path)
  c,n,m=verify(ns,path);total[0]+=c;total[1]+=n;total[2]=max(total[2],m)
 print('ALL PASS',len(cases),'cases',total[0],'cells',total[1],'exact identities; max support',total[2],flush=True)
