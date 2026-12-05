#!/usr/bin/env python3
"""Restricted Stirling transform: all elementary input products with each index >=3.
For lower memory run each n in its own process: python3 stirling_high_certificate_agent65.py n n.
"""
from stirling_e_certificate_agent65 import *

def verify_high(n):
 t=time.time();ps=parts(n); aa=tuple(conj(mu) for mu in ps if mu and conj(mu)[-1]>=3);m=len(aa)
 if not m:return 0
 groups={};At=[[] for _ in ps]
 for i,mu in enumerate(ps):
  groups.setdefault(len(mu),[]).append((i,mu))
  for j,a in enumerate(aa):
   x=c(mu,a)
   if x:At[i].append((j,x))
 count=0
 for d in range(1,n):
  qs,B=basis(d);C=[[0]*m for _ in qs]
  for k,nu in enumerate(qs):
   dest=C[k]
   for i,mu in groups.get(len(nu),[]):
    if not At[i]:continue
    v=tc(mu,nu)
    if v:
     for j,x in At[i]:dest[j]+=v*x
  for k,col in enumerate(B):
   ck=C[k]
   if min(ck)<0:
    j=next(j for j,x in enumerate(ck) if x<0)
    raise AssertionError(('NEG',n,d,aa[j],conj(qs[k]),ck[j]))
   assert col[0]==(k,1)
   for j,x in col[1:]:
    cj=C[j]
    for i,v in enumerate(ck):
     if v:cj[i]-=x*v
   count+=len(ck)
  if d%5==0:print('  d',d,'count',count,'t',round(time.time()-t,1),flush=True)
 assert count==m*sum(len(parts(d)) for d in range(1,n))
 print('PASS high n',n,'profiles',m,'entries',count,'seconds',round(time.time()-t,2),flush=True);return count

if __name__=='__main__':
 lo=int(sys.argv[1]);hi=int(sys.argv[2]);assert 1<=lo<=hi
 print('TOTAL',sum(verify_high(n) for n in range(lo,hi+1)),flush=True)
