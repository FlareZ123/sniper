#!/usr/bin/env python3
"""Exact small signed-base t=11 scan, both cubic and quadratic branches."""
from sympy import sqrt_mod
from functools import lru_cache
from math import isqrt
from repunit_finite13 import R, bounds, check
import sys

@lru_cache(None)
def roots(q):
 # Factor by trial division, then complete prime-root/prime-power/CRT recursion.
 if q==1:return (0,)
 p=next((v for v in range(2,isqrt(q)+1) if q%v==0),q)
 if p==q:
  if p==2:return tuple(k for k in range(2) if (k*k-k-10)%2==0)
  if p==41:return ((pow(2,-1,p))%p,)
  e=pow(41,(p-1)//2,p)
  if e==p-1:return ()
  assert e==1
  z=int(sqrt_mod(41,p));assert z*z%p==41%p
  inv=pow(2,-1,p)
  return tuple(sorted({(1+z)*inv%p,(1-z)*inv%p}))
 pp=p;m=q//p
 while m%p==0:pp*=p;m//=p
 if m==1:
  r=q//p
  return tuple(k for u in roots(r) for j in range(p) if ((k:=u+j*r)**2-k-10)%q==0)
 inv=pow(pp,-1,m)
 return tuple(u+pp*((v-u)*inv%m) for u in roots(pp) for v in roots(m))

def quadratic(a):
 # c=0. R10/d positive for |a|>=2. Thus k>=1 if a>1,
 # k<=1 if a<0; negative k allowed in the latter case. k=1 never works.
 r=abs(R(a,10));sg=1 if a>0 else -1
 def val(y):
  k=sg*y; return abs(k*(a*k-1))*(1+(a-1)*(k-1))
 lo=1;hi=1
 while val(hi)<r:hi*=2
 while lo<hi:
  m=(lo+hi)//2
  if val(m)<r:lo=m+1
  else:hi=m
 k=sg*lo
 return [k] if val(lo)==r and check(a,11,k) else []

def scan(lo,hi):
 count=passed=0;hits=[];bases=0
 for x in range(lo,hi+1):
  for a in (x,-x):
   q=abs(a-1);rs=roots(q)
   assert all((r*r-r-10)%q==0 for r in rs)
   bases+=1
   if not rs:continue
   if x==2:
    # B divides R11, thus |B|<=R11, independent of c.
    L=1;H=(abs(R(a,11))+1)//abs(a*(a-1))
   else:
    L,H=bounds(a,11)
    hits.extend((a,k,0) for k in quadratic(a))
   r11=R(a,11);r10=R(a,10);aq=a*(a-1)
   for s in (1,-1):
    # Prime quotient 11: |B|=1 mod 11 (all prime factors of |B|=1 mod 11).
    # Hence a(a-1)*y = 0 (positive k) or 2 (negative k) mod 11.
    if aq%11==0 and s==-1:continue
    for r in rs:
     stride=q;res=s*r%q
     if aq%11:
      assert q%11
      z=(0 if s==1 else 2)*pow(aq,-1,11)%11
      res+=q*((z-res)*pow(q,-1,11)%11);stride*=11
     start=L+(res-L)%stride
     for y in range(start,H+1,stride):
      k=s*y;count+=1
      B=1+aq*k
      if r11%B:continue
      passed+=1
      d=k*(a*k-1)
      if r10%d:continue
      cnum=r10//d-1-(a-1)*(k-1);den=(a-1)*B
      if cnum%den:continue
      assert check(a,11,k)
      hits.append((a,k,cnum//den))
 print('range',lo,hi,'signed bases',bases,'k tested',count,'B divisibility',passed,'hits',sorted(set(hits)),flush=True)
 return hits
if __name__=='__main__':scan(int(sys.argv[1]),int(sys.argv[2]))
