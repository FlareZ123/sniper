#!/usr/bin/env python3
"""Exact order-26 b=7 neighborhood-sampling certificate.

Uses the canonical residual two-color repair recurrence (actual M=23,
b=7, g=4, t=3, global (2,1)). No numerical optimization or sampling.
Dependency: order27_high_agent30.py in the same directory.
"""
from fractions import Fraction as Q
from math import comb
from functools import lru_cache as cache
from order27_high_agent30 import cost, C

def repair(d,l,r,s,x,y):
 return cost(23,7,4,(d,l),3,(2,1),0,3,r,s,x,y)

def check(d,l,e,r,s,al,be):
 # Choose disjoint uniform subsets of T=N(v), of sizes r,s.
 # v sees red; if s>0 it also sees blue. 22-d other external vertices.
 def probs(k):
  return (Q(C(d-l,k),C(d,k)), Q(d-r-s,d)*Q(C(d-1-l,k),C(d-1,k)))
 a,aa=probs(r);b,bb=probs(s)
 x=(22-d)*a+d*aa
 y=e if s==0 else min(e,22-d)*b+max(0,e-(22-d))*bb
 assert al>=0 and be>=0
 K=7-r-s
 # Check every failure pair, not just a guessed minimal frontier.
 for i in range(24-r-s):
  for j in range(min(e,23-r-s)+1):
   if repair(d,l,r,s,i,j)>K:
    assert al*i+be*j>=1,(d,l,e,r,s,i,j)
 score=al*x+be*y
 assert score<1,(d,l,e,score)
 return score

def cap(d,l,r,s):
 return max(y for y in range(24-r-s) if cost(23,7,4,(d,l),3,(2,1),3,3,r,s,0,y)<=7-r-s)

# Literal weights discovered by exact frontier search, independently checked above.
# For (8,4) the single elementary balanced 3+3 split works for all e<=13.
# Use a single 3+2 certificate at e=13, valid by monotonicity of the bounds.
CASES=[(8,4,13,3,2,Q(1,4),Q(1,4),5,13),
       (9,4,9,2,0,Q(1,6),Q(0),5,9),
       (10,4,9,1,0,Q(1,14),Q(0),7,9),
       (11,4,11,1,0,Q(0),Q(0),8,11),
       (10,5,12,1,0,Q(1,12),Q(0),4,12),
       (11,5,11,1,0,Q(0),Q(0),5,11)]
if __name__=='__main__':
 total=0
 for d,l,e,r,s,al,be,lo,hi in CASES:
  assert e==hi
  score=check(d,l,e,r,s,al,be)
  print('row',d,l,'exterior',lo,hi,'r,s',r,s,'weights',al,be,'worst score',score)
  total+=hi-lo+1
 # A red exterior singleton removes one E target and has >=10 residual neighbors.
 assert repair(10,4,1,0,12,9)<=6
 print('row 10 4 exterior 10: red exterior singleton, caps (12,9)')
 total+=1
 # Terminal (10,3) e=12: pair seed C has three vertices; first blue repair
 # cap is six.  Failure forces E disjoint C, all twenty candidates cover <=5.
 assert cap(10,3,3,0)==11 and cap(10,3,3,1)==6
 misses=3*12-(11*12-20*5)
 assert misses==4 and (23-3-12)+misses//2+misses<3*5
 print('row 10 3 exterior 12: missing incidences <=4; singleton-split total <=14')
 total+=1
 assert total==39
 print('PASS: 39 additional union-size triples')
