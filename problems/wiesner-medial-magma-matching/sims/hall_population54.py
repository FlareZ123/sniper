"""Conditional histogram-population neighborhood and AA degree cuts."""
import numpy as np
import itertools

class HallCuts:
 def __init__(self,g,H):
  self.H=H;self.g=g;self.m=m=len(g);self.a=19-m
  self.U=np.array([[int(bool(u>>z&1)) for z in range(m)] for u in range(1,1<<m)],dtype=np.int16)
  sup=g>0
  self.s=np.count_nonzero(sup@self.U.T,axis=0)
  self.c=np.count_nonzero((sup@(1-self.U).T)==0,axis=0)
 def separate(self,x,seen,limit=20):
  H=self.H;ids=np.flatnonzero(x>1e-8);h=H[ids];v=x[ids];t=len(h)
  if not t:return []
  # The minimum AA demand at H uses at most one assignment per supporting mixed column.
  S=h@self.U.T;d=np.maximum(S-self.s-1,0);cap=S>self.c
  WD=d*v[:,None];WC=cap*v[:,None]
  anchors=set()
  for i in range(t):
   anchors.add(('hl',*map(int,h[i])));anchors.add(('hu',*map(int,h[i])))
   for j in range(i):
    p=np.minimum(h[i],h[j]);o=int(p.sum())
    if o>=10:
     anchors.add(('hl',*map(int,p)));anchors.add(('hu',*map(int,np.maximum(h[i],h[j]))))
  cand=[]
  for lab in anchors:
   w=lab[1:]
   if lab[0]=='hl':P=(h>=w).all(1);N=np.minimum(h,w).sum(1)<=9
   else:P=(h<=w).all(1);N=np.maximum(h,w).sum(1)>=29
   if not P.any():continue
   vls=WD[P].sum(0)-WC[N].sum(0)
   for j in np.argsort(-vls)[:3]:
    key=(*lab,int(j+1));val=float(vls[j])
    if val>1e-7 and key not in seen:cand.append((val,key))
  out=[]
  for val,lab in sorted(cand,key=lambda q:(-q[0],q[1]))[:limit]:
   w=lab[1:-1];u=lab[-1];U=self.U[u-1];ss=self.s[u-1];cc=self.c[u-1];S=H@U
   if lab[0]=='hl':P=(H>=w).all(1);N=np.minimum(H,w).sum(1)<=9
   else:P=(H<=w).all(1);N=np.maximum(H,w).sum(1)>=29
   row=P*np.maximum(S-ss-1,0)-N*(S>cc)
   out.append((val,lab,row,0))
  return out
