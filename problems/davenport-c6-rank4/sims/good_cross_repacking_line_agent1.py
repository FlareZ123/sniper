#!/usr/bin/env python3
"""Agent1: exact finite pieces of the good-cross block-repacking line lemma."""
from fractions import Fraction as F
from itertools import product

def verify():
 pts=tuple((x,z) for z in range(2) for x in range(3))
 weights=(1,-2,1,-1,2,-1)
 for i,j in product(range(3),repeat=2):
  if i+j<=2:assert sum(w*x**i*z**j for (x,z),w in zip(pts,weights))==0
 assert weights[0]==1
 def ratios(m):
  candidates={F(k,x) for k in range(1,m) for x in range(1,m+1)}-{F(1)}
  return {q for q in candidates if sum(q*x in range(1,m) for x in range(1,m+1))>=m-2}
 assert ratios(3)=={F(1,3),F(1,2),F(2,3),F(2)}
 assert ratios(4)=={F(1,2)}
 h2={F(1,2),F(2)}
 for k,l,i,j in product(range(1,3),range(1,3),range(3),range(3)):
  if i+j:h2.add(F(k+l-1,i+j))
 h2.discard(F(1))
 assert h2=={F(1,4),F(1,3),F(1,2),F(2,3),F(3,4),F(3,2),F(2),F(3)}
 print('PASS: six-point quadratic dual; class3/class4 rays; eight h2-majority-c2 ratios')
if __name__=='__main__':verify()
