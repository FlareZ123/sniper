"""Full seven-spoke exact replay at cut degrees 17 through 23.
All rejection decisions use rational arithmetic; floating point only proposes witnesses.
Run with OPENBLAS_NUM_THREADS=1 python mid7.py.
"""
from boundary import boundary,inv
from stars import Problem,caps_filter
from pairfilter import filterpairs
from structcover_fast import search
from cubiccover import cover,shapes
from deepedges import DeepGate
from structgate import matrix
from layer3 import solve
from fractions import Fraction as F
from collections import Counter
import sys

def deep(P,gs):
 rem=[];ct=Counter();bad=Counter()
 for g in gs:
  oo,st=DeepGate(P,g).search();ct+=st
  for e in oo:
   A,r=matrix(P,g,e)
   if any(r):rem.append((g,e));bad['open']+=1;continue
   Q=inv(A);ep=[(P.g[i][0]-Q[i][i])/P.R[i] for i in range(7)]
   if len(set(ep))!=1 or ep[0]<=0 or (1/ep[0]).denominator!=1 or (F(7,P.d)/ep[0]).denominator!=1:bad['bad_exact']+=1
   else:rem.append((g,e));bad['unresolved']+=1
 return rem,ct,bad

def replay(d,require=True):
 res=boundary(d);counts=Counter();unresolved=[]
 for i,x in enumerate(res):
  P=Problem(d,*x);ts,_=P.types();cap=caps_filter(P,ts)
  counts['star']+=bool(cap)
  types=filterpairs(P,cap) if cap else []
  counts['pair']+=bool(types)
  if not types:continue
  independent=P.b==(3,)*7 and not any(map(sum,P.w))
  gs,sc=(cover if independent else search)(P,types)
  counts['covers']+=len(gs)
  rem,ct,bad=deep(P,gs)
  print('MID7',d,i,len(types),len(gs),dict(sc),dict(ct),dict(bad),flush=True)
  if rem and independent and d>=17:
   assert not bad['unresolved']
   rem,_=solve(P,rem)
  if rem:unresolved.append((i,x,rem))
 print('MID7 TOTAL',d,len(res),dict(counts),'unresolved',len(unresolved),flush=True)
 if require:assert not unresolved
 return unresolved

if __name__=='__main__':
 assert [len(shapes(i)) for i in range(1,8)]==[1,2,5,12,33,103,333]
 for d in map(int,sys.argv[1:] or range(17,24)):replay(d,d>=18)
