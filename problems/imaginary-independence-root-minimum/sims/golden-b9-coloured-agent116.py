#!/usr/bin/env python3
"""Orbit and known-common-core coloured rectangles. Exact replay, no solver imports."""
from itertools import permutations,combinations,combinations_with_replacement,product
from functools import lru_cache
from collections import Counter
from math import comb,prod
from pathlib import Path
import argparse,json,time

Q=8;R=12;B=9;C=3;D=3;N=6;F=63;Z=56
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
def move(m,p):return sum(1<<p[i] for i in bits(m))
@lru_cache(None)
def markshapes():
 out=[];P=list(permutations(range(D)));edges=list(combinations(range(D),2))
 for em in range(1<<len(edges)):
  a=[1<<i for i in range(D)]
  for k,(i,j) in enumerate(edges):
   if em>>k&1:a[i]|=1<<j;a[j]|=1<<i
  a=tuple(a)
  def moved(p):
   b=[0]*D
   for i in range(D):b[p[i]]=move(a[i],p)
   return tuple(b)
  if any(moved(p)<a for p in P):continue
  out.append((a,tuple(p for p in P if moved(p)==a)))
 return tuple(out)
@lru_cache(None)
def shapes():
 out=[]
 for zi,(za,zp) in enumerate(markshapes()):
  for rows in combinations_with_replacement(range((1<<D)-1),C):
   if any(tuple(sorted(move(m,p) for m in rows))<rows for p in zp):continue
   adj=[(1<<C)-1]*C+[m<<C for m in za]
   for i,m in enumerate(rows):
    adj[i]|=m<<C
    for j in bits(m):adj[C+j]|=1<<i
   adj=tuple(adj);cl=tuple(all(m&adj[i]==m for i in bits(m)) for m in range(1<<N))
   om=tuple(max(s.bit_count() for s in sub(m) if cl[s]) for m in range(1<<N))
   if om[F]!=C:continue
   maxcl=tuple(m for m in range(1<<N) if cl[m] and m.bit_count()==C)
   cap=tuple(min(Q-om[w&Z],min(8-om[w&(F^j)] for j in maxcl)) for w in range(1<<N))
   aut=[]
   for cp in permutations(range(C)):
    for pz in zp:
     p=cp+tuple(C+j for j in pz)
     if all(move(adj[i],p)==adj[p[i]] for i in range(N)):aut.append(p)
   out.append((zi,rows,adj,cl,om,maxcl,cap,tuple(aut)))
 assert len(out)==98
 return tuple(out)
def orbits(aut,ms):
 seen=set();out={}
 for m in sorted(ms):
  if m in seen:continue
  orb=tuple(sorted(set(move(m,p) for p in aut)));assert all(x in ms for x in orb);seen.update(orb);out[m]=orb
 return out
