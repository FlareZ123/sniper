#!/usr/bin/env python3
"""Exact bridge n=14..43, using n=14..21 verified A89 diagonal ceiling.
Run after joint_one_defect125.cpp; no floating-point comparison.
"""
from math import isqrt
from pathlib import Path
from fractions import Fraction as F
from math import comb,factorial,prod
from functools import lru_cache
A,b=F(617,250),F(393,250);K=(A/3)**2;g=A*A/12

def fall(n,k):return prod(range(n-k+1,n+1))
@lru_cache(None)
def Z(q,s):
 if q==0:return F(s==0)
 return sum(Z(q-1,s-j)/F(j+2) for j in range(s+1))/q
@lru_cache(None)
def poly(d,q,kind):
 p=[F(1)]+[F(i+1,2) for i in range(1,q+1)] if kind=='avg' else [F(i+1 if kind=='two' else 1) for i in range(q+1)]
 for k in range(1,q+1):
  p=[sum(p[i-j*k]*comb(d*k,j)*b**j for j in range(min(i//k,d*k)+1)) for i in range(q+1)]
 return p
@lru_cache(None)
def generic(n,q,s,d):
 r=q+s;l=n-r
 return A**r*F(fall(l,q),fall(n,r))*Z(q,s)*(K*g**max(0,d-r) if l>=2 else 1)

def pure(n,q,d):
 x=generic(n,q,0,d);m=n-2*q
 if m>q+1:
  c=poly(d,q,'avg')[q];h=factorial(q)*A**(2*q)*K*g**max(0,d-4*q)*c*c/(2**q*fall(n,2*q));x=min(x,h)
 return x

def one3(n,q,d):
 x=generic(n,q,1,d);m=n-2*q-1
 if m>q+1 and q>=2:
  P=poly(d,q-1,'two');R=poly(d,q-1,'one');c=F(n,2)*b*sum(P)+sum(R)
  h=q*factorial(q)*A**(2*q+1)*K*g**max(0,d-4*q-1)*c*c/(3*2**(q-1)*fall(n,2*q+1));x=min(x,h)
 return x

def diag(n,d):
 v=K*g**d
 for q in range(1,n//2+1):
  v+=pure(n,q,d)
  if n>=2*q+1:v+=one3(n,q,d)
  for s in range(2,n-2*q+1):v+=generic(n,q,s,d)
 return v

# certified decimal enclosure of pi from Machin checker; use tighter than A0
def atan_bounds(z):
 p=sum((-1)**k*z**(2*k+1)/(2*k+1) for k in range(12))
 return p,p+z**25/25
l5,u5=atan_bounds(F(1,5)); l239,u239=atan_bounds(F(1,239))
assert F(31415926,10**7)<16*l5-4*u239<16*u5-4*l239<F(31415927,10**7)
AL=F(31415926,2*10**7)**2
AU=F(31415927,2*10**7)**2
assert AU<A and F(31415927,2*10**7)<b

def sqrt_up(x):
 if not x:return F(0)
 scale=10**10
 return F(isqrt((x.numerator*scale*scale)//x.denominator)+1,scale)

E=[1,1];row=[1]
for n in range(2,44):
 nxt=[0]
 for x in reversed(row):nxt.append(nxt[-1]+x)
 E.append(sum(nxt));row=nxt

@lru_cache(None)
def Z3(e,v,s):
 # weight for e even long cycles, v odd long cycles; multiplicity factorials.
 if e==0 and v==0:return F(s==0)
 if e:
  return sum((Z3(e-1,v,s-k)/F(k+2) for k in range(0,s+1,2)),F(0))/e
 return sum((Z3(e,v-1,s-k)/F(k+2) for k in range(1,s+1,2)),F(0))/v

def alt_groups(n):
 norm=AU**(n-1)/factorial(n)
 ans={}
 for q in range(1,n//2+1):
  for s in range(n-2*q+1):
   m=n-2*q-s
   value=F(0)
   assert sum(Z3(e,q-e,s) for e in range(q+1))==Z(q,s)
   for e in range(q+1):
    if n%2 and e:continue
    v=q-e; o=m+v
    value+=Z3(e,v,s)*E[o]**2/factorial(m)
   ans[q,s]=norm*value
 return ans

def cross_bound(n,d,alt):
 total=sqrt_up(K*g**d)*F(E[n],factorial(n))*sqrt_up(AU**(n-1))
 for (q,s),a in alt.items():
  if not a:continue
  ub=pure(n,q,d) if s==0 else one3(n,q,d) if s==1 else generic(n,q,s,d)
  total+=sqrt_up(a*ub)
 return total


# Verified exhaustive diagonal maxima among nonalternating words, A89 output
# gessel_finite89.txt blob 5a2ebe31, rows n=14..21 (see proof for full pin).
small_diag=dict(zip(range(14,22),[236799,1403760,9110865,60465492,449771573,3356181079,27686189031,229709297409]))
H={}
for line in Path(__file__).with_name('joint_one_defect125.txt').read_text().splitlines():
 fields=line.split(); n=int(fields[0]); assert n not in H
 H[n]=int(fields[3].split('=')[1])
 # count all partitions and multiset splits (sum p(j)p(n-j)).
 pcount=[1]+[0]*n
 for k in range(1,n+1):
  for j in range(k,n+1):pcount[j]+=pcount[j-k]
 assert int(fields[1].split('=')[1])==pcount[n]
 assert int(fields[2].split('=')[1])==sum(pcount[j]*pcount[n-j] for j in range(n+1))
assert set(H)==set(range(8,44))
min_cross=F(1); min_diag=F(1)
for n in range(14,44):
 h=F(H[n],factorial(n))*AL**(n-1)
 a=alt_groups(n)
 cs=max(cross_bound(n,d,a) for d in range(2,n-1))
 if n in small_diag:
  assert small_diag[n]<H[n]
  ds=F(small_diag[n],factorial(n))*AU**(n-1)
 else:
  ds=max(diag(n,d) for d in range(2,n-1))
 assert ds<h and cs<h,(n,ds,cs,h)
 min_cross=min(min_cross,h-cs);min_diag=min(min_diag,h-ds)
 print(n,'high-cross margin >',int((h-cs)*10**9),'e-9; high-diag margin >',int((h-ds)*10**9),'e-9; PASS')
assert min_cross>0 and min_diag>0
print('all 30 orders, every d>=2, PASS')
