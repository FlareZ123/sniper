#!/usr/bin/env python3
"""Exact identities and optional mpmath diagnostics for Agent 31's rates.
Run: python check_weighted_oscillation.py [--numerics]
No numerical diagnostic is used as a proof of an asymptotic statement.
"""
from fractions import Fraction as Q
from math import comb
import sys

def weight(k,m):
    a=k-m
    return (m+Q(2*a*(a-1),m+1)+Q(2*a*(m+k),m))/(m+2)

def amplitude_weight(k,m):
    return 1+Q(2*k*k,m*(m+2))+Q(2*k*(k+1),(m+1)*(m+2))-Q(4*k+2,m+2)

def partial_weight(k,m):
    return 1+Q(k*k,m)+Q(2*k*(k+1),m+1)-Q(3*k*k+6*k+2,m+2)

def exact_T(n,k):
    total=Q(0)
    for m in range(max(2,2*k-n),k+1):
        p=Q(comb(k,m)*comb(n-k,k-m),comb(n,k))
        total+=(-1)**m*p*weight(k,m)
    return total

def exact_coefficients(n,c):
    k=n-c
    b=n-2*c
    assert b>=2
    K=0
    W=Q(0)
    for x in range(c+1):
        term=(-1)**x*comb(c,x)*comb(k,c-x)
        K+=term
        W+=term*amplitude_weight(k,b+x)
    return K,W

def exact_checks():
    count=0
    for k in range(2,101):
        for m in range(2,k+1):
            assert weight(k,m)==amplitude_weight(k,m)==partial_weight(k,m)
            count+=1
    print("Exact three-way weight comparisons:",count)
    count=0
    for n in range(4,61):
        for c in range((n-2)//2+1):
            _,W=exact_coefficients(n,c)
            assert (-1)**n*W/comb(n,c)==exact_T(n,n-c)
            count+=1
    print("Exact complementary coefficient comparisons:",count)

def numerics():
    import mpmath as mp
    mp.mp.dps=50
    real=lambda x: mp.mpf(x.numerator)/x.denominator if isinstance(x,Q) else mp.mpf(x)
    print("Real saddle: n,c, exact/predicted (kernel, weighted), c^2/B^3")
    for n,c in [(100,10),(1000,30),(1000,100),(5000,350),(5000,650),(10000,1400)]:
        q=mp.mpf(c)/n
        k=n-c
        Delta=1-8*q+8*q*q
        r=2*q/(1-2*q+mp.sqrt(Delta))
        B=n*r*mp.sqrt(Delta)/(1-r*r)
        beta=n-2*c-c*r/(1-r)
        G=(2*k/beta-1)**2
        scale=mp.exp(k*mp.log1p(r)+c*mp.log1p(-r)-c*mp.log(r))/mp.sqrt(2*mp.pi*B)
        K,W=exact_coefficients(n,c)
        print(n,c,mp.nstr(real(K)/scale,9),mp.nstr(real(W)/(scale*G),9),mp.nstr(c*c/B**3,8))
    print("Airy: n,c,lambda, exact normalized (kernel, weighted/G), Airy limit")
    qstar=(1-1/mp.sqrt(2))/2
    r=mp.sqrt(2)-1
    for n in [500,2000,8000]:
        for lam in [-1,0,1]:
            c=int(mp.nint(n*qstar+lam*n**(mp.mpf(1)/3)))
            k=n-c
            ell=(mp.mpf(c)/n-qstar)*n**(mp.mpf(2)/3)
            beta=n-2*c-c*r/(1-r)
            G=(2*k/beta-1)**2
            scale=mp.exp(k*mp.log1p(r)+c*mp.log1p(-r)-c*mp.log(r))*n**(-mp.mpf(1)/3)
            K,W=exact_coefficients(n,c)
            A=2**(mp.mpf(5)/6)*mp.airyai(-2**(mp.mpf(11)/6)*ell)
            print(n,c,*(mp.nstr(x,9) for x in [ell,real(K)/scale,real(W)/(scale*G),A]))
    print("Sparse: n,k,mu,T, T/(k^2 exp(-mu) I(mu)), T/(n mu^2 exp(-mu))")
    for n,k in [(10000,20),(100000,46),(10000,100),(100000,316),(1000000,1000),(100000,1000),(1000000,3000),(100000,1200)]:
        mu=mp.mpf(k)**2/n
        I=mp.quad(lambda t:(1-t)*(1+3*t)*(mp.expm1(-mu*t)+mu*t)/t,[0,1])
        T=real(exact_T(n,k))
        print(n,k,*(mp.nstr(x,9) for x in [mu,T,T/(k*k*mp.exp(-mu)*I),T/(n*mu**2*mp.exp(-mu))]))

if __name__=="__main__":
    exact_checks()
    if "--numerics" in sys.argv:
        numerics()
