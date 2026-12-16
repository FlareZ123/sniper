#!/usr/bin/env python3
# Exact integer negative-binomial checks for the two-magnitude theorem.
from math import isqrt
from fractions import Fraction

def cdf(m,jmax):
    den=1<<(2*m+jmax)
    a=1<<(m+jmax)
    cumulative=0;vals=[]
    for l in range(m+jmax+1):
        cumulative+=a;vals.append(cumulative)
        if l<m+jmax:
            a,r=divmod(a*(m+l),2*(l+1));assert r==0
    def F(j):
        if j< -m:return 0
        assert j<=jmax
        return vals[j+m]
    return den,F

def shift_check(m):
    D,F=cdf(m,2*m+1)
    for h in range(2*m+1):
        N=F(h)+F(-h-1);P=2*D-N
        assert 4*min(N,P)>=3*D,(m,h,'open')
        N=F(h-1)+F(-h-1);P=2*D-F(h)-F(-h);T=2*D-N-P
        if m>=2:assert 4*(3*min(N,P)+T)>=9*D,(m,h,'closed')
        else:assert 3*min(N,P)+T>=2*D

def jitter_check(m):
    J=isqrt(46*m)
    if J*J<46*m:J+=1
    D,F=cdf(m,J+1)
    md=0;worst=0
    for j in range(-J,J+1):
        C=2*D+F(j-1)+F(j)-F(-j-1)-F(-j)
        delta=max(abs(4*F(j)-C),abs(4*F(j-1)-C))
        if delta>md:md=delta;worst=j
    return 6*md<=D,Fraction(md,4*D),worst

def discrete_check(m):
    J=2*m+1;D,F=cdf(m,J)
    pmax=max(F(j)-F(j-1) for j in range(-m,J+1))
    diff=max(abs(F(j)+F(-j-1)-D) for j in range(-2*m,2*m+1))
    assert 24*diff<=2*(D-pmax),(m,'discrete central')
    assert 24*D <= (4*m+2)*(D-pmax),(m,'discrete tail')

if __name__=='__main__':
    for m in range(1,392):shift_check(m)
    print('one-group shift check 1..391 PASS',flush=True)
    D,F=cdf(1,3)
    for h in range(1,3):
        N=F(h-1)+F(-h-1);P=2*D-F(h)-F(-h);T=2*D-N-P
        assert 4*(3*min(N,P)+T)>=9*D,(h,'m1')
    for m in range(14,46):discrete_check(m)
    print('discrete symmetrization 14..45 PASS',flush=True)
    for m in range(46,3528):
        ok,d,j=jitter_check(m)
        assert ok,(m,d,j)
    print('continuous symmetrization 46..3527 PASS',flush=True)
