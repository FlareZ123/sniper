#!/usr/bin/env python3
"""Exact polynomial and conductor certificates for low-deficit one-sided peel."""
from itertools import product
from math import comb,prod
from OverlapPeel77 import coeffs,add,mul,scale,I,J,V,Z

def signs():
 cases=[('i>=j,v>=j',I+J+1,J+1,J+1+V,I+J+Z+2,J+1,J+1+V,J+1,I+J+1),
 ('j>=i,v>=j',I+1,I+J+1,I+J+1+V,I+Z+2,I+J+1,I+J+1+V,I+1,I+J+1),
 ('i>=j>=v',I+J+V+2,J+V+2,V+2,I+J+V+Z+3,V+2,J+V+2,J+V+2,I+J+V+2),
 ('j>=i>=v',I+V+2,I+J+V+2,V+2,I+V+Z+3,V+2,I+J+V+2,I+V+2,I+J+V+2),
 ('j>=v>=i',I+1,I+V+J+1,I+V+1,I+Z+2,I+V+1,I+V+J+1,I+1,I+V+J+1)]
 n=ncoeff=0
 for label,i,j,v,z,k,w,ell,u in cases:
  p,q,y,r,a,A,den,n1,n2,P,S,R=coeffs(i,j,v,z)
  cn=k*w; cd=y+k-1; deltaN=A*u*ell;deltaD=z*(z+u)
  K=add(scale(mul([cn,cd],P),den),scale([0]+S,n1*cd)); H=scale([0]+R,n2*cd)
  C=add(K,H)
  nn=0
  for e2,e3 in product([0,1],repeat=2):
   B=add(scale(C,deltaD),[-deltaN*H[1],-deltaN*e2*H[2],-deltaN*e3*H[3]])
   B=add(scale(B,16*A**2),scale(mul([cn,cd],P),-den*deltaD))
   for f in B:
    assert f and all(x>0 for x in f.values()), (label,e2,e3)
    nn+=len(f);n+=1
  ncoeff+=nn
  print(label, nn,flush=True)
 print('sign total',n,ncoeff,flush=True)

def mass(q,z,i,j,v,tail=False):
 p=z+j;y=z+i;r=y+v;a=q+v;A=a-1;k=min(j,v);ell=min(i,j);n=k+ell;d=n+3
 D=comb(q+p+r,q)*comb(a+z,p)
 mV=prod(min(A-y-h,y+h) for h in range(k))
 mL=prod(min(A-z-h,z+h) for h in range(ell))
 return D*mV*mL*p>=16*(q+1)*d*(A if tail else A-1)*A**(n+4)

def finite():
 assert all(2**(q//2-12)>=32*q**6 for q in (120,121))
 assert 122**6<2*120**6
 n=m=0;bad=[];badmono=[]
 for q in range(11,120):
  for i in range(1,q):
   for z in range(i+1,q-i-7):
    j=q-z-i
    for v in range(2,j):
     if not mass(q,z,i,j,v): bad.append((q,z,i,j,v))
     n+=1
    ell=min(i,j);n0=q+z+1;A0=q+j-1
    if 2*n0*A0 < (ell+6)*(2*A0+n0+1):badmono.append((q,z,i,j,j))
    if not mass(q,z,i,j,j,tail=True):bad.append((q,z,i,j,j))
    m+=1
  if q%10==0:print('q',q,n,m,'bad',len(bad),'badmono',len(badmono),flush=True)
 print('total',n,m,'bad',len(bad),'badmono',len(badmono),flush=True)
 print('bad',bad[:50],'badmono',badmono[:50],flush=True)
 assert not bad and not badmono

if __name__=='__main__':signs();finite()
