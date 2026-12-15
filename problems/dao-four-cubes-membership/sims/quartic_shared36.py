#!/usr/bin/env python3
"""Scalar checks for shared coefficient singularities; geometry is analytic."""
from itertools import product
from quartic_resolution36 import choose2, cost, contact_cost, cap18


def main():
    multiples = 0
    for a,b in product(range(5), repeat=2):
        if a+b<2:
            continue
        d=choose2(a)+choose2(b)
        assert cost(a+b,1)<=3*a*b+39*d
        assert cost(a+b,2)-cost(a+b,1)<=33*(a+b)
        multiples+=1
    count=0; minimum=None
    for a,b in product(range(1,5), repeat=2):
        if a+b<3:
            continue
        m=a+b; d=choose2(a)+choose2(b)
        assert cost(m,0)+33*(m-2)+12<=3*a*b+39*d
        assert cost(m,0)+54*m+60<=108*d+108+3*a*b
        for ra,rb in product(range(1,a+1),range(1,b+1)):
            r=ra+rb
            for D in range(d,13):
                U=cost(m,0)-3*a*b+39*(D-d)+33*(m-r)
                E=2*D-r+2
                assert U+12<=39*D
                assert 54*E-U>=60
                for k in range(a*b,17):
                    P8=8*(36*(k-1)+9+54*E-(3*k+U))
                    gap=P8-contact_cost(k)
                    assert gap>=8*51
                    minimum=gap if minimum is None else min(minimum,gap)
                    count+=1
    assert minimum==8*51
    print('Shared:',multiples,'noninitial multiplicity pairs;',count,'root/contact rows; minimum extra BMY',minimum//8)
    cap18()
    assert 27*102*8+4*351+51*8>2976*8
    print('PASS: shared and individual singularities, complete weighted-basepoint-free conditional exclusion')


if __name__=='__main__':
    main()
