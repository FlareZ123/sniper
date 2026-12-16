#!/usr/bin/env python3
"""Exact diagnostic for the polar-space rank sum and all-rank carry formula."""
from math import prod
def gauss(n,k):
    return prod(2**(n-i)-1 for i in range(k))//prod(2**(k-i)-1 for i in range(k))
def v2(x):
    assert x>0
    return (x&-x).bit_length()-1
def predicted(r,d):
    if d>=2*r-1:
        return r*(r-1)
    m=d//2
    if d%2:
        return r*d-(m+1)**2
    return r*d-m*(m+1)+(3*m+1 if r==d else min(m,r-m))
def exact(r,d):
    X=2**d
    return sum(gauss(r,t)*prod(X-2**i for i in range(t))*
               2**((r-t)*d+t*(t-1)//2) for t in range(min(r,d)+1))
if __name__=="__main__":
    for r in range(1,51):
        for d in range(1,101):
            assert v2(exact(r,d))==predicted(r,d),(r,d)
    print("5000 exact rank-sum comparisons PASS")
    for r in range(3,8):
        d=r*(r-1)+1
        print("r",r,"d",d,"valuation",(2*r+2)*d+predicted(r,d),
              "target log2 order",4*r+2,"padded order exponent",r*(r-1)+2*r+3)
