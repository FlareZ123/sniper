#!/usr/bin/env python3
"""Exploratory LP for macroscopic round stages with one sqrt-sized run tail."""
import json
from fractions import Fraction
import numpy as np
from scipy.optimize import linprog
from shifted_k3_stage_lp_diagnostic_agent48 import block,PERMS
from shifted_k3_offset_lp_diagnostic_agent48 import paths

def main():
 start=block((0,)*6,(0,1,2))[0]
 tails=[]
 for p in PERMS:
  ds=[block((1,)*6,tuple(x for i in p for x in [i]*q))[1]for q in (2,3,4)]
  B=tuple((ds[2][a]-2*ds[1][a]+ds[0][a])//2 for a in range(6))
  tails.append((p,B))
 best=[]
 for cols,route in paths(start):
  for p,B in tails:
   A=np.array([a for u,w,a in cols]+[B],dtype=float).T
   r=linprog([-3]*len(cols)+[0],A_ub=A,b_ub=np.ones(6),bounds=(0,None),method='highs')
   assert r.success,r.message
   used=[{'state':u,'word':''.join(str(t+1)for t in w),'cost':a,'x':str(Fraction(float(x)).limit_denominator(10000))}for x,(u,w,a)in zip(r.x,cols)if x>1e-8]
   best.append({'ratio':-r.fun,'tail':''.join(str(t+1)for t in p),'B':B,'tail_amount':str(Fraction(float(r.x[-1])).limit_denominator(10000)),'used':used,'route':route})
 print(json.dumps(sorted(best,key=lambda r:-r['ratio'])[:10],indent=2))
if __name__=='__main__':main()
