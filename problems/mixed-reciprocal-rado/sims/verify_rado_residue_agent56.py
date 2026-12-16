#!/usr/bin/env python3
"""Exact residue and sparse forcing certificates for fixed reciprocal arities.
Requires verify_rado_extended_agent56.py in the same directory.
The analytic all-k red-1 lemma and prime-family lower override are in
uniform-red1-and-prime-family-agent56.md (Theorems 1 and 3).
"""
from verify_rado_extended_agent56 import *
from bisect import bisect_left,bisect_right
from heapq import heappush,heappop

@lru_cache(None)
def seeds(l,b):
 return tuple(sorted({b}|{l*i for i in range(1,b)}|{t*L//r for y,s,r,t,L in residuals(l,b) if t*L%r==0 and t*L//r>y}))

@lru_cache(None)
def cert_table(l,b,Q):
 d=Q-b
 assert d>0
 coins=[x-b for x in seeds(l,b) if b<x<Q]
 dist=[None]*d;dist[0]=(0,0)
 heap=[(0,0,0)]
 while heap:
  w,s,r=heappop(heap)
  if dist[r]!=(w,s):continue
  for x in coins:
   v=(r+x)%d;cost=(w+d-x,s+x)
   if dist[v] is None or cost<dist[v]:
    dist[v]=cost;heappush(heap,(*cost,v))
 return dist

def fast(k,l,a,b):
 N=k*l*a; kb=k*b; S=seeds(l,b)
 if S[0]<b:return True
 targets=S[bisect_left(S,kb):bisect_right(S,N)]
 if not targets:return False
 # Q among forced red numbers; choose baseline and a few larger values, preferring moderate modulus.
 q0=l*(b-1); Qs={q0}
 for bound in (2*l*l,4*l*l,l*l):
  i=bisect_right(S,min(N,bound))-1
  if i>=0 and S[i]>b:Qs.add(S[i])
 for Q in sorted(Qs):
  d=Q-b; dist=cert_table(l,b,Q)
  for T in targets:
   x=T-kb; c=dist[x%d]
   if c is not None and x>=c[1] and k*d-x>=c[0]:return True
 return False

def compact_pairs(N,l,b,limit,two=False):
 es={(i,l*i) for i in range(1,min(N//l,limit)+1)}
 if two:
  # All smaller than b are blue under the branch assumption.
  for y,s,r,t,L in residuals(l,b):
   if t<2:continue
   for m in range(1,t):
    for x in range(max(b,y+1,m*L//r+1),min(N,t*L//r)+1):
     znum=(t-m)*L*x;zden=r*x-m*L
     if znum%zden==0 and x<=znum//zden<=N:es.add((x,znum//zden))
 return es

def bitget(bs,i):return i>=0 and i//8<len(bs) and (bs[i//8]>>(i%8))&1

def sparse_close(N,k,l,b,limit=1000,two=False,a=None):
 # All seeds in range are red. No larger-than-b reciprocal support is assumed beyond these pairs.
 R=set(x for x in seeds(l,b) if x<=N)
 B=set(range(1,b))
 if a is not None and b>a>=2 and N>=k*l*a:
  # From known red l,2l,...,a*l, all l*z (k<=z<=ka) are blue; hence z red.
  # Only sample this interval, enough for sound sparse proofs.
  R.update((k,k+1,k*a))
 es=compact_pairs(N,l,b,limit,two)
 V=set(R)|B
 for x,z in es:V.add(x);V.add(z)
 cap=max(V)-k*b
 rd=0
 if cap<0:return False,rd
 mask=(1<<(cap+1))-1
 while True:
  old=(len(R),len(B));rd+=1
  for x,z in es:
   if x in B:R.add(z)
   if z in B:R.add(x)
  if R&B:return True,rd
  ds=sorted(x-b for x in R if 0<x-b<=cap)
  sums=[1]
  for _ in range(k):
   p=sums[-1];v=p
   for d in ds:v|=p<<d
   v&=mask
   if v==p:break
   sums.append(v)
  sb=sums[-1].to_bytes((sums[-1].bit_length()+7)//8,'little')
  B.update(x for x in V if bitget(sb,x-k*b))
  if R&B:return True,rd
  targets=[x-k*b for x in R if x>=k*b]
  if targets:
   hi=max(targets);tr=sum(1<<d for d in targets)
   for x in V-R-B:
    d=x-b
    if not 0<d<=hi:continue
    for m in range(1,min(k,hi//d)+1):
     if (sums[min(k-m,len(sums)-1)]<<(m*d))&tr:B.add(x);break
  if R&B:return True,rd
  if old==(len(R),len(B)):return False,rd

def check_sparse(l,overrides={}):
 start=time.monotonic();K=max(l+1,1+max(int(m/l) for m in means(l,l)))
 print('START',l,'K',K,'means',len(means(l,l)),'sec',time.monotonic()-start,flush=True)
 aa=a_table(l,K);groups=[];fail=[];quick=larger=0;fallback=[];maxr=0
 for k in range(l+1,K):
  a=overrides.get((k,l),aa[k]); assert a>=aa[k]
  if a<l:
   if groups and groups[-1][1]==k-1 and groups[-1][2]==a:groups[-1]=(groups[-1][0],k,a)
   else:groups.append((k,k,a))
  for b in range(a+1,l+1):
   larger+=1
   if fast(k,l,a,b):quick+=1;continue
   N=k*l*a
   # Prefer small sparse closures; fall back to more edges if necessary.
   ok,r=sparse_close(N,k,l,b,min(1000,N//l),False,a)
   if not ok:
    ok,r=sparse_close(N,k,l,b,min(1000,N//l),True,a)
    fallback.append((k,b,2))
   if not ok:
    ok,r=sparse_close(N,k,l,b,N//l,True,a)
    fallback.append((k,b,3))
   if not ok:fail.append((k,l,a,b));print('FAIL',k,l,a,b,flush=True)
   maxr=max(maxr,r)
  if k%10000==0:print('progress',l,k,'quick',quick,'/',larger,'sec',round(time.monotonic()-start,2),flush=True)
 print('END',l,'K',K,'larger',larger,'quick',quick,'fallback',fallback,'fail',fail,'maxr',maxr,'sec',round(time.monotonic()-start,2),flush=True)
 print('A_GROUPS',l,groups,flush=True)
 return fail
if __name__=='__main__':
 for l in map(int,sys.argv[1:] or range(12,18)):
  assert not check_sparse(l,{(31,14):5,(43,19):5})
  residuals.cache_clear();means.cache_clear();seeds.cache_clear();cert_table.cache_clear()
