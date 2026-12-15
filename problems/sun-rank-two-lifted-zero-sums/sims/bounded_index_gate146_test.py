#!/usr/bin/env python3
"""Exact tests for the polynomial-sized bounded-index cutoff."""
from fractions import Fraction
from itertools import product
from math import gcd


def bound():
    binv=737280000000
    Q=16*binv; J=Q*Q; E=481*J*J
    K=12*Q*(240+2*J)+2
    D0=201840100; R=8*K*D0; S=2+J*(2*R+1)**2
    M=max(8*S*J*D0,2*J*binv)
    T=(128*binv)**2; I=T*J**3
    B=J*R; D=6*(S*J+1)*B*B
    Cg=J*(I-1).bit_length()
    C=Cg+2*(S*J+Cg)*R
    P=max(100000,binv,Q,40*J,8*Q**3,8*(E+5)*D0,2*M,
          M*I*D*(C+J+2)+1)
    assert 10**775<P<10**776
    print("Explicit bounded-index cutoff:",len(str(P)),"decimal digits; < 10^776")
    assert Fraction(2,128)<Fraction(1,32)
    assert 5+Fraction(1,7)<Fraction(11,2)
    assert Fraction(7,8)*2>1


def projection_cases():
    # Normalized support projection width D=1. Enumerate A+B=1 on a
    # grid and distinct actual levels satisfying the one-/two-extension
    # separation conditions. Derive and check the maximum mass bound.
    count=0
    for A0 in range(17):
        A=Fraction(A0,16); B=1-A
        levels=[Fraction(i,16) for i in range(-48,49)
                if i==0 or abs(i)>14]
        lows=[x for x in levels if -B<=x<=A and x!=0]
        for x,y in product(lows,repeat=2):
            if x!=y and abs(x-y)>Fraction(7,8):
                raise AssertionError((A,x,y))
        if lows:
            # One possible low level's sign forces opposite width <1/8.
            for x in lows:
                assert B<Fraction(1,8) if x>0 else A<Fraction(1,8)
                opposite=B if x>0 else A
                assert opposite/Fraction(7,8)<Fraction(1,7)
                count+=1
        else:
            assert 2+1+1<Fraction(11,2)
        count+=1
    print("Projection strip cases:",count,"PASS")


def det3(a):
    return sum(a[0][i]*(a[1][(i+1)%3]*a[2][(i+2)%3]
                       -a[1][(i+2)%3]*a[2][(i+1)%3]) for i in range(3))


def minors():
    # A multilinear determinant attains its maximum absolute value
    # over a rectangular coefficient box at a corner.
    count=0
    for S,J,R in product(range(1,6),repeat=3):
        B=J*R
        bounds=((B,B,S*B),(B,B,S*B),(J,J,S*J+1))
        D=6*(S*J+1)*B*B
        for signs in product((-1,1),repeat=9):
            a=[[bounds[i][j]*signs[3*i+j] for j in range(3)] for i in range(3)]
            assert abs(det3(a))<=D
            count+=1
    print("Scaled LP determinant corner cases:",count,"PASS")


if __name__=="__main__":
    bound()
    projection_cases()
    minors()
