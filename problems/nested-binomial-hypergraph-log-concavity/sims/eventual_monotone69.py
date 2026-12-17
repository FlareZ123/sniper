#!/usr/bin/env python3
"""Exact scalar and finite ratio-identity replay for real-t monotonicity.

The uniform asymptotic localization and analytic root-count argument are
written mathematics, not certified by these finite regressions.
"""
from fractions import Fraction as F


def exp_lower(x,N=100):
    term=total=F(1)
    for i in range(1,N+1):
        term*=x/i
        total+=term
    return total


def exp_upper(x,N=100):
    term=total=F(1)
    for i in range(1,N+1):
        term*=x/i
        total+=term
    return total+term*x/(N+1)/(1-x/(N+2))


def binomial(t,k):
    B=F(1)
    for i in range(1,k+1): B*= (t+i)/i
    return B


def response(d,B):
    return sum((B/(B+i) for i in range(d)),F(0))


def main():
    # y_t > 3t/2 - 1 for every t>=3; log(9/2)<14/9.
    assert exp_lower(F(14,9))>F(9,2)
    assert F(1)-F(9,7)/3>0
    # Compact t/L<=3: c*(1-exp(-1/c))<7/8.
    assert exp_upper(F(1,3))<F(24,17)
    assert 3*(1-F(17,24))==F(7,8)
    assert max(F(2,3),F(7,8))<F(15,16)
    assert F(9,10)/16>F(1,32)
    # Exact finite regression, including noninteger real-parameter samples.
    count=0
    for t in (F(3),F(7,2),F(17,3),F(21),F(101,2)):
        for d in (3,11,32,64):
            for k in (1,2,5,10,20,40):
                B=binomial(t,k); C=binomial(t,k+1)
                H=sum((1/(t+i) for i in range(1,k+1)),F(0))
                Hp=H+1/(t+k+1)
                S=response(d,B); Sp=response(d,C)
                theta=F(d-1)/(B+d-1)
                a=1/((t+k+1)*H); b=t*theta/(k+1)
                assert C/B==1+t/(k+1)
                assert Sp/S<=1+b
                assert Hp/H==1+a
                assert Hp*Sp/(H*S)<=(1+a)*(1+b)
                if k*(a+b+a*b)<1:
                    assert Hp*Sp/(k+1)<H*S/k
                count+=1
    print(f'PASS: exact asymptotic-margin scalars and {count} rational response regressions')

if __name__=='__main__': main()
