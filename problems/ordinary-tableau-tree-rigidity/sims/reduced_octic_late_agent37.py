#!/usr/bin/env python3
"""Exact obstruction for reduced D=8,k=5, from g17.
Pinned central engine central_census_agent26.py, blob
1951255dc74f4fe141e96e6c34a0a0efa49cc5d2.
"""
from math import comb
from functools import lru_cache
import sympy as s
from central_census_agent26 import build, parts

n,C,K,G=build(17)
p=C[4]
d,B,L,V,H=s.symbols('d B L V H')
# P-Q=-d, Pmid=z^8+Bz^6+Lz^4+Vz^2-96p*z+H.
# Log ratio = -d*t^8/(1+B*t^2+L*t^4+V*t^6-96p*t^7+H*t^8)+O(t^24).
r=[s.Integer(1)];den=[1,0,B,0,L,0,V,-96*p,H]
for i in range(1,10):r.append(s.expand(-sum(den[j]*r[i-j] for j in range(1,min(8,i)+1))))
D={0:s.Integer(0)}
for i in range(1,17):
 h=i+1
 D[i]=s.expand((d*r[h-8] if h>=8 else 0)-sum(
     s.Rational(comb(h,k),2**(k-1)*h)*D[h-k] for k in range(3,h+1,2)))
assert D[7]==d and D[8]==D[10]==D[12]==0 and D[14]==96*p*d
base={C[0]:0,C[2]:0,C[6]:(6*n+658)*p}
plus={x:x+D[i+1]/2 for i,x in enumerate(C)}
minus={x:x-D[i+1]/2 for i,x in enumerate(C)}
def diff(m):return s.expand((G[m].xreplace(plus)-G[m].xreplace(minus)).subs(base))
for m in range(1,17):assert diff(m)==0,(m,diff(m))
r17=s.factor(diff(17)/d)
assert s.expand(r17+24*p*(3*B+24*n-15701))==0
assert 15701%3==2
print('D=8,k=5 exact g17 identity and dyadic obstruction: PASS')

@lru_cache(None)
def down(shape):
 if not shape:return (1,)
 a=[1]+[0]*sum(shape)
 for i,x in enumerate(shape):
  if i+1==len(shape) or shape[i+1]<x:
   child=shape[:i]+((x-1,) if x>1 else ())+shape[i+1:]
   for j,v in enumerate(down(child),1):a[j]+=v
 return tuple(a)
def transpose(shape):return tuple(sum(x>=i for x in shape) for i in range(1,shape[0]+1)) if shape else ()
count=0
for rank in range(17):
 seen={}
 for shape in parts(rank):
  ds=down(shape);count+=1
  assert ds not in seen or seen[ds] in (shape,transpose(shape))
  seen[ds]=shape
assert count==915
print('All',count,'partitions of ranks 0--16: no nonconjugate full census collision')
