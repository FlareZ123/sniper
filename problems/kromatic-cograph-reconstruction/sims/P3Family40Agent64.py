#!/usr/bin/env python3
"""All 342 K_a disjoint P3 disjoint K_b (a<=b, n<=40): modular proof.

SymPy 1.14.0 searches for finite-field witnesses; acceptance uses independent
pure-Python Rabin certificates. --range LO HI runs a disjoint chunk (1..18).
"""
from itertools import product
from math import comb
from collections import Counter
from hashlib import sha256
import sympy as sp
import random,json,sys
CORE=((0,0,1),(1,0,3),(2,0,2),(2,1,1),(3,1,1))
X=sp.symbols('X')
def graph_poly(a,b,p,u,v,w):
 c=[0]*(a+b+4)
 for r in range(a+1):
  for s in range(b+1):
   z0=comb(a,r)*comb(b,s)%p
   for m,e,h in CORE:
    c1=r+s+m;c2=r*s+m*(r+s)+e
    c3=m*r*s+e*(r+s);c4=e*r*s
    c[c1]=(c[c1]+z0*h*pow(u,c2,p)*pow(v,c3,p)*pow(w,c4,p))%p
 return c
def rabin(a,b,p,u,v,w):
 def trim(x):
  while x and x[-1]==0:x.pop()
  return x
 def mult(x,y):
  if not x or not y:return []
  z=[0]*(len(x)+len(y)-1)
  for i,t in enumerate(x):
   for j,s in enumerate(y):z[i+j]=(z[i+j]+t*s)%p
  return trim(z)
 def rem(x,f):
  x=x.copy();iv=pow(f[-1],-1,p)
  while len(x)>=len(f):
   d=len(x)-len(f);k=x[-1]*iv%p
   for i,z in enumerate(f):x[d+i]=(x[d+i]-k*z)%p
   trim(x)
  return x
 def sub(x,y):
  return trim([((x[i] if i<len(x) else 0)-(y[i] if i<len(y) else 0))%p
               for i in range(max(len(x),len(y)))])
 def gcd(x,y):
  while y:x,y=y,rem(x,y)
  return [z*pow(x[-1],-1,p)%p for z in x] if x else []
 def power(x,n,f):
  z=[1]
  while n:
   if n&1:z=rem(mult(z,x),f)
   x=rem(mult(x,x),f);n//=2
  return z
 n=a+b+3;c=graph_poly(a,b,p,u,v,w)
 assert len(c)==n+1 and c[0]==1 and c[-1]!=0
 leading=pow(u,a*b+3*(a+b)+1,p)*pow(v,3*a*b+a+b,p)*pow(w,a*b,p)%p
 assert c[-1]==leading
 f=[z*pow(leading,-1,p)%p for z in c]
 primes=[];t=n
 for r in range(2,n+1):
  if t%r==0:
   primes.append(r)
   while t%r==0:t//=r
   if t==1:break
 need={n//r for r in primes}
 x=[0,1];z=x
 for k in range(1,n+1):
  z=power(z,p,f)
  if k in need:assert gcd(f,sub(z,x))==[1],(a,b,p,u,v,w,k)
 assert z==x,(a,b,p,u,v,w)
 return True
def find(a,b):
 rng=random.Random((a*97+b*103)*131)
 for p in list(sp.primerange(2,42)):
  vals=list(product(range(1,min(p,7)),repeat=3))
  rng.shuffle(vals)
  for u,v,w in vals[:45]:
   c=graph_poly(a,b,p,u,v,w)
   if c[-1] and sp.Poly.from_list(c[::-1],X,modulus=p).is_irreducible:
    assert rabin(a,b,p,u,v,w)
    return [p,u,v,w]
 raise AssertionError(f'No witness a={a} b={b}')
def main():
 assert sp.__version__=='1.14.0'
 lo,hi=(map(int,sys.argv[2:4]) if sys.argv[1:2]==['--range'] else (1,18))
 assert 1<=lo<=hi<=18
 witness={}
 for a in range(lo,hi+1):
  for b in range(a,38-a):witness[f'{a},{b}']=find(a,b)
 expected=sum(38-2*a for a in range(lo,hi+1))
 assert len(witness)==expected
 print('PASS range',lo,hi,'n',len(witness),'primes',sorted(Counter(v[0] for v in witness.values()).items()))
 if lo==1 and hi==18:
  assert len(witness)==342
  digest=sha256(json.dumps(witness,sort_keys=True,separators=(',',':')).encode()).hexdigest()
  assert digest=='f9e0aa10c9b0bb05aa85e048e979f52ff870ab8391eadb5bc90b97c8a8d10bbb'
  print('PASS ALL 342 certificates; SHA256',digest)
if __name__=='__main__':main()
