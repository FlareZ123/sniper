#!/usr/bin/env python3
"""Exact closure of the six B=10 residual branches; only generation needs SciPy."""
from itertools import permutations
from math import comb
from functools import lru_cache
from pathlib import Path
import argparse, importlib.util, json, time

B=10;Q=8;R=12;F=31;Z=28
CASES=[((0,0),0,0),((0,0),0,1),((0,1),0,0),((0,3),0,0),((0,0),1,0),((0,2),1,0)]
@lru_cache(None)
def ch(n,k):return comb(n,k) if 0<=k<=n else 0
res=[(1,0,0,0)]
for j in range(24):
 a,b,c,d=res[-1];res.append((-d,a,b-3*d,c))
@lru_cache(None)
def yr(a,b):return tuple(sum(ch(b,j)*res[a+j][i] for j in range(b+1)) for i in range(4))
def bits(n):return [i for i in range(n.bit_length()) if n>>i&1]
def sub(m):
 s=m
 while True:
  yield s
  if s==0:break
  s=(s-1)&m
@lru_cache(None)
def shape(rows,ze):
 adj=[3,3,4,8,16]
 for i,m in enumerate(rows):
  adj[i]|=m<<2
  for j in bits(m):adj[j+2]|=1<<i
 if ze:adj[3]|=16;adj[4]|=8
 cl=[int(all((m&adj[i])==m for i in bits(m))) for m in range(32)]
 om=[max(s.bit_count() for s in sub(m) if cl[s]) for m in range(32)]
 maxcl=[m for m in range(32) if cl[m] and m.bit_count()==2]
 assert om[-1]==2
 return cl,om,maxcl

def coverage():
 # Establish that the six labelled residual branches agree with the
 # previous exhaustive arbitrary-mark state partition, not just its count.
 spec=importlib.util.spec_from_file_location('prior',Path(__file__).with_name('golden-arbitrary-marks-agent116.py'))
 g=importlib.util.module_from_spec(spec);spec.loader.exec_module(g)
 done=g.cases8();remain=[]
 for zid in range(4):
  for sid,(rows,sg) in enumerate(g.outer(2,3,0,4,zid)):
   branches=[k for q,b,m,ids,k in done if b==10 and m==zid and sid in ids]
   if None in branches:continue
   data=g.model(8,10,0,4,zid,[sid])
   for k,i in enumerate(data[8][8]):
    if k in branches:continue
    b,c,d,om,p,rr=data[7][i]
    assert b==0 and d==0 and c in (0,1)
    if c:assert rows==(0,0) # interchangeable C vertices
    assert zid in (0,1)
    assert g.mark_graphs(3)[zid]==((1,2,4) if zid==0 else (1,6,6))
    remain.append((rows,zid,int(c!=0)))
 assert remain==CASES,(remain,CASES)

@lru_cache(None)
def masks(k,d):
 rows,ze,ww=CASES[k];cl,om,maxcl=shape(rows,ze);P=[]
 for p in permutations(range(5)):
  if any((i<2)!=(p[i]<2) for i in range(5)):continue
  def mov(m):return sum(1<<p[i] for i in bits(m))
  if mov(ww)!=ww:continue
  if any(cl[m]!=cl[mov(m)] for m in range(32)):continue
  P.append(p)
 out=[]
 for m in range(32):
  if m&ww!=ww or 1+d+om[m]>R:continue
  if any(sum(1<<p[i] for i in bits(m))<m for p in P):continue
  out.append(m)
 return tuple(out)

