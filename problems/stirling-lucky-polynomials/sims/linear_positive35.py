#!/usr/bin/env python3
"""Exact arithmetic certificate for the seven small B of the 47B cutoff."""
from fractions import Fraction
from math import comb, prod

def fall(n,k):
    assert 0 <= k <= n
    return prod(range(n-k+1,n+1))

def cb(n,j):
    return comb(n,j) if n >= j >= 0 else 0

def beta_rows(B):
    """row j = (beta_b(2j))_{0<=b<=B}."""
    v = [1]+[0]*B
    while True:
        for _ in range(2):
            v = [sum(comb(b,k)*2**(k//2)*v[b-k] for k in range(b+1)) for b in range(B+1)]
        yield v

def check(B,h):
    assert h>=18*B
    ends=[]
    for d in range(1,B+1):
        for j,row in enumerate(beta_rows(B),1):
            even = 4*row[B] <= 2**(j+d-1)*fall(h,B-d)
            if d>=3:
                odd = (Fraction(cb(2*j+B-2,B),fall(h,d-1))
                       +Fraction(cb(2*j+B-2,B-1),fall(h,d-2)))<=1
            else:
                odd=False
            assert even or odd, (B,h,d,j)
            # For j>=2B the beta_B(2j)/2^j envelope decreases:
            # expand beta_B(S)=sum_{k=1}^B c_k binom(S,k), c_k>=0.
            if j>=2*B and even:
                ends.append(j)
                break
    return ends

if __name__=='__main__':
    for b in range(5,12):
        print(b,47*b,check(b,47*b))
    # All B>=12: H>=46B, and B^2*16^B<=46^(B-2).
    assert 12**2*16**12<=46**10
    # For B>=12, (B+1)^2/B^2 <= (13/12)^2, and
    # 16*(13/12)^2 <46; multiply to induct.
    assert 16*13**2 <= 46*12**2
    # Rational exponential comparison in analytic estimate.
    from math import factorial
    assert Fraction(14,43) > Fraction(13,40)
    assert sum(Fraction(67,80)**k/factorial(k) for k in range(6))>Fraction(30,13)
    print('PASS: 47B analytic cutoff, small B=5..11')
