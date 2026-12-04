#!/usr/bin/env python3
"""Exact reciprocal-distance barrier checks; no approximation in thresholds."""
from fractions import Fraction as F
from math import comb

def gaps(m):
    d=[comb(m,i) for i in range(m+1)]
    # Unnormalized d: Gamma_h scaled by 2^(2m).
    # c R_h / W_h is independent of this common scaling.
    c=F(comb(2*m,m),2**m)
    G=[None]
    for h in range(1,m+1):
        W=comb(2*m,m-h)
        R=sum((F(2*d[i]*d[i+h],d[i]+d[i+h]) for i in range(m-h+1)),F(0))
        G.append(c*R-W)
    return d,G

def obstruction(m,h,d,G):
    return G[2*h]>8*G[h] and all(min(d[i],d[i+2*h])<=d[i+h]<=2*max(d[i],d[i+2*h]) for i in range(m-2*h+1))

if __name__=='__main__':
    count=0
    for m in range(4,101):
        d,G=gaps(m)
        assert G[1]==0
        assert all(g>0 for g in G[2:])
        hits=[h for h in range(2,m//2+1) if obstruction(m,h,d,G)]
        count+=len(hits)
        if m in [8,9,10,12,16,20,30,40,50,100]:
            print('m',m,'obstructed simultaneous h,2h',hits)
    print('strict exact obstruction pairs',count)
