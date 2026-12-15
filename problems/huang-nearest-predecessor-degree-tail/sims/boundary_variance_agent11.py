#!/usr/bin/env python3
"""Exact coefficient evaluator for all-K directionless boundary variance.

Returns coefficients of 1, log(2), log(3), using Fraction arithmetic.
Analytic formulas: im-results/boundary-variance-finite-sums-agent11.md.
No quadrature or numerical inference of logarithm coefficients.
"""
from fractions import Fraction as F
from math import comb, factorial as fac, log
from itertools import product
from functools import lru_cache

Z=(F(0),F(0),F(0))
def scalar(q): return (F(q),F(0),F(0))
def add(x,y): return tuple(a+b for a,b in zip(x,y))
def scale(x,q): return tuple(F(q)*a for a in x)
def lograt(q):
    q=F(q)
    assert q>0
    out=[]
    n,d=q.numerator,q.denominator
    for p in (2,3):
        e=0
        while n%p==0:n//=p;e+=1
        while d%p==0:d//=p;e-=1
        out.append(F(e))
    assert n==d==1,("unexpected prime in log alphabet",q,n,d)
    return (F(0),*out)

def power_primitive(q,lo,hi):
    lo,hi=F(lo),F(hi)
    if q==-1:return lograt(hi/lo)
    return scalar((hi**(q+1)-lo**(q+1))/F(q+1))

@lru_cache(None)
def mono_linear(i,a,b,q,lo,hi):
    """Integral x**i*(a+b*x)**q dx on [lo,hi]."""
    a,b,lo,hi=map(F,(a,b,lo,hi))
    if lo==hi:return Z
    if b==0:
        return scalar(a**q*(hi**(i+1)-lo**(i+1))/F(i+1))
    u,v=a+b*lo,a+b*hi
    assert u>0 and v>0
    ans=Z
    for j in range(i+1):
        coef=F(comb(i,j))*(-a)**(i-j)/b**(i+1)
        if coef:
            ans=add(ans,scale(power_primitive(q+j,u,v),coef))
    return ans

# Two-variable polynomial represented as (alpha exponent,beta exponent)->coeff.
def mul(p,q):
    r={}
    for (i,j),v in p.items():
        for (k,l),w in q.items():
            key=(i+k,j+l)
            r[key]=r.get(key,F(0))+v*w
    return {k:v for k,v in r.items() if v}
ONE={(0,0):F(1)}
def ppow(p,n):
    r=ONE
    while n:
        if n&1:r=mul(r,p)
        n//=2
        if n:p=mul(p,p)
    return r
def lin(a,b,c):
    return {k:F(v) for k,v in [((0,0),a),((1,0),b),((0,1),c)] if v}
W=lin(0,2,1); WM=lin(-1,2,1); MW=lin(1,-2,-1)
B=lin(0,0,1); BM=lin(-1,0,1); MB=lin(1,0,-1)

# lo,hi, lower beta affine, upper beta affine or None; f=a+b*alpha+c*beta
H=F(1,2)
DOM={
    "A1":((0,2,2),[(0,H,(1,-2),None),(H,1,(0,0),None)]),
    "A2":((1,0,1),[(0,H,(0,0),(1,-2))]),
    "C1":((0,2,2),[(0,1,(1,0),None)]),
    "C2":((1,2,1),[(0,H,(1,-2),(1,0)),(H,1,(0,0),(1,0))]),
    "C3":((2,0,0),[(0,H,(0,0),(1,-2))]),
}

@lru_cache(None)
def poly_mono_region(i,j,p,domain):
    """Integral alpha**i beta**j / f**p over named polygon."""
    (a,b,c),pieces=DOM[domain]
    a,b,c=map(F,(a,b,c))
    ans=Z
    for lo,hi,lower,upper in pieces:
        lo,hi=F(lo),F(hi)
        if c==0:
            assert upper is not None
            # integrate beta first, polynomial powers at the two boundaries.
            for sign,(d,e) in ((1,upper),(-1,lower)):
                for h in range(j+2):
                    coeff=F(sign*comb(j+1,h),j+1)*F(d)**(j+1-h)*F(e)**h
                    if coeff:
                        ans=add(ans,scale(mono_linear(i+h,a,b,-p,lo,hi),coeff))
            continue
        # z=f. Since j<=m=p-2, every beta primitive power is negative.
        assert j<=p-2
        for h in range(j+1):
            q=h-p+1
            base=F(comb(j,h),q)/c**(j+1)
            for k in range(j-h+1):
                coeff=base*comb(j-h,k)*(-a)**(j-h-k)*(-b)**k
                if not coeff:continue
                for sign,bound in ((1,upper),(-1,lower)):
                    if bound is None:continue
                    d,e=map(F,bound)
                    ans=add(ans,scale(mono_linear(i+k,a+c*d,b+c*e,q,lo,hi),sign*coeff))
    return ans

