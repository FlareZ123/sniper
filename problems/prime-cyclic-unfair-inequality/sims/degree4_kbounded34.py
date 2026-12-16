#!/usr/bin/env python3
"""Uniform ten-value gate for missing-cubic quartics; exact scalar scan."""
import sys,math
from degree4_gate34 import norms,ratio,crt
from degree4_interval34 import recurrence,candidates as scalar_candidates

def candidates(q,mode):
 bs=norms(q,mode)[0];data=[]
 for p,e in sorted(bs.items()):
  rr=[]
  for v in range(1,e+1):
   rs=ratio(q,mode,p,v)
   if rs:rr.append((p**v,rs))
  if rr:data.append((p,rr))
 return data

def gate(q):
 data=candidates(q,3);print('q',q,'local',[(p,[(m,len(rs)) for m,rs in rr]) for p,rr in data],flush=True)
 for k in range(-5,5):
  out=[(1,(0,0,0,0,0))];eligible=[]
  for p,rr in data:
   pairs=[(m,v) for m,rs in rr for v in rs if (v[1]-v[2]-k)%m==0]
   if pairs:eligible.append((p,len(pairs)))
   out += [(m*n,tuple(crt(a,m,b,n) for a,b in zip(u,v))) for m,u in out for n,v in pairs]
  good=[(m,u) for m,u in out if m>=4 and k*k<m and all(u[i] for i in [0,1,2,4])]
  print('k',k,'eligible',eligible,'classes',len(good),'max K',max([m for m,u in good] or [0]),'cap',max([(m-1)//(k*k) if k else m for m,u in good] or [0]),flush=True)
  for m,u in good:yield (m,k,u)

def scan(q):
 nclass=feasible=exact=witnesses=0
 for K,k,a in gate(q):
  nclass+=1;cap=math.isqrt(K);scalar_cap=(K-1)//(k*k) if k else K
  v=recurrence(q,K,a)
  x=scalar_candidates(K,a,cap,scalar_cap,k,True);y=scalar_candidates(K,v,cap,scalar_cap,k,False)
  if not x and not y:continue
  if not x:x=scalar_candidates(K,a,K//min(p[0] for p in y),scalar_cap,k,True)
  if not y and x:y=scalar_candidates(K,v,K//min(p[0] for p in x),scalar_cap,k,False)
  if not x or not y or min(p[0] for p in x)*min(p[0] for p in y)>K:continue
  feasible+=1
  x=scalar_candidates(K,a,K//min(p[0] for p in y),scalar_cap,k,True)
  if not x:continue
  y=scalar_candidates(K,v,K//min(p[0] for p in x),scalar_cap,k,False)
  for mx,ds,X in x:
   for my,us,Y in y:
    if mx*my>K:continue
    exact+=1
    Z=[sum(X[l]*Y[(j-l)%q] for l in range(5)) for j in range(q)]
    if Z==[0]+[K]*(q-1):print('WITNESS',K,k,X,Y);witnesses+=1
 print('RESULT',q,nclass,feasible,exact,witnesses,flush=True)
 if q==23:assert (nclass,feasible,exact,witnesses)==(65,0,0,0)

if __name__=='__main__':
 for q in map(int,sys.argv[1:] or ['23']):scan(q)
