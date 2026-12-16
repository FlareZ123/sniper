#!/usr/bin/env python3
"""Exact six-residue lower certificate for the five-point Q1 coefficient.

Uses only integer/Fraction arithmetic. The infinite-product tail estimate
is proved in the accompanying manuscript, not inferred numerically.
"""
from fractions import Fraction as Q
from math import comb, isqrt, prod

# h mod 6, two unordered offset pairs, common deficit, lower adjacent binomial index
ROWS = [
    (0, 173, 1111, 787, 1033, 64093894690, 1111),
    (1, 2516, 3524, 2334, 3582, 8120446969320, 3733),
    (2, 423, 4585, 2865, 4399, 18455471988101, 4585),
    (3, 232, 1250, 470, 1244, 102667335006, 1250),
    (4, 141, 705, 395, 687, 10457470721, 705),
    (5, 424, 2352, 1902, 2046, 1281889748140, 2352),
]
P = [p for p in range(5,98) if all(p%d for d in range(2,isqrt(p)+1))]
TAIL = 1-Q(3,4*97**2)
TARGET=Q(197,50)

def prime_factors(n):
    return [p for p in range(2,n+1) if n%p==0 and all(p%d for d in range(2,isqrt(p)+1))]

def bound_pair(a,b):
    diff=abs(a-b)
    par = prod((1-Q(1,p*p) for p in prime_factors(diff) if p>=5),start=Q(1))
    ind=TAIL
    for p in P:
        A=Q(1,p**3); B=Q(1,p**2); mx=1-(1-Q(1,p))*A
        mn=1-(3-Q(1,p))*A+A*B if diff%p==0 else 1-(2-Q(1,p))*A
        ind*=mn/mx
    return par,ind

def main():
    for r,a,b,c,d,D,j in ROWS:
        assert len({a,b,c,d})==4
        assert all((r-x)%2 and (r-x)%3 for x in [a,b,c,d])
        assert comb(a+4,4)+comb(b+4,4)==comb(c+4,4)+comb(d+4,4)==D
        assert comb(j+4,4)<D<comb(j+5,4)
        pa,ia=bound_pair(a,b);pb,ib=bound_pair(c,d)
        assert 2*(pa+pb)>TARGET and 2*(ia+ib)>TARGET
        print(r,D, (2*(pa+pb)*10**6).__floor__(), (2*(ia+ib)*10**6).__floor__())
    print('PASS: all six residue classes; both facet types exceed 197/50.')

if __name__=='__main__':main()
