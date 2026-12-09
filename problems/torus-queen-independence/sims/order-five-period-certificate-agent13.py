"""Exact order-five period exclusion at n=25. Python 3, NumPy, Numba, C++17.
Compile order-five-hole-csp-agent13.cpp, then run this script with its path.
Optional --v 012/112 --start/--stop select a half-open orbit range;
--jobs 4 parallelizes independent orbit tests. No heuristic rejection.
"""
import argparse
import itertools as I
import math
import multiprocessing as mp
from pathlib import Path
import subprocess
import tempfile
import time
import numpy as np
from numba import njit

p=5; n=25
P=list(I.product(range(p),repeat=3)); N=len(P)
D=[e for e in I.product((-1,0,1),repeat=3) if next((x for x in e if x),0)==1]
assert len(D)==13 and N==125
IDX={x:i for i,x in enumerate(P)}
def can(a):
 a=tuple(int(x)%p for x in a);f=next(x for x in a if x)
 return tuple(x*pow(f,-1,p)%p for x in a)
def cross(a,b):return (a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0])
def dot(a,b):return sum(x*y for x,y in zip(a,b))
TRANSFORMS=[(perm,tuple(c*x for x in s)) for perm in I.permutations(range(3)) for s in I.product((-1,1),repeat=3) for c in range(1,p)]
def act(a,perm,s):return tuple(s[i]*a[perm[i]]%p for i in range(3))
def v_orbits():
 bad={can(e) for e in D};T={can(a) for a in P if any(a)}-bad;R=[]
 while T:
  v=min(T);R.append(v)
  for perm,s in TRANSFORMS:T.discard(can(act(v,perm,s)))
 assert R==[(0,1,2),(1,1,2)];return R

def reps_v(v):
 maps={tuple(IDX[act(a,perm,s)] for a in P) for perm,s in TRANSFORMS if can(act(v,perm,s))==v}
 sub=[[IDX[tuple((x-y)%p for x,y in zip(b,a))] for b in P] for a in P]
 todo=set(I.combinations(range(1,N),3));out=[]
 for rep in I.combinations(range(1,N),3):
  if rep not in todo:continue
  A=(0,)+rep;out.append(A)
  for a in A:
   B=tuple(sub[a][b] for b in A if b!=a)
   for f in maps:todo.discard(tuple(sorted(f[b] for b in B)))
 assert not todo
 assert (len(out),len(maps))==((5087,16) if v==(0,1,2) else (10147,8))
 return out

@njit(cache=True)
def echelon(A,ncol):
 m,n=A.shape;i=0;inv=(0,1,3,2,4)
 for j in range(ncol):
  k=i
  while k<m and A[k,j]==0:k+=1
  if k==m:continue
  for l in range(j,n):
   x=A[i,l];A[i,l]=A[k,l];A[k,l]=x
  a=inv[A[i,j]]
  if a!=1:
   for l in range(j,n):A[i,l]=A[i,l]*a%5
  for k in range(i+1,m):
   a=A[k,j]
   if a:
    A[k,j]=0
    for l in range(j+1,n):A[k,l]=(A[k,l]+(5-a)*A[i,l])%5
  i+=1
  if i==m:break
 return A[i:,ncol:]

