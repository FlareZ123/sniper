#!/usr/bin/env python3
"""Numerical diagnostics for c_d; the analytic proof is independent of these floats."""
from math import log, sqrt
from decimal import Decimal as D, localcontext

def sign_ratio(d,z):
    # q_j/q_(j-1), q_0=q_1=1. Q_d/q_(d-1)^2=t_d/t_(d-1)-1.
    t=type(z)(1)
    for j in range(2,d):
        t=1+(j-1)*z/t
    return (1+(d-1)*z/t)/t-1

def threshold(d):
    with localcontext() as ctx:
        ctx.prec=45
        a,b=D('0.01'),D(d+1)
        assert sign_ratio(d,a)>0 and sign_ratio(d,b)<0
        for _ in range(95):
            c=(a+b)/2
            if sign_ratio(d,c)>0:a=c
            else:b=c
        return float((a+b)/2)

def fast_threshold(d):
    a,b=.01,d+1.
    for _ in range(60):
        c=(a+b)/2
        if sign_ratio(d,c)>0:a=c
        else:b=c
    return (a+b)/2

if __name__=='__main__':
    print('d c_d 2sqrt((d-1)/c_d)-log(8(d-1))  c_d/[4(d-1)/log(8(d-1))^2]')
    for d in [3,5,9,19,49,99,199,499,999,1999,4999,9999,49999,99999]:
        z=threshold(d) if d<=1999 else fast_threshold(d)
        m=d-1
        print(f'{d:6} {z:16.10f} {2*sqrt(m/z)-log(8*m):+.9f} {z*log(8*m)**2/(4*m):.9f}')
