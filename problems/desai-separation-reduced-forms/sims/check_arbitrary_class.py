#!/usr/bin/env python3
"""Exhaustively check the arbitrary-class boundary-sum formula."""
from math import comb, prod, factorial
from fractions import Fraction
from check_fixed_defect import coeffs, gb, falling, permutation_histogram
import sys

def newton_coeffs(vals):
    vals = list(vals)
    out = []
    while vals:
        out.append(vals[0])
        vals = [b-a for a,b in zip(vals, vals[1:])]
    return out

def separation_kernel(n, alpha):
    K = sum(alpha)
    c = coeffs(alpha)
    def A(u):
        return sum(c[B]*gb(u-2,B-2)*gb(n-u,K-B)
                   for B in range(2,K+1))
    aa = newton_coeffs([A(i+2) for i in range(K-1)])
    def U(j):
        return ((1+c[1])*gb(n-1,K-1)
                +sum(x*gb(j-1,d+1) for d,x in enumerate(aa)))
    uu = newton_coeffs([U(-i-1) for i in range(K)])
    def Q(j):
        return sum(Fraction(x*gb(-j-1,d),n+d+1)
                   for d,x in enumerate(uu))
    return U,Q

def probability(n, mu, alpha):
    K = sum(alpha)
    P = prod(factorial(b-1) for b in alpha)
    c = coeffs(mu)
    U,Q = separation_kernel(n,alpha)
    assert all((j+1)*Q(j+1)+(n-j)*Q(j)==U(j) for j in range(1,n))
    return Fraction(P,falling(n,K))*(comb(n,K)-Q(1)+n*sum(
        Fraction(c[L]*(-1)**L,comb(n,L))*Q(L)
        for L in range(1,n+1) if c[L]))

def check(max_n=8):
    count=0
    for n in range(1,max_n+1):
        hist,cs,marks,events=permutation_histogram(n)
        for mu in cs:
            for alpha in marks:
                expected=sum(Fraction(v,cs[mu])*Fraction(events[ty][alpha],cs[ty])
                             for ty,v in hist[mu].items())
                got=probability(n,mu,alpha)
                assert got==expected,(n,mu,alpha,got,expected)
                count+=1
        print(n,count)
    for n in range(2,102,2):
        got=probability(n,(n//2,n//2),(2,))
        expected=Fraction(1,2)+Fraction((-1)**(n//2+1),(n-1)*comb(n,n//2))
        assert got==expected,(n,got,expected)
    print("Nonrational family: 50 exact checks")
    return count

if __name__=="__main__":
    check(int(sys.argv[1]) if len(sys.argv)>1 else 8)
