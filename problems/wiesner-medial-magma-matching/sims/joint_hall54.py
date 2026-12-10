#!/usr/bin/env python3
"""Conditional Hall/orthant cuts extending the joint rank/mixed-row relaxation."""
from joint_rank54 import Joint,subcomp
from verify_joint54 import domain_caps
from verify_pop54 import l_table
from nonheavy_profiles54 import comps
from collections import defaultdict
import scipy.sparse as sp
import numpy as np
import sys,json,time

class HallJoint(Joint):
 def __init__(self,g,allH,L):
  super().__init__(g,allH,L)
  m=self.m;H=self.H
  self.hsum=np.array([[int(bool(U>>z&1)) for z in range(m)] for U in range(1<<m)],dtype=np.int16)@H.T.astype(np.int16)
  self.mixsum=np.array([[sum(masks[z].bit_count() for z in range(m) if U>>z&1) for U in range(1<<m)] for masks in self.masks],dtype=np.int16)
  self.cutgroup=[];self.cutneighbor=[]

 def cut_columns(self,sel):
  hh=np.array([self.count[j][0][i] for j,i in sel]);js=np.array([j for j,i in sel]);ms=self.mixsum[js]
  out=[]
  for lab,grp,nb in zip(self.pack,self.cutgroup,self.cutneighbor):
   if lab[0]=='E':out.append(np.zeros(len(sel),dtype=np.int16))
   elif lab[0] in ('U','D'):out.append(grp[hh].astype(np.int16))
   else:
    U=lab[1];q=self.hsum[U,hh]-ms[:,U];out.append(grp[hh]*np.maximum(q-1,0)-nb[hh]*(q>0))
  return sp.csc_matrix(np.array(out,dtype=np.int16))

 def price(self,dual,top=0):
  lam=dual[self.jp]-dual[self.jn];best=None;items=[]
  rowbase=np.zeros(len(self.H),dtype=dual.dtype);groups={}
  if self.pack:
   for lab,g,n,v in zip(self.pack,self.cutgroup,self.cutneighbor,dual[-len(self.pack):]):
    if not v or lab[0]=='E':continue
    if lab[0] in ('U','D'):rowbase+=v*g
    else:
     U=lab[1]
     if U not in groups:groups[U]=[np.zeros(len(self.H),dtype=dual.dtype),np.zeros(len(self.H),dtype=dual.dtype)]
     groups[U][0]+=v*g;groups[U][1]+=v*n
  for j,(ii,ids) in enumerate(self.count):
   val=-lam[ids].sum(axis=1)+rowbase[ii]
   for U,(p,n) in groups.items():
    q=self.hsum[U,ii]-self.mixsum[j,U];val+=p[ii]*np.maximum(q-1,0)-n[ii]*(q>0)
   mn=val.min()
   if best is None or mn<best:best=mn
   if top:
    take=np.argpartition(val,min(top-1,len(val)-1))[:top] if len(val)>top else np.arange(len(val))
    items.extend((float(val[i]),j,int(i)) for i in take)
  if top:items.sort();return best,items
  return best

 def addpack(self,cuts):
  new=[];rhs=[]
  for lab in cuts:
   if lab in self.pack:continue
   self.pack.append(lab);self.labels.append(lab)
   if lab[0] in ('U','D'):
    w=lab[1:];g=(self.H>=w).all(axis=1) if lab[0]=='U' else (self.H<=w).all(axis=1);n=None;rhs.append(1)
   elif lab[0]=='HU':
    w=lab[2:];g=(self.H>=w).all(axis=1);n=np.minimum(self.H,w).sum(axis=1)<=9;rhs.append(0)
   else:
    assert lab[0]=='HD'
    w=lab[2:];g=(self.H<=w).all(axis=1);n=np.maximum(self.H,w).sum(axis=1)>=29;rhs.append(0)
   self.cutgroup.append(g);self.cutneighbor.append(n);new.append(lab)
  if not new:return
  q=len(new);rows=sp.coo_matrix((-np.ones(q),(np.arange(q),np.full(q,self.sl))),shape=(q,self.nv)).tocsc()
  self.base=sp.vstack([self.base,rows],format='csc');self.b=np.r_[self.b,np.array(rhs,dtype=np.int64)];self.byvar=sp.csr_matrix(self.base[:,:self.ny+self.ne],dtype=np.int64)

 def separate(self,sel,values,limit=20):
  inds=np.flatnonzero(values>1e-9);mass=values[inds];ss=[sel[i] for i in inds];js=np.array([j for j,i in ss]);hh=np.array([self.count[j][0][i] for j,i in ss]);H=self.H[hh];unique=np.unique(H,axis=0);ms=self.mixsum[js];Q=self.hsum[:,hh].T-ms
  W=np.maximum(Q-1,0)*mass[:,None];V=(Q>0)*mass[:,None]
  cand={};seen=set(self.pack)
  for kind in ('HU','HD'):
   if kind=='HU':anchors=np.unique(np.minimum(unique[:,None,:],unique[None,:,:]).reshape(-1,self.m),axis=0);anchors=anchors[anchors.sum(axis=1)>=10]
   else:anchors=np.unique(np.maximum(unique[:,None,:],unique[None,:,:]).reshape(-1,self.m),axis=0);anchors=anchors[anchors.sum(axis=1)<=28]
   for lo in range(0,len(anchors),128):
    A=anchors[lo:lo+128]
    if kind=='HU':G=(H[None,:,:]>=A[:,None,:]).all(axis=2);N=np.minimum(H[None,:,:],A[:,None,:]).sum(axis=2)<=9
    else:G=(H[None,:,:]<=A[:,None,:]).all(axis=2);N=np.maximum(H[None,:,:],A[:,None,:]).sum(axis=2)>=29
    vv=G@W-N@V
    for k,U in zip(*np.where(vv>1e-7)):
     if U==0:continue
     lab=(kind,int(U),*map(int,A[k]))
     if lab not in seen:cand[lab]=float(vv[k,U])/(max(1,int(Q[:,U].max())-1))
  weights=np.bincount(hh,weights=mass,minlength=len(self.H));active=np.flatnonzero(weights>1e-9);score=defaultdict(float);cap=self.H.max(axis=0)
  for i in active:
   h=tuple(map(int,self.H[i]));v=weights[i]
   for w in subcomp(h,10):score[('U',*w)]+=v
   rem=tuple(int(c)-x for c,x in zip(cap,h))
   for w in subcomp(rem,9):score[('D',*(x+y for x,y in zip(h,w)))]+=v
  for lab,v in score.items():
   if v>1+1e-7 and lab not in seen:cand[lab]=v-1
  return sorted(cand,key=lambda lab:(-cand[lab],lab))[:limit]

if __name__=='__main__':
 m=int(sys.argv[1]);a=19-m;allH=np.array(list(comps(19,m)),dtype=np.int16);L=l_table(a,m)
 for line in sys.stdin:
  x=list(map(int,line.split()));i=x[0];g=np.array(x[1:],dtype=np.int64).reshape(m,m);start=time.monotonic()
  p=HallJoint(g,allH,L);cert,info=p.solve();rec=dict(i=i,g=g.tolist(),H=len(p.H),sig=len(p.sig),local=len(p.local),types=sum(len(x) for x,y in p.count),**info)
  if cert is not None:rec['cert']=cert
  rec['seconds']=round(time.monotonic()-start,3);print(json.dumps(rec),flush=True);print({k:v for k,v in rec.items() if k not in ('cert','g')},file=sys.stderr,flush=True)
