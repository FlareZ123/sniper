#!/usr/bin/env python3
"""Exact-certificate search with degree-conditioned incident edge subset cuts."""
from joint_hall54 import HallJoint
from verify_pop54 import l_table
from nonheavy_profiles54 import comps
import numpy as np
import scipy.sparse as sp
import sys,json,time

class EdgeJoint(HallJoint):
 def __init__(self,g,allH,L):
  super().__init__(g,allH,L)
  self.edgeids={e:self.ny+j for j,e in enumerate(self.edges)}

 def addpack(self,cuts):
  new=[];rhs=[];rr=[];cc=[];vv=[]
  for lab in cuts:
   if lab in self.pack:continue
   self.pack.append(lab);self.labels.append(lab);i=len(new)
   rr.append(i);cc.append(self.sl);vv.append(-1)
   if lab[0]=='E':
    _,z,r,T=lab;k=T.bit_count();g=n=None;rhs.append(0);lo,hi=self.groups[z*self.a+r]
    for j in range(lo,hi):
     q=self.local[j][5];v=-min(q,k)
     if v:rr.append(i);cc.append(j);vv.append(v)
    for t in range(self.a):
     if T>>t&1:rr.append(i);cc.append(self.edgeids[z,min(r,t),max(r,t)]);vv.append(1)
   elif lab[0] in ('U','D'):
    w=lab[1:];g=(self.H>=w).all(axis=1) if lab[0]=='U' else (self.H<=w).all(axis=1);n=None;rhs.append(1)
   elif lab[0]=='HU':
    w=lab[2:];g=(self.H>=w).all(axis=1);n=np.minimum(self.H,w).sum(axis=1)<=9;rhs.append(0)
   else:
    assert lab[0]=='HD'
    w=lab[2:];g=(self.H<=w).all(axis=1);n=np.maximum(self.H,w).sum(axis=1)>=29;rhs.append(0)
   self.cutgroup.append(g);self.cutneighbor.append(n);new.append(lab)
  if not new:return
  q=len(new);rows=sp.coo_matrix((vv,(rr,cc)),shape=(q,self.nv)).tocsc()
  self.base=sp.vstack([self.base,rows],format='csc');self.b=np.r_[self.b,np.array(rhs,dtype=np.int64)];self.byvar=sp.csr_matrix(self.base[:,:self.ny+self.ne],dtype=np.int64)

 def separate_edges(self,x,limit=64):
  out=[];seen=set(self.pack)
  for z in range(self.m):
   for r in range(self.a):
    es=np.array([x[self.edgeids[z,min(r,t),max(r,t)]] for t in range(self.a)]);order=np.argsort(es)[::-1]
    lo,hi=self.groups[z*self.a+r];q=np.array([self.local[j][5] for j in range(lo,hi)]);y=x[lo:hi]
    T=0;ss=0.
    for k,t in enumerate(order[:-1],1):
     T|=1<<int(t);ss+=es[t];v=ss-float(y@np.minimum(q,k));lab=('E',z,r,T)
     if v>1e-7 and lab not in seen:out.append((v,lab))
  return [lab for v,lab in sorted(out,reverse=True)[:limit]]

 def separation(self,sel,res,pack):
  return self.separate_edges(res.x)+self.separate(sel,res.x[-len(sel):]) if pack else []

if __name__=='__main__':
 m=int(sys.argv[1]);a=19-m;allH=np.array(list(comps(19,m)),dtype=np.int16);L=l_table(a,m)
 for line in sys.stdin:
  x=list(map(int,line.split()));i=x[0];g=np.array(x[1:],dtype=np.int64).reshape(m,m);start=time.monotonic()
  p=EdgeJoint(g,allH,L);cert,info=p.solve(160,True);rec=dict(i=i,g=g.tolist(),H=len(p.H),sig=len(p.sig),local=len(p.local),types=sum(len(x) for x,y in p.count),**info)
  if cert is not None:rec['cert']=cert
  rec['seconds']=round(time.monotonic()-start,3);print(json.dumps(rec),flush=True);print({k:v for k,v in rec.items() if k not in ('cert','g')},file=sys.stderr,flush=True)
