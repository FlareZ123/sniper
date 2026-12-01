#!/usr/bin/env python3
"""Subtraction-free gamma transitions; exact replay against the Fourier map."""
from math import comb
from functools import lru_cache

def C(n,k):return comb(n,k) if 0<=k<=n else 0
@lru_cache(None)
def mix(A,B,q):
 if q<0 or A<0 or B<1:return 0
 return sum(C(A,i)*C(B+q-i-1,q-i) for i in range(min(A,q)+1))
@lru_cache(None)
def posmat(L,K,j,h):
 n=L+K;eps0=L%2;eps=n%2;r=h-j;s=K-r;a=L+1-2*j
 if r<0 or s<0 or a+s<r or (j==0 and r==0):return None
 fac=1 if r==0 else C(a+s-1,r-1)
 if not fac:return None
 d0=(j-eps0)//2+1;d=(h-eps)//2+1
 cols=[]
 for l0 in range(d0):
  J=eps0+2*l0;out=[0]*d
  for i in range(J+1):
   for k in range(j-J+1):
    for ell in range(r+1):
     b=i+k+ell;p=i+k;J1=J+r-i-ell+k
     if s<b or (s-b)%2:continue
     q=(s-b)//2
     z=mix(h-b,2*h,q)
     if r:z=(a+p)*z+2*(j-p)*mix(h-b-1,2*h,q-1)+4*j*mix(h-b,2*h+1,q-1)
     assert J1%2==eps and 0<=J1<=h
     out[(J1-eps)//2]+=C(J,i)*C(j-J,k)*C(r,ell)*4**k*z*fac
  den=r or 1
  assert all(x%den==0 for x in out),(L,K,j,h,l0,out,den)
  cols.append([x//den for x in out])
 if not any(any(g) for g in cols):return None
 return list(zip(*cols))

if __name__=='__main__':
 from pathlib import Path
 import sys,time
 # Load only the definition portion of the independent Fourier checker.
 ns={}
 source=Path(__file__).with_name('schett-gamma-cone-agent23.py').read_text()
 assert '# normalized gamma corner vectors' in source
 exec(source.split('# normalized gamma corner vectors')[0],ns)
 matrix=ns['matrix']
 start=time.time();count=ent=0
 for L in range(31):
  for K in range(1,21):
   for j in range(1 if L else 0,(L+1)//2+1):
    for h in range(max(j,1),min(j+K,(L+K+1)//2)+1):
     a=posmat(L,K,j,h);b=matrix(L,K,j,h)
     assert a==b,(L,K,j,h,a,b)
     count+=1
     if a:ent+=len(a)*len(a[0])
 print(count,ent,'positive matrix matches',time.time()-start)
 assert (count,ent)==(44750,936673)
