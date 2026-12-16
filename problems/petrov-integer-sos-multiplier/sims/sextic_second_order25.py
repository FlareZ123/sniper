#!/usr/bin/env python3
"""Exact finite checks of the explicit second-order certificates; no floats."""
from math import isqrt

def certificate(m, ell):
    D = m*m-1
    A = D-m*ell
    if A < 0:
        return None
    v1 = ell//2
    v2 = ell-v1
    H = max(1, (v1*v1+v2*v2+2)//2, A+2-isqrt(4*A+2))
    if H > A+2+isqrt(4*A+2):
        return None
    S = 2*H
    eta = A-H
    z1 = eta//2
    z2 = eta-z1
    V = S-v1*v1-v2*v2
    Z = S-z1*z1-z2*z2
    j = m-ell
    N = 2*m*S+2*(v1*z1+v2*z2)
    if min(V,Z)<1 or N<1+j*j:
        return None
    terms = [(1,[-D+m*v1+z1,v1,1]),(1,[-D+m*v2+z2,v2,1]),
             (1,[m,1+D,0,-1]),(V-1,[m,1]),(1,[1,-j*D,0,j]),
             (Z-1,[1]),(N-1-j*j,[0,-D,0,1])]
    out = [0]*7
    for weight, g in terms:
        assert weight>=0
        for i,a in enumerate(g):
            for j,b in enumerate(g):
                out[i+j] += weight*a*b
    assert out == [N*m,N,N*D*D,0,-2*N*D,0,N], (m,ell,out)
    return N

if __name__ == "__main__":
    for m in range(2,100001):
        ell0=isqrt(8*m*m)-2*m
        candidates=[n for ell in (ell0,ell0+1) if (n:=certificate(m,ell)) is not None]
        assert candidates, m
    print("PASS 99999 parameters, exact polynomial coefficients and nonnegative integer multiplicities")
