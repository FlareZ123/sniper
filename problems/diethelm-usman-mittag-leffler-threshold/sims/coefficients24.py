#!/usr/bin/env python3
"""Certified endpoint slope integrals, via weighted linear Taylor cells."""
from certify_agent24 import I,Q,S,PI,exp_i


def slope_integral(j,t):
    # f=u^j/(1+u^2)^2 for j=0,1,2. Uniform |f''|<=50 on [0,infty).
    # See companion manuscript for elementary rational derivative bounds.
    h=Q(1,1024); n=16*1024
    q=exp_i(-t*h)
    m0=(1-q)/t
    m1=(1-(1+t*h)*q)/(t*t)-h*m0/2
    assert m0.positive()
    v=I.of(0); a=I.of(1)
    for i in range(n):
        u=(i+Q(1,2))*h; d=1+u*u
        f=u**j/d**2
        df=(j*u**(j-1)/d**2 if j else Q(0))-4*u**(j+1)/d**3
        v+=a*(f*m0+df*m1)
        a*=q
    err=(I.of(50*h*h/8)/t).hi
    # 0<=f<=1 for every j; tail bounded by exp(-16t)/t.
    tail=(a/t).hi
    return v+I(-err,err+tail)


if __name__=='__main__':
    c2=PI/4+slope_integral(0,PI)
    c1=slope_integral(1,PI/2)
    ca=PI/4+slope_integral(2,PI)
    print('C2',c2.show(12),'C1',c1.show(12),'Ca',ca.show(12),flush=True)
    assert c2.inside(Q('1.04168'),Q('1.04169'))
    assert c1.inside(Q('0.12928'),Q('0.12930'))
    assert ca.inside(Q('0.81024'),Q('0.81026'))
    print('PASS: exact endpoint slope enclosures',flush=True)
