#!/usr/bin/env python3
"""Necessary full-colour rank profiles for (19,8), slack <=12.
Requires exact rank-profile files (full_color_profiles19.cpp).
Does not assume any heavy entry at rank zero.
"""
import itertools as it, math, sys, json, pathlib
from functools import lru_cache
import numpy as np
A,M,N,R=11,8,19,9
C2=lambda n:n*(n-1)//2
@lru_cache(None)
def load(h,L):
 return np.loadtxt(pathlib.Path(__file__).parent/'profiles'/f'{h}_{L}.txt',dtype=np.int16,ndmin=2)
@lru_cache(None)
def cut_lb(k):
 D=sorted([r for r in range(k)]*(M-1));F=sorted([r+u for r in range(k)for u in range(r+1,k)]*(M-1));T=sorted([r for r in range(k)for _ in range(A-k)]*(M-1))
 D=[0]+list(it.accumulate(D));F=[0]+list(it.accumulate(F));T=[0]+list(it.accumulate(T));v=[100000]*(A*k+1)
 for d in range(k+1):
  for f in range(C2(k)+1):
   for t in range(k*(A-k)+1):v[d+2*f+t]=min(v[d+2*f+t],D[d]+F[f]+T[t])
 for i in range(A*k-1,-1,-1):v[i]=min(v[i],v[i+1])
 return np.array(v,dtype=np.int32)
def bounds(s):
 e=[b.bit_count()-1 for b in s];h=[A-v for v in e];L=[sum(z!=b and s[b]>>z&1 for b in range(M)) for z in range(M)]
 caps=[[A+1+L[z] for r in range(A)]for z in range(M)]
 for z in range(M):
  for r in range(A):
   k=r+1;cap=caps[z][r]
   if z==0:cap=min(cap,5 if r or all(x==2 for x in e) else 6)
   if k>=2:
    den=C2(k);cost=sum(C2(max(0,k-e[b])) for b in range(M) if b!=z);cap=min(cap,R-(cost+den-1)//den)
   if z==0:
    for b in range(M):
     low=sum(max(0,k-e[w])for w in range(1,M)if s[b]>>w&1);cap=min(cap,R-(low+k-1)//k)
   else:
    low=max(0,k-e[0])+sum(max(0,k-e[w])for w in range(1,M)if w!=z and s[z]>>w&1);q=R-(low+k-1)//k
    if q<h[z]:cap=min(cap,q)
   caps[z][r]=max(0,cap)
 # Project row support: mass and exact overlap with B give independent caps for each mask and star.
 mx=[0]*M
 for mask in range(1,1<<M):
  if any(not mask&b for b in s):continue
  off=[(s[b]&mask&~1&~(1<<b)).bit_count()for b in range(M)]
  for st in range(1 if mask&1 else 0,(5 if all(x==2 for x in e) else 6)+1 if mask&1 else 1):
   if st+off[0]>R:continue
   hi=[st]+[0]*(M-1);ok=True
   for z in range(1,M):
    q=R-st-off[z]
    if q<0 or ((mask>>z&1) and q<1):ok=False;break
    if mask>>z&1:hi[z]=min(A+1+L[z],q)if q<h[z]else A+1+L[z]
   if not ok or sum(hi)<N:continue
   mx[0]=max(mx[0],st)
   for z in range(1,M):
    if mask>>z&1:mx[z]=max(mx[z],min(hi[z],N-st-((mask&~1).bit_count()-1)))
 for z in range(M):
  for r in range(A):caps[z][r]=min(caps[z][r],mx[z])
 return e,h,L,caps

def filtered(s):
 e,h,L,caps=bounds(s);S=321-sum(C2(v)for v in h)
 assert 0<=S<=12
 ps=[];bs=[]
 for z in range(M):
  a=load(h[z],L[z]);a=a[(a[:,0]<=S)&np.all(a[:,3:]<=caps[z],axis=1)]
  for k in range(2,A+1):
   H=a[:,3:3+k];n=np.maximum(0,A*k+max(0,k-e[z])-H.sum(1));cost=(H*np.arange(k)).sum(1);mix=sum(C2(max(0,k-e[b]))for b in range(M)if b!=z)
   a=a[cost+cut_lb(k)[n]+mix<=R*C2(k)]
  # The exact total of B-b comparisons, summed over all eleven A rows.
  # For star, every B-row has >=8 stars and all H_0<=6.
  if z==0:b=np.tile(a[:,3:].sum(1)[:,None],(1,M))
  else:
   v=(a[:,3:]>0).sum(1);b=np.column_stack([np.minimum(a[:,3:],h[z]).sum(1)if j==z else v if s[j]>>z&1 else np.zeros(len(a),dtype=int) for j in range(M)])
  ps.append(a);bs.append(b)
 return ps,bs,S

# min-plus exact diag/edge total DP (penalty truncated at S+1).
def extend(dp,opts,S):
 out=np.full((12,56),S+1,dtype=np.int16)
 for d,f,p in opts:
  if d<=11 and f<=55:np.minimum(out[d:,f:],dp[:12-d,:56-f]+p,out=out[d:,f:])
 return out

def opts(a):
 v={}
 for p,d,f,*_ in a:
  k=(int(d),int(f));v[k]=min(v.get(k,99),int(p))
 return [(d,f,p)for (d,f),p in v.items()]

def prune(ps,bs,S):
 # Fixpoint of exact d/f/p totals and eight B-load cap projections.
 while True:
  if any(len(a)==0 for a in ps):return ps,bs,False
  before=sum(map(len,ps));oo=list(map(opts,ps));bmins=np.array([b.min(0)for b in bs]);btotal=bmins.sum(0)
  if any(btotal>99):return ps,bs,False
  for z in range(M):
   dp=np.full((12,56),S+1,dtype=np.int16);dp[0,0]=0
   for j in range(M):
    if j!=z:dp=extend(dp,oo[j],S)
   a=ps[z];b=bs[z];good=(a[:,1]<=11)&(a[:,2]<=55)
   good &= (a[:,0]+dp[11-a[:,1],55-a[:,2]]<=S)
   good &= np.all(b+btotal-bmins[z]<=99,axis=1)
   ps[z]=a[good];bs[z]=b[good]
  if sum(map(len,ps))==before:return ps,bs,True

def solve(s):
 ps,bs,S=filtered(s);raw=[len(a)for a in ps];ps,bs,ok=prune(ps,bs,S)
 return raw,[len(a)for a in ps],ok

def skip_indices():
 return set(range(273))|set(map(int,'''273 274 275 276 277 278 279 280 281 282 283 284 285 286 287 288 289 290 291 292 293 294 295 296 297 298 299 300 301 302 303 305 306 307 308 309 310 311 312 314 315 316 319
304 313 317 318 320 321 323 324 325 326 328 329 330 331 332 333 334 335 336 337 338 339 340 341 342 343 344 345 346 347 348 349 350 351 352 353 355 357'''.split()))
if __name__=='__main__':
 import argparse
 p=argparse.ArgumentParser();p.add_argument('--start',type=int,default=0);p.add_argument('--stop',type=int,default=1479);p.add_argument('--mod',type=int,default=1);p.add_argument('--rem',type=int,default=0);args=p.parse_args()
 skip=skip_indices();assert len(skip)==354
 rows=[list(map(int,l.split()))for l in open(pathlib.Path(__file__).parent/'census309.txt')]
 for i,s in enumerate(rows):
  if i in skip or i<args.start or i>=args.stop or i%args.mod!=args.rem:continue
  a,b,ok=solve(s);print(i,*a,*b,int(ok),flush=True)
