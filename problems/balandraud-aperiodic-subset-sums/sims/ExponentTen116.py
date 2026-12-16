#!/usr/bin/env python3
"""Exact scalar closure of A75's residual exponent-ten rows.
Plane caps for m=42,43,44 come from ExponentTen116Plane.cpp.
Standard library only. All rejection comparisons are rational/integer.
"""
from fractions import Fraction as Q
from itertools import product
from math import comb, prod
F=lambda m:(m+1)**2//4+1

def cap(m,q,M):
 return max(a for a in range(m) if q*F(a)<F(m) and F(a)<M//q)

def lower(m,d,j,B):
 """Probability a random j-subset has nonzero given top contraction."""
 D=4*d
 if j==D:
  # First five fail iff all five forms lie on the same projective line.
  return (1-Q(prod(max(0,B[1]-i) for i in range(1,5)),prod(m-i for i in range(1,5))))*prod(Q(max(0,m-k-B[k//4]),m-k) for k in range(5,D))
 return prod(Q(max(0,m-k-B[(D-j+k)//4]),m-k) for k in range(j))

def bad(m,j,w):
 return sum(comb(w,k)*comb(m-w,j-k) for k in range((w+1)//2,min(j,w)+1) if j-k<=m-w)

def upper(m,r,d,j):
 M=2**r*5**d;Dmin=m-cap(m,2,M)
 return Q((2**r-1)*max(bad(m,j,w) for w in range(Dmin,m+1)),comb(m,j))

def rank2_upper(m,d,j):
 M=4*5**d;Dmin=m-cap(m,2,M);n0max=cap(m,4,M)
 bads=[bad(m,j,w) for w in range(m+1)]
 best=0
 # GL(2,2) permutes the three nonzero labels, so sort their counts.
 for n0 in range(n0max+1):
  for n1 in range((m-n0)//3+1):
   for n2 in range(n1,(m-n0-n1)//2+1):
    n3=m-n0-n1-n2;ws=(n1+n2,n1+n3,n2+n3)
    if min(ws)>=Dmin:best=max(best,sum(bads[w] for w in ws))
 return Q(best,comb(m,j))

def dim(d,k):
 return sum(sum(a)<=k for a in product(range(5),repeat=d))

prior=[(2,3,m) for m in (23,24,25,29,33,37,38,39,40,41,42,43,44)]+[(4,2,m) for m in (37,38,39)]+[(3,3,62)]
rows=[(r,d,m) for r,d,m in prior if 2**r*5**d-5**d<F(m)]
assert rows==[(2,3,m) for m in range(38,45)]+[(4,2,38),(4,2,39),(3,3,62)]
checks=0
for r,d,m in rows:
 M=2**r*5**d;D=4*d;B=[0]+[cap(m,5**(d-s),M) for s in range(1,d)]
 if (r,d)==(2,3) and m>=42:
  B=[0,6,12] if m==42 else [0,7,13] if m==43 else [0,7,14]
 if (r,d)==(2,3) and m<=43:
  k=next(k for k in range(D+1) if 2**r*dim(d,k)>=F(m));js=range(1,k+1)
 else:
  k=D;js=[D] # Full-degree point-indicator polynomials alone suffice.
 for j in js:
  lo=lower(m,d,j,B)
  hi=rank2_upper(m,d,j) if (r,d,m,j)==(2,3,44,12) else upper(m,r,d,j)
  assert lo>hi,(r,d,m,j,lo,hi)
  checks+=1
 print('PASS',r,d,m,'B',B,'degree',k,'fiber dim',dim(d,k),'last bounds',float(lo),float(hi))
print('PASS: all',len(rows),'residual rows;',checks,'exact rational comparisons')
