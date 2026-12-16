#!/usr/bin/env python3
"""Exact scalar certificate for Agent94's sharp cap and quarter budget.
No external packages. Assertions are essential (do not run with -O).
The unbounded real inequalities and finite reduction are in the manuscript.
"""
from fractions import Fraction as R
from math import isqrt

def spf(n):
    for i in range(2, isqrt(n)+1):
        if n%i == 0: return i
    return n

def F(m):
    assert m >= 0
    return 1+(m+1)**2//4

def Q(c, b):
    assert c >= 0 and b >= 1
    t,r=divmod(c,b)
    return 1+(b-r)*(F(t)-1)+r*(F(t+1)-1)

def maxa(M,h,m):
    B=min(h-1,(F(m)-1)//(M//h))
    return isqrt(4*B-1)-1 if B >= 1 else -1

def minm(M):
    m=isqrt(2*M-2)-2
    while 2*F(m)<=M+1: m+=1
    assert 2*F(m)>M+1 and 2*F(m-1)<=M+1
    return m

def maxm(M):
    m=isqrt(4*M-5)
    assert F(m-1)<M and F(m)>=M
    return m

def budget_poly(a,H,z):
    return a*(R(3,4)-z)**2+H*z*(R(3,4)-z)-1-R(3,2)*z/H

def main():
    dense=[]
    for M in range(121,196):
        if spf(M)<11 or spf(M)==M: continue
        m=minm(M)
        assert 9*m*m>=16*M
        dense.append((M,m))
    assert 1-R(83,330)-R(21,40)-R(1,121)>0
    assert R(4,3)*17-20-R(10,17)-R(2,289)>0
    rows=exceptions=checks=0
    gap0=None
    for h in range(11,289):
        if spf(h)!=h: continue
        b=isqrt(4*h-5)+1; a=b-2; m0=isqrt(22*h-2)
        for L in range(b,h+1):
            rows+=1
            t=next(j for j in range(1,L//2+1) if j*(L-j)>=h-1)
            d=a+2*t
            assert d<=h-1 and m0>=d
            def D(m):
                c=m-d
                return 4*h*L+h*c*c+2*h*L*c-L*(m*m+2*m+4)
            if D(m0)>0: continue
            exceptions+=1
            m=m0
            while D(m)<=0:
                c=m-d;gap=h*Q(c,L)-F(m)
                assert gap>=0,(h,L,m,d,gap)
                checks+=1;gap0=gap if gap0 is None else min(gap0,gap)
                m+=1
                assert m<1000
    cases=[(R(11,6),R(11),R(10,33)),(R(23,9),R(19,4),R(10,33)),
           (R(11,6),R(33,10),R(1,26)),(R(13,6),R(18,5),R(1,6)),
           (R(17,7),R(41,10),R(1,4)),(R(19,8),R(43,10),R(1,4))]
    for a,H,z in cases:
        assert a<H and budget_poly(a,H,0)>0 and budget_poly(a,H,z)>0
    bchecks=0;bmargin=None
    for h,lim in [(11,676),(13,36),(17,16),(19,16)]:
        L=isqrt(4*h-5)
        for q in range(11,lim):
            if spf(q)<11:continue
            M=h*q
            for m in range(minm(M),maxm(M)+1):
                a=maxa(M,h,m)
                c=m-a-m//4
                assert a>=0 and c>=0
                gap=h*Q(c,L)-F(m)
                assert gap>=0,(h,q,m,a,c,gap)
                bchecks+=1;bmargin=gap if bmargin is None else min(bmargin,gap)
    print('density',dense)
    print('prime extraction',rows,'rows;',exceptions,'continuous exceptions;',checks,'exact Q checks; min gap',gap0)
    print('quarter budget',len(cases),'tail polynomials;',bchecks,'finite rows; min gap',bmargin)
    print('PASS')

if __name__=='__main__':main()
