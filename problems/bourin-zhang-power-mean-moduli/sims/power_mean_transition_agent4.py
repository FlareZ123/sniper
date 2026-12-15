#!/usr/bin/env python3
"""Exact directed-rounding certificate for 79/100 < p_* < 4/5.
All comparisons, including directed rounding of rational powers, are exact
integer/Fraction operations. No floating point is used.
"""
from fractions import Fraction as Q
from math import isqrt
from functools import lru_cache

SCALE=10**8

@lru_cache(maxsize=200000)
def pow_floor(x: Q, a: int, b: int) -> int:
    assert x>=0 and 0<a<=b
    left=x.numerator**a * SCALE**b
    den=x.denominator**a
    low, high=0, (max(Q(1),x)*SCALE).__ceil__()+1
    while high-low>1:
        mid=(low+high)//2
        if mid**b*den<=left: low=mid
        else: high=mid
    assert low**b*den<=left<(low+1)**b*den
    return low

def lo(x,a,b):return Q(pow_floor(x,a,b),SCALE)
def hi(x,a,b):return Q(pow_floor(x,a,b)+1,SCALE)
def sqrt_lo(x):return Q(isqrt((x.numerator*SCALE**2)//x.denominator),SCALE)
def sqrt_hi(x):return sqrt_lo(x)+Q(1,SCALE)

def cd(t):return 2*t/(1+t*t),(1-t*t)/(1+t*t)

def upper_box(t0,t1,u0,u1,qlo):
    # t in [0,1] -> c increasing, delta decreasing, s=delta*u.
    c0,d0=cd(t0); c1,d1=cd(t1)
    s0=d1*u0; s1=d0*u1
    # F_p^p increases in c; bound the two positive terms separately.
    lhs=((1+c1)*hi(1+s1,79,100)+(1-c1)*hi(1-s0,79,100))/2
    # L^2=c^2+delta^2(1-u)^2.
    Llo=sqrt_lo(c0*c0+d1*d1*(1-u1)**2)
    rhs=lo(qlo*Llo+s0,79,100)
    return lhs<rhs

def lower_transition():
    qlo=lo(Q(2),21,79)
    assert qlo>1
    stack=[(Q(0),Q(1),Q(0),Q(1),0)]
    leaves=nodes=maxdepth=0
    while stack:
        t0,t1,u0,u1,dep=stack.pop();nodes+=1
        if upper_box(t0,t1,u0,u1,qlo):
            leaves+=1; maxdepth=max(maxdepth,dep); continue
        assert dep<40, (t0,t1,u0,u1,dep)
        if t1-t0>=u1-u0:
            mid=(t0+t1)/2
            stack.extend([(t0,mid,u0,u1,dep+1),(mid,t1,u0,u1,dep+1)])
        else:
            mid=(u0+u1)/2
            stack.extend([(t0,t1,u0,mid,dep+1),(t0,t1,mid,u1,dep+1)])
    assert nodes==2*leaves-1
    print('p=79/100: strict all-domain upper certificate:',nodes,'nodes,',leaves,'leaves, depth',maxdepth,'q lower',qlo)

def upper_transition():
    c=Q(84,205); d=Q(187,205); s=Q(61,100)
    assert c*c+d*d==1 and 0<s<d
    qhi=hi(Q(2),1,4)
    Lhi=sqrt_hi(c*c+(d-s)**2)
    lhs=((1+c)*lo(1+s,4,5)+(1-c)*lo(1-s,4,5))/2
    rhs=hi(qhi*Lhi+s,4,5)
    assert lhs>rhs
    print('p=4/5: strict rational witness:',c,d,s,'f^p lower',lhs,'(q L+s)^p upper',rhs)

if __name__=='__main__':
    lower_transition(); upper_transition()
