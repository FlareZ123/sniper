#!/usr/bin/env python3
"""Exploratory relaxation: arbitrary balanced blocks with finite initial state.
Each column uses its minimal compatible loop state, ignoring order conflicts.
The resulting upper bound is only for this finite relaxation, not all words.
"""
from itertools import product
from fractions import Fraction
from collections import Counter
import json
import numpy as np
from scipy.optimize import linprog
from shifted_k3_stage_lp_diagnostic_agent48 import block,ARCS
START=(0,0,1,0,1,1)

def balanced_words(k,prefix=(),counts=None):
 if counts is None:counts=[0,0,0]
 if len(prefix)==3*k:yield prefix;return
 for x in range(3):
  if counts[x]<k:
   counts[x]+=1
   yield from balanced_words(k,prefix+(x,),counts)
   counts[x]-=1

def main():
 cols={}
 for k in range(1,5):
  for w in balanced_words(k):
   threshold,_=block((0,)*6,w)
   state=tuple(max(a,b)for a,b in zip(START,threshold))
   check,d=block(state,w)
   assert check==state
   norm=tuple(Fraction(x,k)for x in d)
   cols.setdefault(norm,(w,k,state,d))
  arr=list(cols.items())
  A=np.array([[float(x)for x in a]for a,b in arr]).T
  r=linprog([-3]*len(arr),A_ub=A,b_ub=np.ones(6),bounds=(0,None),method='highs')
  assert r.success,r.message
  used=[{'word':''.join(str(t+1)for t in w),'count':count,'state':u,'cost':d,'round_amount':str(Fraction(float(x)).limit_denominator(10000))}for x,(a,(w,count,u,d))in zip(r.x,arr)if x>1e-8]
  print(json.dumps({'max_block_count':k,'columns':len(arr),'ratio':-r.fun,'used':used}),flush=True)

if __name__=='__main__':main()
