#!/usr/bin/env python3
# Phase-I column generation for joint rank/actual-row mixed-signature relaxation.
# Certificates checked by exact finite minima, not by LP status.
from itertools import product
from collections import defaultdict
from functools import lru_cache
import numpy as np
import scipy.sparse as sp
from scipy.optimize import linprog
from math import comb
import sys,json,time
from verify_joint54 import domain_caps
from verify_pop54 import l_table
from nonheavy_profiles54 import comps
N=19;R=9
@lru_cache(maxsize=20000)
def subcomp(h,n):
 if len(h)==1:return ((n,),) if 0<=n<=h[0] else ()
 out=[];lo=max(0,n-sum(h[1:]));hi=min(n,h[0])
 for x in range(lo,hi+1):
  out.extend((x,)+v for v in subcomp(h[1:],n-x))
 return tuple(out)

class Joint:
 def __init__(self,g,allH,L):
  self.g=g;self.m=m=len(g);self.a=a=N-m
  self.C=C=9*comb(a,2);self.M=M=int((g*(g-1)//2).sum());self.S=S=C-{6:350,7:247}[m]-M
  self.H=H0=None
  self.H,self.K=domain_caps(g,allH,L);H=self.H;K=self.K;self.need=g.max(axis=0)
  self.ld,self.lp={6:(2,7),7:(1,6)}[m]
  self.sig=[];self.sigidx=[];self.local=[];self.groups=[];self.pack=[]
  self.masks=[];self.count=[]
  for z in range(m):
   support=sum(1<<b for b in range(m) if g[b,z]>0);force=sum(1<<b for b in range(m) if g[b,z]==a)
   masks=[u for u in range(1<<m) if u&support==u and u&force==force]
   hs=set(map(int,H[:,z]));idx=np.full((20,1<<m),-1,dtype=np.int32)
   for h in sorted(hs):
    if h>K[z,0]:continue
    for u in masks:
     s=u.bit_count()
     if s<=h<=a+s:
      idx[h,u]=len(self.sig);self.sig.append((z,h,u))
   self.sigidx.append(idx)
  for v in product(*[list(np.flatnonzero(g[b])) for b in range(m)]):
   masks=[sum(1<<b for b in range(m) if v[b]==z) for z in range(m)]
   ix=np.column_stack([self.sigidx[z][H[:,z],masks[z]] for z in range(m)])
   good=np.flatnonzero((ix>=0).all(axis=1))
   if len(good):self.masks.append(masks);self.count.append((good,ix[good]))
  for z in range(m):
   for r in range(a):
    aa=sorted([2*(r-self.ld)]+[r+s-self.lp for s in range(a) if s!=r]);pre=np.r_[0,np.cumsum(aa,dtype=np.int64)]
    mixed=[2*(r-int(g[b,z])) for b in range(m) if g[b,z]]
    base=-sum(min(0,w) for w in aa+mixed);start=len(self.local)
    for i,(zz,h,u) in enumerate(self.sig):
     if zz!=z or h>K[z,r] or (h==0 and r<self.need[z]):continue
     q=h-u.bit_count();p=int(pre[q])+sum(2*(r-int(g[b,z])) for b in range(m) if u>>b&1)+base
     assert p>=0
     self.local.append((z,r,h,u,i,q,p,r*h))
    self.groups.append((start,len(self.local)))
  self.ny=len(self.local);self.edges=[(z,r,s) for z in range(m) for r in range(a) for s in range(r,a)];self.ne=len(self.edges)
  self.build()

 def build(self):
  m,a=self.m,self.a;ny,ne=self.ny,self.ne;nv=ny+ne+1;sl=nv-1
  self.nv=nv;self.sl=sl;self.labels=[];self.b=[];self.row=[];self.col=[];self.val=[]
  def add(label,b):
   i=len(self.b);self.b.append(int(b));self.labels.append(label);self.row.append(i);self.col.append(sl);self.val.append(-1);return i
  def eq(label,b):return (add(label,b),add(label+('neg',),-b))
  self.joint=[eq(('J',z,h,u),0) for z,h,u in self.sig]
  self.mix={(b,z):eq(('M',b,z),self.g[b,z]) for b in range(m) for z in range(m) if self.g[b,z]}
  self.deg={(z,r):eq(('D',z,r),0) for z in range(m) for r in range(a)}
  self.diag=eq(('L',),a);self.off=eq(('O',),comb(a,2));self.irow=add(('I',),self.C);self.prow=add(('P',),2*(self.S-self.C))
  self.sort={(z,r,l):add(('S',z,r,l),0) for z in range(m) for r in range(a-1) for l in range(1,int(self.K[z,r+1])+1)}
  def put(row,col,v):
   if v:self.row.append(row);self.col.append(col);self.val.append(int(v))
  def ep(pair,col,v):put(pair[0],col,v);put(pair[1],col,-v)
  for j,(z,r,h,u,i,q,p,I) in enumerate(self.local):
   ep(self.joint[i],j,1)
   for b in range(m):
    if u>>b&1:ep(self.mix[b,z],j,1)
   ep(self.deg[z,r],j,q);put(self.irow,j,I);put(self.prow,j,p-2*I)
   for l in range(1,h+1):
    if (z,r,l) in self.sort:put(self.sort[z,r,l],j,-1)
    if (z,r-1,l) in self.sort:put(self.sort[z,r-1,l],j,1)
  for j,(z,r,s) in enumerate(self.edges,ny):
   ep(self.deg[z,r],j,-1)
   if s!=r:ep(self.deg[z,s],j,-1)
   ep(self.diag if s==r else self.off,j,1)
  self.base=sp.coo_matrix((self.val,(self.row,self.col)),shape=(len(self.b),nv)).tocsc();self.b=np.array(self.b,dtype=np.int64)
  rr=[];cc=[]
  for i,(start,end) in enumerate(self.groups):rr.extend([i]*(end-start));cc.extend(range(start,end))
  self.eqbase=sp.coo_matrix((np.ones(len(rr)),(rr,cc)),shape=(len(self.groups)+1,nv)).tocsc()
  self.beq=np.r_[np.ones(len(self.groups)),a];self.cbase=np.r_[np.zeros(nv-1),1.0];self.bounds=[(0,None)]*ny+[(0,1)]*ne+[(0,None)]
  self.jp=np.array([p[0] for p in self.joint]);self.jn=np.array([p[1] for p in self.joint]);self.byvar=sp.csr_matrix(self.base[:,:ny+ne],dtype=np.int64)

 def price(self,dual,top=0):
  lam=dual[self.jp]-dual[self.jn];best=None;items=[]
  rowbase=self.packmat@dual[-len(self.pack):] if self.pack else None
  for j,(ii,ids) in enumerate(self.count):
   val=-lam[ids].sum(axis=1)
   if self.pack:val=val+rowbase[ii]
   mn=val.min()
   if best is None or mn<best:best=mn
   if top:
    take=np.argpartition(val,min(top-1,len(val)-1))[:top] if len(val)>top else np.arange(len(val))
    items.extend((float(val[i]),j,int(i)) for i in take)
  if top:items.sort();return best,items
  return best

 def check(self,dual):
  assert dual.dtype==np.int64 and (dual>=0).all()
  coeff=np.asarray(self.byvar.T@dual).reshape(-1)
  lo=sum(int(coeff[s:e].min()) for s,e in self.groups)+int(np.minimum(0,coeff[self.ny:]).sum())+self.a*int(self.price(dual))
  return lo-int(self.b@dual)

 def addpack(self,cuts):
  if not cuts:return
  new=[]
  for kind,w in cuts:
   key=(kind,*w)
   if key in self.pack:continue
   self.pack.append(key);self.labels.append(key);new.append((self.H>=w).all(axis=1) if kind=='U' else (self.H<=w).all(axis=1))
  if not new:return
  A=np.column_stack(new);self.packmat=np.hstack([self.packmat,A]) if len(self.pack)>len(new) else A
  q=len(new);rows=sp.coo_matrix((-np.ones(q),(np.arange(q),np.full(q,self.sl))),shape=(q,self.nv)).tocsc()
  self.base=sp.vstack([self.base,rows],format='csc');self.b=np.r_[self.b,np.ones(q,dtype=np.int64)];self.byvar=sp.csr_matrix(self.base[:,:self.ny+self.ne],dtype=np.int64)

 def separate(self,sel,values,limit=24):
  hh=np.array([self.count[j][0][i] for j,i in sel]);mass=np.bincount(hh,weights=values,minlength=len(self.H));active=np.flatnonzero(mass>1e-8)
  score=defaultdict(float);cap=self.H.max(axis=0)
  for i in active:
   H=tuple(map(int,self.H[i]));v=mass[i]
   for w in subcomp(H,10):score[('U',*w)]+=v
   rem=tuple(int(c)-h for c,h in zip(cap,H))
   for w in subcomp(rem,9):score[('D',*(h+x for h,x in zip(H,w)))]+=v
  best=sorted(((v,k) for k,v in score.items() if v>1+1e-7 and k not in self.pack),reverse=True)[:limit]
  return [(k[0],k[1:]) for v,k in best]

 def cut_columns(self,sel):
  hh=np.array([self.count[j][0][i] for j,i in sel]);return sp.csc_matrix(self.packmat[hh].T,dtype=float)

 def separation(self,sel,res,pack):
  return self.separate(sel,res.x[-len(sel):]) if pack else []

 def solve(self,iters=80,pack=True):
  selected=set()
  for j,(ii,ids) in enumerate(self.count):
   for i in np.linspace(0,len(ii)-1,min(3,len(ii)),dtype=int):selected.add((j,int(i)))
  for step in range(iters):
   sel=sorted(selected);s=len(sel)
   ids=np.array([self.count[j][1][i] for j,i in sel],dtype=np.int32)
   rr=np.r_[self.jp[ids].ravel(),self.jn[ids].ravel()];cc=np.tile(np.repeat(np.arange(s),self.m),2);vv=np.r_[-np.ones(s*self.m),np.ones(s*self.m)]
   x=sp.coo_matrix((vv,(rr,cc)),shape=(len(self.b),s)).tocsc()
   if self.pack:
    xp=self.cut_columns(sel);x=sp.vstack([x[:-len(self.pack)],xp],format='csc')
   eq=sp.coo_matrix((np.ones(s),(np.full(s,len(self.groups)),np.arange(s))),shape=(len(self.groups)+1,s)).tocsc()
   res=linprog(np.r_[self.cbase,np.zeros(s)],A_ub=sp.hstack([self.base,x],format='csc'),b_ub=self.b,A_eq=sp.hstack([self.eqbase,eq],format='csc'),b_eq=self.beq,bounds=self.bounds+[(0,None)]*s,method='highs')
   if not res.success:return None,dict(status='LP_FAIL',message=res.message,step=step)
   if res.fun<1e-8:
    cuts=self.separation(sel,res,pack)
    if cuts:self.addpack(cuts);continue
    return None,dict(status='FEASIBLE_RELAXATION',step=step,slack=float(res.fun),columns=s,packing=len(self.pack))
   dual=np.maximum(0,-res.ineqlin.marginals)
   for pair in self.joint+list(self.mix.values())+list(self.deg.values())+[self.diag,self.off]:
    v=min(dual[pair[0]],dual[pair[1]]);dual[pair[0]]-=v;dual[pair[1]]-=v
   for scale in [1000,10000,100000,1000000,10000000,100000000,1000000000,10000000000]:
    d=np.rint(dual*scale).astype(np.int64)
    if d.max()>10**7:continue
    gap=self.check(d)
    if gap>0:
     cert=[(list(self.labels[i]),int(v)) for i,v in enumerate(d) if v]
     return cert,dict(status='EX',step=step,slack=float(res.fun),gap=gap,columns=s,packing=len(self.pack))
   mn,items=self.price(dual,top=4);threshold=res.eqlin.marginals[-1]
   take=[(j,i) for v,j,i in items if v<threshold-1e-8 and (j,i) not in selected][:200]
   if not take:return None,dict(status='NO_INTEGER_CERT',step=step,slack=float(res.fun),price=float(mn),threshold=float(threshold),columns=s)
   selected.update(take)
  return None,dict(status='ITER_LIMIT',step=step,slack=float(res.fun),columns=s)

if __name__=='__main__':
 m=int(sys.argv[1]);a=19-m;allH=np.array(list(comps(19,m)),dtype=np.int16);L=l_table(a,m);pack='--no-pack' not in sys.argv
 for line in sys.stdin:
  x=list(map(int,line.split()));i=x[0];g=np.array(x[1:],dtype=np.int64).reshape(m,m);start=time.monotonic()
  p=Joint(g,allH,L);cert,info=p.solve(80 if pack else 24,pack);rec=dict(i=i,g=g.tolist(),H=len(p.H),sig=len(p.sig),local=len(p.local),types=sum(len(x) for x,y in p.count),**info)
  if cert is not None:rec['cert']=cert
  rec['seconds']=round(time.monotonic()-start,3);print(json.dumps(rec),flush=True);print({k:v for k,v in rec.items() if k not in ('cert','g')},file=sys.stderr,flush=True)
