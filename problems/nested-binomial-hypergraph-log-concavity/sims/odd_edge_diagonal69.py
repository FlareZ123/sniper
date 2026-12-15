#!/usr/bin/env python3
"""Exact recurrence and bracket-transfer regressions, plus Taylor margin certificates."""
from fractions import Fraction as Q
from math import comb


def exp_lower(x,n):
    z = term = Q(1)
    for i in range(1,n+1):
        term *= x/i
        z += term
    return z


def m_cert(d):
    # Use integer comparisons with exponential bounds, avoiding binary float logs.
    # Find unique m such that exp((m-1)/2)<d<exp(m/2).
    for m in range(2,100):
        x = Q(m,2)
        z = exp_lower(x,80)
        if z > d:
            y = Q(m-1,2)
            lo = exp_lower(y,80)
            term = Q(1)
            for i in range(1,82):
                term *= y/i
            hi = lo + term/(1-y/82)
            assert hi < d
            return m
    raise AssertionError('m bound')


def row(t,d,m):
    B = [comb(t+k,t) for k in range(m+2)]
    p = [comb(b+d-1,d) for b in B]
    return B,p


def peak(p,j):
    return Q(j**j*p[j]**(j+1),(j+1)**(j+1)*p[j+1]**j)


def qmax(p,j):
    return max(Q(p[k-1]*p[k+1],p[k]**2) for k in (j,j+1))


if __name__ == '__main__':
    assert exp_lower(Q(21,5),16)>64
    assert exp_lower(Q(9,4),12)>Q(47,5)
    assert exp_lower(Q(19,50),6)>Q(16,11)
    assert Q(64,65)>Q(98,100)
    assert (Q(14,10)+Q(42,10)+Q(225,100))/64 < Q(123,1000)
    assert 120*Q(94,10)/64**4 < Q(1,1000)
    assert -1+Q(123,1000)+Q(1,1000)<-Q(7,8)
    e87 = exp_lower(Q(7,8),4)
    assert e87 > Q(26,11)
    # Additional L=64 margins for the log-linear fractional interpolation.
    assert exp_lower(Q(11,100)*64,24)>1000
    assert Q(1000,12)>80
    assert Q(4,80)==Q(5,100)
    assert Q(99,100)*64-Q(5,100)>Q(98,100)*64
    assert 20*64**3 < Q(5,1000)*2**64
    assert Q(2**64,4*64)>100*64
    all_cases=transfers=0
    for d in (64,65,80,100,128,169,170,171,200,256,512):
        m=m_cert(d)
        assert m_cert(d+1)>=m
        Tmin=2*((d+2)//2)
        for T in (Tmin,Tmin+2,2*Tmin):
            t=T-1
            B,p=row(t,d,m+1)
            pp=[comb(b+d,d+1) for b in B]
            for j in range(5,m,2):
                w=peak(p,j)
                wp=peak(pp,j)
                ratio=Q((B[j]+d)**(j+1),(B[j+1]+d)**j*(d+1))
                assert wp==w*ratio
                q=qmax(p,j)
                qp=qmax(pp,j)
                assert (j+1)*q<Q(1,16) and (j+1)*qp<Q(1,16)
                if w < Q(16,11):
                    # exact reciprocal Taylor certificate of exp(-7/8)<11/26
                    assert ratio*e87<1
                    assert Q(26,16)*wp<1
                    assert (1+10*(j+1)*qp)*wp<1
                    transfers+=1
                all_cases+=1
    assert transfers>0
    print(f'PASS: 14 exact scalar margins, {all_cases} exact peak recurrences, {transfers} strict transfers')
