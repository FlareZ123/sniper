#!/usr/bin/env python3
"""Exact degree-sequence transport strengthening of the rank-six packing LP."""
from pathlib import Path
import runpy
from fractions import Fraction as Q
from collections import defaultdict
from functools import lru_cache
from math import comb
C=lambda a,b:comb(a,b) if 0<=b<=a else 0
base=runpy.run_path(str(Path(__file__).with_name('rank-six-shifted-packing-agent32.py')))
@lru_cache(None)
def degree_histograms(b,u):
 # Nonincreasing positive degree lists of simple graphs on u vertices.
 # Erdos-Gallai is necessary and sufficient; enumerate every list exactly.
 ans=[]
 def rec(ds,left,hi):
  r=u-len(ds)
  if not r:
   if left:return
   if all(sum(ds[:i])<=i*(i-1)+sum(min(i,d)for d in ds[i:]) for i in range(1,u+1)):
    ans.append(tuple(ds.count(i)for i in range(1,u)))
   return
  for d in range(min(hi,left-r+1),max(1,(left+r-1)//r)-1,-1):rec(ds+[d],left-d,d)
 rec([],2*b,u-1)
 return tuple(ans)

def add_transport(L,X,J,W,Z,k=6):
 nc=C(2*k+3,k+1);T=defaultdict(list);p=[];pa=[];paa=[]
 for (a,b,u),i in X.items():
  if not a*b:continue
  hs=degree_histograms(b,u)
  V=[L.var(hi=nc)for h in hs]
  L.add([(j,1)for j in V]+[(i,-1)],0,True)
  for h,j in zip(hs,V):
   z=sum(d*(d-1)*ct for d,ct in enumerate(h,1))
   p.append((j,z));pa.append((j,a*z));paa.append((j,a*(a-1)*z))
   for d,ct in enumerate(h,1):
    if ct:T[a,d].append((j,ct))
 for a in range(1,k+2):
  for d in range(a+1,k+2):L.add(T[a,d]+[(j,-c)for j,c in T[d,a]],0,True)
 # Visible right pairs with one common omitted point have intersection k-1.
 # The marked-left moment and marked-left-pair moment distinguish them.
 L.add(pa+[(W[k-1],-2)],0,True)
 L.add(paa+[(Z[k-1,k-1],-1)],0,True)
 # All good right pair intersections of this type are among the total.
 L.add(p+[(J[k-1],-(k+2))])

if __name__=='__main__':
 lam=Q(1,5);delta=Q(1,2)
 for m in range(2,46):
  L,D=base['local'](m,lam,add_transport);du,val,num,x=L.generate()
  if x is None:
   du,val,num,x=L.generate(phase=True);assert val is not None and val>0,(m,val,num)
   print('PASS infeasible',m,float(val),flush=True)
  else:
   assert val is not None and val+delta*m>0,(m,val,num)
   print('PASS shifted',m,float(val+delta*m),flush=True)
 F=C(14,5)+1;N=C(15,6)
 print('PASS global mean degree <=',2*(Q(N,F)-2+delta)/lam)
