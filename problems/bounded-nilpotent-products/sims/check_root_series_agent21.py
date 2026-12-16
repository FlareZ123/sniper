#!/usr/bin/env python3
"""Exact rational coefficients and modular convolution; finite diagnostic, not proof."""
from fractions import Fraction
from math import factorial
from itertools import product

def vp(z, p):
    z=abs(z); assert z
    v=0
    while z%p==0: z//=p; v+=1
    return v

def frac_vp(f,p): return vp(f.numerator,p)-vp(f.denominator,p)
def red(f, n): return f.numerator*pow(f.denominator,-1,n)%n

def mul(a,b,n,cap=None):
    size=len(a)+len(b)-1 if cap is None else min(cap,len(a)+len(b)-1)
    c=[0]*size
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b[:max(0,size-i)]):
                c[i+j]=(c[i+j]+x*y)%n
    return c

def powpoly(a,d,n,cap=None):
    r=[1]
    while d:
        if d&1:r=mul(r,a,n,cap)
        d//=2
        if d:a=mul(a,a,n,cap)
    return r

def root_coeffs(p,d,E,a):
    s=vp(d,p)+2;n=p**E
    cs=[Fraction(1)]
    for j in range(1,a+1):
        cs.append(cs[-1]*(Fraction(1,d)-(j-1))*p**s/j)
    assert all(frac_vp(c,p)>=j for j,c in enumerate(cs))
    return [red(c,n) for c in cs], frac_vp(cs[2],p), s

def check(p,d,ell,extra=0):
    s=vp(d,p)+2
    V=4+vp(d-1,p)-vp(2,p)
    B=ell*V+1
    while p**((d-1)*B)<=p*(d-2): B+=1
    E=d*B+extra; B=(E+d-1)//d
    if (d-1)*B+ell*V>=E: return None
    n=p**E;a=max(E,3);M=d*a-1
    c,v,s=root_coeffs(p,d,E,a)
    assert v==V
    # The complete root polynomial identity (not only low coefficients).
    r=powpoly(c,d,n)
    assert r[0]==1 and r[1]==p**s%n and not any(r[2:])
    g=c[::-1]
    assert not any(powpoly(g,d,n,M))
    units=[1+j*p for j in range(d-1)]
    assert len({u*p**B%n for u in units})==d-1
    assert all(pow(u*p**B,d,n)==0 for u in units)
    assert g[a]==1 and g[a-1]!=0 and c[2]!=0
    # Product coefficient at x_i^(M-1), exact with all scalar units.
    U=1
    for u in units: U=(U*u)%n
    coef=pow(U,ell+1,n)*pow(p,(d-1)*B,n)*pow(c[2],ell,n)%n
    assert coef and vp(coef,p)==(d-1)*B+ell*V
    return E,a,M,coef

def digit_pack(p,d,ell):
    # p-power d is deliberately not in this construction.
    u=d
    while u%p==0:u//=p
    if u==1:return False
    t=d*ell-1
    q=1
    while q<d*(t*(d-1)+d*ell):q*=p
    a=(q+d-1)//d
    cap=[q-1]*ell
    # Store per-row distributions, and assign chunks largest first.
    rows=[[0]*ell for _ in range(t)]
    power=1
    while power*p<=a:power*=p
    while power:
        digit=(a//power)%p
        assert t*(a//power)<=ell*((q-1)//power)
        j=0
        for i in range(t):
            for _ in range(digit):
                while cap[j]<power:j+=1
                cap[j]-=power;rows[i][j]+=power
        power//=p
    assert all(sum(r)==a for r in rows) and all(c>=0 for c in cap)
    # No per-row digit carries, so selected multinomial is nonzero modulo p.
    power=1
    while power<=a:
        assert all(sum((x//power)%p for x in r)==(a//power)%p for r in rows)
        power*=p
    return True

if __name__=='__main__':
    checks=0
    for p,d,l in product([2,3,5,7,11],[2,3,4,5,6,7,8,9,10,12],[1,2,3]):
        for extra in [0,d-1,d,d+1]:
            if check(p,d,l,extra) is not None:checks+=1
    print('mixed fixed-prime and variable-exponent exact checks:',checks)
    print('binary square-zero root witness parameters:',check(2,2,1))
    dc=0
    for p,d,l in product([2,3,5,7,11],range(2,31),range(1,9)):
        dc+=digit_pack(p,d,l)
    print('fixed-prime digit packing exact checks:',dc)
    print('PASS')
