#!/usr/bin/env python3
"""Exact low-degree arithmetic SOS obstruction replay."""
from math import isqrt
from fractions import Fraction as F
from itertools import product

def positive(u,v):
 return u>=-1 and (v+2>=0 or (u>=0 and (v+2)**2<4*(u+1)))

def integral(u,v):
 return u>=-1 and v+2+2*isqrt(u+1)>=0

pairs=[(u,v) for u in range(-1,12) for v in range(-11,2) if positive(u,v) and positive(-v,-u)]
assert len(pairs)==45
bad=[(u,v,integral(u,v),integral(-v,-u)) for u,v in pairs if not(integral(u,v) and integral(-v,-u))]
assert bad==[(2,-5,False,True),(5,-2,True,False),(6,-7,False,True),(7,-7,False,False),(7,-6,True,False)]
assert sum(1 for a in range(7) for b in range(7) if 1<=a+b<=7)==33
print('cubic normalized count 78; five exceptions PASS',bad)
for u,v in pairs:
 h=isqrt(4*(u+1))
 assert h//2**1>=0
 assert (h//2)**2+((h+1)//2)**2<=2*(u+1)
 assert v+2+h>=0
for a,b,K,L in [(-3,-2,9,4),(-2,-1,4,1),(-2,-2,5,4)]:
 assert K>=a*a and L>=b*b
 assert (-2*(a+b)-K,-2*(a+b)-L) in [(1,6),(2,5),(3,4)]

def mul(a,b):
 c=[F(0)]*(len(a)+len(b)-1)
 for i,u in enumerate(a):
  for j,v in enumerate(b):c[i+j]+=u*v
 return c

def ev(a,x):return sum(c*x**i for i,c in enumerate(a))

q=(1,-25,227,-859,1587,-1408,478)
nodes=[F(0),F(1),F(1,2),F(1,3)]
D=[x.denominator**3 for x in nodes]
B=[]
for i,x in enumerate(nodes):
 a=[F(1)]
 for j,y in enumerate(nodes):
  if i!=j:a=mul(a,[-y/(x-y),1/(x-y)])
 B.append(a)
lim=[isqrt((ev(q,x)*d*d).numerator//(ev(q,x)*d*d).denominator) for x,d in zip(nodes,D)]
assert lim==[1,1,5,19]
cand=[]
for ys in product([1],*[range(-l,l+1) for l in lim[1:]]):
 a=[sum(F(y,d)*b[k] for y,d,b in zip(ys,D,B)) for k in range(4)]
 if all(x.denominator==1 for x in a):cand.append(tuple(int(x) for x in a))
assert len(cand)==649
for x,n in [(F(9,10),55),(F(91,100),7),(F(911,1000),0)]:
 cand=[a for a in cand if ev(a,x)**2<=ev(q,x)]
 assert len(cand)==n
 print('degree-six filter',x,n,'PASS')
