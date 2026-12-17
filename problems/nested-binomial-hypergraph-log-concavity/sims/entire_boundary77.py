#!/usr/bin/env python3
"""Exact scalar replay for extension of actual-coefficient theorem to T>=d."""
from fractions import Fraction as Q
from entire_threshold77 import exp_bounds


def main():
    assert exp_bounds(Q(21,5))[0]>64
    assert (2*Q(21,5)+1)**2/64<Q(7,5)
    assert (2*Q(21,5)+1)/64<Q(3,20)
    assert Q(1)+6*Q(1,64)<Q(11,10)
    x=Q(64)/(2*Q(21,5)+2)-Q(11,10)
    assert exp_bounds(x)[0]>150
    assert exp_bounds(x/2)[0]>12
    assert (2*Q(21,5)+1)/exp_bounds(x)[0]<Q(1,16)
    qm=Q(1,12)
    assert 2*qm/(1-qm)+qm/(4*(1-qm)**2)<Q(1,4)
    # Circle amplitudes and convergence radii.
    assert Q(12,64**2)+Q(6,64)<Q(1,10)
    assert exp_bounds(Q(1,10))[1]<Q(16,15)**64
    assert 2*Q(4,5)**64<1
    assert Q(7,5)/2+Q(7,5)*Q(3,20)/6==Q(147,200)
    assert 2/exp_bounds(Q(147,200))[1]>Q(9,10)
    assert exp_bounds(1)[0]>Q(5,2) and exp_bounds(1)[1]<Q(11,4)
    assert Q(11,4)*64*Q(4,9)**64<Q(1,1000)
    assert Q(65,64)*Q(4,9)<1
    assert exp_bounds(Q(3,2*64**2))[1]<2
    assert 4*(Q(3,20)+Q(1,64))<1
    # Actual coefficient tails and stationary radius.
    q=Q(1,150)
    assert 3/(1-3*q)+2/(1-q)+1/(1-q)**2<7
    assert 3/(1-3*q)+1/(1-q)<5
    assert Q(4,5)-8*q>Q(7,10)
    assert exp_bounds(Q(1,2))[1]<2
    assert 1-5*Q(1,16)>Q(13,20)
    assert 1+10*Q(1,16)<Q(33,20)
    # Centered parameter derivative: leading tail and moment.
    l=6*q; r=2*q
    s0=r/(1-r); s1=r/(1-r)**2; s2=r*(1+r)/(1-r)**3
    lead=l/(1-l)**2+2*(Q(5,4)*s0+Q(3,2)*s1+Q(1,4)*s2)
    moment1=1+2*Q(5,4)+l/(1-l)+2*(Q(5,4)*s0+Q(1,4)*s1)
    assert lead<Q(3,20) and moment1<6
    assert exp_bounds(Q(11,10))[0]>3
    assert 2*Q(21,5)*Q(22,10)/64<Q(3,10)
    assert Q(64)/exp_bounds(Q(64,5))[0]<Q(1,1000)
    assert Q(72,64**2)+9*3*q/(64*4)+Q(1,2)*(3*q)**2+Q(1,1000)<Q(1,50)
    assert Q(1,2)*(Q(7,10)/(1+Q(3,20))**2-Q(3,20))-Q(1,50)>Q(1,6)
    # Uniform single-index crossing window.
    assert 12*Q(3,20)/64**2<Q(1,1000)
    assert Q(6,5)**5>exp_bounds(Q(9,10))[1]
    assert Q(2,9)*exp_bounds((Q(9,10)-Q(736,1000))*64)[0]>Q(33,13)
    # Bulk curvature via factorwise exact gap; no continuous f'' bound needed.
    assert Q(24,64**2)+Q(24,64**3)**2<Q(7,1000)
    assert Q(142,100)*(1-Q(7,1000)/Q(4,5))>Q(140,100)
    assert 1-2/exp_bounds(Q(7,10))[0]>Q(6,1000)
    assert Q(12,64**2)<1
    print('PASS T>=d weighted curvature, amplitude, derivative and seam bounds')

if __name__=='__main__': main()
