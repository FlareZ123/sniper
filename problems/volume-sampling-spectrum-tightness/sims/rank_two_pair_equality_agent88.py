#!/usr/bin/env python3
"""Exact rational checks of A88's rank-two pair-equality criterion.

Square roots in the block construction are only used through their squares.
This verifies every determinant and trace in the witness without rounding.
The continuous necessity proof is mathematical, not a finite search.
"""
from fractions import Fraction as F
from itertools import product

def data(n, t, B1, B2):
    q = (B1 + B2) / n
    d = B1 * B2
    d2 = 2*d / (n*(n-1))
    G = (2*t+2*q)/(t*t+2*t*q+d2)
    c = 1/G
    x = t-c
    b = 2*t*c-t*t
    assert x == (t*t-d2)/(2*(t+q))
    assert b == t*(t*q+d2)/(t+q)
    if x <= 0:
        return G, x, None, None, None, False
    w0 = b/(2*x)
    E = d/((n-1)*x)
    w1 = B1+B2-(n-1)*w0
    v2 = w0*w1-d/(n-1)
    assert w0+x == (c*c+x*x)/(2*x) > 0
    assert E == n*w0-B1-B2 == w0-w1
    assert v2 == w0*w0-(w0+x)*E
    assert (n-1)*v2 == ((n-1)*w0-min(B1,B2))*(max(B1,B2)-(n-1)*w0)
    return G, x, w0, w1, v2, v2 >= 0


def check(n, t, B1, B2):
    G, x, w0, w1, v2, feasible = data(n,t,B1,B2)
    if B1*B2 < 0:
        assert feasible and v2 > 0
    else:
        p,s = sorted((abs(B1),abs(B2)),reverse=True)
        poly = (p-(n-1)*s)*t*t - 2*psign(B1)*p*s*t - 2*p*p*s/(n-1)
        assert feasible == (poly >= 0)
        if B1 > 0 and p/s <= n-1:
            assert not feasible
        if B1 < 0:
            if p/s <= n-3+F(2,n-1):
                assert not feasible
            if p/s >= n-1:
                assert feasible
    if feasible:
        assert (n-1)*w0+w1 == B1+B2
        assert (n-1)*(w0*w1-v2) == B1*B2
        Dfirst=t*t+2*t*w0
        Dlast=(t+w0)*(t+w1)-v2
        assert Dfirst>0 and Dlast>0
        assert (2*t+2*w0)/Dfirst == G
        assert (2*t+w0+w1)/Dlast == G
        return 1
    return 0


def psign(a):
    return 1 if a>0 else -1


def main():
    vals=[F(1,5),F(1,2),F(1),F(2),F(3),F(5),F(10),F(30)]
    ts=[F(1,10),F(1,2),F(1),F(2),F(3),F(5),F(10),F(30),F(100)]
    cases=0; yes=0; counts={}
    for n,t,p,s,(sgn1,sgn2) in product(range(4,17),ts,vals,vals,[(1,1),(-1,-1),(1,-1)]):
        B1,B2=sgn1*p,sgn2*s
        if min(t+B1,t+B2)<=0:
            continue
        z=check(n,t,B1,B2)
        cases+=1; yes+=z
        key=(sgn1,sgn2)
        a,b=counts.get(key,(0,0)); counts[key]=(a+1,b+z)
    print(f'PASS {cases} exact parameter cases, {yes} explicit equality witnesses')
    print('by sign pattern (cases,equality):',counts)

if __name__=='__main__':main()
