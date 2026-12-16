#!/usr/bin/env python3
"""Exact certificate for the algebraic coupled-head upper construction."""
from fractions import Fraction as F
from math import isqrt

from nonround_head_improvement_agent47 import exact_formulas, direct_contributions


def polynomial(x):
    return 36*x**4 + 648*x**3 + 3104*x*x - 3924*x + 1013


def derivative(x):
    return 144*x**3 + 1944*x*x + 6208*x - 3924


def parameters(x):
    return (F(13,2)-7*x, F(31,4)-F(27,2)*x-F(3,2)*x*x,
            5*x-F(1,2), F(21,4)-F(9,2)*x)


ROOT_LO = F(3850974126,10**10)
ROOT_HI = F(3850974127,10**10)


def refine(lo, hi):
    mid = (lo+hi)/2
    if polynomial(mid)>0:
        return mid, hi
    return lo, mid


def floorsqrt(v):
    assert v>=0
    return isqrt(v.numerator//v.denominator)


def ceilsqrt(v):
    z=floorsqrt(v)
    return z if z*z==v else z+1


def root_certificate():
    assert F(38,100)<ROOT_LO<ROOT_HI<F(39,100)
    assert polynomial(ROOT_LO)>0>polynomial(ROOT_HI)
    # P''=432x^2+3888x+6208>0 on the positive half-line.
    assert derivative(F(39,100))<0
    for x in (ROOT_LO,ROOT_HI):
        r,p,q,c=parameters(x)
        assert 3<r<4 and F(351,100)<c<4
        assert 0<q<r and r/2<p<r
    # Both sides below are polynomials of degree at most four. Equality at
    # five distinct exact arguments certifies coefficient equality.
    for x in map(F,(-2,-1,0,1,2)):
        r,p,q,c=parameters(x)
        assert 16*(p*p-r*q)==polynomial(x)
        head=(q-r,2*r-p-q,r+q/2,-r)
        core=(2*c,-c,-c,2*c)
        cap=(F(7,2)+3*x,F(1,2)-x+F(3,2)*x*x,F(1),4-2*x)
        assert tuple(a+b for a,b in zip(head,core))==cap


def rounded(m):
    """Return the exact floors/ceiling, certified by enclosing the root."""
    lo,hi=ROOT_LO,ROOT_HI
    for _ in range(512):
        rl,pl,ql,cl=parameters(lo)
        rh,ph,qh,ch=parameters(hi)
        h0,h1=ceilsqrt(F(m)/(3*cl)),ceilsqrt(F(m)/(3*ch))
        if h0!=h1:
            lo,hi=refine(lo,hi); continue
        h=h0
        R0,R1=floorsqrt(rh*h*h),floorsqrt(rl*h*h)
        u0,u1=int(lo*h),int(hi*h)
        if R0!=R1 or u0!=u1:
            lo,hi=refine(lo,hi); continue
        R,u=R0,u0
        # p and r are positive and decreasing throughout the interval.
        alpha_lo,alpha_hi=1-pl/rh,1-ph/rl
        a0,a1=int(alpha_lo*R),int(alpha_hi*R)
        if a0!=a1:
            lo,hi=refine(lo,hi); continue
        a=a0
        T=(m-3*R-4*h-2*u)//3
        assert h>=10 and 1<=a<R and 0<=u<=h and T>=1
        assert abs(T-cl*h*h)<=13*h and abs(T-ch*h*h)<=13*h
        assert T+R>=50
        remainder=m-(3*R+3*T+4*h+2*u)
        assert 0<=remainder<=2
        ds=tuple(sum(row) for row in zip(*exact_formulas(h,R,a,u,T)))
        assert all(d<=k*h for d,k in zip(ds,(47,36,27,35)))
        assert max(d-50*h for d in ds)<0
        return h,R,a,u,T,remainder,ds
    raise AssertionError('root isolation did not settle a rounding decision')


def direct_padded_test():
    m=10000
    h,R,a,u,T,rem,ds=rounded(m)
    head=(2,)*R+(1,)*a+(0,1)*(R-a)+(0,)*a
    core=(0,1,2)*T
    tail=(0,)*u+(1,2)*u+(1,)*h+(2,)*(2*h)+(0,)*(h-u)
    word=head+core+tail
    got=tuple(direct_contributions(word,h,(0,len(word)))[0])
    assert got==ds
    raised=direct_contributions(word,h+50,(0,len(word)))[0]
    assert all(v<=d-50*h for v,d in zip(raised,ds))
    padded=word+tuple(range(rem))
    final=direct_contributions(padded,h+51,(0,len(padded)))[0]
    assert len(padded)==m and max(final)<0
    return final


if __name__=='__main__':
    root_certificate()
    targets=[10**k+r for k in (4,6,9,12,18,24,36) for r in range(3)]
    for m in targets:
        rounded(m)
    print({'root_interval':(str(ROOT_LO),str(ROOT_HI)),
           'certified_all_length_roundings':len(targets),
           'direct_padded_defects':direct_padded_test(),
           'status':'PASS'})
