#!/usr/bin/env python3
"""Exact polynomial-trace certificate. Pure Python; no field/search library."""
from itertools import product
q=5
exponents=(0,1,3,4)
phi=tuple(map(int,'23030311320322032110134023442424434134044243202011043302100013220403112240432313310103343201310404024'))
assert len(phi)==4*q*q+1

def mul(a,b):
 c=[0]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b):c[i+j]=(c[i+j]+x*y)%q
 return c

def power(a,n):
 v=[1]
 while n:
  if n&1:v=mul(v,a)
  n>>=1
  if n:a=mul(a,a)
 return v

def poly(a):
 f=[0]*(exponents[-1]+1)
 for i,x in zip(exponents,a):f[i]=x
 return f

def frob(f):
 a=[0]*(q*(len(f)-1)+1)
 for i,x in enumerate(f):a[q*i]=x
 return a

def check(phi):
 count=0
 for i in range(4):
  for j in range(i+1,4):
   free=[(0,k) for k in range(i+1,4) if k!=j]+[(1,k) for k in range(j+1,4)]
   for xs in product(range(q),repeat=len(free)):
    v=[[int(k==i) for k in range(4)],[int(k==j) for k in range(4)]]
    for (r,k),x in zip(free,xs):v[r][k]=x
    f,g=map(poly,v);fq,gq=frob(f),frob(g)
    t=[(a-b)%q for a,b in zip(gq,mul(power(f,q-1),g))]
    D=[(a+b)%q for a,b in zip(power(fq,q-1),power(t,q-1))]
    out=[sum(a*b for a,b in zip(phi,mul(D,w)))%q for w in (fq,gq)]
    assert out!=[0,0],(v,out)
    count+=1
 assert count==(q*q+1)*(q*q+q+1)
 print(q,count,'PASS')
if __name__=='__main__':check(phi)
