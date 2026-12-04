#!/usr/bin/env python3
"""Exact rational diagnostics; all-order theorem is analytic."""
from fractions import Fraction as F
from math import comb, isqrt

def data(m):
    d=[F(comb(m,i),2**m) for i in range(m+1)]
    c=sum(x*x for x in d)
    assert c==F(comb(2*m,m),4**m)
    out={}
    for h in range(1,m+1):
        w=[d[i]*d[i+h] for i in range(m+1-h)]
        s=[d[i]+d[i+h] for i in range(m+1-h)]
        W=sum(w); Q=sum(a/b for a,b in zip(w,s)); k=W/Q
        t=[k/b for b in s]; rho=1-k/(2*c)
        assert W==F(comb(2*m,m-h),4**m)
        assert sum(a*b for a,b in zip(w,t))==W
        if h==1:
            assert k==2*c
        else:
            assert k<2*c
            assert rho>=F(h*(h-1),(m+h)*(m+h-1))
            assert rho>=F(2,(m+1)*(m+2))
        out[h]=(W,k,t,rho,w)
    return d,c,out

def sqrt_upper(x,scale=10000):
    y=x*scale**2
    n=isqrt(y.numerator//y.denominator)+1
    r=F(n,scale)
    assert r*r>x and (r-F(1,scale))**2<=x
    return r

def check12():
    d,c,out=data(6)
    assert c==F(231,1024)
    assert [out[h][1] for h in range(2,7)]==[F(143,344),F(21,64),F(11,52),F(7,64),F(1,32)]
    a,b=F(1,14),F(15,16)
    N=[[F(0) for _ in d] for _ in d]
    for h in range(2,7):
        W,k,t,rho,w=out[h]
        alpha=sum(wi*ti**2 for wi,ti in zip(w,t))
        beta=W*rho**2; gamma=W*rho
        slack=(a+b)*gamma-a*b*alpha-beta
        assert slack>0
        print(f"lag {h}: exact grouped slack {slack}")
        for i,ti in enumerate(t):
            N[i][i+h]=N[i+h][i]=sqrt_upper((ti/c)**2*d[i]*d[i+h])
    assert (a+b)**2/(4*a*b)==F(12769,3360)<4
    v=[100,167,167,162,167,167,100]
    for i,vi in enumerate(v):
        upper=sum(N[i][j]*v[j] for j in range(7))
        assert upper<2*vi
        print(f"row {i}: exact Perron bound {upper} < {2*vi}")
    print("p=12 radius 1/6 certificate: PASS")

if __name__=="__main__":
    count=0
    for m in range(2,65):
        d,c,out=data(m)
        for h in range(2,m+1):
            W,k,t,rho,w=out[h]
            for ti in t:
                assert F(1,2**(m-1)*(m+1)*(m+2))<=rho/ti<=2**(m-1)
            count+=1
    print(f"all-order inequality diagnostic: {count} active (m,h) cases PASS (m<=64)")
    check12()
