#!/usr/bin/env python3
"""Dependency-free F5 Rabin certificate for J_(K25 disjoint P3 disjoint K19)."""
from math import comb
from hashlib import sha256
A,B=25,19
p=5
u,v,w=1,3,1
core=((0,0,1),(1,0,3),(2,0,2),(2,1,1),(3,1,1))
def trim(a):
 a=[z%p for z in a]
 while a and a[-1]==0:a.pop()
 return a
def sub(a,b):
 return trim([(a[i] if i<len(a) else 0)-(b[i] if i<len(b) else 0)
              for i in range(max(len(a),len(b)))])
def mul(a,b):
 if not a or not b:return []
 c=[0]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b):c[i+j]=(c[i+j]+x*y)%p
 return trim(c)
def rem(a,b):
 a=trim(a);b=trim(b);inv=pow(b[-1],-1,p)
 while len(a)>=len(b):
  k=a[-1]*inv%p;offset=len(a)-len(b)
  for i,t in enumerate(b):a[offset+i]=(a[offset+i]-k*t)%p
  a=trim(a)
 return a
def gcd(a,b):
 while b:a,b=b,rem(a,b)
 return [x*pow(a[-1],-1,p)%p for x in a] if a else []
def powmod(a,n,f):
 acc=[1]
 while n:
  if n&1:acc=rem(mul(acc,a),f)
  a=rem(mul(a,a),f);n//=2
 return acc
def polynomial():
 c=[0]*(A+B+4)
 for r in range(A+1):
  for s in range(B+1):
   unit=comb(A,r)*comb(B,s)
   for m,e,h in core:
    x=r+s+m
    e2=r*s+m*(r+s)+e
    e3=m*r*s+e*(r+s)
    e4=e*r*s
    c[x]=(c[x]+unit*h*pow(u,e2,p)*pow(v,e3,p)*pow(w,e4,p))%p
 return trim(c)
def main():
 f=polynomial()
 n=A+B+3
 assert n==47 and len(f)==48 and f[0]==1 and f[-1]==3
 assert f==[1,2,1,3,1,1,2,0,2,4,4,3,1,1,2,3,1,4,1,2,0,0,2,0,
           0,1,2,2,0,1,2,1,2,2,1,4,1,1,4,2,4,3,4,1,0,0,4,3]
 monic=[a*pow(f[-1],-1,p)%p for a in f]
 x=[0,1];h=x
 for k in range(1,48):
  h=powmod(h,p,monic)
  if k==1:assert gcd(monic,sub(h,x))==[1]
 assert h==x
 digest=sha256(','.join(map(str,f)).encode()).hexdigest()
 assert digest=='c64ffcf246cd17aa98d3f7b41394ed4b33978f8e69ef6894cb43d429ff05e5d0'
 print('PASS: degree47, p=5, z2,z3,z4=(1,3,1); Rabin gcd1 and x^(5^47)=x')
 print('coefficient sha256:',digest)
if __name__=='__main__':main()
