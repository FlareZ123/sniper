#!/usr/bin/env python3
"""Exact diagnostics for the three-macro residue theorem. No external dependencies."""
from itertools import product, combinations_with_replacement
from math import comb, factorial, prod
from fractions import Fraction as F

def cv(n,k):return comb(n,k) if 0<=k<=n else 0

def convolution(a,b):
 c=[0]*(len(a)+len(b)-1)
 for i,v in enumerate(a):
  for j,w in enumerate(b):c[i+j]+=v*w
 return c

def interval_checks():
 count=0
 for a,b,c in combinations_with_replacement(range(1,31),3):
  if (a+b+c)%2==0:continue
  k=(a+b+c-3)//2
  p=convolution(convolution([1]*a,[1]*b),[1]*c)
  v=lambda i:p[i] if 0<=i<len(p) else 0
  d=2*v(k+1)-v(k)-v(k+2)
  assert (d==-1 if (a,b,c)==(1,1,1) else d>=0)
  count+=1
 return count

def mixed_checks():
 count=negative=0
 gamma={(0,0,0):1,(0,0,1):2,(0,0,2):3,(0,1,1):1}
 for ds in product(range(3),repeat=3):
  for s in range(13):
   H=sum(ds)+3*s
   for i in range((2*ds[0]-1)%3,2*H+1,3):
    for j in range((2*ds[1]-1)%3,2*H-i+1,3):
     M=(i,j,2*H-i-j)
     a=[0,0,0]
     for p in range(ds[0],M[0]+1,3):
      for q in range(ds[1],M[1]+1,3):
       v=comb(M[0],p)*comb(M[1],q)
       for t in range(3):
        r=H+3*(t-1)-p-q
        if r%3==ds[2]:a[t]+=v*cv(M[2],r)
     z=2*a[1]-a[0]-a[2]
     key=tuple(sorted(ds))
     expected=s==1 and M==tuple(2*d+2 for d in ds) and key in gamma
     assert (z==-gamma[key] if expected else z>=0),(ds,s,M,a,z)
     negative+=z<0;count+=1
 return count,negative

def absorption_checks():
 count=0
 for ds,gamma in [((0,0,0),1),((0,0,1),2),((0,0,2),3),((0,1,1),1)]:
  c=gamma*prod(F(factorial(d)**2,factorial(2*d+2)) for d in ds)
  a=[F(factorial(d),factorial(d+3)) for d in ds]
  if sum(ds)==0:assert 3*(a[0]**2-F(1,720))+3*a[0]**2>c
  else:assert 27*prod(a)**2>c**3
  count+=1
 for n in range(1,501):
  A=cv(2*n,n-1)-cv(2*n,n-2);E=cv(2*n,n-2)-cv(2*n,n-4)
  if n>=5:assert E>=A
  elif n==4:assert E+1==A
  else:assert F(E,A)==F(n-1,3)
  count+=1
 return count

def factor(w,d,smax):
 return [F(w**(3*k+d),factorial(3*k+d)) if 3*k+d>=0 else F(0) for k in range(smax+1)]

def sequence(ds,ws,smax):
 p=[F(1)]
 for w,d in zip(ws,ds):p=convolution(p,factor(w,d,smax))[:smax+1]
 return p

def mixture_checks():
 count=0
 for ds in product(range(3),repeat=3):
  for ws in product((1,2,5,20,100),repeat=3):
   U=[F(0)]+sequence(ds,ws,9)
   B=sequence(tuple(d-1 for d in ds),ws,10)
   for theta in (F(0),F(1,3),F(2,3),F(1)):
    G=[u+theta*b for u,b in zip(U,B)]
    for k in range(1,10):
     assert G[k]**2>G[k-1]*G[k+1],(ds,ws,theta,k-1)
     count+=1
 return count

if __name__=='__main__':
 print('intervals',interval_checks())
 print('mixed monomials, exceptional negatives',mixed_checks())
 print('absorption/ratio comparisons',absorption_checks())
 print('direct strict mixtures',mixture_checks())
 print('PASS')
