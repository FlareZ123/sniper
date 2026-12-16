#!/usr/bin/env python3
"""Exact degree-seven first-failure threshold certificate, all a>=3."""
from math import comb, factorial
from fractions import Fraction as Q
from pathlib import Path
from runpy import run_path
small_cert=run_path(str(Path(__file__).with_name("diagonal-small-a-agent9.py")))["cert"]

# Bivariate polynomials in a,k as dictionaries.
def add(*ps):
 c={}
 for p in ps:
  for ij,v in p.items():c[ij]=c.get(ij,0)+v
 return {ij:v for ij,v in c.items() if v}
def scale(p,n):return {ij:n*v for ij,v in p.items() if n*v}
def mul(p,q):
 c={}
 for (i,j),v in p.items():
  for (r,s),w in q.items():
   ij=(i+r,j+s);c[ij]=c.get(ij,0)+v*w
 return {ij:v for ij,v in c.items() if v}
def product(ps):
 v={(0,0):1}
 for p in ps:v=mul(v,p)
 return v
def N(m,o,p,b):
 return add(*(scale(product([{(1,0):1,(0,0):j+o-i} for i in range(2*j+p)]+[{(0,1):1,(0,0):b+i} for i in range(m-j)]),Q(factorial(m),factorial(2*j+p)*factorial(m-j))) for j in range(m+1)))
F,L,R=N(3,0,1,1),N(5,-1,0,0),N(2,0,0,2)
P=add(scale(mul(F,F),20),scale(mul(L,R),-3))
assert P.get((0,7))==-3 and all(i==0 for i,j in P if j==7)
assert max(j for i,j in P)==7
# Coefficientwise signs after a=3+z.
for j in range(7):
 vals=[sum(v*comb(i,r)*3**(i-r) for (i,l),v in P.items() if l==j and i>=r) for r in range(max(i for i,l in P if l==j)+1)]
 assert min(vals)>0,(j,vals)
# P(a,K(a)) < 0 for a>=10, K=(81a^2+32a-60)/20.
# Direct shifted univariate expansion, multiplied by 20^7.
a={(1,0):1,(0,0):10}
K=add(scale(mul(a,a),81),scale(a,32),{(0,0):-60})
U=add(*(scale(product([a]*i+[K]*j),v*20**(7-j)) for (i,j),v in P.items()))
assert all(v<0 for v in U.values()) and U[(0,0)]<0
# Exact leading and first correction polynomials after k=c*a^2.
assert max(i+2*j for i,j in P)==14
C=[P.get((14-2*j,j),0) for j in range(8)]
B=[P.get((13-2*j,j),0) for j in range(7)]
assert C==[Q(v,846720) for v in [17,1302,37212,491400,3069360,8255520,8043840,-2540160]]
assert B==[Q(v,40320) for v in [1,76,1940,21600,105840,181440,181440]]
def evalpoly(p,x):return sum(c*x**i for i,c in enumerate(p))
assert evalpoly(C,Q(404658,100000))>0 and evalpoly(C,Q(404659,100000))<0

def Lval(h,k,N):
 return sum(comb(r,h-r)*comb(N-r,k) for r in range((h+1)//2,h+1) if N-r>=k)
def D(a,k,d):
 N=a-1+k+d
 return Lval(2*a-1,k,N)**2-Lval(2*a-2,k-1,N)*Lval(2*a,k+1,N)
checks=polys=0
for a,first in zip(range(3,10),[38,68,106,152,206,269,339]):
 assert D(a,first,4)<0
 for k in range(1,first):
  for d in range(max(2,a+1-k),32):
   assert D(a,k,d)>0,(a,k,d)
   checks+=1
  small_cert(a,k,32)
  polys+=1
 print(a,first,flush=True)
assert (checks,polys)==(35046,1171)
print('all d=4 coefficient signs and small-a threshold certificates passed')
