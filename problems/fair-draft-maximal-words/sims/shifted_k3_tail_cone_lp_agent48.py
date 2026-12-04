#!/usr/bin/env python3
"""Necessary linear cone for leading defects of balanced mesoscopic tails."""
import json
from fractions import Fraction
import numpy as np
from scipy.optimize import linprog
from shifted_k3_stage_lp_diagnostic_agent48 import block,ARCS
from shifted_k3_offset_lp_diagnostic_agent48 import paths
# S1,S2,S3 in terms of inversion differences E1,E2,E3; common scalar irrelevant.
S=np.array([[-1,-2,-1],[-2,-1,1],[0,0,0]],dtype=float)
# Lij >= target-own inversion difference at third-label turns.
ELOW=np.array([[0,0,-1],[0,-1,0],[0,0,1],[-1,0,0],[0,1,0],[1,0,0]],dtype=float)

def main():
 start=block((0,)*6,(0,1,2))[0];results=[]
 for cols,route in paths(start):
  n=len(cols);A=np.zeros((12,n+9));rhs=np.r_[np.ones(6),np.zeros(6)]
  A[:6,:n]=np.array([a for u,w,a in cols]).T
  A[:6,n:n+3]=np.array([S[j]-S[i]for i,j in ARCS])
  A[:6,n+3:]=np.eye(6)
  A[6:,n:n+3]=ELOW;A[6:,n+3:]=-np.eye(6)
  r=linprog([-3]*n+[0]*9,A_ub=A,b_ub=rhs,bounds=[(0,None)]*n+[(None,None)]*3+[(0,None)]*6,method='highs')
  assert r.success,r.message
  used=[{'state':u,'word':''.join(str(t+1)for t in w),'cost':a,'x':str(Fraction(float(x)).limit_denominator(10000))}for x,(u,w,a)in zip(r.x,cols)if x>1e-8]
  results.append({'ratio':-r.fun,'E':[str(Fraction(float(x)).limit_denominator(10000))for x in r.x[n:n+3]],'L':[str(Fraction(float(x)).limit_denominator(10000))for x in r.x[n+3:]],'dual':[str(Fraction(float(-x)).limit_denominator(10000))for x in r.ineqlin.marginals],'used':used,'route':route})
 print(json.dumps(sorted(results,key=lambda r:-r['ratio']),indent=2))
if __name__=='__main__':main()
