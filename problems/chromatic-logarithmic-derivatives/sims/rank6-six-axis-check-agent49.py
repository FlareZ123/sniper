#!/usr/bin/env python3
"""Certify both orientations of the original six-mark high-axis cutoffs."""
from math import comb,lcm
from pathlib import Path
import runpy
here=Path(__file__).resolve().parent
g=runpy.run_path(str(here/'rank6-six-axis-agent49.py'))
Q,B,L,H=g['Q'],g['B'],g['L'],g['H']
def positive(a,depth=0):
    if min(a)>0:return True
    assert a[0]>0 and a[-1]>0 and depth<24
    n=len(a)-1;left=[a[0]<<n];right=[a[-1]<<n];v=a[:]
    for k in range(1,n+1):
        v=[x+y for x,y in zip(v,v[1:])]
        left.append(v[0]<<(n-k));right.append(v[-1]<<(n-k))
    return positive(left,depth+1) and positive(right[::-1],depth+1)
tests=0
for d in range(1,50):
    assert 20*L[d]*(Q-L[d])+45*L[d]**2 < 4*d*(Q-L[d])**2
    D=(Q-H[d])**2
    for n in range(d):
        # Polynomial: (d+Q^2/D)S^2 + A_1^2 - S A_2.
        a=[sum(Q**2+D*(d+i*(k-i)-i*(i+1))
               for i in range(max(0,k-n),min(k,n)+1))
           for k in range(2*n+1)]
        den=lcm(*(comb(2*n,k) for k in range(2*n+1)))
        b=[a[k]*(den//comb(2*n,k)) for k in range(2*n+1)]
        assert positive(b) and positive(b[::-1])
        tests+=2
print('PASS exact axis cutoffs:',tests,'orientation polynomials; 49 low-axis inequalities')
