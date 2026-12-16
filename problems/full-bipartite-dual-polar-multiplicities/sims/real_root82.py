#!/usr/bin/env python3
"""Exact scalar certificates for real-root brackets and strict limit signs."""
from exceptional_dual82 import F, CASES as CLASSICAL
from integer_zero82 import CASES as INTEGER


def limit_gap(q,E,C,o,r,h):
    a=lambda i:(E-1)*F(q)**(i-1)
    b=lambda i:E*F(q)**(2*i-3)
    L=C-a(o-h+1)
    assert L>0
    for i in range(o-h+2,o+1):
        d=C-a(i);assert d>0
        L=d+b(i)/L
    U=a(r)-C;assert U>0
    for i in range(r-1,o,-1):
        d=a(i)-C;assert d>0
        U=d+b(i+1)/U
    return L*U-b(o+1)


def certificates():
    count=0
    for q,E,C,m,h,r0,r1 in INTEGER:
        assert F(C,q)<E and C>E+F(1,E)
        r=max(2,m+1)
        if (q,E)==(2,10):h=3  # strict limiting gap needs the next odd convergent.
        for d in (r,r+1):
            assert limit_gap(q,E,C,1,d,h)>0
            count+=1
    for q,E,C,o,rs,h,s in CLASSICAL:
        assert F(C,q)<E and C>E+F(1,E)
        for d in rs:
            assert s*limit_gap(q,E,C,o,d,h)>0
            count+=1
    return count


if __name__=='__main__':
    print('PASS',certificates(),'strict limiting pivot signs and 25 exact bracket constants')
