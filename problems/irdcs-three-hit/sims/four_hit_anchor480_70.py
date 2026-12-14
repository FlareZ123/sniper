#!/usr/bin/env python3
"""Sparse exact reconstruction, independent affine-slice replay.
Run alongside verify240.py (the original polygon/slice and elimination code).
"""
from four_hit_anchor70 import polygon,segments,constraints,eliminate
from fractions import Fraction as F
from collections import defaultdict
import json,sys,gzip

def verify(cert):
    M=cert['M'];support=[tuple(c) for c in cert['support']];n=len(support)
    assert M==480 and cert['K']==4 and cert['H']==9 and len(set(support))==n==679
    free=cert['free'];den=cert['den'];assert len(free)==99 and den==10**12 and len(set(j for j,a in free))==len(free)
    # Each affine slice on (l,r) contributes its value and slope jumps at l,r.
    # Point density is 1 on (0,M), 0 outside, iff its value jumps are +1,-1
    # at 0,M and zero elsewhere, with all slope jumps zero.
    ev=defaultdict(lambda:defaultdict(F))
    for c,(k,a,b) in enumerate(support):
        p=polygon(M,k,a,b)
        for j in range(k):
            for l,r,s,v in segments(p,j):
                ev[(l,0)][c]+=s*l+v;ev[(r,0)][c]-=s*r+v
                ev[(l,1)][c]+=s;ev[(r,1)][c]-=s
    eqs=[]
    for (x,kind),row in sorted(ev.items()):
        rhs=F(1) if kind==0 and x==0 else F(-1) if kind==0 and x==M else F(0)
        eqs.append({**{j:v for j,v in row.items() if v},n:rhs})
    eqs.extend({j:F(1),n:F(v,den)} for j,v in free)
    z=eliminate(eqs,n)
    assert all(v>0 for v in z.values()) and all(z[j]==F(v,den) for j,v in free)
    # Independently check all original piecewise-affine slice equations, not
    # merely the jump system used by the reconstruction.
    P,Q=constraints(M,support)
    assert all(sum(z[j]*v for j,v in r.items())==1 for r in P)
    U=max(sum(z[j]*v for j,v in r.items()) for r in Q)
    assert U==F(cert['maxload']) and U<F(929138,1000000)
    print('PASS:',n,'positive cells;',len(P),'point equalities;',len(Q),'modulus limits; cap',float(U))
    return z,U
if __name__=='__main__':verify(json.load(gzip.open(sys.argv[1],"rt")))
