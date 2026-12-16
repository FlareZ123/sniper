#!/usr/bin/env python3
"""Numerical diagnostics for infinitely many nonprincipal-sheet poles.
The theorem uses exact identities and the intermediate value theorem only.
This check is not a proof premise. Requires mpmath.
"""
import mpmath as mp
mp.mp.dps = 200

def C_at_power(q,k):
    return 1 + q**(k-2)*(1-q)**2*(1-q**(k+1))/((1-q**(k-1))*(1-q**k)**2)

def pole_q(k):
    # C_at_power is positive near q=0 and negative near -1.
    lo, hi = mp.mpf('-0.999999999999999999999999999999'), mp.mpf('-0.000001')
    assert C_at_power(lo,k) < 0 < C_at_power(hi,k)
    for _ in range(660):
        x = (lo+hi)/2
        if C_at_power(x,k)<0: lo=x
        else: hi=x
    return (lo+hi)/2

def poch(z,q,n):
    return mp.fprod(1-z*q**j for j in range(n))

def Nsum(b,a,c,q,n):
    # Terminating very-well-poised 8phi7; b*c=q^(-n).
    terms=[]; v=mp.mpf(1)
    for j in range(n+1):
        terms.append((1-b*b*q**(2*j))/(1-b*b)*v*q**j)
        v *= ((1-b*b*q**j)*(1-b*a*q**j)*(1-b*c*q**j)*(1-b*q**j)**3 /
              ((1-q**(j+1))*(1-b/a*q**(j+1))*(1-b/c*q**(j+1))*(1-b*q**(j+1))**3))
    return mp.fsum(terms)

for k in (3,5,7,9,15,25,51,101):
    q=pole_q(k); a=q**k; n=k-1
    S=1+3*q-q*q-a; P=q/a
    b=(S+mp.sqrt(S*S-4*P))/2; c=mp.conj(b)
    assert abs(b*c-q**(-n)) < mp.mpf('1e-150')
    actual=Nsum(b,a,c,q,n)
    expected=poch(b*b*q,q,n)*poch(q,q,n)**3/(poch(b*q,q,n)**3*poch(q/b,q,n))
    relerr=abs(actual/expected-1)
    assert relerr < mp.mpf('1e-100'), (k,relerr)
    print('k=%3d q=%s t=%s |N|=%s relative-error=%s' % (k,mp.nstr(q,14),mp.nstr(q/(1+q)**2,10),mp.nstr(abs(expected),8),mp.nstr(relerr,5)))
print('PASS: terminating Watson-Saalschutz numerator agrees at eight diagnostic poles')
