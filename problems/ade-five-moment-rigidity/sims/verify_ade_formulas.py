#!/usr/bin/env python3
"""Independent exact formula and pivot audit; Python 3 standard library only."""
from fractions import Fraction as F
from math import factorial, prod, comb
from functools import lru_cache


def fall(n,k):
    return 0 if n<k else prod(range(n-k+1,n+1))


def a_frame(n,m):
    return [fall(n+1,2*k)//factorial(k) for k in range(m+1)]


def d_frame(n,m):
    return [sum((fall(n,2*j)//factorial(j))*2**j*comb(j,k-j)
                for j in range((k+1)//2,k+1)) for k in range(m+1)]


@lru_cache(None)
def e_frame(n,m):
    a,q=(a_frame(5,m-1),72) if n==6 else (d_frame(6,m-1),126) if n==7 else (e_frame(7,m-1),240)
    return [F(1)]+[F(q*a[k-1],k) for k in range(1,m+1)]


def moments(f,n,m=6):
    a={'A':a_frame,'D':d_frame,'E':e_frame}[f](n,m)
    c=[F(0)]
    for k in range(1,m+1):
        c.append(F(k*a[k]-sum(j*c[j]*a[k-j] for j in range(1,k)),k))
    return (n,*c[1:])


def hd(f,r):
    h=r+1 if f=='A' else 2*r-2 if f=='D' else {6:12,7:18,8:30}[r]
    d=0 if f=='A' else 10*r*h*(h-4)*(h-2) if f=='D' else r*h*{6:1200,7:4800,8:25200}[r]
    return h,d


def closed(f,r):
    h,d=hd(f,r)
    return (r,r*h,r*h*(3-2*h),F(4*r*h*(5*h*h-17*h+15),3),
            -2*r*h*(14*h**3-79*h*h+155*h-105)+d,
            F(16*r*h*(42*h**4-344*h**3+1106*h*h-1644*h+945),5)+(42-F(344*h,25))*d)


def sig(f,r):
    h,d=hd(f,r)
    return (r,r*h,r*h*h,r*h**3,28*r*h**4-d,420*r*h**5+235*r*h**4-43*h*d)


def direct_to_sig(v):
    r,c1,c2,c3,c4,c5=v
    s0,s1=r,c1
    s2=(3*s1-c2)/2
    s3=(3*c3/4+17*s2-15*s1)/5
    s4=158*s3-310*s2+210*s1-c4
    # 25*c5 + 1050*s4 = 8*s5 + 88480*s3 - 131520*s2 + 75600*s1
    s5=(25*c5+1050*s4-88480*s3+131520*s2-75600*s1)/8
    return (s0,s1,s2,s3,s4,s5)


Q=(-5805600,7853720,-3952420,915880,-3475,8)
C=((5280,-5816,2372,-424,1),(-4320,5224,-2252,416,-1),
   (3840,-4808,2148,-408,1),(-3552,4520,-2060,400,-1),(3360,-4312,1988,-392,1))
P=(('A',1),('A',2),('A',3),('A',4),('D',4))
S=(2,1,1,2,8)


def dot(x,y):return sum(a*b for a,b in zip(x,y))


def audit():
    # Each classical kth moment is a polynomial in rank of degree <=2k,
    # so these consecutive 11 samples imply the identities for ALL ranks
    # through degree 10; the larger finite audit is an independent sanity check.
    types=[('A',r) for r in range(1,86)]+[('D',r) for r in range(4,86)]+[('E',r) for r in (6,7,8)]
    for f,r in types:
        v=moments(f,r,5)
        assert v==closed(f,r),(f,r,v,closed(f,r))
        assert direct_to_sig(tuple(map(F,v)))==sig(f,r),(f,r)
        w=sig(f,r)
        assert dot(Q,w)%2400==0
        assert all(dot(row,w)%96==0 for row in C)
    for j,(f,r) in enumerate(P):
        v=sig(f,r);assert dot(Q,v)==0
        assert [dot(row,v)//96 for row in C]==[S[i] if i==j else 0 for i in range(5)]
    L=[('A',2,8),('A',4,2),('A',7,2),('A',9,2),('D',4,5),('E',6,1)]
    R=[('A',1,4),('A',3,7),('A',5,4),('A',8,3),('D',6,1),('D',7,1)]
    V=[tuple(sum(m*moments(f,r)[j] for f,r,m in side) for j in range(7)) for side in (L,R)]
    assert V[0][:6]==V[1][:6] and V[0][0]==82 and V[0][6]-V[1][6]==27340800
    print('formula audit',len(types),'types; witness',V[0],V[1])
    def counts(N,cut):
        p=[0]*(N+1);p[0]=1
        for f,r in types:
            if r>cut or r>N or (f,r) in P:continue
            for n in range(r,N+1):p[n]+=p[n-r]
        return sum(p)
    for N in (81,82,83,84,85):
        a,b=counts(N,N),counts(N,18)
        print('N',N,'residuals',a,'high',a-b)
    assert counts(81,81)==116814504 and counts(81,81)-counts(81,18)==44959850

if __name__=='__main__':audit()