@lru_cache(None)
def partitions(m):
 def rec(n,k,lo):
  if not k:
   if not n:yield ()
   return
  for x in range(lo,n//k+1):
   for rest in rec(n-x,k-1,x):yield (x,)+rest
 return tuple(rec(m,Q,0))

class ColoredQ:
 def __init__(self,k,mode,parameter=None,rmax=B,tail=True):
  self.k=k;self.mode=mode;self.parameter=parameter
  if mode=='cap':
   D=(Q,);BB=B;cmax=parameter;known=lambda a:0
  elif mode=='split':
   d=parameter;assert 0<=d<Q;D=(d,Q-d);BB=B-1;cmax=d;known=lambda a:int(a[1]==0)
  elif mode=='miss':
   miss=tuple(parameter);assert len(miss)==Q and sorted(miss)==list(miss) and 0<=sum(miss)<=B
   m=sum(miss);BB=B-m;cmax=6;counts=Counter(miss);weights=tuple(sorted(counts));D=tuple(counts[w] for w in weights);known=lambda a:m-sum(x*w for x,w in zip(a,weights))
  else:raise ValueError(mode)
  self.D=D;self.BB=BB
  zi,rows,adj,cl,om,maxcl,cap,aut=shapes()[k]
  W=orbits(aut,set(range(1<<N)));U={w:v for w,v in W.items() if cl[w]}
  A=list(product(*(range(n+1) for n in D)));size={a:sum(a) for a in A};h={a:known(a) for a in A};pop={a:prod(ch(n,x) for n,x in zip(D,a)) for a in A};self.pop=pop
  mx={v:max(size[a]+h[a] for a in A if all(x<=y for x,y in zip(a,v))) for v in A}
  nu={(u,w):sum(s&w==s for s in orb) for u,orb in U.items() for w in W}
  self.labels=[];self.x={};self.y={};self.xg={};self.yg={};self.e=[];self.eb=[];self.u=[];self.ub=[]
  def var(l):i=len(self.labels);self.labels.append(l);return i
  for a in A:
   g=[];sz=size[a]
   for w in W:
    if sz>cap[w]:continue
    if sz==0 and w!=F:continue
    for b in range(BB+1):
     if sz+b+h[a]+om[w]>R:continue
     if sz and b+h[a]>rmax:continue
     if sz==0 and b!=BB or sz==Q and mode!='cap' and b!=0:continue
     self.x[a,b,w]=var(('x',a,b,w));g.append((b,w))
   self.xg[a]=g;self.eq({self.x[a,b,w]:1 for b,w in g},pop[a])
  self.ypop={}
  for t in range(BB+1):
   for u,orb in U.items():
    if not(t or u):continue
    ds=[v for v in A if size[v]<=min(Q,cap[u],R-t-u.bit_count(),cmax if t else Q) and mx[v]+t+u.bit_count()<=R]
    self.yg[t,u]=ds
    for v in ds:self.y[t,u,v]=var(('y',t,u,v))
    p=ch(BB,t)*len(orb);self.ypop[t,u]=p;self.eq({self.y[t,u,v]:1 for v in ds},p)
    for a in A[1:]:
     row={self.x[a,b,w]:ch(b,t)*nu[u,w] for b,w in self.xg[a] if b>=t and nu[u,w]}
     row.update({self.y[t,u,v]:-prod(ch(y,x) for x,y in zip(a,v)) for v in ds if all(x<=y for x,y in zip(a,v))})
     if row:self.eq(row,0)
  if tail:
   seen=set()
   for u in U:
    for threshold in sorted(set(nu[u,w] for w in W)-{0}):
     ws=tuple(w for w in W if nu[u,w]>=threshold)
     if ws in seen:continue
     seen.add(ws);ws=set(ws)
     for t in range(BB+1):
      if not(t or u):continue
      for a in A:
       for i,x in enumerate(a):
        if x==D[i]:continue
        a2=a[:i]+(x+1,)+a[i+1:];right={self.x[a2,b,w]:x+1 for b,w in self.xg[a2] if b>=t and w in ws}
        if right:self.le(right|{self.x[a,b,w]:-(D[i]-x) for b,w in self.xg[a] if b>=t and w in ws},0)
   for (t,u),ds in self.yg.items():
    nxt=[((t+1,u),t+1,BB-t)]
    for w,orb in U.items():
     if w.bit_count()!=u.bit_count()+1:continue
     h0=nu[u,w]
     if h0:
      ex=len(orb)*h0//len(U[u]);assert ex*len(U[u])==len(orb)*h0
      nxt.append(((t,w),h0,ex))
    for t2,mult,extend in nxt:
     if t2 not in self.yg:continue
     for a in self.yg[t2]:
      if size[a]:self.le({self.y[t,u,v]:-extend for v in ds if all(x<=y for x,y in zip(a,v))}|{self.y[*t2,v]:mult for v in self.yg[t2] if all(x<=y for x,y in zip(a,v))},0)
  for k0 in range(4):
   row={}
   for (a,b,w),i in self.x.items():
    v=sum(yr(size[a]+s.bit_count(),b+h[a])[k0] for s in sub(w) if cl[s])
    if v:row[i]=v
   self.eq(row,0)
  self.n=len(self.labels);self.empty=any(not g for g in self.xg.values()) or any(not g for g in self.yg.values())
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
   idx=[self.x[a,b,w] for b,w in g];seen.update(idx);hi+=self.pop[a]*max(coef[i] for i in idx)
  for (t,u),ds in self.yg.items():
   idx=[self.y[t,u,v] for v in ds];seen.update(idx);hi+=self.ypop[t,u]*max(coef[i] for i in idx)
  assert seen==set(range(self.n));return lo,hi,lo-hi
 def generate(self):
  if self.empty:return {'empty':True}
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

def cases(plan):
 out=[];closed=[]
 for name in ('unconditional','no_universal','split7','miss'):
  ids=plan[name];assert ids==sorted(set(ids))
  for k in ids:
   closed.append(k)
   if name=='unconditional':out.append([k,'cap',8,9])
   elif name=='no_universal':out.append([k,'cap',7,9])
   elif name=='split7':out.extend(([k,'cap',6,9],[k,'split',7,9]))
   else:
    pp=[list(v) for m in range(10) for v in partitions(m)];assert len(pp)==96
    out.extend([k,'miss',v,9] for v in pp)
 rem=plan['remaining'];assert rem==sorted(set(rem))
 assert sorted(closed+rem)==list(range(len(shapes())))
 for k,mode,parameter,rmax in plan.get('partial',[]):
  assert k in rem;out.append([k,mode,parameter,rmax])
 assert len(set(map(json.dumps,out)))==len(out)
 return out
def expand(pairs,n):
 out=[0]*n;seen=set()
 for i,v in pairs:
  assert type(i)==int and type(v)==int and 0<=i<n and i not in seen;seen.add(i);out[i]=v
 return out
def main():
 ap=argparse.ArgumentParser();ap.add_argument('plan',type=Path);ap.add_argument('certificate',type=Path);ap.add_argument('--generate',action='store_true');ap.add_argument('--shard',type=int,default=0);ap.add_argument('--shards',type=int,default=1);args=ap.parse_args()
 assert 0<=args.shard<args.shards
 required=cases(json.loads(args.plan.read_text()))[args.shard::args.shards]
 if args.generate:
  certs=[]
  for case in required:
   m=ColoredQ(*case);t=time.monotonic();c=m.generate();certs.append({'case':case,**c});args.certificate.write_text(json.dumps(certs,separators=(',',':')))
   print('generated',case,c.get('margin','empty'),round(time.monotonic()-t,2),flush=True)
 certs=json.loads(args.certificate.read_text());assert [c['case'] for c in certs]==required
 for c in certs:
  m=ColoredQ(*c['case'])
  if c.get('empty'):assert m.empty
  else:
   assert not m.empty
   lo,hi,gap=m.check(expand(c['eq'],len(m.e)),expand(c['ub'],len(m.u)))
   assert (lo,hi,gap)==(c['lo'],c['hi'],c['margin']) and gap>0
  print(c['case'],c.get('margin','empty'),flush=True)
 print('PASS',len(required),'exact B9 cases, shard',args.shard,flush=True)
if __name__=='__main__':main()
