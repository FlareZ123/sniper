#!/usr/bin/env python3
"""Exact replay of the two-sided zero-run kernel square identity and quotients."""
from fractions import Fraction as F
from math import comb, factorial
from functools import lru_cache
from EndpointLengths129 import add, mul, sc


def kraw(l,r,a,b,j):
    return sum(comb(l,k)*comb(r,j-k)*b**k*(-a)**(j-k)
               for k in range(max(0,j-r),min(l,j)+1))


def square_left(l,r,j,a,b):
    # M=(b*u+a*w-u*w); expand M^j directly, then multiply by L^(-j-1).
    N=l+r
    if N<j:return F(0)
    out=F(0)
    for c in range(min(l,r,j)+1):
        for p in range(j-c+1):
            q=j-c-p
            L=l-p-c; R=r-q-c
            if min(L,R)<0:continue
            v=F(factorial(j),factorial(p)*factorial(q)*factorial(c))*b**p*a**q*(-1)**c
            v*=comb(j+L+R,j)*comb(L+R,L)*a**L*b**R
            out+=v
    return out


def square_right(l,r,j,a,b):
    N=l+r
    if N<j:return F(0)
    return F(comb(N,l),comb(N,j))*a**l*b**r*kraw(l,r,a,b,j)**2/(a*b)**j


@lru_cache(None)
def rising(start,k,sign=1):
    p=[1]
    for j in range(k):p=mul(p,[start+j,sign])
    return p


def kernel_coeff(k,a,b,L,R):
    # L!R! times [u^L w^R] F_k, direct signed expansion.
    p=[0]*(L+R+1)
    for l in range(L+1):
        for r in range(R+1):
            term=mul(rising(k,l+r,-1),mul(rising(0,L-l),rising(0,R-r)))
            p=add(p,sc(term,comb(L,l)*comb(R,r)*a**l*b**r))
    return p


def quotient(d,i,L,R):
    n=d+i+L+R+1;res=[0]*(L+R+1)
    for l in range(L+1):
        for r in range(R+1):
            term=mul(rising(i+1,l+r,-1),mul(rising(0,L-l),rising(0,R-r)))
            c=factorial(n)//(factorial(d+i+l+r+1)*factorial(L-l)*factorial(R-r))
            res=add(res,sc(term,c))
    return res


def main():
    squares=0; kernels=0; quotients=0
    for a in map(F,['1/2','1/3','1/7','3/5']):
        b=1-a
        for l in range(10):
            for r in range(10):
                for j in range(l+r+1):
                    assert square_left(l,r,j,a,b)==square_right(l,r,j,a,b)>=0
                    squares+=1
    points=[(F(1,2),F(1,2)),(F(1,10),F(9,10)),(F(1,4),F(1,4)),(F(0),F(2,3)),(F(1),F(0)),(F(0),F(0))]
    for k in (1,2,3,5,10):
        for a,b in points:
            for L in range(8):
                for R in range(8):
                    assert min(kernel_coeff(k,a,b,L,R))>=0
                    kernels+=1
    for d in (1,2,3,5,17):
        for i in range(5):
            for L in range(12):
                for R in range(12):
                    assert min(quotient(d,i,L,R))>0
                    quotients+=1
    print(f'PASS: {squares} exact Krawtchouk-square identities, {kernels} kernel coefficients (including boundary points), {quotients} strictly positive generalized quotients')

if __name__=='__main__':main()
