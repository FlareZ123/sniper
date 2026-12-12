#!/usr/bin/env python3
"""Exact scalar certificate for the least-prime-7 sharp cap and quarter budget.
Run without -O. Analytic monotonicity and tail estimates are in the manuscript.
"""
from fractions import Fraction as R
from math import isqrt
from nearhalf11_structural import F,Q,maxa,minm,maxm,spf

def poly(a,H,z,beta):
    return a*(beta-z)**2+H*z*(beta-z)-1-R(8,5)*z/H

def tail(a,H,z,beta):
    assert a<H and poly(a,H,0,beta)>0 and poly(a,H,z,beta)>0

def main():
    assert R(7,16)*49- R(5,2)*7-3>0
    assert R(2,9)*18**2-R(8,3)*18-3>0
    assert R(2,1)**2 < 7*(1-R(1,7))**2
    assert R(7,4)**2<7*R(2,3)**2
    assert 1-R(3,7)-R(2,3)+R(1,7)-R(1,49)>0
    assert 2*7-10-R(8,7)-R(2,49)>0
    rows=exceptions=checks=0;gap0=None
    for h in range(7,49):
        if spf(h)!=h:continue
        b=isqrt(4*h-5)+1;m0=isqrt(14*h-2)
        for a in range(b-1):
            for L in range(b,h+1):
                rows+=1
                t=next(j for j in range(1,L//2+1) if j*(L-j)+F(a)>=h)
                d=a+2*t;assert d<=b<=h-1 and m0>=d
                def D(m):return 4*h*L+h*(m-d)**2+2*h*L*(m-d)-L*(m*m+2*m+4)
                if D(m0)>0:continue
                exceptions+=1;m=m0
                while D(m)<=0:
                    gap=h*Q(m-d,L)-F(m)
                    assert gap>=0,(h,a,L,m,d,gap)
                    checks+=1;gap0=gap if gap0 is None else min(gap0,gap);m+=1
                    assert m<1000
    print('prime extraction',rows,'rows;',exceptions,'continuous exceptions;',checks,'exact Q checks; min gap',gap0)
    beta=R(4,5);zmax=R(5,13)
    assert zmax*zmax>R(1,7)
    tail(R(7,4),R(7),zmax,beta)
    tail(R(23,9),R(19,4),zmax,beta)
    bchecks=0;mg=None
    for h,lim in [(7,400),(11,200),(13,100),(17,49),(19,49)]:
        L=isqrt(4*h-5);H=R(isqrt(h*10000),100)
        tail(R(h,L),H,R(1,isqrt(lim)),beta)
        for q in range(7,lim):
            if spf(q)<7:continue
            M=h*q
            for m in range(minm(M),maxm(M)+1):
                a=maxa(M,h,m);g=h*Q(m-a-m//5,L)-F(m)
                assert g>=0,(h,q,m,a,g)
                bchecks+=1;mg=g if mg is None else min(mg,g)
    print('one-fifth',bchecks,'finite rows; min gap',mg)
    assert 7*(R(3,4)*60-8)**2-(60+1)**2-4>0
    assert R(21,2)*(R(3,4)*60-8)-2*(60+1)>0
    assert 49*R(3,28)>=5
    beta=R(3,4)
    tail(R(4),R(7),zmax,beta)
    tail(R(11,6),R(11),zmax,beta)
    tail(R(29,10),R(53,10),zmax,beta)
    assert R(31,10)>=R(29,10) and R(37,4)>R(29,10)**2
    assert R(29,4)>R(23,9)**2
    qc=0;mg=None
    for h,lim in [(11,676),(13,36),(17,16),(19,16),(23,16)]:
        L=isqrt(4*h-5);H=R(isqrt(h*10000),100)
        tail(R(h,L),H,R(1,isqrt(lim)),beta)
        for q in range(7,lim):
            if spf(q)<7:continue
            M=h*q
            for m in range(minm(M),maxm(M)+1):
                a=maxa(M,h,m);g=h*Q(m-a-m//4,L)-F(m)
                assert g>=0,(h,q,m,a,g)
                qc+=1;mg=g if mg is None else min(mg,g)
    sc=repairs=0;smg=None
    for h in range(7,258):
        l=spf(h)
        if l<7:continue
        for q in range(7,258):
            if spf(q)<7:continue
            M=h*q
            if M>=2*F(59)-1:continue
            L=h//l*isqrt(4*l-5)
            for m in range(minm(M),min(maxm(M),59)+1):
                a=maxa(M,h,m);c=m-a-m//4;g=h*Q(c,L)-F(m)
                if g<0:
                    assert h==7 and a==3 and m==56
                    assert h*Q(c+1,L)>=F(m)
                    assert 3+4<=m//5
                    g=h*(Q(c-1,1)+1)-F(m);repairs+=1
                assert g>=0,(h,q,m,a,g)
                sc+=1;smg=g if smg is None else min(smg,g)
    print('quarter',qc,'prime rows; min gap',mg,';',sc,'small-m rows;',repairs,'repairs; min gap',smg)
    print('PASS')
if __name__=='__main__':main()