class Split:
 def __init__(self,k,d,m0):
  root=m0 is not None;assert not root or m0 in masks(k,d)
  rows,ze,ww=CASES[k];cl,om,maxcl=shape(rows,ze)
  N0=d if root else B;N1=B-N0;Q1=Q-int(root);self.qq=Q1;self.N0=N0;self.N1=N1
  cap=[min(Q-om[w&Z],min(8-om[w&(F^j)] for j in maxcl)) for w in range(32)]
  self.labels=[];self.x={};self.y={};self.xg={};self.yg={};self.e=[];self.eb=[];self.u=[];self.ub=[]
  def var(l):i=len(self.labels);self.labels.append(l);return i
  for a in range(Q1+1):
   g=[]
   for w in range(32):
    if w&ww!=ww or a>cap[w] or root and a+1>cap[w&m0]:continue
    if a==0 and w!=F or a==Q1 and (w&m0 if root else w)!=ww:continue
    for b0 in range(N0+1):
     for b1 in range(N1+1):
      b=b0+b1
      if a+b+om[w]>R or root and a+1+b0+om[w&m0]>R:continue
      if a and b>(d if root else 7):continue
      if a==0 and (b0,b1)!=(N0,N1) or a==Q1 and b0!=0:continue
      self.x[a,b0,b1,w]=var(('x',a,b0,b1,w));g.append((b0,b1,w))
   self.xg[a]=g;self.eq({self.x[a,b0,b1,w]:1 for b0,b1,w in g},ch(Q1,a))
  for i in range(N0+1):
   for j in range(N1+1):
    for u in range(32):
     if not cl[u] or i+j+u.bit_count()==0:continue
     t=i+j;adjroot=(root and j==0 and u&m0==u)
     dmax=min(Q1,cap[u]-int(root and u&m0==u),R-t-u.bit_count()-int(adjroot))
     if i:dmax=min(dmax,7-int(root))
     elif j:dmax=min(dmax,7)
     ds=list(range(dmax+1));self.yg[i,j,u]=ds
     for v in ds:self.y[i,j,u,v]=var(('y',i,j,u,v))
     self.eq({self.y[i,j,u,v]:1 for v in ds},ch(N0,i)*ch(N1,j))
     for a in range(1,Q1+1):
      row={self.x[a,b0,b1,w]:ch(b0,i)*ch(b1,j) for b0,b1,w in self.xg[a] if b0>=i and b1>=j and w&u==u}
      row.update({self.y[i,j,u,v]:-ch(v,a) for v in ds if v>=a})
      if row:self.eq(row,0)
  for u in range(32):
   if not cl[u]:continue
   for i in range(N0+1):
    for j in range(N1+1):
     if not (i or j or u):continue
     for a in range(Q1):
      right={self.x[a+1,b0,b1,w]:a+1 for b0,b1,w in self.xg[a+1] if b0>=i and b1>=j and w&u==u}
      if right:self.le(right|{self.x[a,b0,b1,w]:-(Q1-a) for b0,b1,w in self.xg[a] if b0>=i and b1>=j and w&u==u},0)
  for (i,j,u),ds in self.yg.items():
   for t2,mult,extend in [((i+1,j,u),i+1,N0-i),((i,j+1,u),j+1,N1-j)]:
    if t2 not in self.yg:continue
    for v in self.yg[t2]:
     if v:self.le({self.y[i,j,u,k]:-extend for k in ds if k>=v}|{self.y[*t2,k]:mult for k in self.yg[t2] if k>=v},0)
   for k0 in range(5):
    if u>>k0&1:continue
    t2=(i,j,u|(1<<k0))
    if t2 not in self.yg:continue
    for v in self.yg[t2]:
     if v:self.le({self.y[i,j,u,k]:-1 for k in ds if k>=v}|{self.y[*t2,k]:1 for k in self.yg[t2] if k>=v},0)
  for k0 in range(4):
   row={}
   for (a,b0,b1,w),i in self.x.items():
    v=sum(yr(a+s.bit_count(),b0+b1)[k0] for s in sub(w) if cl[s])+(sum(yr(a+1+s.bit_count(),b0)[k0] for s in sub(w&m0) if cl[s]) if root else 0)
    if v:row[i]=v
   self.eq(row,0)
  self.n=len(self.labels)
  self.empty=any(not g for g in self.xg.values()) or any(not g for g in self.yg.values())
 def eq(self,r,v):self.e.append(r);self.eb.append(v)
 def le(self,r,v):self.u.append(r);self.ub.append(v)
 def matrix(self,rr,n):
  from scipy.sparse import coo_matrix
  a,b,d=[],[],[]
  for i,r in enumerate(rr):
   for j,v in r.items():
    if v:a.append(i);b.append(j);d.append(v)
  return coo_matrix((d,(a,b)),shape=(len(rr),n)).tocsr()
 def check(self,eq,ub):
  assert len(eq)==len(self.e) and len(ub)==len(self.u) and all(type(v)==int for v in eq+ub) and all(v<=0 for v in ub)
  coef=[0]*self.n;lo=sum(x*y for x,y in zip(eq,self.eb))+sum(x*y for x,y in zip(ub,self.ub))
  for rows,muls in [(self.e,eq),(self.u,ub)]:
   for row,m in zip(rows,muls):
    if m:
     for i,v in row.items():coef[i]+=m*v
  hi=0;seen=set()
  for a,g in self.xg.items():
   idx=[self.x[a,b0,b1,w] for b0,b1,w in g];seen.update(idx);hi+=ch(self.qq,a)*max(coef[i] for i in idx)
  for (i,j,u),ds in self.yg.items():
   idx=[self.y[i,j,u,v] for v in ds];seen.update(idx);hi+=ch(self.N0,i)*ch(self.N1,j)*max(coef[i] for i in idx)
  assert seen==set(range(self.n));return lo,hi,lo-hi
 def generate(self):
  import numpy as np
  from scipy.optimize import linprog
  n=self.n;es=self.e[:-4]+[r|{n+2*i:1,n+2*i+1:-1} for i,r in enumerate(self.e[-4:])]
  obj=np.zeros(n+8);obj[-8:]=1
  z=linprog(obj,A_eq=self.matrix(es,n+8),b_eq=self.eb,A_ub=self.matrix(self.u,n+8),b_ub=self.ub,bounds=(0,None),method='highs-ipm',options={'time_limit':180})
  assert z.success and z.fun>1e-8,(z.status,z.fun)
  for scale in [10**5,10**6,10**7,10**8,10**9,10**10]:
   e=[round(float(v)*scale) for v in z.eqlin.marginals];u=[min(0,round(float(v)*scale)) for v in z.ineqlin.marginals]
   lo,hi,m=self.check(e,u)
   if m>0:return {'eq':[(i,v) for i,v in enumerate(e) if v],'ub':[(i,v) for i,v in enumerate(u) if v],'lo':lo,'hi':hi,'margin':m}
  raise AssertionError('no exact certificate')

