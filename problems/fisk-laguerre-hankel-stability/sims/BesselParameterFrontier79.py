#!/usr/bin/env python3
"""Numerical corroboration of first-Airy crossing (not a proof).
Requires mpmath. High-precision monic Laguerre recurrence, degree n fixed.
"""
import mpmath as mp
from math import ceil

def calc(n,a,z):
    beta=n+a-1
    p,q=mp.mpf(1),(z+n+beta-1)/n
    for j in range(1,n):
        p,q=q,(z-2*j+n+beta-1)/n*q+j*(n+beta-j)/n**2*p
    return q

def approx(n):
    u=mp.mpf(n)+mp.mpf('0.5')
    A1=-mp.airyaizero(1)
    c=mp.power(2,-mp.mpf(1)/3)*mp.sqrt(3)*A1
    k=mp.power(2,mp.mpf(1)/3)*A1**2*(mp.mpf(1)/4-mp.sqrt(3)/60)
    a=2-c*u**(mp.mpf(1)/3)+k*u**(-mp.mpf(1)/3)
    A=(a-2)/u
    z=-A/2+1j*mp.sqrt(1+A)
    p=mp.root(2j*mp.sqrt(1+A)/z**2,3)
    if mp.re(p)<0:
        p*=mp.exp(2j*mp.pi/3)
    f2=2/z**2-4*(2j*mp.sqrt(1+A))/z**3
    r=-f2/(10*p**5)
    t=u*z-A1*u**(mp.mpf(1)/3)/p+A1**2*u**(-mp.mpf(1)/3)*r
    return a,mp.im(t)

def solve(n):
    mp.mp.dps=max(80,ceil(n*.9)+50)
    a,y=approx(n)
    v=abs(calc(n,a,2j*y))
    def F(a,y):
        q=calc(n,a,2j*y)/v
        return mp.re(q),mp.im(q)
    aa,yy=mp.findroot(F,(a,y),tol=mp.mpf(10)**(-30),maxsteps=50)
    assert aa>1-n and yy>0
    assert max(map(abs,F(aa,yy)))<mp.mpf('1e-27')
    print(n,'a',mp.nstr(aa,15),'y',mp.nstr(yy,15),
          'approx_err',mp.nstr(aa-a,12),
          'u_err',mp.nstr((aa-a)*(n+mp.mpf('0.5')),10),flush=True)

if __name__=='__main__':
    for n in (4,5,8,12,16,24,32,48,64,100,160,240,400):
        solve(n)
    mp.mp.dps=50
    c=mp.findroot(lambda x:mp.sqrt(1+x*x)+mp.log(x/(1+mp.sqrt(1+x*x))),.66)
    s=mp.sqrt(1+c*c)
    print("2c0",mp.nstr(2*c,30),"c1",mp.nstr(c*(s+mp.asinh(c))/(2*s),30))
