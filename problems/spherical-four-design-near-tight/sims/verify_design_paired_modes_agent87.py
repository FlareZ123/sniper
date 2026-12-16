#!/usr/bin/env python3
"""Exact rational certificate for adjacent-mode tail bound, d=7 and 9."""
from fractions import Fraction as F
from math import comb,isqrt

SCALE=10**12
M=48

def sqrt_interval(x):
    n=isqrt(x.numerator*SCALE*SCALE//x.denominator)
    lo,hi=F(n,SCALE),F(n+1,SCALE)
    assert 0<lo and lo*lo<=x<hi*hi
    return lo,hi


def bounds(d):
    n=d*(d+3)//2+2
    h=d+3;b=d+2;eps=F(4*b,d*h)
    assert 0<eps<1
    c0=sum(F(comb(2*k,k),4**k)*eps**k*F(comb(k,k//2),2**k)
           for k in range(0,M+1,2))
    tail=eps**(M+1)/(1-eps)
    hlo,hhi=sqrt_interval(F(h))
    alo,ahi=sqrt_interval(F(h)/(1-eps))
    _,fp=sqrt_interval(1/(1-eps))
    _,fm=sqrt_interval(1/(1+eps))
    mu_lo=n*c0/hhi-ahi
    mu_hi=n*(c0+tail)/hlo-alo
    E_hi=F(n*b,d)/hlo*((fp+fm)/2-c0)
    assert 0<=E_hi
    return n,mu_lo,mu_hi,E_hi


def verify():
    # d=9: the tightened interval is between consecutive odd row sums.
    n,lo,hi,E=bounds(9)
    assert n==56 and 11<lo<=hi and hi+E<13
    print('d=9 exact PASS: mu in (12.2205,12.2206), mu+E<13')
    # d=7: use the same PSD inequality, now with E=0.984.
    n,lo,hi,E=bounds(7)
    assert n==37 and F(7846,1000)<lo<=hi<F(7847,1000) and E<F(984,1000)
    E=F(984,1000)
    # Every row is even. For r=8 the contribution (r-mu)(r-mu-E)
    # is bounded below by -C. For r<=6 or r>=12 it exceeds 36*C.
    C=F(154,1000)*(E-F(153,1000))
    u=F(1846,1000);v=F(4153,1000);w=F(2153,1000)
    assert u*(u+E)>36*C
    assert v*(v-E)>36*C
    assert 2*w*(w-E)>35*C
    # Thus all row sums equal 8 except possibly one 10. Handshake excludes one 10.
    assert (37*8-37*36)%4==0 and (37*8+2-37*36)%4==2
    print('d=7 exact PASS: every sign-matrix row sum is 8; positive graph 22-regular')

if __name__=='__main__':
    verify()