def cases():
 out=[[k,7,None] for k in range(6)]+[[k,d,m] for k in range(6) for d in (8,9,10) for m in masks(k,d)]
 assert len(out)==307
 assert [tuple(len(masks(k,d)) for d in (8,9,10)) for k in range(6)]==[(12,12,8),(8,8,4),(24,24,15),(24,24,14),(18,18,8),(32,32,16)]
 return out
def expand(pairs,n):
 out=[0]*n;seen=set()
 for i,v in pairs:
  assert type(i)==int and type(v)==int and 0<=i<n and i not in seen;seen.add(i);out[i]=v
 return out
def main():
 ap=argparse.ArgumentParser();ap.add_argument('certificate',type=Path);ap.add_argument('--generate',action='store_true');ap.add_argument('--shard',type=int,default=0);ap.add_argument('--shards',type=int,default=1);args=ap.parse_args()
 assert 0<=args.shard<args.shards
 coverage();required=cases()[args.shard::args.shards]
 if args.generate:
  certs=[]
  for case in required:
   m=Split(*case);assert not m.empty;t=time.monotonic();c=m.generate();certs.append({'case':case,**c})
   args.certificate.write_text(json.dumps(certs,separators=(',',':')))
   print('generated',case,c['margin'],round(time.monotonic()-t,2),flush=True)
 certs=json.loads(args.certificate.read_text());assert [c['case'] for c in certs]==required
 for c in certs:
  m=Split(*c['case']);assert not m.empty
  lo,hi,gap=m.check(expand(c['eq'],len(m.e)),expand(c['ub'],len(m.u)))
  assert (lo,hi,gap)==(c['lo'],c['hi'],c['margin']) and gap>0
  print(c['case'],gap,flush=True)
 print('PASS',len(required),'exact root-split certificates, shard',args.shard,flush=True)
if __name__=='__main__':main()
