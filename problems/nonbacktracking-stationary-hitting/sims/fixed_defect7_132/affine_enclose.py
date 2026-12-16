#!/usr/bin/env python3
"""Exact enclosure of stationary weights for canonical neutral affine spans.
Based on A48's fixed_defect_affine48.py; affine-space closure enumeration is
separate. Numeric Newton is only a proposal; exact Fraction residual certifies.
"""
from fractions import Fraction as F
from itertools import combinations,product
from collections import Counter
import sys,time,json
import numpy as np
from scipy.optimize import linprog

def rref(rows,n):
 a=[list(map(F,row)) for row in rows];m=len(a);p=0;piv=[]
 for j in range(n):
  q=next((i for i in range(p,m) if a[i][j]),None)
  if q is None:continue
  a[p],a[q]=a[q],a[p];z=a[p][j];a[p]=[x/z for x in a[p]]
  for i in range(m):
   if i==p or not a[i][j]:continue
   z=a[i][j];a[i]=[x-z*y for x,y in zip(a[i],a[p])]
  piv.append(j);p+=1
  if p==m:break
 if any(row[-1] for row in a[p:]):return None,None
 return tuple(tuple(row) for row in a[:p]),tuple(piv)

def solve(a,b):
 rr,piv=rref([list(row)+[x] for row,x in zip(a,b)],len(b))
 if rr is None or len(piv)!=len(b):return None
 return [row[-1] for row in rr]

def affine(rr,piv,r):
 free=[j for j in range(r) if j not in piv];d=len(free)
 c=[F(0)]*r;N=[[F(0)]*d for _ in range(r)]
 for j,f in enumerate(free):N[f][j]=F(1)
 for row,p in zip(rr,piv):c[p]=row[-1];N[p]=[-row[f] for f in free]
 return c,N,free

def at(c,N,y):return [z+sum(a*b for a,b in zip(row,y)) for z,row in zip(c,N)]

def box_vertex(c,N,r):
 d=len(N[0])
 if not d:return [] if all(1<=x<=r for x in c) else None
 # Numerical LP proposes an exact rational feasible vertex via active bounds.
 # Any failure falls back to exhaustive exact box-vertex enumeration.
 cf=np.array(c,dtype=float);nf=np.array(N,dtype=float)
 lp=linprog(np.zeros(d),A_ub=np.vstack((nf,-nf)),b_ub=np.r_[r-cf,cf-1],bounds=[(None,None)]*d,method='highs')
 if lp.success:
  w=cf+nf@lp.x;active=[(i,1 if abs(x-1)<abs(x-r) else r) for i,x in enumerate(w) if min(abs(x-1),abs(x-r))<1e-6]
  for cand in combinations(active,d):
   ix,ends=zip(*cand);y=solve([N[i] for i in ix],[F(b)-c[i] for b,i in zip(ends,ix)])
   if y is not None and all(1<=x<=r for x in at(c,N,y)):return y
 for ix in combinations(range(r),d):
  A=[N[i] for i in ix]
  for ends in product((1,r),repeat=d):
   y=solve(A,[F(b)-c[i] for b,i in zip(ends,ix)])
   if y is not None and all(1<=x<=r for x in at(c,N,y)):return y
 return None

def projection_residual(rr,w):
 R=[list(row[:-1]) for row in rr];rec=[1/x for x in w]
 dot=lambda a,b:sum(x*y for x,y in zip(a,b))
 coeff=solve([[dot(a,b) for b in R] for a in R],[dot(a,rec) for a in R]);assert coeff is not None
 v=[sum(l*row[i] for l,row in zip(coeff,R)) for i in range(len(w))]
 return max(abs(a-b) for a,b in zip(rec,v))

def enclosure(rr,piv,r):
 c,N,free=affine(rr,piv,r);d=len(free);y0=box_vertex(c,N,r)
 if y0 is None:return None,'empty_box'
 if not d:w0=c;eps=F(0)
 else:
  cf=np.array(c,dtype=float);nf=np.array(N,dtype=float);y=np.array(y0,dtype=float)
  for it in range(100):
   w=cf+nf@y;grad=nf.T@(1/w)
   if np.max(abs(grad))<1e-13:break
   hh=nf.T@((1/w**2)[:,None]*nf);step=np.linalg.solve(hh,grad);lam=1.;old=np.sum(np.log(w));slope=np.dot(grad,step)
   while True:
    z=cf+nf@(y+lam*step)
    if min(z)>0 and np.sum(np.log(z))>=old+1e-4*lam*slope-1e-14:break
    lam*=.5
    if lam<1e-12:break
   y=y+lam*step
  # First try small exact rational stationary point. Exact test, not approximation.
  trial=at(c,N,[F(float(x)).limit_denominator(10000) for x in y])
  if all(x>0 for x in trial) and projection_residual(rr,trial)==0:
   w0=trial;eps=F(0)
  else:
   w0=at(c,N,[F(round(float(x)*10**13),10**13) for x in y]);assert min(w0)>0,(rr,w0)
   eps=r*max(F(r),max(w0))**2*projection_residual(rr,w0)
   assert eps<F(1,10**6),('residual too large',rr,eps)
 lo=[max(F(1),w-eps) for w in w0];hi=[min(F(r),w+eps) for w in w0]
 if any(a>b for a,b in zip(lo,hi)):return None,'outside_box'
 return tuple(sorted(zip(lo,hi))),'exact' if eps==0 else 'interval'

def main(r,path,out):
 start=time.monotonic();cnt=Counter();boxes={}
 for line in open(path):
  rank,mask=map(int,line.split());P=tuple(a for a in range(1,(1<<r)-1) if mask>>a&1)
  rr,piv=rref([[int(bool(a&(1<<i))) for i in range(r)]+[r] for a in P],r)
  assert rr is not None and len(piv)==rank
  box,status=enclosure(rr,piv,r);cnt[status]+=1
  if box is not None:
   # Group exactly equal boxes; numerically similar intervals still all retained.
   boxes.setdefault(box,P)
  if sum(cnt.values())%1000==0:print('enclose',r,dict(cnt),'boxes',len(boxes),'seconds',round(time.monotonic()-start,1),flush=True)
 print('enclose',r,dict(cnt),'boxes',len(boxes),'seconds',round(time.monotonic()-start,1),flush=True)
 with open(out,'w') as f:
  for box,P in sorted(boxes.items()):f.write(json.dumps({'box':[[str(a),str(b)] for a,b in box],'P':P})+'\n')
if __name__=='__main__':main(int(sys.argv[1]),sys.argv[2],sys.argv[3])
