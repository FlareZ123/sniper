#!/usr/bin/env python3
"""Exact rational enclosures for first two endpoint coefficients of each fixed
Mittag-Leffler zero at order 2. Analytic formulas in endpoint-quadratic-agent69.md.
"""
from rigorous_ml69 import I,Q,PI,log
from cdh69 import gpsi
from math import factorial
import sys

def derivatives(n,kind):
    assert n>=1 and kind in ('1','2','a')
    # beta=1: t0=(n-1/2)pi, beta=2 or beta=a: t0=n*pi.
    t=PI*(Q(2*n-1,2) if kind=='1' else n)
    beta=1 if kind=='1' else 2
    q=int(kind=='a')
    sig=(-1)**n
    # Scaled kernel Y=t^(beta(a)-1)*E, terms exponent z-1.
    # Derivative in a multiplies by (k+q)*(log t-psi(z)).
    # At t0 Y_t=sig and Y_tt=0 in all three families.
    K=max(40,8*n+20)
    lt=log(t); X=t*t; power=t**(beta-1)
    psi2=gpsi(Q(2))[1]
    psi1_1=PI**2/6
    H=Q(0); H2=Q(0); j=0
    ya=I.of(0); yaa=I.of(0); yat=I.of(0)
    for k in range(K):
        z=2*k+beta; m=k+q
        while j<z-1:
            j+=1;H+=Q(1,j);H2+=Q(1,j*j)
        if m:
            psi=psi2+H-1; tp=psi1_1-H2
            v=power/factorial(z-1)
            if k%2:v=-v
            h=m*(lt-psi)
            ya=ya+v*h
            yaa=yaa+v*(h*h-m*m*tp)
            yat=yat+v*((z-1)*h+m)/t
        power=power*X
    # For k>=K, t>=pi/2>1 and log(t)<=t<=k (asserted).
    # psi(z)<=log z<z<=2k+2; |h|<=(k+1)(k+2k+2)<=5k^2.
    # psi_1(z)<1; |h^2-m^2 psi_1|<=26 k^4 for k>=40.
    # |((z-1)h+m)/t| <= (2k+1)*5k^2+k+1 <= 26k^4.
    # Thus each omitted derivative bounded by common majorant.
    assert t.low()>1 and t.high()<=K
    z=2*K+beta
    ratio=Q(K+1,K)**4*X.high()/(z*(z+1))
    assert ratio<Q(1,2)
    tail=52*K**4*power/factorial(z-1)
    ya=ya+tail.sym(); yaa=yaa+tail.sym(); yat=yat+tail.sym()
    c=ya*sig
    d=(c*yat-yaa/2)*sig
    return c,d

def bracket(x,k=24):
    scale=10**k
    l=x.low()*scale//1; h=-((-x.high()*scale)//1)
    return l,h,scale

if __name__=='__main__':
    for kind in ('2','1','a'):
        for n in range(1,5):
            c,d=derivatives(n,kind)
            print(kind,n,'c',bracket(c,23),'d',bracket(d,23),flush=True)
    c,d=derivatives(1,'2')
    assert c.gt(Q('1.04168581163640775423807')) and c.lt(Q('1.04168581163640775423808'))
    assert d.gt(Q('2.29112210236932992548000')) and d.lt(Q('2.29112210236932992548001'))
    print('PASS derivative enclosures',flush=True)
