#!/usr/bin/env python3
"""Exact scalar certificate for least-prime-5 structural bounds."""
from fractions import Fraction as R
from math import isqrt
from nearhalf11_structural import F,Q,maxa,minm,maxm,spf
def poly(a,H,z,beta):
    return a*(beta-z)**2+H*z*(beta-z)-1-R(8,5)*z/H
def tail(a,H,z,beta):
    assert a<H and poly(a,H,0,beta)>0 and poly(a,H,z,beta)>0
def main():
    for M in (25,35):assert 16*minm(M)**2>=25*M
    assert R(7,16)*49-R(5,2)*7-3>0
    assert R(2)**2<5*(R(11,10)-R(1,5))**2
    assert (1+R(11,10)/R(5,4))**2<5*R(17,20)**2
    D=R(31,130);E=R(17,20)
    assert 1-D-E+D*E/2-R(1,169)>0
    cc=0;mg=None
    for h in range(25,169):
        if spf(h)<5 or spf(h)==h:continue
        for l in range(5,h):
            if h%l or spf(l)!=l:continue
            b=isqrt(4*l-5)+1;w=2*(b//2);d=isqrt(4*h-5)-1+w
            assert d<h-1
            def D(m):return 4*h+(m-d)**2+2*h*(m-d)-m*m-2*m-4
            m=isqrt(10*h-2);assert m>=d
            while D(m)<=0:
                for q in range(5,(2*F(m)-2)//h+1):
                    if spf(q)<5 or F(m-1)>=h*q:continue
                    a=maxa(h*q,h,m);g=h*Q(m-a-w,h)-F(m)
                    assert g>=0,(h,l,q,m,a,g)
                    cc+=1;mg=g if mg is None else min(mg,g)
                m+=1;assert m<1000
    print('composite lift exact',cc,'rows; min gap',mg)
    assert 2*7-10-R(8,7)-R(2,49)>0
    rows=exceptions=checks=0;gap0=None
    for h in range(5,49):
        if spf(h)!=h:continue
        b=isqrt(4*h-5)+1;m0=isqrt(10*h-2)
        for a in range(b-1):
            for L in range(b,h+1):
                rows+=1
                t=next(j for j in range(1,L//2+1) if j*(L-j)+F(a)>=h)
                d=a+2*t;assert d<=b<=h-1 and m0>=d
                if h==5 and a==2 and L==5:
                    assert d==4 and t==1
                    for m in range(7,17):
                        g=h*(Q(m-d,L)+int((m-d)%10==0))-F(m)
                        assert g>=0
                        assert h*Q(m+10-d,L)-F(m+10)==h*Q(m-d,L)-F(m)
                    continue
                def D(m):return 4*h*L+h*(m-d)**2+2*h*L*(m-d)-L*(m*m+2*m+4)
                if D(m0)>0:continue
                exceptions+=1;m=m0
                while D(m)<=0:
                    gap=h*Q(m-d,L)-F(m);assert gap>=0,(h,a,L,m,d,gap)
                    checks+=1;gap0=gap if gap0 is None else min(gap0,gap);m+=1
                    assert m<1000
    print('prime extraction',rows,'rows;',exceptions,'continuous exceptions;',checks,'exact Q checks; min gap',gap0)
    m=7
    while 4*5*3+5*(m-4)**2+2*5*3*(m-4)-3*(m*m+2*m+4)<=0:
        assert 5*Q(m-4,3)>=F(m);m+=1
    beta=R(4,5);zmax=R(9,20);assert zmax*zmax>R(1,5)
    tail(R(5,3),R(7),zmax,beta)
    tail(R(29,10),R(53,10),zmax,beta)
    tail(R(5,3),R(591,100),zmax,beta)
    assert R(31,10)>=R(29,10) and R(37,4)>R(29,10)**2
    bchecks=0;mg=None
    for h,root in [(5,25),(7,12),(11,6),(13,4),(17,3),(19,3),(23,3),(25,3)]:
        l=spf(h);L=h//l*isqrt(4*l-5);H=R(isqrt(h*10000),100)
        tail(R(h,L),H,R(1,root),beta)
        for q in range(5,root*root):
            if spf(q)<5:continue
            M=h*q
            for m in range(minm(M),maxm(M)+1):
                a=maxa(M,h,m);g=h*Q(m-a-m//5,L)-F(m);assert g>=0,(h,q,m,a,g)
                bchecks+=1;mg=g if mg is None else min(mg,g)
    print('one-fifth',bchecks,'finite rows; min gap',mg)
    for h,a,e,m0 in [(5,2,3,40),(7,3,5,60)]:
        assert h*(R(3,4)*m0-a-e)**2-(m0+1)**2-4>0
        assert R(3*h,2)*(R(3,4)*m0-a-e)-2*(m0+1)>0
    beta=R(3,4)
    tail(R(25,8),R(7),zmax,beta)
    tail(R(4),R(7),zmax,beta)
    tail(R(11,6),R(11),zmax,beta)
    tail(R(37,11),R(608,100),zmax,beta)
    assert R(41,12)>=R(37,11) and R(43,12)>=R(37,11) and R(47,4)>R(37,11)**2
    qc=0;mg=None
    for h,root in [(11,26),(13,6),(17,4),(19,4),(23,4),(29,3),(31,3),(25,3),(35,3)]:
        L=h//5+3 if h%5==0 else isqrt(4*h-5);H=R(isqrt(h*10000),100)
        tail(R(h,L),H,R(1,root),beta)
        for q in range(5,root*root):
            if spf(q)<5:continue
            M=h*q
            for m in range(max(60,minm(M)),maxm(M)+1):
                a=maxa(M,h,m);g=h*Q(m-a-m//4,L)-F(m);assert g>=0,(h,q,m,a,g)
                qc+=1;mg=g if mg is None else min(mg,g)
    sc=r5=r7=0;smg=None
    for h in range(5,361):
        l=spf(h)
        if l<5:continue
        for q in range(5,361):
            if spf(q)<5:continue
            M=h*q
            if M>=2*F(59)-1:continue
            L=h//l*isqrt(4*l-5)
            for m in range(minm(M),min(maxm(M),59)+1):
                a=maxa(M,h,m);c=m-a-m//4;z=Q(c,L)
                if h%5==0 and m>=40:
                    if h==5:z=max(z,Q(c-3,1)+3)
                    else:z=max(z,Q(c,h//5+3))
                g=h*z-F(m)
                if g<0 and h==5 and a==2:
                    g=min(h*Q(c+1,L),h*Q(c,2))-F(m);r5+=1
                if g<0:
                    assert h==7 and a==3 and m==56
                    assert h*Q(c+1,L)>=F(m) and 3+4<=m//5
                    g=h*(Q(c-1,1)+1)-F(m);r7+=1
                assert g>=0,(h,q,m,a,g)
                sc+=1;smg=g if smg is None else min(smg,g)
    print('quarter',qc,'large-m finite rows; min gap',mg,';',sc,'small-m rows; repairs',r5,r7,'min gap',smg)
    print('PASS')
if __name__=='__main__':main()
