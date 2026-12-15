#!/usr/bin/env python3
"""Finite diagnostics for the analytic linear orbit window (not proof by sampling)."""
from fractions import Fraction as F
from math import gcd


def rational_gap_bound():
    cases = 0
    for b in range(2, 129):
        for d in range(1, b // 2 + 1):
            if gcd(d, b) != 1 or 6*d < b:
                continue
            points = [0]
            for j in range(2, b):
                points.append(((j-1)*d) % b)
                points.sort()
                g = max((points[(i+1) % j] - points[i]) % b for i in range(j))
                n = b-j
                ell = g-1
                assert ell + min(d, ell) <= n+1, (b,d,j,g)
                if j >= 5:
                    assert 6*ell <= 5*n+1, (b,d,j,g)
                cases += 1
    return cases


def scalar_margins():
    assert F(1)-F(1,256**2)-F(195,512)-F(1,2)>0
    assert F(1)-F(1,256**2)-F(3,64)>F(1,2)
    assert F(1,6)+F(29,3072)+F(1,3*256**2)+F(1,1024)<F(89,500)
    assert F(89,500)<F(18,25)*F(31,125)
    assert F(1,4)-F(1,2*260)>F(31,125)>F(1,5)
    assert F(1,5)-F(1,64)>F(1,6)
    assert F(5,6)*F(65,64)<F(17,20)
    assert F(11,6)*F(65,64)<F(15,8)
    assert F(3,80)*64-F(61,40)>0
    assert (F(21,500)-F(1,100))*64>F(15,8)
    assert F(3,250)>F(1,128)
    assert F(64,30)>F(65,64)+F(1,4)+F(1,4*128)
    assert F(1)-F(12,64)>0
    assert F(1,64)<F(1,5)
    assert F(65,64)<F(6,5)
    assert F(1,6)-F(1,256)>0
    for s in range(4,1001):
        q=64*s; m=q+s; r=s-1
        P=s+F(2*r*(r-1)-1,q)-F(3*r*m,2*q)
        assert P>=-F(s,2)
        assert s*s-9*s+6>=-14
        assert 2*r*(r-1)-F(24,25)*r*s>=0
        assert F(s+24,25)-F(1,q)>0
        assert F(3*r,q)>F(3,2*q*m)
        assert F(2*q+s-2,4*q-2)<F(3,5)
        assert F(m*m-1,q)-(m-1)*(1-F(1,q*q))<F(q,30)
    print('PASS: scalar margin bounds, endpoint s=4..1000')


if __name__ == '__main__':
    n = rational_gap_bound()
    print('PASS: rational translated-gap inequalities,',n,'distinct (b,d,j) cases')
    scalar_margins()
