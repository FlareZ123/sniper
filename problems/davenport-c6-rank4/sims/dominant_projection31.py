#!/usr/bin/env python3
"""Exact elimination of the nine support-minimal cap-two profiles."""
from math import comb
from fractions import Fraction
from smoothing_projection31 import cap2_profiles

def bbound(m,e):
    if m==0:return 0
    if m==1:return 5 if e==0 else 25
    n=2*m+1;r=(n-2)*e;s=comb(n,3)-r;k=5*s+25*r
    return int(k*max(Fraction(c-m-1,comb(c,3)) for c in range(m+2,n+1)))

def lower(t):
    return 156+(93*t-6*comb(t,2)-25*(t//2)+2)//3

if __name__=='__main__':
    count=0
    for E in range(11,14):
        for _,path in cap2_profiles(E):
            t=path.count((1,1))
            upper=sum(bbound(m,e) for m,e in path)
            lo=lower(t)
            assert upper<lo
            print(E,t,upper,lo,sorted((a,path.count(a)) for a in set(path)))
            count+=1
    assert count==9
    print('All nine cap-two profiles excluded.')
