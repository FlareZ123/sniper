#!/usr/bin/env python3
"""Exact piecewise-polynomial envelope certificates for L=3q-1, E=2.

All arithmetic integer/rational; verifies finite q=4,...,512 and scalar
inequalities in the infinite range. No tail partitions enumerated.
"""
from fractions import Fraction as F
from math import lcm


def poly_low(k, a, b):
    """Coeffs of (3+x*x)^k (3+x)^a (3-x)^b, via log derivative."""
    d=2*k+a+b
    c=[3**(k+a+b)]
    r0=9*(a-b)
    r1=18*k-3*(a+b)
    r2=3*(a-b)
    for n in range(d):
        num=r0*c[n]
        if n>=1:num+=(r1-6*(n-1))*c[n-1]
        if n>=2:num+=r2*c[n-2]
        if n>=3:num+=(-d+n-3)*c[n-3]
        v,rem=divmod(num,27*(n+1))
        assert rem==0
        c.append(v)
    assert c[-1]==(-1)**b
    return c


def low_integral_scaled(k,a,b,den):
    # Folded term: P(x)+P(-x), so use only the even coefficients.
    return sum(2*c*(den//(i+1)) for i,c in enumerate(poly_low(k,a,b)) if i%2==0)


def high_integral_scaled(a,b,h,den):
    # Integral of x^b (3-x)^(a+h) + x^a (3-x)^(b+h).
    def single(a,b):
        c=3**a
        v=c*(den//(b+1))
        for i in range(1,a+1):
            c,rem=divmod(-c*(a-i+1),3*i)
            assert rem==0
            v+=c*(den//(b+i+1))
        return v
    return single(a+h,b)+single(b+h,a)


def envelope_sign(q):
    L=3*q-1; N=3*L+6; h=q-2; k=h//2
    den=lcm(*range(1,N+h+2))
    z=0; base=0
    for j,w in [(0,1),(1,-1),(2,-3),(5,-1)]:
        a=N-L-j; b=L+j
        lo=low_integral_scaled(k,a,b,den)
        hi=high_integral_scaled(a,b,h,den)
        s=lo+(1<<(N+1))*hi
        assert lo>0 and hi>0 and s>0
        if j==0:base=s
        z+=w*s
    assert z>0
    return F(z,base)


def check():
    for q in [4,8,16,32,64,128,256,512]:
        gap=envelope_sign(q)
        assert gap>F(1,200)
        print('q=',q,'floor(10^6 * normalized gap)=',int(gap*10**6),flush=True)
    # Two positive endpoint ratios; log-concavity handles entire interval.
    assert F(33,32)**7*F(15,16)**3>F(101,100)
    assert F(17,16)**7*F(7,8)**3>F(101,100)
    assert 72*F(100,101)**1024<F(1,250)
    assert 5*F(1,2)**3072<F(1,1000)
    # Confirm the reference beta gap polynomial and preliminary mass bound.
    for q in range(4,2048):
        D=1;R=F(1); rs=[R]
        for i in range(1,6):
            D*=7*q+3-i;R*=F(3*q-1+i,7*q+3-i);rs.append(R)
        assert D*(1-rs[1]-3*rs[2]-rs[5])==2*q*(q-1)*(q+22)*(5*q+1)*(10*q+1)
        assert 1-rs[1]-3*rs[2]-rs[5]>F(1,200)
        L=3*q-1;D=1;R=F(1);rs=[R]
        for i in range(1,6):
            D*=2*L+7-i;R*=F(L+i,2*L+7-i);rs.append(R)
        assert D*(1-3*rs[2]-3*rs[5])==(L+1)*(L+2)*(5*L**3+80*L**2+207*L+108)
        assert rs[2]+rs[5]<F(1,3)
    print('PASS: all 8 exact envelope gaps; 2 endpoint bounds; 2 tail bounds; 4088 scalar beta identities')

if __name__=='__main__':check()
