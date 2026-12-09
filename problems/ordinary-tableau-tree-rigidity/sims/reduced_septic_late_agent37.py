#!/usr/bin/env python3
"""Exact obstruction for reduced D=7, k=3, using central residuals to g18.
Pinned central engine central_census_agent26.py, blob
1951255dc74f4fe141e96e6c34a0a0efa49cc5d2.
"""
from math import comb
from functools import lru_cache
import sympy as s
from central_census_agent26 import build, parts

n,C,K,G=build(18)
p,q=C[2],C[1]
d,A,B,L,V,R=s.symbols('d A B L V R')
# P-Q=-d(z+A), midpoint (z+A)(z^6+Bz^4+Lz^2-48p*z+V)+R.
r=[s.Integer(1),s.Integer(0)];den=[1,A,B,A*B,L,A*L-48*p,V-48*A*p,A*V+R]
for i in range(2,13):r.append(s.expand(-sum(den[j]*r[i-j] for j in range(1,min(7,i)+1))))
D={0:s.Integer(0)}
for i in range(1,len(C)+1):
 h=i+1
 # cubic log term first occurs at t^18, with coefficient -d^3/12.
 D[i]=s.expand((d*r[h-6] if h>=6 else 0)+(d**3/12 if h==18 else 0)-sum(
     s.Rational(comb(h,k),2**(k-1)*h)*D[h-k] for k in range(3,h+1,2)))
assert D[5]==d and D[6]==0 and D[8]==0 and D[10]==48*p*d
base={C[0]:0,C[4]:(4*n+231)*p}
plus={x:x+D[i+1]/2 for i,x in enumerate(C)}
minus={x:x-D[i+1]/2 for i,x in enumerate(C)}
def diff(m):return s.expand((G[m].xreplace(plus)-G[m].xreplace(minus)).subs(base))
for m in range(1,13):assert diff(m)==0,(m,diff(m))
r13=s.factor(diff(13)/d)
assert s.expand(r13+32*B*p+192*p*n-52232*p+R)==0
base[R]=s.solve(r13,R)[0]
r14=s.factor(diff(14)/d)
assert s.expand(r14-4*p*(640*B-18*q+9*n*n+3099*n+699056))==0
base[q]=s.solve(r14,q)[0]
assert s.expand(base[R]-8*p*(-4*B-24*n+6529))==0
assert s.expand(18*base[q]-(640*B+9*n*n+3099*n+699056))==0
r15=s.factor(diff(15)/d);assert s.diff(r15,C[6])==-96
c7=s.solve(r15,C[6])[0]
r16=s.factor((diff(16)/d).subs(C[6],c7))
F16=s.cancel(48*r16/p)
assert s.fraction(s.factor(F16))[1]==1
r17=s.factor((diff(17)/d).subs(C[6],c7));assert s.diff(r17,C[8])==-120
c9=s.solve(r17,C[8])[0]
r18=s.factor((diff(18)/d).subs({C[6]:c7,C[8]:c9},simultaneous=True))
F18=s.cancel(144*r18/p)
assert s.expand(s.diff(F18,C[3])-5760*(4*B+21*n+2627))==0
# Exact congruence consequences; all variables in Z[1/2].
J,K,W,a,N=s.symbols('J K W a N')
def zmod(expr,m,*vs):return all(c.q==1 and int(c)%m==0 for c in s.Poly(s.expand(expr),*vs).coeffs())
F=F16.subs(B,4-3*n+9*J).subs(L,1+3*K)
expected=9*(A*A*n*n+A*A*n+K*n-n**3+n*n-n-1)
assert zmod(F-expected,27,A,n,J,K,V)
F=F18.subs(B,4-3*n+9*J).subs({n:1+3*N,A:3*a,L:7+9*K,V:9*W})
assert zmod(F+9,27,a,N,J,K,W,C[3])
print('D=7,k=3 exact g13--g18 residuals and mod-27 obstruction: PASS')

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
for rank in range(18):
 seen={}
 for shape in parts(rank):
  ds=down(shape);count+=1
  assert ds not in seen or seen[ds] in (shape,transpose(shape))
  seen[ds]=shape
assert count==1212
print('All',count,'partitions of ranks 0--17: no nonconjugate full census collision')
