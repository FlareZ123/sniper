#!/usr/bin/env python3
"""Tiny exact certificate for the scan-free odd-discrepancy proof."""
from fractions import Fraction as F
from math import prod, factorial, comb, isqrt

def R(m,a):
    return F(5*max(0,m-a),5*(m+a)+4)**2

def B(m,h):
    return (m-1)*prod(R(m,a) for a in range(1,h))/(1-R(m,h)*R(m,h+1))

def prime(p):
    return p>=2 and all(p%d for d in range(2,isqrt(p)+1))

def main():
    vals=[B(7,3),B(15,5)]
    assert vals==[F(118952296875,162378578362),F(4241665512500000,6248374616344113)]
    assert all(v<F(3,4) for v in vals)
    ps=(3,5,7,11,13,17,19,23,29)
    assert all(prime(p) for p in ps)
    assert all(any(m<2*p and 3*(p-1)<=2*m and p<m for p in ps) for m in range(5,51,2))
    assert sum(F(8,3)**j/factorial(j) for j in range(5))>10
    assert sum(F(3)**j/factorial(j) for j in range(6))>18
    # Supplemental reproduction of the former n=32 maximum, not needed by the proof.
    ratios=[]
    for k in range(2,16):
        for t in range(1,k):
            w=[comb(k,j)*t**j*(k-t)**(k-j) for j in range(k+1)]
            den=sum(v for j,v in enumerate(w) if (j-t)%2)
            num=sum(v for j,v in enumerate(w) if (j-t)%2 and abs(j-t)>=5)
            ratios.append(F(num,den))
    assert max(ratios)==F(771191383703679,27368368148803711)
    print("PASS two exact rational comparisons, prime intervals, Taylor comparisons, supplemental n=32 maximum")

if __name__=="__main__":main()
