#!/usr/bin/env python3
"""Numerical proposal engine for exact rational trace-Gram certificates.
No floating-point calculation accepts a Gram identity, positive-definiteness
certificate, or domain cell. See check-adaptive-sextic-cover-agent45.py.
"""
import os
os.environ.setdefault('OPENBLAS_NUM_THREADS','1')
import numpy as np
from itertools import product,combinations
from fractions import Fraction as Q
from functools import lru_cache
from pathlib import Path
from math import lcm,ceil
import json,sys,time
from scipy.linalg import solve
W=list(product(range(3),repeat=3));N=len(W);I,J=np.triu_indices(N);M=len(I);SQ=np.where(I==J,1.,np.sqrt(2));D=M+7
def canon(w):return min(v[k:]+v[:k] for v in (w,w[::-1]) for k in range(6))
CLASSES=sorted({canon(w) for w in product(range(3),repeat=6)});C=len(CLASSES);CI={w:i for i,w in enumerate(CLASSES)};assert C==92
POLS=[(1,0,0),(0,1,0),(0,0,1),(1,1,1),(1,1,0),(1,0,1),(0,1,1)]
POL=np.zeros((C,7),dtype=np.int64)
for w in product(range(3),repeat=6):
 c=CI[canon(w)]
 for j,co in enumerate(POLS):
  val=np.prod([co[i] for i in w]);POL[c,j]+=val if j<4 else -val
MAP=np.array([CI[canon(W[i][::-1]+W[j])] for i,j in zip(I,J)])
# First normalize all 93 rows as in the original proposal run; then omit the
# sum(beta)=3 restriction from the scale-sensitive Young objective.
A=np.zeros((C+1,D));A[MAP,np.arange(M)]=SQ;A[:C,M:]=-POL;A[C,M+4:]=1
b=np.zeros(C+1);b[-1]=3
norm=np.linalg.norm(A,axis=1);A/=norm[:,None];b/=norm
P0=A.T@np.linalg.inv(A@A.T);A0=A.copy();b0=b.copy()
def mat(x):
 x=np.asarray(x);out=np.zeros(x.shape[:-1]+(N,N));out[...,I,J]=x[...,:M]/SQ;out[...,J,I]=x[...,:M]/SQ;return out
def vec(G):return G[...,I,J]*SQ
def seed():
 q=json.loads(Path(__file__).with_name('anisotropic-sextic-second-trace-certificate-agent45.json').read_text())
 g=np.array([round(float(Q(v)),6) for v in q['gram_upper']])
 a=[float(Q(v)) for v in q['alpha']];bb=[float(Q(v)) for v in q['beta']]
 x=np.r_[g*SQ,a,bb];x+=P0@(b0-A0@x)
 assert np.min(np.linalg.eigvalsh(mat(x)))>0 and np.min(x[M:])>0
 return x
A=A[:C];b=b[:C];P=A.T@np.linalg.inv(A@A.T);AMAT=mat(A);AS=A[:,M:]
def objective(x,l):return x[M:M+4]@np.array(l)**6+(5/6)*np.sum((6*x[M+4:])**(-.2))
def optimize(l,*,x0=None,tmax=65536):
 x=seed() if x0 is None else x0.copy();x+=P@(b-A@x);best=x.copy();t=16;l=np.array(l)**6
 def obj(x):return x[M:M+4]@l+(5/6)*np.sum((6*x[M+4:])**(-.2))
 def f(x,t):
  G=mat(x);s=x[M:]
  if np.min(s)<=0:return np.inf
  try:L=np.linalg.cholesky(G)
  except np.linalg.LinAlgError:return np.inf
  return t*obj(x)-2*np.log(np.diag(L)).sum()-np.log(s).sum()
 while True:
  for _ in range(35):
   G=mat(x);s=x[M:];beta=s[4:];gi=np.linalg.inv(G)
   bg=-(6*beta)**(-1.2);bh=7.2*(6*beta)**(-2.2)
   grad=t*np.r_[np.zeros(M),l,bg]-np.r_[vec(gi),1/s]
   hinv=1/(1/s**2+t*np.r_[np.zeros(4),bh])
   hg=np.r_[vec(G@mat(grad)@G),grad[M:]*hinv]
   HA=np.concatenate((vec(G@AMAT@G),AS*hinv),axis=1)
   S=A@HA.T;S=(S+S.T)/2
   try:lam=solve(S,-A@hg,assume_a='pos')
   except Exception:lam=np.linalg.lstsq(S,-A@hg,rcond=1e-13)[0]
   step=-hg-HA.T@lam;step-=P@(A@step);dec=-grad@step
   if dec<1e-8:break
   f0=f(x,t);a=1.
   while a>1e-10:
    y=x+a*step
    if f(y,t)<=f0-.01*a*dec:break
    a*=.5
   if a<=1e-10:break
   x=y
   if obj(x)<obj(best):best=x.copy()
  if t>=tmax:break
  t=min(tmax,t*4)
 return best
def exact_certificate(x,scale):
 ab=[Q(round(v*scale),scale) for v in x[M:]];g=[Q(round(v*scale),scale) for v in x[:M]/SQ]
 wanted=[sum(int(POL[i,j])*ab[j] for j in range(7)) for i in range(C)];have=[Q(0)]*C
 for k,(i,j) in enumerate(zip(I,J)):have[MAP[k]]+=(1 if i==j else 2)*g[k]
 for c in range(C):
  k=int(np.flatnonzero(MAP==c)[0]);g[k]+=(wanted[c]-have[c])/(1 if I[k]==J[k] else 2)
 if min(ab)<=0:return None
 have=[Q(0)]*C
 for k,(i,j) in enumerate(zip(I,J)):have[MAP[k]]+=(1 if i==j else 2)*g[k]
 assert have==wanted
 d=lcm(*(v.denominator for v in g));H=[[0]*N for _ in range(N)]
 for k,(i,j) in enumerate(zip(I,J)):H[i][j]=H[j][i]=int(g[k]*d)
 prev=1
 for k in range(N):
  piv=H[k][k]
  if piv<=0:return None
  for i in range(k+1,N):
   for j in range(k+1,N):
    H[i][j],r=divmod(H[i][j]*piv-H[i][k]*H[k][j],prev);assert r==0
  prev=piv
 return {'alpha':[str(v) for v in ab[:4]],'beta':[str(v) for v in ab[4:]],'gram_upper':[str(v) for v in g]}
