#!/usr/bin/env python3
"""Exact degree-four q=6 proof checker; argv[1] is FullLocal C++ executable."""
from SigmaDegree4Higher105 import get_upper,gain,K44,CODES
from SigmaDegree4Mixed105 import mixed,types,calc
from SigmaSubcubic105 import exp_upper
from fractions import Fraction as F
import sys
q=6;E=F((q-1)**3*(q+1),q**3*(q-2));Q2=F(q*q,q*q-1)*E*E
K={p:get_upper(p,sys.argv[1]) for p in (5,7)}
bad=(exp_upper(K[5][0])*exp_upper(K[7][0]))**2/Q2;worst=F(0)
for C in CODES[1:-1]:
 k=gain(q,C);G=1+2*k+2*k*k;f=exp_upper(K[5][C])*exp_upper(K[7][C]);ratio=f*f/(G*G*Q2)
 assert ratio<1,(C,float(ratio));worst=max(worst,ratio)
assert bad>1 and bad*worst**3<1
print('bad',float(bad),'worst',float(worst),'charge',float(bad*worst**3),flush=True)
M={p:calc(p,types(p,1),mixed(p)) for p in (5,7)}
ratio=(exp_upper(M[5])*exp_upper(M[7]))**2/Q2
assert ratio<1
print('mixed ratio',float(ratio),flush=True)
assert K44(6)**2>K44(5)*K44(7)
print('PASS: all degree-four q=6')
