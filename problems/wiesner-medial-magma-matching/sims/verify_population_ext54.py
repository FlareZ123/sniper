#!/usr/bin/env python3
"""Independent verifier for the extended population cuts, using the existing
integer verifier for all original labels. No imports from proposal search."""
import math,json,sys,glob,os
import numpy as np
import verify_moment54 as base
from verify_moment54 import ensure,domain,histograms
original_coefficients=base.coefficients

def coefficients(label,g,H):
 m=len(g);a=19-m;t=label[0]
 if t in ('hl','hu'):
  w=label[1:-1];U=label[-1];ensure(len(w)==m and all(type(x) is int and 0<=x<=19 for x in w) and type(U) is int and 0<U<(1<<m),'invalid conditional Hall anchor')
  ensure(sum(w)>=10 if t=='hl' else sum(w)<=28,'invalid conditional Hall diameter')
  idx=[z for z in range(m) if U>>z&1];outside=[z for z in range(m) if not U>>z&1]
  s=int((g[:,idx].sum(1)>0).sum());c=int((g[:,outside].sum(1)==0).sum());v=H[:,idx].sum(1)
  if t=='hl':P=(H>=w).all(1);N=np.minimum(H,w).sum(1)<=9
  else:P=(H<=w).all(1);N=np.maximum(H,w).sum(1)>=29
  row=P*np.maximum(v-s-1,0)-N*(v>c);b=0
 elif t=='anchormoment':
  _,raw=label;A=json.loads(raw);ensure(len(A)>0,'empty anchor moment');seen=set();W=[];ks=[]
  for w,k in A:
   ensure(len(w)==m and all(type(v) is int and v>=0 for v in w) and 1<=sum(w)<=9 and type(k) is int and 0<=k<=a,'invalid anchor moment');ensure(tuple(w) not in seen,'duplicate anchor');seen.add(tuple(w));W.append(w);ks.append(k)
  W=np.array(W,dtype=np.int16);ks=np.array(ks,dtype=np.int64)
  for i in range(len(W)):
   ensure((np.maximum(W[:i],W[i]).sum(1)>9).all(),'anchor family not disjoint')
  # Direct coefficient reconstruction, not the search's zeta transform.
  row=np.zeros(len(H),dtype=np.int64)
  for i in range(0,len(W),64):row+=ks[i:i+64]@((H[None,:,:]>=W[i:i+64,None,:]).all(2)).astype(np.int64)
  b=math.comb(a,2)+int(np.sum(ks*(ks+1)//2))
 elif t=='nbr':
  w=label[1:1+m];U,k=label[1+m:];ensure(len(w)==m and all(type(x) is int and 0<=x<=19 for x in w) and sum(w)>=10,'invalid neighborhood anchor')
  if U==k==0:f=np.ones(len(H),dtype=np.int64);L=a
  else:
   ensure(type(U) is int and 0<U<(1<<m) and type(k) is int and 1<=k<=m,'invalid neighborhood capacity');idx=[z for z in range(m) if U>>z&1];f=np.minimum(H[:,idx].sum(1),k);L=sum(sorted(map(int,g[:,idx].sum(1)),reverse=True)[:k])
  P=(H>=w).all(1);N=np.minimum(H,w).sum(1)<=9;row=P*np.maximum(L-f,0)-N*f;b=0
 else:return original_coefficients(label,g,H)
 return row.astype(np.int64),int(b)

base.coefficients=coefficients
verify=base.verify

if __name__=='__main__':
 m=int(sys.argv[1]);profiles=np.loadtxt(sys.argv[2],dtype=np.int16).reshape(-1,m,m);allH=histograms(m);ensure(len(allH)==math.comb(19+m-1,m-1) and np.all(allH.sum(1)==19),'histogram generation');done=set();gaps=[]
 for p in sys.argv[3:]:
  if os.path.isdir(p):files=sorted(glob.glob(p+'/*.json'),key=lambda f:int(os.path.basename(f).split('.')[0]));records=(json.load(open(f)) for f in files)
  else:records=(json.loads(l) for l in open(p) if l.strip())
  for rec in records:
   if 'cert' not in rec and not rec.get('empty'):continue
   i=rec['i'];ensure(type(i) is int and 1<=i<=len(profiles),'invalid profile index');ensure(i not in done,'duplicate certified profile');g=profiles[i-1];H=domain(g,allH);gap=verify(g,H,rec);done.add(i);gaps.append(gap);print(i,gap,flush=True)
 print('CERTIFIED',len(done),'of',len(profiles),'minimum',min(gaps) if gaps else None,file=sys.stderr)
