#!/usr/bin/env python3
"""Short, exact, bounded-tail certificate for the A2 rank-two witness.
Only 46 coefficients are evaluated; all other coefficients are bounded
symbolically using termwise binomial ratios.  See the mathematical proof.
"""
from fractions import Fraction
from math import comb

A,B,C=3,561,600
D=A+B
P,Q=-481,318096

def ch(n,k):
    return comb(n,k) if 0<=k<=n else 0

def coeff(j):
    # u,v are the deficits of B,C from j. For eps=0 their sum is k;
    # for eps=1 it is k+1, and u,v>=1.
    return sum(ch(A,k)*ch(B,j-i-e)*ch(C,j-k+i)
               for e in (0,1)
               for k in range(e,min(A,j-e)+1)
               for i in range(k-e+1))

def partial(h, m, s):
    n=sum(h[k]*(1 if s==0 else k if s==1 else k*(k-1))
          *P**(k-s)*Q**(m-k) for k in range(s,m+1))
    return Fraction(n,h[0]*Q**(m-s))

def main():
    h=[coeff(D-k) for k in range(46)]
    # For reverse index k>=40, j<=524. The unsigned jet term ratio,
    # when nonzero, is bounded by the following uniform constant.
    beta=Fraction(-P,Q)*Fraction(524**2,(B-524+1)*(C-524+1))*Fraction(41,39)
    assert beta < Fraction(1,4)
    # Both partial sums bracket the exact finite series for each jet.
    lower=[min(partial(h,44,s),partial(h,45,s)) for s in range(3)]
    upper=[max(partial(h,44,s),partial(h,45,s)) for s in range(3)]
    assert lower[0]>Fraction(3,10**12)
    assert 0<lower[1] and upper[1]<Fraction(14,10**7)
    assert lower[2]>1
    assert Fraction(3,10**12)>Fraction(14,10**7)**2
    print('degree',D,'hD',h[0])
    print('ratio bound',beta,'< 1/4')
    print('J0 > 3/10^12, 0 < J1 < 14/10^7, J2 > 1')
    print('J0*J2-J1^2 > 0, exact inequalities PASS')

if __name__=='__main__':main()
