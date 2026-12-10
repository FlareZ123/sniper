#!/usr/bin/env python3
"""Faster proposals for the exact threshold-population method.
Only proposal order differs; use the independent integer verifier.
"""
import numpy as np,sys,json,time
from moment_population54 import Model as Base,make_domain
from nonheavy_profiles54 import comps

class Model(Base):
 def packing(self,x):
  H=self.H;ids=np.flatnonzero(x>1e-8);h=H[ids];v=x[ids];t=len(h)
  if not t:return 0
  ii,jj=np.tril_indices(t)
  lo=np.minimum(h[ii],h[jj]);ok=lo.sum(1)>=10;lo=np.unique(lo[ok],axis=0);hi=np.unique(np.maximum(h[ii[ok]],h[jj[ok]]),axis=0)
  cand=[]
  for mode,A in (('lower',lo),('upper',hi)):
   for off in range(0,len(A),256):
    B=A[off:off+256];V=((h[None,:,:]>=B[:,None,:]).all(2) if mode=='lower' else (h[None,:,:]<=B[:,None,:]).all(2))@v
    for k in np.flatnonzero(V>1+1e-7):
     lab=(mode,*map(int,B[k]));
     if lab not in self.seen:cand.append((float(V[k]),lab))
  n=0
  for val,lab in sorted(cand,key=lambda q:(-q[0],q[1]))[:40]:
   w=lab[1:];row=(H>=w).all(1) if lab[0]=='lower' else (H<=w).all(1);n+=self.add(lab,row,1)
  return n
 def unions(self,x,limit=24):
  H=self.H;ids=np.flatnonzero(x>1e-8);h=H[ids];v=x[ids];t=len(h)
  if t<=1:return 0
  adj=np.minimum(h[:,None,:],h[None,:,:]).sum(2)>=10
  density=adj@v;proposals={}
  # Deduplicate fractional support anticodes before shrinking; precompute order scores.
  for score in (v,v*(1+density)):
   order=np.argsort(-score);seeds=np.unique(np.r_[np.argsort(-v)[:24],order[:12]])
   for seed in seeds:
    ch=[int(seed)];P=adj[seed].copy();P[seed]=False
    for i in order:
     if P[i]:ch.append(int(i));P&=adj[i];P[i]=False
    val=float(v[ch].sum());key=tuple(sorted(ch))
    if val>1+1e-7:proposals[key]=val
  n=0;seen=set()
  for ch,val in sorted(proposals.items(),key=lambda z:-z[1])[:2*limit]:
   A=h[list(ch)].copy()
   # Direct formula for the least new coordinate preserving every pair overlap.
   for i in range(len(A)):
    for z in range(self.m):
     v0=np.minimum(A,A[i]);need=max(0,int(np.max(10-v0.sum(1)+v0[:,z])));assert need<=int(A[i,z]);A[i,z]=need
   anchor=tuple(sorted(set(tuple(map(int,r)) for r in A)));lab=('union',json.dumps(anchor,separators=(',',':')))
   if lab in self.seen or lab in seen:continue
   seen.add(lab);row=np.zeros(len(H),dtype=bool)
   for w in anchor:row|=(H>=w).all(1)
   if n<limit:n+=self.add(lab,row,1)
   if n>=limit:break
  return n

if __name__=='__main__':
 m=int(sys.argv[1]);allH=np.array(list(comps(19,m)),dtype=np.int16)
 for line in sys.stdin:
  i,*vals=map(int,line.split());g=np.array(vals,dtype=np.int16).reshape(m,m);start=time.monotonic();H,req=make_domain(g,allH);model=Model(g,H,'--rank-union' in sys.argv);r=model.solve(int(sys.argv[2]) if len(sys.argv)>2 else 100)
  r.update(i=i,N=len(H),seconds=round(time.monotonic()-start,3));print(json.dumps(r,separators=(',',':')),flush=True);print({k:v for k,v in r.items() if k!='cert'},file=sys.stderr,flush=True)