def moment_system(v):
 X=np.array(P);h0=np.array((1,0,0) if v==(0,1,2) else (1,-1,0));assert h0@v==0
 # All p+1 projected high directions appear: every coarse fiber is a clique.
 assert len({can(cross(e,v)) for e in D})==6
 # Exactly four queen directions lie in W=ker(h0), leaving two safe directions.
 assert sum(h0@e==0 for e in D)==4
 dirs={can(e) for e in D};safe=sorted({can(e) for e in P if any(e) and h0@e%p==0}-dirs);assert len(safe)==2 and v in safe
 C=(X@h0)%p;fs=[]
 for w in safe:
  f=next(np.array(f) for f in P if dot(f,w)%p==0 and np.any(np.array(cross(f,h0))%p));fs.append((X@f)%p)
 F=np.array(fs);pivot=next(i for i in range(3) if v[i]);js=[j for j in range(3) if j!=pivot]
 hh=h0[js];j=next(i for i in range(2) if hh[i]%p);other=1-j;iv=pow(int(hh[j])%p,-1,p)
 c0=(X@h0)//p;rows=[];lines=[]
 for e in D:
  h=np.array(cross(e,v));hh2=h[js];a=int(hh2[j])*iv%p;b=int(hh2[other]-a*hh[other])%p;assert a or b
  pivot=next(i for i in range(3) if e[i]);assert e[pivot]==1
  for x in P:
   if x[pivot]:continue
   ids=np.array([IDX[tuple((x[i]+t*e[i])%p for i in range(3))] for t in range(p)])
   carry=((X[ids]@h)//p-a*c0[ids])%p
   # Columns V, U*V, V^2, U, U^2 at all coarse points, then RHS.
   row=np.zeros(5*N+1,dtype=np.int16);row[ids]=b;row[3*N+ids]=a;row[-1]=-sum(carry)%p
   rows.append(row%p);lines.append(ids)
   row=np.zeros(5*N+1,dtype=np.int16);row[ids]=2*b*carry;row[N+ids]=2*a*b;row[2*N+ids]=b*b;row[3*N+ids]=2*a*carry;row[4*N+ids]=a*a;row[-1]=-sum(carry*carry)%p
   rows.append(row%p);lines.append(ids)
 A=np.array(rows,dtype=np.int16);L=np.array(lines);assert A.shape==(650,626)
 return L,A,C,F

def moment_survivors(pre,holes):
 L,A,C,F=pre;is_hole=np.zeros(N,dtype=bool);is_hole[list(holes)]=1
 mask=~np.any(is_hole[L],axis=1);R=echelon(A[mask].copy(),3*N)
 # Eliminating V, UV, V^2 leaves only U and U^2 variables. For every plane
 # with <=3 holes, group these variables by one of the two safe slopes;
 # sum of five permutation values and of their squares are zero mod 5.
 mats=[]
 for c in range(p):
  ids=np.where(C==c)[0]
  if sum(is_hole[ids])>=4:mats.append([R[:,np.concatenate([ids,N+ids])]]);continue
  opts=[]
  for o in range(2):
   groups=[ids[F[o,ids]==r] for r in range(p)];assert all(len(g)==5 for g in groups)
   B=[]
   for power in (0,1):
    z=[R[:,power*N+g].sum(axis=1)%p for g in groups];B.extend([(z[r]-z[-1])%p for r in range(p-1)])
   opts.append(np.column_stack(B))
  mats.append(opts)
 surv=[]
 for o in I.product(*(range(len(m)) for m in mats)):
  M=np.column_stack([m[k] for m,k in zip(mats,o)]+[R[:,-1]])%p
  if not np.any(echelon(M.astype(np.int16),M.shape[1]-1)):surv.append(o)
 return surv

# Rational planes spanned by queen directions; incidence remains unchanged mod 5.
H={}
for i,j in I.combinations(range(13),2):
 h=cross(D[i],D[j]);g=math.gcd(*h);h=tuple(x//g for x in h)
 if next(x for x in h if x)<0:h=tuple(-x for x in h)
 H.setdefault(h,set()).update([i,j])
H={h:sorted(ds) for h,ds in sorted(H.items())}
assert len(H)==25 and sum(len(ds)-1 for ds in H.values())==47
assert all(abs(dot(cross(a,b),c))<=4 for a,b,c in I.combinations(D,3))

def kernel(V):
 # Complete homogeneous symmetric sum of degree 20 in six cube vertices.
 A=np.zeros((21,n,n,n),dtype=np.int64);A[0,0,0,0]=1
 for z in V:
  for k in range(1,21):A[k]+=np.roll(A[k-1],z,axis=(0,1,2))
 assert A[20].sum()==math.comb(25,5)
 return A[20]

class Qmodel:
 def __init__(self,v,V):
  self.v=np.array(v);G=kernel(V);self.B=int(G.sum());self.ge=[];self.gh={};self.modh={};self.pivot=[];self.js=[]
  X=np.indices((n,n,n)).reshape(3,-1).T
  for e in D:
   j=next(i for i,x in enumerate(e) if x);js=[i for i in range(3) if i!=j];self.pivot.append(j);self.js.append(js)
   Y=(X[:,js]-X[:,j,None]*np.array(e)[js])%n;a=np.zeros(n*n,dtype=np.int64);np.add.at(a,Y[:,0]*n+Y[:,1],G.ravel());a=a.reshape(n,n)
   w=(self.v[js]-self.v[j]*np.array(e)[js])%p;assert np.any(w)
   self.ge.append(sum(np.roll(a,tuple(int(p*t*x) for x in w),axis=(0,1)) for t in range(p)))
  for h,ds in H.items():
   Y=X@np.array(h)%n;a=np.zeros(n,dtype=np.int64);np.add.at(a,Y,G.ravel());w=int(dot(h,v))%p
   self.modh[h]=n if not w else p;self.gh[h]=a if not w else sum(np.roll(a,p*t*w) for t in range(p))
  assert all(a.sum()==p*self.B for a in self.ge)
 def matrix(self,A,trans):
  v=self.v;points=np.array(A);ys=[];qs=[];offset=[0];groups=[]
  for i,e in enumerate(D):
   j=self.pivot[i];js=self.js[i];e=np.array(e);w=(v[js]-v[j]*e[js])%p
   b=np.array((0,1) if w[0] else (1,0));t=(points[:,js]-points[:,j,None]*e[js])%p;Y=np.unique(t,axis=0);q=(Y[:,None,:]+p*np.arange(p)[None,:,None]*b).reshape(-1,2)
   a=np.zeros((len(q),3),dtype=np.int64);a[:,js]=q;ys.append(a);qs.append(q);groups.append(t);offset.append(offset[-1]+len(q))
  m=offset[-1];rows=[];card=[]
  for i in range(13):
   for t in np.unique(groups[i],axis=0):
    row=np.zeros(m+1,dtype=np.int64);row[offset[i]:offset[i+1]]=np.all(qs[i]%p==t,axis=1);row[-1]=np.sum(np.all(groups[i]==t,axis=1));rows.append(row);card.append(int(row[-1]))
  assert m==p*len(card)
  for h,ds in H.items():
   mod=self.modh[h];q=[ys[i]@np.array(h)%mod for i in ds];e0=ds[0]
   for j,e in enumerate(ds[1:],1):
    for t in range(mod):
     row=np.zeros(m+1,dtype=np.int64);row[offset[e0]:offset[e0+1]]=q[0]==t;row[offset[e]:offset[e+1]]=-(q[j]==t).astype(np.int64)
     if np.any(row):rows.append(row)
  base=len(rows);X=np.array(trans);B=np.zeros((len(X),m+1),dtype=np.int64)
  for i,e in enumerate(D):
   j=self.pivot[i];js=self.js[i];q=(X[:,js]-X[:,j,None]*np.array(e)[js])%n;d=(q[:,None,:]-qs[i][None,:,:])%n
   B[:,offset[i]:offset[i+1]]=25*self.ge[i][d[:,:,0],d[:,:,1]]
  for h,ds in H.items():
   e=ds[0];d=(X@np.array(h))[:,None]-(ys[e]@np.array(h))[None,:]
   B[:,offset[e]:offset[e+1]]-=(len(ds)-1)*(5 if self.modh[h]==25 else 1)*self.gh[h][d%n]
  B[:,-1]=25*self.B-7*self.B*len(A)
  rows.extend(B);return np.array(rows,dtype=np.int64)%625,base,card

@njit(cache=True)
def unit_inverse(a,m):
 t=0;s=1;r=m;u=a
 while u:
  q=r//u;t,s=s,t-q*s;r,u=u,r-q*u
 assert r==1
 return t%m

@njit(cache=True)
def modrows(A):
 N,M=A.shape;cur=0;cols=np.arange(M-1);mod=625;rows=[]
 for phase in range(4):
  for j0 in range(cur,M-1):
   j=cols[j0];r=-1
   for i in range(cur,N):
    if A[i,j]%5!=0:r=i;break
   if r<0:continue
   for k in range(M):
    x=A[cur,k];A[cur,k]=A[r,k];A[r,k]=x
   a=unit_inverse(A[cur,j],mod)
   for k in range(M):A[cur,k]=(A[cur,k]*a)%mod
   # Keep every pivot-row congruence reduced modulo 5, after lawful divisions.
   rows.append(A[cur].copy()%5)
   for i in range(cur+1,N):
    a=A[i,j]
    if a:
     for k in range(M):A[i,k]=(A[i,k]-a*A[cur,k])%mod
   cols[cur],cols[j0]=cols[j0],cols[cur];cur+=1
   if cur==N:break
  for i in range(cur,N):
   for j0 in range(cur,M-1):assert A[i,cols[j0]]%5==0
   if A[i,M-1]%5!=0:return rows,False
   for j0 in range(cur,M-1):A[i,cols[j0]]//=5
   A[i,M-1]//=5
  mod//=5
 return rows,True

def hole_test(v,holes,solver):
 A=[P[i] for i in holes];C=list(I.product([0,1],repeat=3));V=[C[:6],[tuple(2*x-1 for x in z) for z in C[:6]], [z for z in C if z not in ((0,0,0),(0,1,1))], [z for z in C if z not in ((0,0,0),(1,1,1))]]
 X=list(I.product(range(n),repeat=3));rng=np.random.default_rng(20261130);X=[X[i] for i in rng.permutation(len(X))[:256]]
 B=[];card=None
 for i,z in enumerate(V):
  mat,base,k=Qmodel(v,z).matrix(A,X);B.append(mat if not i else mat[base:]);assert card is None or card==k;card=k
 B=np.vstack(B);rows,ok=modrows(B.copy())
 if not ok:return 'UNSAT by modular row division'
 R=np.array(rows,dtype=np.int16);T=R.copy();i=0
 # Add ordinary reduced row echelon constraints to improve exact CSP propagation.
 for j in range(T.shape[1]-1):
  c=np.flatnonzero(T[i:,j]);
  if len(c)==0:continue
  k=i+int(c[0]);T[[i,k]]=T[[k,i]];T[i]=T[i]*pow(int(T[i,j]),-1,5)%5;a=T[:,j].copy();a[i]=0;T=(T-a[:,None]*T[i])%5;i+=1
  if i==len(T):break
 A=np.unique(np.vstack([R,T]),axis=0)
 with tempfile.TemporaryDirectory() as d:
  f=Path(d)/'csp.txt'
  with f.open('w') as stream:print(len(card),len(A),file=stream);print(*card,file=stream);np.savetxt(stream,A,fmt='%d')
  result=subprocess.run([solver,str(f)],capture_output=True,text=True,check=True)
  assert result.stdout.startswith('UNSAT nodes '),result.stdout
  return result.stdout.strip()

EXPECTED={(0,1,2):{828,1719,2438,2762,2773,2799,5071},(1,1,2):{1225,1260,3928,4159,4695,5097,8095,9836,9930,10026}}
V=None; PRE=None; REPS=None; SOLVER=None

def batch(ab):
 lo,hi=ab;surv=[]
 for i in range(lo,hi):
  holes=REPS[i];s=moment_survivors(PRE,holes)
  assert bool(s)==(i in EXPECTED[V]),(V,i,holes,s)
  if s:
   msg=hole_test(V,holes,SOLVER);surv.append((i,holes,len(s),msg))
 return hi-lo,surv

def main():
 global V,PRE,REPS,SOLVER
 ap=argparse.ArgumentParser();ap.add_argument('solver');ap.add_argument('--v',choices=['012','112']);ap.add_argument('--start',type=int,default=0);ap.add_argument('--stop',type=int);ap.add_argument('--jobs',type=int,default=1);args=ap.parse_args();SOLVER=str(Path(args.solver).resolve());assert Path(SOLVER).is_file()
 for V in v_orbits():
  if args.v and V!=tuple(map(int,args.v)):continue
  t=time.monotonic();PRE=moment_system(V);REPS=reps_v(V);lo=args.start;hi=min(args.stop if args.stop is not None else len(REPS),len(REPS));assert 0<=lo<=hi
  # Warm up the exact elimination routine before POSIX fork.
  moment_survivors(PRE,REPS[0]);work=[(i,min(hi,i+25)) for i in range(lo,hi,25)];total=0;surv=[]
  if args.jobs==1:iterator=map(batch,work);pool=None
  else:pool=mp.get_context('fork').Pool(args.jobs);iterator=pool.imap_unordered(batch,work)
  try:
   for k,s in iterator:total+=k;surv.extend(s)
  finally:
   if pool:pool.close();pool.join()
  assert total==hi-lo
  assert {x[0] for x in surv}=={i for i in EXPECTED[V] if lo<=i<hi}
  for s in sorted(surv):print('EXCEPTION',V,s,flush=True)
  print('PASS',V,'range',lo,hi,'of',len(REPS),'exceptions',len(surv),'seconds',round(time.monotonic()-t,3),flush=True)
if __name__=='__main__':main()
