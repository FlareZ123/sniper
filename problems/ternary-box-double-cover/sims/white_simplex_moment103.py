#!/usr/bin/env python3
"""Exact first-moment replay for simplex primitive blocks in White skeletons.

A coefficient is a dual number (F(1), F'(1)) for the simplex marker q.
All coefficient arithmetic is exact integer arithmetic in labelled EGF form.
"""
from decimal import Decimal, getcontext
from fractions import Fraction
from math import comb, factorial

# A coefficient is a dual number (value, derivative at q=1).
def add(a,b): return (a[0]+b[0],a[1]+b[1])
def mul(a,b): return (a[0]*b[0],a[1]*b[0]+a[0]*b[1])
def conv(a,b,n):
    out=[(0,0) for _ in range(n+1)]
    for k in range(n+1):
        for i in range(k+1):
            c=comb(k,i)
            v=mul(a[i],b[k-i])
            out[k]=add(out[k],(c*v[0],c*v[1]))
    return out
def power(a,p,n):
    out=[(1,0)]+[(0,0)]*n
    while p:
        if p&1: out=conv(out,a,n)
        p//=2
        if p: a=conv(a,a,n)
    return out

def primitive_types(d):
    if d==1: yield 3,1,False
    if d==3: yield 6,8,False
    if d>=4: yield 2*d,2**(d-1)*factorial(d),False
    if d==4: yield 9,8,True

def active_counts(nmax):
    u=[(1,0)]+[(0,0)]*nmax
    for n in range(1,nmax+1):
        total=(0,0)
        for d in range(1,n+1):
            for ports,multiplicity,is_simplex in primitive_types(d):
                coeff=power(u,ports-1,n-d)[n-d]
                term=mul((multiplicity,multiplicity if is_simplex else 0),coeff)
                total=add(total,(comb(n,d)*term[0],comb(n,d)*term[1]))
        u[n]=total
    return u

def ambient_counts(active):
    out=[]
    for n in range(len(active)):
        total=(0,0)
        for m in range(1,n+1):
            a=active[m]
            total=add(total,(comb(n,m)*a[0],comb(n,m)*a[1]))
        out.append(total)
    return out

def exact_critical_interval():
    """Exact rational sign certificate for z*, u*, and the mean constant."""
    coeff=(-15,0,321,-734,1146,902,-6092,5304,-119,-534,-28,-168,224)
    def poly(z):
        value=Fraction(0)
        for c in reversed(coeff): value=value*z+c
        return value
    def A(z): return 1+z+z**4/Fraction(3)
    def B(z): return Fraction(4,3)*z**3+8*z**4/(1-2*z)
    def F(z,u): return u*u-A(z)*u-B(z)
    zl,zh=Fraction(275327963502,10**12),Fraction(275327963503,10**12)
    ul,uh=Fraction(1372089403224,10**12),Fraction(1372089403228,10**12)
    assert poly(zl)<0<poly(zh)
    assert F(zl,ul)<0<F(zh,uh)
    assert 2*ul>A(zh)
    lo=2*zl**4/(3*(2*uh-A(zl)))
    hi=2*zh**4/(3*(2*ul-A(zh)))
    assert Fraction(26115,10**7)<lo<=hi<Fraction(26116,10**7)
    return lo,hi

def asymptotic_mean_per_coordinate():
    """Numerically evaluate the exact implicit derivative formula for mu."""
    getcontext().prec=55
    D=Decimal
    def data(z):
        A=D(1)+z+z**4/D(3)
        B=D(4)*z**3/D(3)+D(8)*z**4/(D(1)-D(2)*z)
        Ap=D(1)+D(4)*z**3/D(3)
        Bp=D(4)*z**2+D(16)*z**3*(D(2)-D(3)*z)/(D(1)-D(2)*z)**2
        u=(A+(A*A+D(4)*B).sqrt())/D(2)
        up=(Ap*u+Bp)/(D(2)*u-A)
        return A,u,up
    lo,hi=D('0.2'),D('0.35')
    for _ in range(180):
        mid=(lo+hi)/2
        _,u,up=data(mid)
        if D(2)*mid*up-u>0: hi=mid
        else: lo=mid
    z=(lo+hi)/2
    A,u,_=data(z)
    return D(2)*z**4/(D(3)*(D(2)*u-A)),z,u

if __name__=='__main__':
    import sys
    nmax=int(sys.argv[1]) if len(sys.argv)>1 else 40
    active=active_counts(nmax); ambient=ambient_counts(active)
    expected={1:(1,0),2:(6,0),3:(53,0),4:(940,8),5:(25985,440),
              6:(885026,18360),7:(34765381,760200),
              8:(1564390808,35500080),9:(80555850465,1967465808),
              10:(4707914033470,127246360080),
              11:(308180384338101,9232857963120),
              12:(22301556443321156,731779365339000)}
    for n, pair in expected.items():
        assert ambient[n]==pair,(n,ambient[n],pair)
    print('n ambient_count total_simplex_blocks mean_simplex mean_per_dimension')
    for n in range(1,min(nmax,12)+1):
        total,moment=ambient[n]
        print(n,total,moment,f'{moment/total:.12g}',f'{moment/total/n:.12g}')
    lo,hi=exact_critical_interval()
    mu,z,u=asymptotic_mean_per_coordinate()
    assert Decimal('0.0026115') < mu < Decimal('0.0026116')
    print('critical z =',z)
    print('critical u =',u)
    print('asymptotic E[Q_n]/n =',mu)
    print('exact rational mean enclosure =',float(lo),float(hi))
    print('PASS: exact marked moments, critical-point interval, and numerical evaluation')
