#!/usr/bin/env python3
"""Exact rational certificate for the d=7 phase-gap obstruction.
No external libraries. The analytic input and coefficient derivation are in
phase-gap-agent21.md. Bernstein coefficient bounds certify entire intervals,
not just the rational grid points.
"""
from fractions import Fraction as F
from math import comb, isqrt

H = F(36, 7)
Q = 10**8

def sqrt_interval(x):
    assert x >= 0
    k = isqrt(x.numerator * Q * Q // x.denominator)
    return F(k, Q), F(k+1, Q)

def poly_mul(p,q):
    out=[F(0)]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q): out[i+j]+=a*b
    return out

def bernstein_bounds(p, l, r):
    n=len(p)-1
    width=r-l
    # power coefficients of p(l + width*t), then Bernstein on t in [0,1]
    q=[sum(p[j]*comb(j,i)*l**(j-i)*width**i for j in range(i,n+1)) for i in range(n+1)]
    b=[sum(q[i]*F(comb(k,i),comb(n,i)) for i in range(k+1)) for k in range(n+1)]
    return min(b),max(b)

def check_interval(p, l, r, target, lower, depth=0):
    mn,mx=bernstein_bounds(p,l,r)
    if (mn >= target if lower else mx <= target): return 1
    assert depth < 16, (p,l,r,target,mn,mx,lower)
    mid=(l+r)/2
    return check_interval(p,l,mid,target,lower,depth+1)+check_interval(p,mid,r,target,lower,depth+1)

def check_bin(c0,c1,a,b):
    # Positive coefficient of |P| in the approximation to the sign correlation.
    coeflo=F(193,7)*a-20*b*(1+c1)
    coefhi=F(193,7)*a-20*b*(1+c0)
    assert coeflo>0
    plo=sqrt_interval(10-H*c1)[0]
    phi=sqrt_interval(10-H*c0)[1]
    vlo,vhi=coeflo*plo,coefhi*phi
    k=F(74,7)*a
    # For a negative pair require -13 < -v-k +/- 35 eta < -9;
    # for a positive pair require 7 < v-k +/- 35 eta < 11.
    room=min(13-vhi-k,vlo+k-9,vlo-k-7,11-vhi+k)
    eta=F((room*10**6/35).__floor__()-1,10**6)
    assert 0<eta<1 and 35*eta<room
    umax=sqrt_interval(2*(1+c1))[1]
    assert a-b*umax>0
    square=[a*a,2*a*b,b*b]
    # r^2 is trapped by the two quadratics for all c in the bin.
    low=[100-H*H*(1-c0)/2,-10*H,H*H/(2*(1+c1))]
    high=[100-H*H*(1-c1)/2,-10*H,H*H/(2*(1+c0))]
    lp,hp=poly_mul(square,low),poly_mul(square,high)
    return (check_interval(lp,-umax,umax,(1-eta)**2,True)+
            check_interval(hp,-umax,umax,(1+eta)**2,False))

def main():
    ranges=[(-640,-600,F(1095,10000),F(2815,100000)),
            (-600,-500,F(1098,10000),F(283,10000)),
            (-500,-400,F(1103,10000),F(286,10000)),
            (-400,-300,F(11045,100000),F(293,10000))]
    count=leaves=0
    for start,stop,a,b in ranges:
        for i in range(start*2,stop*2):
            c0,c1=F(i,2000),F(i+1,2000)
            leaves+=check_bin(c0,c1,a,b)
            count+=1
    assert count==680
    print('PASS: closed cosine interval [-16/25,-3/10];',count,'bins;',leaves,'Bernstein leaves')
if __name__=='__main__':main()
