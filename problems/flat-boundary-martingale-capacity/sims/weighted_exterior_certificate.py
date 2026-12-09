#!/usr/bin/env python3
"""Exact rational certificates for two failed weighted-cap shortcuts.
No numerical quadrature or floating-point sign tests are used.
Coordinates x in [0,1] are rescaled to physical t=L*x. Weight z**(m-1).
"""
from fractions import Fraction as F
from math import comb

def poly_add(a, b):
    n = max(len(a), len(b))
    return [((a[i] if i < len(a) else 0) + (b[i] if i < len(b) else 0)) for i in range(n)]

def poly_mul(a, b):
    c = [F(0)] * (len(a) + len(b) - 1)
    for i, ai in enumerate(a):
        for j, bj in enumerate(b):
            c[i+j] += ai*bj
    return c

def linpow(a, b, n):
    return [F(comb(n,k))*a**(n-k)*(b-a)**k for k in range(n+1)]

def integ(p):
    return sum((c/F(i+1) for i,c in enumerate(p)), F(0))

def cap(t, r, g, m, L):
    """Return exact interior mass/hinge moments and rational boundary bounds."""
    M0 = Mh = F(0)
    S0_lo = S0_hi = Sh_lo = Sh_hi = F(0)
    for j in range(len(t)-1):
        dt = L*(t[j+1]-t[j]); dr = abs(r[j+1]-r[j])
        gp = [g[j],g[j+1]-g[j]]
        rp = linpow(r[j],r[j+1],m)
        mp = poly_add([p/m for p in rp],[-p/m for p in linpow(g[j],g[j+1],m)])
        zp = poly_add([p/(m+1) for p in linpow(r[j],r[j+1],m+1)],[-p/(m+1) for p in linpow(g[j],g[j+1],m+1)])
        hp = poly_add(zp,[-p for p in poly_mul(gp,mp)])
        M0 += dt*integ(mp); Mh += dt*integ(hp)
        p = linpow(r[j],r[j+1],m-1)
        w = [r[j]-g[j], (r[j+1]-g[j+1])-(r[j]-g[j])]
        sm = integ(p); sh = integ(poly_mul(w,p))
        if dr:
            lo,hi = dr,dr+dt*dt/(2*dr)
        else:
            lo=hi=dt
        assert sm >= 0 and sh >= 0
        S0_lo+=lo*sm; S0_hi+=hi*sm; Sh_lo+=lo*sh; Sh_hi+=hi*sh
    for k in [0,-1]:
        mass=(r[k]**m-g[k]**m)/m
        h=(r[k]**(m+1)-g[k]**(m+1))/(m+1)-g[k]*mass
        S0_lo+=mass; S0_hi+=mass; Sh_lo+=h; Sh_hi+=h
    return M0,Mh,S0_lo,S0_hi,Sh_lo,Sh_hi

def shift_failure():
    t=list(map(F,[0,'1/4',1]));r=list(map(F,[1,'8/5','3/2']));g=list(map(F,[1,'31/40','1/10']))
    M0,Mh,S0lo,S0hi,Shlo,Shhi=cap(t,r,g,20,F(1,1000))
    assert Mh*S0lo > M0*Shhi
    ratio_upper = M0*Shhi/(Mh*S0lo)
    assert ratio_upper < F(97,100)
    print('shift counterexample certified: R_mass/R_h < 97/100')
    return ratio_upper

def local_failure():
    t=[F(0),F(1)];g=[F(1),F(9,10)];r=[F(1000001,1000000)]*2
    L=F(1,1000000);m=2
    M0,Mh,S0lo,S0hi,Shlo,Shhi=cap(t,r,g,m,L)
    assert S0lo==S0hi and Shlo==Shhi
    lam=M0/S0lo
    p=linpow(*g,m-1)
    B00=L*integ(poly_mul(p,[F(1),F(-2),F(1)]))
    B01=L*integ(poly_mul(p,[F(0),F(1),F(-1)]))
    B11=L*integ(poly_mul(p,[F(0),F(0),F(1)]))
    a=lam*g[0]**(m-1)-B00;b=lam*g[1]**(m-1)-B11
    assert a>0 and b>0 and a*b>B01*B01
    mp=poly_add([p/m for p in linpow(*r,m)],[-p/m for p in linpow(*g,m)])
    Mx=L*integ(poly_mul(mp,[F(0),F(1)]))
    Sx=L*r[0]**(m-1)/2+(r[1]**m-g[1]**m)/m
    assert Mx*S0lo < Sx*M0
    print('local quadratic tests all pass; exact x-centroid mismatch certified')
    return a,b,a*b-B01*B01

if __name__=='__main__':
    print('R_mass/R_h upper bound approx', float(shift_failure()))
    print('positive-definite certificate approx', [float(x) for x in local_failure()])