def integrate(poly,m,domain):
    ans=Z
    assert all(i+j<=m for i,j in poly)
    for (i,j),v in poly.items():
        ans=add(ans,scale(poly_mono_region(i,j,m+2,domain),v*fac(m+1)))
    return ans

def compositions_up_to(k,dim):
    if k<0:return
    if dim==1:
        for i in range(k+1):yield (i,)
    else:
        for i in range(k+1):
            for rest in compositions_up_to(k-i,dim-1):yield (i,*rest)

def terms(K):
    R=F(K*(K+1)*(K+2),24)
    JAA=F(K*(K+1)*(5*K+1),6)
    JCC=JAA/2
    JAC=Z
    for i,j,k in compositions_up_to(K-1,3):
        m=i+j+k
        JAC=add(JAC,scalar(F((K-i)*(K-m)*fac(m),fac(k)*fac(i+j+1)*2**(m+1))))
    for i in range(K):
        for j,k in product(range(K-i),repeat=2):
            m=i+j+k
            val=Z
            for h in range(j+1):
                val=add(val,scale(mono_linear(i+k+h,F(1),F(1),-m-1,F(0),F(1)),
                                  (-1)**h*comb(j,h)))
            JAC=add(JAC,scale(val,F((K-i-j)*(K-i-k)*fac(m),fac(i)*fac(j)*fac(k))))
    TA=Z
    for i,j,k in compositions_up_to(K-1,3):
        m=i+j+k
        val=integrate(mul(ppow(WM,j),ppow(B,k)),m,"A1")
        TA=add(TA,scale(val,F(K-i,fac(i)*fac(j)*fac(k))))
    for i in range(K):
        for j,k in product(range(K-i),repeat=2):
            m=i+j+k
            val=integrate(mul(mul(ppow(W,i),ppow(MW,j)),ppow(B,k)),m,"A2")
            TA=add(TA,scale(val,F(K-i-j,fac(i)*fac(j)*fac(k))))
    TC=Z
    for i,j,k,l in compositions_up_to(K-1,4):
        m=i+j+k+l
        val=integrate(mul(ppow(WM,j),ppow(BM,l)),m,"C1")
        TC=add(TC,scale(val,F(K-i-k,fac(i)*fac(j)*fac(k)*fac(l))))
    for i,k in compositions_up_to(K-2,2):
        for j in range(K-i-k):
            for l in range(K-1-i-k):
                m=i+j+k+l
                val=integrate(mul(mul(ppow(WM,j),ppow(B,k)),ppow(MB,l)),m,"C2")
                TC=add(TC,scale(val,F(K-1-i-k-l,fac(i)*fac(j)*fac(k)*fac(l))))
    for i,j,k,l in compositions_up_to(K-2,4):
        m=i+j+k+l
        val=integrate(mul(mul(ppow(W,i),ppow(MW,j)),mul(ppow(B,k),ppow(MB,l))),m,"C3")
        TC=add(TC,scale(val,F(K-1-m,fac(i)*fac(j)*fac(k)*fac(l))))
    return R,JAA,JCC,JAC,TA,TC

def variances(K):
    R,JAA,JCC,JAC,TA,TC=terms(K)
    minus=scale(add(scalar(R+JAA/4),scale(TA,-1)),2)
    plus=scale(add(add(scalar(R+(JAA+JCC)/4),scale(TA,-1)),
                   add(TC,scale(JAC,F(-1,2)))),2)
    return plus,minus

def value(x):return float(x[0])+float(x[1])*log(2)+float(x[2])*log(3)
def fmt(x):return " + ".join(f"({v}){tag}" for v,tag in zip(x,(""," log2"," log3")) if v) or "0"

if __name__=="__main__":
    assert terms(1)==(F(1,4),F(2),F(1),(H,F(1),F(0)),(H,F(0),F(0)),(F(0),F(1,4),F(0)))
    assert variances(1)==((H,-H,F(0)),(H,F(0),F(0)))
    for k in range(1,9):
        plus,minus=variances(k)
        assert value(plus)>0 and value(minus)>0
        print(f"K={k}: total={fmt(plus)} = {value(plus):.10f}; difference={fmt(minus)} = {value(minus):.10f}")
        print(f"  diagonal={fmt(scale(add(plus,minus),F(1,4)))}; off-diagonal={fmt(scale(add(plus,scale(minus,-1)),F(1,4)))}")
    print("PASS: exact rational-log coefficients, K=1 hand formula, K=1..8 positive evaluations")
