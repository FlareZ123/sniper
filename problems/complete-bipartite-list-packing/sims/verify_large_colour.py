#!/usr/bin/env python3
"""Exact scalar certificate for the large-colour occupancy theorem."""
from fractions import Fraction as F
from math import comb


def add(a,b):
    n=max(len(a),len(b))
    return [ (a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0) for i in range(n)]


def mul(a,b):
    c=[F(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c


def scale(a,s): return [s*x for x in a]


def bernstein(a,l,h):
    n=len(a)-1
    p=[sum(a[k]*comb(k,j)*l**(k-j)*(h-l)**j for k in range(j,n+1)) for j in range(n+1)]
    return [sum(p[j]*F(comb(i,j),comb(n,j)) for j in range(i+1)) for i in range(n+1)]


def infinite():
    assert 500*99**100 >= 183*100**100
    assert F(8,13)*(1+F(50,99)+F(1,297)) < F(99,100)
    assert 50*F(183,500)*F(2,5)**3 > 1
    global_min=None
    for a,h in [(F(1,2),F(3,5)),(F(3,5),F(4,5)),(F(4,5),F(1))]:
        t=1-a
        slope=1+t+t*t/2
        intercept=1-t*t/2-t**3/3
        for alpha in (a,h):
            c=F(183,500)*(intercept+slope*(1-alpha))
            for w in (0,1):
                g=[2+alpha,F(199,100)] if w==0 else add(mul([1,-1],[2+alpha,F(297,100)]),[0,3])
                f=add([alpha-2,F(99,50)],scale(mul([1,-2,1],g),c))
                minimum=None
                for l,u in [(F(0),F(1,5)),(F(1,5),F(2,5)),(F(2,5),F(3,5)),(F(3,5),F(19,25))]:
                    p=f.copy()
                    if l>=F(3,5): p[0]-=F(1,100)
                    v=min(bernstein(p,l,u))
                    assert v>=0,(a,h,alpha,w,l,u,v)
                    minimum=v if minimum is None else min(minimum,v)
                global_min=minimum if global_min is None else min(global_min,minimum)
                print(a,h,alpha,w,minimum)
    print('infinite certificate minimum',global_min)


def finite():
    count=0; high=0; low=0
    for d in range(12,100):
        D=d-1
        rmin=(d+1)//2 if d>=35 else 3*d//5+1
        for r in range(rmin,d+1):
            dp=d**r; dA=D**(r-3); dZ=D**(r-4)*d
            assert r>=6 and 5*(r//2)>=d
            for M in range(D-r//2+1):
                t=D-M
                for k in range(M+1):
                    count+=1
                    NA=dA*t*t*(D-k)
                    NZ=dZ*t*(2*M*(D-k)+k*t)
                    ah=(2*d*D+r*d-M+k)*NA+(d-M+k)*D*NZ
                    if 10*(r+2*M+k)<11*d:
                        high+=1
                        SH=(r+2*M+k-2*d)*dp*D+ah
                        e3=(d*comb(r-1,2)>=(M-k)*D*D and d*comb(r,3)>=(M-k)*D*D)
                        assert SH>=0 or e3,(d,r,M,k,SH)
                    if 3*NA>=dp: continue
                    low+=1
                    SL=(r+2*M-2*d)*dp*D+ah+3*k*D*NA
                    if r%2: SL-=D*max(0,dp-r*NA)
                    assert SL>=0,(d,r,M,k,SL)
    print('finite parameter cases',count,'high checks',high,'low checks',low)


if __name__=='__main__':
    infinite(); finite(); print('PASS')
