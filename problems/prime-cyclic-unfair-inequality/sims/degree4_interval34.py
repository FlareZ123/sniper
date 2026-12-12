#!/usr/bin/env python3
"""Exact interval CRT and scalar scan, missing coefficient 3, q=17,19.
Pass path to compiled degree4_interval34.cpp then desired prime(s).
"""
import sys,math,subprocess
from degree4_gate34 import norms,ratio,crt

def vectors(data,K,k):
 parts=[]
 for p,rs in data:
  if K%p==0:
   assert K%(p*p)!=0
   local=[v for v in rs if (v[1]-v[2]-k)%p==0]
   assert local;parts.append((p,local))
 assert math.prod(p for p,r in parts)==K
 out=[(1,(0,0,0,0,0))]
 for p,rs in parts:
  out=[(m*p,tuple(crt(a,m,b,p) for a,b in zip(u,v))) for m,u in out for v in rs]
 for m,a in out:
  assert m==K and a[4]==1 and a[3]==0 and (a[1]-a[2]-k)%K==0
  yield a

def recurrence(q,K,a):
 v=[0]*q;v[-3]=1;ai=pow(a[0],-1,K)
 for j in range(1,q):
  x=-ai*sum(a[l]*v[(j-l)%q] for l in range(1,5))%K
  if j>=q-4:assert x==(j==q-3)
  v[j]=x
 assert all(sum(a[l]*v[(j-l)%q] for l in range(5))%K==0 for j in range(q))
 return v

def viable(v):
 pos=[x for x in v if x];return pos and min(pos)<max(pos) and math.gcd(*pos)==1

def candidates(K,v,cap,scalar_cap,k,is_x):
 out=[]
 for t in range(1,min(cap,scalar_cap)+1):
  if math.gcd(t,K)>1:continue
  w=tuple(t*x%K for x in v)
  if (w[1]-w[2] if is_x else w[-5]-w[-6])!=k*t:continue
  if max(w)<=cap and viable(w):out.append((max(w),t,w))
 return out

def run(exe,q):
 assert q in (17,19)
 data=[]
 for p,e in sorted(norms(q,3)[0].items()):
  rs=[]
  for k in range(1,e+1):
   rr=ratio(q,3,p,k)
   if rr:assert k==1;rs+=rr
  if rs:data.append((p,rs))
 print('q',q,'full monic classes',math.prod(1+len(rs) for p,rs in data)-1,flush=True)
 lines=[f'{len(data)} {4 if q==17 else 6}']
 for p,rs in data:
  ks=sorted({(v[1]-v[2])%p for v in rs});lines.append(' '.join(map(str,[p,len(ks),*ks])))
 result=subprocess.run([exe],input='\n'.join(lines)+'\n',text=True,stdout=subprocess.PIPE,check=True)
 hits=[tuple(map(int,l.split())) for l in result.stdout.splitlines()]
 assert len(hits)==len(set(hits))
 nclass=nzero=feasible=exact=witnesses=maxscalar=0
 for K,k in hits:
  assert k*k<K
  cap=math.isqrt(K);scalar_cap=(K-1)//(k*k) if k else K
  maxscalar=max(maxscalar,scalar_cap)
  for a in vectors(data,K,k):
   nclass+=1
   if any(a[i]==0 for i in [0,1,2,4]):nzero+=1;continue
   v=recurrence(q,K,a)
   x=candidates(K,a,cap,scalar_cap,k,True)
   y=candidates(K,v,cap,scalar_cap,k,False)
   if not x and not y:continue
   if not x:x=candidates(K,a,K//min(p[0] for p in y),scalar_cap,k,True)
   if not y and x:y=candidates(K,v,K//min(p[0] for p in x),scalar_cap,k,False)
   if not x or not y or min(p[0] for p in x)*min(p[0] for p in y)>K:continue
   feasible+=1
   x=candidates(K,a,K//min(p[0] for p in y),scalar_cap,k,True)
   if not x:continue
   y=candidates(K,v,K//min(p[0] for p in x),scalar_cap,k,False)
   for mx,ds,X in x:
    for my,us,Y in y:
     if mx*my>K:continue
     exact+=1
     Z=[sum(X[l]*Y[(j-l)%q] for l in range(5)) for j in range(q)]
     if Z==[0]+[K]*(q-1):print('WITNESS',K,k,X,Y);witnesses+=1
 print('q',q,'hits',len(hits),'ratio_classes',nclass,'zero_removed',nzero,'max_scalar_cap',maxscalar,'feasible_max_classes',feasible,'exact_pairs',exact,'witnesses',witnesses,flush=True)
 assert feasible==witnesses==0
 assert (len(hits),nclass,maxscalar)==({17:(94,95,5517),19:(109,115,28334)}[q])

if __name__=='__main__':
 for q in map(int,sys.argv[2:] or ['17','19']):run(sys.argv[1],q)
