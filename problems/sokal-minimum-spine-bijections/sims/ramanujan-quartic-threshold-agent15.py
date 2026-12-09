#!/usr/bin/env python3
"""Exact rational and finite max-plus sanity audit for the 2133/1000 proof.
The all-index argument is analytic. No finite determinant scan is required.
"""
from fractions import Fraction as F
from itertools import combinations, permutations
from math import comb
import sys
b=F(2133,1000); e0=100000; bp=b+F(1,e0); delta=F(1,4000)
A=2/b+b**-4/(1-b**-2)
L=A*b/(b-1)
B=1/b+b**-2/(1-b**-2)
Lc=B+1/(b-1)+(B-1/b)/(b-1)
rounding=(bp-b)/(b-1)**2
assert Lc==L
assert min(1-A,b/(b-1)-L)-rounding>delta
assert 64*delta*e0>max(1+F(5*16,4),(1+F(7*25,4))/b)
assert F(9,7)*F(6,5)**2<b
print('A =',float(A),'L =',float(L),'rounding bound =',float(rounding),'normalized guaranteed gap >',delta,flush=True)
def exponents(N):
 e=[0,e0]
 for i in range(2,N+1):e.append((2133*e[-1]+999)//1000)
 return e
def moments(j,N,e):
 a=[{(0,0):0}]
 for n in range(N):
  c={}
  for (r,z),w in a[-1].items():
   i=n-r-z
   for p in range(i+1):
    s=0
    for h in range(i-p+1):
     if h:
      lev=i-p-h+1
      if lev>=j:break
      s+=e[lev]
     key=r+h,z+p
     c[key]=max(c.get(key,-1),w+s)
  a.append(c)
 return a
def convolve(a,b):
 c={}
 for (r,z,s),w in a.items():
  for (h,p),v in b.items():
   key=r+h,z+p,s+int(h>0)
   c[key]=max(c.get(key,-1),w+v)
 return c
def audit(maxn):
 e=exponents(maxn+2); checked=0; terms=0
 for n in range(2,maxn+1):
  ml=moments(n-1,n,e); mh=moments(n-2,n,e) if n>=3 else None
  for k in range(2,n//2+2):
   for amax in range(k-1,n-k+2):
    bmax=n-amax
    for I0 in combinations(range(amax),k-1):
     I=I0+(amax,)
     for J0 in combinations(range(bmax),k-1):
      J=J0+(bmax,)
      D=sum(I)+sum(J); m=k-int(I[0]==J[0]==0); C=D-n-(m-1)
      for perm in permutations(range(k)):
       ds=[I[i]+J[perm[i]] for i in range(k)]
       a={(0,0,0):0}
       for d in ds:a=convolve(a,ml[d])
       for (r,z,s),w in a.items():
        if r==0 or z>C or D-r-z<m or z<comb(max(k-r,0),2):continue
        rmin=next(h for h in range(k+1) if z>=comb(k-h,2)); t=min(n-1,r-max(1,rmin)+1)
        if t==n-1 and perm[-1]==k-1:continue
        if t<n-1 and s<max(1,rmin):continue
        V=sum(e[n-t:n]);assert (V-w)*4000>e[n-1], (n,k,I,J,perm,r,z,s,w,V,'low')
        terms+=1
       if perm[-1]==k-1 or mh is None:continue
       a={(0,0,0):0}
       for d in ds:a=convolve(a,mh[d])
       for (r,z,s),w in a.items():
        if r==0 or z<=C or D-r-z<m or z<comb(max(k-r,0),2):continue
        assert 1<=r<=n-2
        V=sum(e[n-1-r:n-1]);assert (V-w)*4000>e[n-2], (n,k,I,J,perm,r,z,s,w,V,'high')
        terms+=1
       checked+=1
  print('maximum entry',n,'avoiding permutations',checked,'tested allocations',terms,flush=True)
if __name__=='__main__':audit(int(sys.argv[1]) if len(sys.argv)>1 else 8)
