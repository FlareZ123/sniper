#!/usr/bin/env python3
from math import comb,isqrt,gcd
from functools import lru_cache
from fractions import Fraction

def F(m):return 1+(m+1)**2//4
def feasible(M):
 return [m for m in range(1,isqrt(4*M-5)+1) if 2*F(m)>M+1 and F(m-1)<M]
def amax(M,h,m):
 return isqrt(4*min(h-1,(F(m)-1)//(M//h))-1)-1
def collisions(m,b):
 t,r=divmod(m,b);return (b-r)*t*(t-1)//2+r*t*(t+1)//2
@lru_cache(None)
def worst_failure(m,w,s,r1,r2):
 # choose s-d from u singleton elements uniformly; pairs each split.
 worst=Fraction(0); witness=None
 for d in range(s+1):
  u=m-2*d; n=s-d
  if n>u:continue
  denom=comb(u,n)
  for p in range(d+1):
   v=max(0,w-2*p)
   if v>u:continue
   low=max(0,n-(u-v));hi=min(n,v)
   # outside d_H=p; want p+X>=r1 and p+v-X>=r2.
   fail=sum(comb(v,x)*comb(u-v,n-x) for x in range(low,hi+1) if p+x<r1 or p+v-x<r2)
   f=Fraction(fail,denom)
   if f>worst:worst=f;witness=(d,p,v)
   if worst==1:return worst,witness
 return worst,witness

def splits(M,m):
 k=isqrt(M)
 if m<=2*k-2: return [(m//2,2,2,'strong')]
 if m==2*k-1:return [(k-1,2,3,'weak-k')]
 if m==2*k:return [(k,3,3,'weak-k'),(k-1,2,4,'skew')]
 if m==2*k+1:return [(k,3,4,'weak-k+1')]
 raise ValueError((M,m,k))

def scan(N=9999):
 fails=[];rows=0;worst=Fraction(0); max_by_kind={}; simple={}
 for M in range(15,N+1,6):
  if M%3 or M%2==0:continue
  v=M
  while v%3==0:v//=3
  if v==1:continue
  for m in feasible(M):
   w=m-amax(M,M//3,m)
   R=3; possible=[]
   while M%R==0:
    if collisions(m,M//R)<=(R-1)//2:possible.append(R)
    R*=3
   if not possible:continue
   R=max(possible); H=(R-1)//2
   for s,r1,r2,tag in splits(M,m):
    rows+=1
    p,ww=worst_failure(m,w,s,r1,r2)
    # for skew split d<=s=k-1; covered automatically.
    b=H*p
    if b<1:worst=max(worst,b)
    else:
     fails.append((M,m,R,w,s,r1,r2,tag,float(b),ww))
     max_by_kind[tag]=max(max_by_kind.get(tag,0),M)
    if R==3 and w>=r1+r2:simple[tag]=simple.get(tag,0)+1
 print('rows',rows,'cached',worst_failure.cache_info(),'failure rows',len(fails),'largest success',worst)
 print('failure maxima',max_by_kind,'R=3 simple',simple)
 print('fail groups by R/kind')
 from collections import Counter
 print(Counter((a[2],a[7]) for a in fails))
 print('first and last failures:')
 for x in fails[:80]+fails[-20:]:print(x)
 return fails
if __name__=='__main__':scan()
