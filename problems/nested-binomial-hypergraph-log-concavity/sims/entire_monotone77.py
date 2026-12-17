#!/usr/bin/env python3
"""Exact scalar replay for the T>=1000d critical-point/monotonicity theorem.
Analytic coefficient identities, Rouche, derivative and seam arguments are in
odd-large-t-monotonicity-agent77.md. No floating-point arithmetic is used.
"""
from fractions import Fraction as Q
from entire_threshold77 import exp_bounds


def main():
    # Elementary monotone-in-d estimates used for d>=64 and m=ceil(2log d).
    assert exp_bounds(Q(21,5))[0]>64
    assert (2*Q(21,5)+1)**2/64<Q(7,5)
    assert (2*Q(21,5)+2)**2<128
    assert exp_bounds((Q(64)/(2*Q(21,5)+3)-Q(1,500))/2)[0]>16
    assert exp_bounds(Q(113,20)-Q(1,500))[0]>Q(565,2)
    assert exp_bounds(Q(113,20)-Q(1,500))[0]>200
    assert Q(1,1000)+2*Q(1,10**6)<Q(1,500)
    # Root-count circles and transfer amplitude estimates.
    qmid=Q(1,16)
    assert 2*qmid/(1-qmid)+qmid/(1-qmid)**2<Q(1,4)
    assert 2*Q(4,5)**64<1
    assert Q(50,3)*Q(11,4)/64<Q(3,4)
    assert Q(4*3,2000)+Q(3,10**6)<Q(1,100)
    assert Q(3,4)*exp_bounds(Q(1,100))[1]<Q(4,5)
    assert 2/exp_bounds(Q(7,5000))[1]>Q(3,2)
    assert Q(2,3)**64<Q(1,1000)
    # Two-term bracket at the actual adjacent-coefficient radius.
    q=Q(1,200)
    assert 3/(1-3*q)+2/(1-q)+1/(1-q)**2<7
    assert 3/(1-3*q)+1/(1-q)<5
    assert Q(4,5)-8*q>Q(3,4)
    assert exp_bounds(Q(8,25))[1]<2
    assert 5*Q(1,25)==Q(1,5)
    assert 10*Q(1,25)==Q(2,5)
    # Parameter derivative centered at k=n; intentionally relaxed tails.
    l=6*q; r=2*q
    s0=r/(1-r); s1=r/(1-r)**2
    s2=r*(1+r)/(1-r)**3
    s3=r*(1+4*r+r*r)/(1-r)**4
    lead=l/(1-l)**2+2*(Q(5,4)*s0+Q(3,2)*s1+Q(1,4)*s2)
    moment1=1+2*Q(5,4)+l/(1-l)+2*(Q(5,4)*s0+Q(1,4)*s1)
    moment3=1+2*Q(5,4)**3+l/(1-l)+Q(2,64)*(125*s0+75*s1+15*s2+s3)
    assert lead<Q(1,10)
    assert moment1<6 and moment3<6
    assert exp_bounds(Q(11,10))[0]>3
    assert 2*Q(21,5)*Q(11,10)<Q(15,100)*64
    assert Q(1,2)-Q(15,100)-Q(1,500)>Q(1,3)
    assert Q(64)/exp_bounds(Q(64,3))[0]<Q(1,1000)
    assert Q(3,1000)*Q(7,5)+Q(6,1000)<Q(11,1000)
    assert Q(1,2)*(Q(3,4)-Q(1,10))-Q(12,1000)>Q(3,10)
    # At most one transition across the continuous parameter interval.
    assert Q(2,9)*2**64>Q(7,4)*exp_bounds(Q(64,250))[1]
    assert exp_bounds(Q(1,250))[1]<2
    # Bulk seam and certified-range improvement.
    assert Q(142,100)*(1-Q(2,999))/(1+Q(2,999**2*64))>Q(140,100)
    assert 1-2/exp_bounds(Q(7,10))[0]>Q(6,1000)
    assert Q(2,5)*(exp_bounds(Q(1,500))[1]-1)<Q(1,1000)
    assert Q(1,100)+Q(1,1000)+Q(1,1000)<Q(3,100)
    print('PASS actual-curvature, circle, centered-derivative, and transfer bounds')

if __name__=='__main__': main()
