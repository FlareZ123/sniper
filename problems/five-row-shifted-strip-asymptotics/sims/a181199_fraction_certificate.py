#!/usr/bin/env python3
"""Dependency-free certificate of the explicit rational matrix identity (12).
Degree bound 85 after clearing the common denominator; 86 exact rational
evaluations certify the identity as a polynomial, not just sequence terms.
See ../im-results/five-row-recurrence-agent24.md for the mathematical reduction.
"""
from fractions import Fraction as F
from math import prod
from functools import lru_cache

def horner(cs,n):
    v=0
    for c in cs: v=v*n+c
    return v

def coeffs(n):
    q=lambda x:horner([137855872,860969696,2047036856,2032587274,-24192441,-1894061166,-1671661480,-524330624,36004789,62751860,13865604,927360],x)
    p3=3*(n+2)**2*(2*n+3)*(2*n+5)**2*(3*n+7)*(3*n+8)*(4*n+9)*(4*n+11)*q(n)*(n+3)**4
    p2=-(n+2)**2*(2*n+3)*horner([717088749346816,14962008250398720,139665528127686656,760770273998231808,2616700630350746208,5556799141672247640,5462710847171622988,-6080171043591548610,-31771892184486994333,-54791308745183340309,-46634308960957698567,-1215620047630796049,48833460779191449763,65692918122110754573,47097079083848116511,19628106098287909191,3499276436019940446,-850259283025327524,-685802053101717288,-180089041888657440,-22603977271411200,-1104708217536000],n)
    p1=-15*(2*n+1)*(5*n+6)*(5*n+7)*(5*n+8)*(5*n+9)*horner([9113927409664,166164038596608,1357324488921088,6541981632511232,20586994844739808,44061606220301336,64302800289940820,61042725728660150,30740208891967721,-3351043407516635,-17410620603191989,-12634296322883951,-4487751704725767,-793918042456325,-54713722756179,42448206362469,50327965592874,21777752002716,4014999151560,257403484800],n)
    p0=25*(2*n-1)**2*(2*n+1)*(4*n-1)*(4*n+1)*(5*n+1)*(5*n+2)*(5*n+3)*(5*n+4)*(5*n+6)*(5*n+7)*(5*n+8)*(5*n+9)*q(n+1)
    return p0,p1,p2,p3

def M(n):
    Q=prod(5*n+j for j in range(1,5))
    P=horner([3152,6528,5193,1969,354,24],n)
    R=horner([176576,405628,375873,179491,46568,6228,336],n)
    d=(3*n+1)*(3*n+2)*(4*n+1)*(4*n+3)*Q
    return [
        [F(-n*n,3*(3*n+1)*(3*n+2)),F(0),F(2*(7*n+2),3*(2*n+1)*(3*n+1)*(3*n+2))],
        [F(-2*n*n*P,3*(2*n+1)*d),F(n**4,5*Q),F(2*R,15*(2*n+1)**2*d)],
        [F(0),F(0),F(1)]]

def b(n):
    return [F(-2*n*n*(12*n*n-2*n-1),3*(2*n-1)*(4*n-1)),
            F(16*n**4,5),F(24*n*n+16*n+1,120*(2*n-1)**2)]

def row_times_matrix(r,A):
    return [sum(r[i]*A[i][j] for i in range(3)) for j in range(3)]

def row(n,j):
    r=b(n+j)
    for k in range(j-1,-1,-1):r=row_times_matrix(r,M(n+k))
    ratio=F(prod(range(5*n+1,5*n+5*j+1)),prod(range(n+1,n+j+1))**5)
    return [ratio*x for x in r]

def count(n):
    # Independent legal row-word DP; source's n=1 auxiliary value.
    if n==1:return 1
    @lru_cache(None)
    def f(x):
        if all(v==n for v in x):return 1
        z=0
        for i,v in enumerate(x):
            if v==n:continue
            if i and x[i-1]<min(n,v+2):continue
            y=list(x);y[i]+=1
            z+=f(tuple(y))
        return z
    return f((0,)*5)

def main():
    for n in range(2,88):
        cs=coeffs(n)
        assert sum(cs)==0
        rows=[row(n,j) for j in range(4)]
        assert all(sum(cs[j]*rows[j][k] for j in range(4))==0 for k in range(3)),n
    initial=[count(n) for n in range(1,5)]
    assert initial==[1,1,16,985]
    assert sum(c*a for c,a in zip(coeffs(1),initial))==0
    print("86 exact evaluations certify the degree <=85 cleared row identity; n=1 also holds.")

if __name__=="__main__":main()
