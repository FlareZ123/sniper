#!/usr/bin/env python3
"""Exact rational diagnostics for convex Toeplitz lag corrections.
Analytic O(sqrt(m)) proof is independent of these finite tests.
"""
from fractions import Fraction as F
from math import comb,isqrt
import sys

def ceil_sqrt(x):
    z=isqrt(x)
    return z+(z*z<x)

def data(m):
    w=[1]
    for i in range(m):w.append(w[-1]*(m-i)//(i+1))
    den=comb(2*m,m); k=2**(m-1)
    r=[F(x*k,den) for x in w]
    B=[i for i in range(m+1) if r[i]>F(3,8)]
    s=[F(1,2)-x for x in r]
    e={i:r[i]-F(3,8) for i in B}
    loss={i:e[i]/(1+e[i]) for i in B}
    return w,r,B,s,loss

def calc(m):
    w,r,B,s,loss=data(m)
    assert B and B==list(range(B[0],B[-1]+1))
    Hmin=B[-1]-B[0]+1
    # For all h>=Hmin, central-central edges absent.
    g=[None]*Hmin+[F(0)]*(m+3-Hmin)
    central=[None]*Hmin+[F(0)]*(m+3-Hmin)
    W=comb(2*m,m-Hmin)
    for h in range(Hmin,m+1):
        mass=2*sum(w[i]*w[i+h] for i in B if i+h<=m)
        delta=2*sum((w[i]*w[i+h]*loss[i] for i in B if i+h<=m),F(0))
        assert 0<=delta<=mass<=W
        if mass==W and delta==0:
            raise AssertionError('zero denominator')
        g[h]=delta/(2*(W-mass+delta))
        central[h]=F(mass,W)
        assert 0<=g[h]<=F(1,2)
        # For h>=H the noncentral mass is >0, so g[h]<1/2.
        if mass<W:
            assert (W-mass)/(1-2*g[h])+mass-delta==W
        W=W*(m-h)//(m+h+1)
    # all h >= H must satisfy discrete convexity and monotonicity;
    # the affine extension to h=0 must fit all outer private radii.
    min_outer=min(s[i] for i in range(m+1) if i not in B)
    good_tail=True;Hcut=m+1
    for h in range(m,Hmin-1,-1):
        good_tail=good_tail and 0<=g[h+1]<=g[h]<F(1,2) and g[h]-2*g[h+1]+g[h+2]>=0
        if good_tail and g[h]+h*(g[h]-g[h+1])<min_outer:Hcut=h
    H=Hcut
    z=g.copy()
    if H<=m:
        for h in range(H):z[h]=g[H]+(H-h)*(g[H]-g[H+1])
    else:
        z=[F(0)]*(m+3)
    alpha=[z[k-1]-2*z[k]+z[k+1] for k in range(1,m+2)]
    assert all(x>=0 for x in alpha)
    # Triangular coefficients yield a direct exact PSD representation.
    for h in range(m+1):
        assert z[h]==sum((alpha[k-1]*(k-h) for k in range(h+1,m+2)),F(0))
    assert z[0]<min_outer
    return H,Hmin,g,z[0],len([x for x in alpha if x>0])

if __name__=='__main__':
    vals=list(map(int,sys.argv[1:])) or [8,9,10,12,16,20,30,40,50,100,200,500]
    for m in vals:
        H,Hmin,g,g0,rank=calc(m)
        print('m',m,'central width cutoff',Hmin,'convex metric cutoff',H,'g0',float(g0),'nonzero triangular terms',rank,flush=True)
