#!/usr/bin/env python3
"""Scalar diagnostics for exponential-tilt-tensor-limit-agent7.md.
Requires Python 3 and mpmath. Exact Fraction checks for the beta moments;
50-digit numerical checks of asymptotic formulas are diagnostics, not proofs.
"""
from fractions import Fraction as F
import mpmath as mp


def moments(p, q):
    n = p + q - 1
    # Beta(0,q) and Beta(p,0) use the same moment formulas.
    def moment(a, b, j):
        ans = F(1)
        for k in range(j):
            ans *= F(a+k, a+b+k)
        return ans
    P = p + q
    mean = moment(p,q,1)
    second = moment(p,q,2)
    surface_mean = p*moment(p-1,q,1) + q*moment(p,q-1,1)
    surface_second = p*moment(p-1,q,2) + q*moment(p,q-1,2)
    assert surface_mean == P*mean
    assert surface_second-P*second == F(2*p*q,n*(n+1)*(n+2))
    assert q*(moment(p,q-1,1)-mean) == F(p*q,n*(n+1))


def beta_mgf(a,b,s):
    if a==0: return mp.mpf(1)
    if b==0: return mp.exp(s)
    return mp.hyp1f1(a,a+b,s)


def simplex_diagnostic(p,q):
    n=p+q-1; a=mp.mpf(1); d=mp.mpf('0.00001'); b=a+d
    P=p*a+q*b
    def R(s):
        return (p*a*beta_mgf(p-1,q,s)+q*b*beta_mgf(p,q-1,s))/beta_mgf(p,q,s)
    s=mp.findroot(lambda x:mp.diff(R,x),(-d*(n+2), mp.mpf(0)))
    assert abs(s/d+(n+2)/2)<mp.mpf('0.001')
    expected=mp.mpf(p*q*(n+2))/(4*n*(n+1))
    assert abs((P-R(s))/d**2-expected)<mp.mpf('0.001')
    return s/d,(P-R(s))/d**2


def frustum_diagnostic(n,a,S):
    m=n-1; S=mp.mpf(S); a=mp.mpf(a); Q=mp.sqrt(m*S)
    # Remove the common exp(s) to avoid large exponential magnitudes.
    def I(k,s): return mp.quad(lambda t:t**k*mp.exp(s*(t-1)),[a,1])
    def R(s): return (m*S*I(m-1,s)+1+a**m*mp.exp(s*(a-1)))/I(m,s)
    s=mp.findroot(lambda x:mp.diff(R,x),(Q*.9,Q*1.1))
    # Diagnostic tolerances, not rigorous interval certificates.
    assert abs(s-Q-(2-m))<mp.mpf('0.1')
    assert abs(R(s)-Q**2-2*Q-2)<mp.mpf('0.1')
    return s-Q,R(s)-Q**2-2*Q


if __name__=='__main__':
    mp.mp.dps=50
    for p in range(1,21):
        for q in range(1,21): moments(p,q)
    print('PASS 400 exact beta moment triples')
    for p,q in [(1,2),(2,2),(3,4),(1,8),(5,5)]:
        s,g=simplex_diagnostic(p,q)
        print('simplex',p,q,'s/delta',mp.nstr(s,12),'gap/delta^2',mp.nstr(g,12))
    for n in (2,3,5):
        for a in ('0','0.2','0.7'):
            s,g=frustum_diagnostic(n,a,100000)
            print('frustum',n,a,'s-Q',mp.nstr(s,12),'R-Q^2-2Q',mp.nstr(g,12))
    print('PASS 14 high-precision asymptotic diagnostics')