def convert(x):
 for scale in [10**9,10**11,10**13]:
  cert=exact_certificate(x,scale)
  if cert is not None:break
 else:return None
 a=tuple(map(Q,cert['alpha']));b=tuple(map(Q,cert['beta']));D=10**9;ts=[]
 for v in b:
  r=ceil(D*(6*float(v))**(-.2));t=Q(r,D)
  while 6*v*t**5<1:r+=1;t=Q(r,D)
  ts.append(t)
 c=5*sum(v*t**6 for v,t in zip(b,ts));cert['t']=[str(t) for t in ts]
 return a,c,cert

@lru_cache(None)
def point(p):
 u,v,w=p;a=(1+2*u+v)/3;b=(1-u+v)/3;c=(1-u-2*v)/3;return a,b,c,a+w
def floatrow(row):return [float(v) for v in row[0]]+[float(row[1])]
def run(K,filename,prior=None):
 S0=Q(53,100);T=3*S0-1;initial=((Q(0),Q(0),Q(0)),(T/2,Q(0),Q(0)),(Q(0),T,Q(0)),(Q(0),Q(0),T/3))
 def target(s):return 2-(1-s)/K
 @lru_cache(None)
 def dat(p):
  l=point(p);return tuple(x**6 for x in l),target(l[-1])
 def exact_leaf(row,vs):
  a,c,_=row;return all(sum(x*y for x,y in zip(a,dat(p)[0]))+c<=dat(p)[1] for p in vs)
 assert Q(816,25)+Q(784,25)*S0**6<=target(S0)**6
 assert Q(816,25)+Q(784,25)==target(Q(1))**6
 start=time.monotonic();last=0;rows=[];m=np.empty((0,5));stack=[(initial,0)];nodes=leaves=depth=tri=0
 if prior:
  for cert in json.loads(Path(prior).read_text())['certs']:
   a,b,t=(tuple(map(Q,cert[k])) for k in ('alpha','beta','t'));assert min(a+b+t)>0 and all(6*x*y**5>=1 for x,y in zip(b,t));rows.append((a,5*sum(x*y**6 for x,y in zip(b,t)),cert))
  m=np.array([floatrow(row) for row in rows]);print('loaded',len(rows),flush=True)
 def save():Path(filename).write_text(json.dumps({'K':str(K),'local':False,'certs':[r[2] for r in rows]})+'\n')
 while stack:
  vs,d=stack.pop();nodes+=1;depth=max(depth,d)
  if all(1+point(p)[3]+2*point(p)[2]<=target(point(p)[3]) for p in vs):leaves+=1;tri+=1;continue
  if len(rows):
   x=np.array([list(map(float,dat(p)[0]))+[1.] for p in vs]);t=np.array([float(dat(p)[1]) for p in vs]);g=np.min(t[None,:]-m@x.T,axis=1);idx=np.flatnonzero(g>=-1e-10)
   if any(exact_leaf(rows[k],vs) for k in idx):leaves+=1;continue
  if d>=3:
   center=tuple(sum(p[i] for p in vs)/4 for i in range(3));l=tuple(map(float,point(center)));tar=float(target(point(center)[3]))
   cg=tar-(m@np.r_[np.array(l)**6,1.]).min() if len(rows) else -1
   if cg<max(.00008,.0005/(1+d/10)) or (d%3==0 and cg<.003):
    xx=optimize(l,tmax=65536 if cg<-.00001 or len(rows)<10 else 16384);gap=tar-objective(xx,l)
    if gap<.0002:xx=optimize(l,x0=xx,tmax=1048576);gap=tar-objective(xx,l)
    if gap>0:
     row=convert(xx)
     if row is not None:
      rows.append(row);m=np.vstack([m,floatrow(row)])
      if exact_leaf(row,vs):leaves+=1;continue
    if d>=35 and gap<1e-5:raise RuntimeError(('uncertified',l,gap))
  assert d<45,'uncertified cell'
  i,j=max(combinations(range(4),2),key=lambda ij:sum((vs[ij[0]][k]-vs[ij[1]][k])**2 for k in range(3)))
  mid=tuple((a+b)/2 for a,b in zip(vs[i],vs[j]));a,b=list(vs),list(vs);a[i]=mid;b[j]=mid
  stack.extend(((tuple(a),d+1),(tuple(b),d+1)))
  if time.monotonic()-last>10:
   print('progress',nodes,leaves,len(rows),depth,'stack',len(stack),'seconds',round(time.monotonic()-start,1),flush=True);last=time.monotonic();save()
 assert nodes==2*leaves-1;save()
 print('PROPOSED COVER',K,'nodes',nodes,'leaves',leaves,'certs',len(rows),'depth',depth,'triangle',tri,'seconds',time.monotonic()-start,flush=True)
 print('Run the independent exact checker on this file before accepting the theorem.',flush=True)
if __name__=='__main__':run(Q(sys.argv[1]),sys.argv[2],sys.argv[3] if len(sys.argv)>3 else None)
