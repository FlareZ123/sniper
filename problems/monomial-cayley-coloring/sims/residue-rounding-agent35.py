#!/usr/bin/env python3
"""Exact polynomial, order, and cosine arithmetic for the residue rounding proof."""
from fractions import Fraction as Q
from math import gcd, factorial
F=[1,-1,1,-1,0,0,-1,1,-1,1,-1,1,-1,1,-1,0,0,-1,1,-1,1]
ROWS={
11:[([1,5,1],12),([10,3,6,10,3,2,1],354312),([1,6,1,8,1,6,1],444),([10,9,8,1,5,8,1],354312)],
13:[([1,5,1],7),([1,9,2,10,2,9,1],1099),([12,1,8,10,1,12,1],804468),([12,1,12,3,5,12,1],804468)],
17:[([1,4,1],9),([1,12,3,9,12,11,11,14,0,4,0,14,11,11,12,9,3,12,1],6588215361)],
19:[([13,6,1],360),([1,13,1],20),([3,18,1],360),([1,0,1,12,12,6,15,9,15,6,12,12,1,0,1],893871740)]}
def trim(a):
 while a and not a[-1]:a.pop()
 return a
def rem(a,b,p):
 a=trim([x%p for x in a]); b=trim([x%p for x in b]); inv=pow(b[-1],-1,p)
 while len(a)>=len(b):
  k=len(a)-len(b);v=a[-1]*inv%p
  for i,t in enumerate(b):a[k+i]=(a[k+i]-v*t)%p
  trim(a)
 return a
def pgcd(a,b,p):
 while b:a,b=b,rem(a,b,p)
 return len(a)-1
def mul(a,b,p):
 v=[0]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b):v[i+j]=(v[i+j]+x*y)%p
 return v
def power(n,g,p):
 a=[0,1];r=[1]
 while n:
  if n&1:r=rem(mul(r,a,p),g,p)
  a=rem(mul(a,a,p),g,p);n//=2
 return r
def primes(n):
 i=2
 while i*i<=n:
  if n%i==0:
   yield i
   while n%i==0:n//=i
  i+=1
 if n>1:yield n
def sub(a,b,p):
 return trim([((a[i] if i<len(a) else 0)-(b[i] if i<len(b) else 0))%p for i in range(max(len(a),len(b)))])
for p,rows in ROWS.items():
 q=[1]
 for g,h in rows:
  d=len(g)-1; q=mul(q,g,p)
  assert power(p**d,g,p)==[0,1]
  for l in primes(d):assert pgcd(g,sub(power(p**(d//l),g,p),[0,1],p),p)==0
  assert power(h,g,p)==[1]
  for l in primes(h):assert power(h//l,g,p)!=[1]
 assert q==[x%p for x in F]
 assert len({tuple(g) for g,h in rows})==len(rows)
 print('factor/order checks',p)
# Rigorous pi enclosure by Machin's identity and alternating series.
def arctan_bounds(x,n):
 a=sum(((-1)**k*x**(2*k+1)/Q(2*k+1) for k in range(n)),Q(0));b=a+(-1)**n*x**(2*n+1)/Q(2*n+1)
 return min(a,b),max(a,b)
l5,u5=arctan_bounds(Q(1,5),40);l239,u239=arctan_bounds(Q(1,239),20)
L=16*l5-4*u239;U=16*u5-4*l239
assert Q(314159265358979323846,10**20)<L<U<Q(314159265358979323847,10**20)
pi0=Q(314159265358979323846,10**20)
cs=[1000000,885457,568065,120537,-354604,-748510,-970941]
for j,c in enumerate(cs):
 x=2*pi0*j/13
 up=sum(((-1)**k*x**(2*k)/factorial(2*k) for k in range(13)),Q(0))
 assert up<=Q(c,10**6),(j,up,c)
print('cosine enclosures passed')
q=13**3;assert 47**2>q
assert Q(2*47,732)+Q(1,157)<Q(1,3)
q=17**9;assert 344367**2>q
assert Q(2*344367,6588215361//9)<Q(1,3)
assert 9*1843030380<24649000000
print('rounding constants passed')
