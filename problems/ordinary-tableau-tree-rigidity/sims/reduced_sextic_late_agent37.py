#!/usr/bin/env python3
"""Exact obstruction for reduced D=6, k=3, using central residuals to g16.
Pinned central engine central_census_agent26.py, blob
1951255dc74f4fe141e96e6c34a0a0efa49cc5d2.
"""
from math import comb
from functools import lru_cache
import sympy as s
from central_census_agent26 import build, parts

n,C,K,G=build(16)
p,q=C[2],C[1]
d,B,L,H=s.symbols('d B L H')
# P-Q=-d, Pmid=z^6+Bz^4+Lz^2-48p*z+H.
# Log ratio = -d*t^6/(1+B t^2+L t^4-48p t^5+H t^6)+O(t^18).
r=[s.Integer(1)];den=[1,0,B,0,L,-48*p,H]
for i in range(1,11):r.append(s.expand(-sum(den[j]*r[i-j] for j in range(1,min(6,i)+1))))
D={0:s.Integer(0)}
for i in range(1,len(C)+1):
 h=i+1
 D[i]=s.expand((d*r[h-6] if h>=6 else 0)-sum(
     s.Rational(comb(h,k),2**(k-1)*h)*D[h-k] for k in range(3,h+1,2)))
assert D[5]==d and D[6]==0 and D[8]==0 and D[10]==48*p*d
base={C[0]:0,C[4]:(4*n+231)*p}
plus={x:x+D[i+1]/2 for i,x in enumerate(C)}
minus={x:x-D[i+1]/2 for i,x in enumerate(C)}
def diff(m):return s.expand((G[m].xreplace(plus)-G[m].xreplace(minus)).subs(base))
for m in range(1,13):assert diff(m)==0,(m,diff(m))
r13=s.factor(diff(13)/d);r14=s.factor(diff(14)/d)
assert s.expand(r13+8*p*(4*B+24*n-6529))==0
assert s.expand(r14+4*p*(8*B*n-1368*B+18*q+39*n*n-20525*n+489222))==0
b=s.solve(r13,B)[0];q0=s.solve(r14.subs(B,b),q)[0]
assert s.expand(4*b-(6529-24*n))==0
assert s.expand(6*q0-(3*n*n-247*n+581232))==0
base2={B:b,q:q0}
r15=s.factor((diff(15)/d).subs(base2));r16=s.factor((diff(16)/d).subs(base2))
assert s.diff(r15,C[6])==-96
c7=s.solve(r15,C[6])[0]
r16=s.factor(r16.subs(C[6],c7))
assert s.expand(r16+p*(-6896*L+56784*n*n-22352256*n-30671329579))==0
assert 6896==16*431 and s.isprime(431)
assert not any((323*x*x+266*x+139)%431==0 for x in range(431))
print('D=6,k=3 exact g13--g16 residuals and mod-431 obstruction: PASS')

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
for rank in range(16):
 seen={}
 for shape in parts(rank):
  ds=down(shape);count+=1
  assert ds not in seen or seen[ds] in (shape,transpose(shape))
  seen[ds]=shape
assert count==684
print('All',count,'partitions of ranks 0--15: no nonconjugate full census collision')
