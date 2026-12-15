#!/usr/bin/env python3
"""Exact arithmetic diagnostics for the equal-row separated-cone theorem."""
from fractions import Fraction as F
from math import factorial as fac

def alpha(m, x, k):
    return F(fac(k) * fac(m*k+x-1), fac((m+1)*k+x-1))

def coeffs(m, x, rmax):
    """Coefficients of 1/A(-z)."""
    a = [alpha(m, x, k) for k in range(rmax+1)]
    b = [F(1)]
    for r in range(1, rmax+1):
        b.append(sum((-1)**(k-1)*a[k]*b[r-k] for k in range(1,r+1)))
    return b

def cut_sum(m, x, r):
    """Enumerate all original cut sets, directly using factorial factors."""
    n = r*(m+x)
    total = 0
    for mask in range(1 << (r-1)):
        cuts = [0]+[j for j in range(1,r) if mask & (1 << (j-1))]+[r]
        denom = 1
        numer = fac(n)
        for a,b in zip(cuts,cuts[1:]):
            k=b-a
            w=m*k+x
            denom *= fac(w+k-1)*fac(x-1)**(k-1)
            numer *= (-1)**(k-1)*fac(k)*fac(w-1)*fac(x-1)**(k-1)
        q, rem = divmod(numer,denom)
        assert rem==0
        total+=q
    return total

def a_minus_radius_bounds(m, K=1024, P=10**9):
    """Rigorous Darboux interval for A_(m,1)(-R), no floating point."""
    n=(m+1)*K
    den=K*(m*K)**m
    S=0
    for j in range(1,n):
        a=j*(n-j)**m
        S+=P*((m+2)*a*den+a*a)//((m+1)*(den+a)**2)
    # The summand rises to its peak at u=1, then falls to zero.
    # Integral differs from the internal-point sum / K by at most 1/K.
    # Rounding contributes less than n/(K*P).
    return 1-F(S+n,K*P)-F(1,K), 1-F(S,K*P)+F(1,K)

def main():
    count=0
    for m in range(1,9):
        for x in range(1,m+2):
            b=coeffs(m,x,8)
            for r in range(1,9):
                assert b[r]*fac(r*(m+x))==cut_sum(m,x,r)
                count+=1
    print('Exact direct-cut / reciprocal coefficient identities:',count)
    lo5,hi5=a_minus_radius_bounds(5)
    lo6,hi6=a_minus_radius_bounds(6)
    assert lo5>0 and hi6<0
    print('A_(5,1)(-R) in',lo5,hi5)
    print('A_(6,1)(-R) in',lo6,hi6)
    assert coeffs(1,1,13)[13]*fac(26)==-1904325046041600
    print('A99 finite obstruction reproduced; analytic theorem covers unbounded r.')
    for m in range(3,8):
        x=m
        assert coeffs(m,x,3)[3]<0
    print('Equal-overlap dense three-row checks passed.')

if __name__=='__main__':
    main()
