#!/usr/bin/env python3
"""Exact local Hilbert-symbol obstruction (necessary only) for clique-cover Gram matrices."""
from fractions import Fraction
from math import isqrt, gcd

def factor(n):
    n=abs(n); out=set()
    for p in (2,):
        if n%p==0:
            out.add(p)
            while n%p==0:n//=p
    p=3
    while p*p<=n:
        if n%p==0:
            out.add(p)
            while n%p==0:n//=p
        p+=2
    if n>1:out.add(n)
    return out

def split(a,p):
    a=Fraction(a); u,v=a.numerator,a.denominator; e=0
    assert u
    while u%p==0:u//=p;e+=1
    while v%p==0:v//=p;e-=1
    mod=8 if p==2 else p
    return e,(u*pow(v,-1,mod))%mod

def leg(a,p):
    a%=p
    assert a
    return 1 if pow(a,(p-1)//2,p)==1 else -1

def hilbert(a,b,p):
    e,u=split(a,p);f,v=split(b,p)
    if p==2:
        power=((u-1)//2)*((v-1)//2)+e*((v*v-1)//8)+f*((u*u-1)//8)
        return (-1)**(power%2)
    return ((-1 if p%4==3 else 1)**((e*f)%2)
            *leg(u,p)**(f%2)*leg(v,p)**(e%2))

def local_square(a,p):
    e,u=split(a,p)
    return e%2==0 and (u==1 if p==2 else leg(u,p)==1)

def square(a):
    a=Fraction(a)
    return a>=0 and isqrt(a.numerator)**2==a.numerator and isqrt(a.denominator)**2==a.denominator

def test(n,m,t,wlo,whi=None,k=0):
    """Returns E and obstructions, or None for singular E=0.
    k is count of high-weight columns; whi omitted in constant case."""
    if whi is None:whi=wlo
    assert 2<=m<n and 0<=k<=m and t>0
    W=(m-k)*wlo+k*whi
    Q=(m-k)*wlo*wlo+k*whi*whi
    E=Fraction(n+m)+Fraction(2*W,t)-Fraction(m*Q-W*W,n*t*t)
    if E<0:return E,['negative Gram determinant']
    if not E:return E,None
    r=n-m-1
    if r==0 and not square(E):return E,['nonsquare determinant']
    ps={2}
    for v in (n,m,E.numerator,E.denominator):ps.update(factor(v))
    bad=[]
    for p in sorted(ps):
        h=hilbert(n,-m,p)*hilbert(-n*m,E,p)
        if h==-1 and (r<=1 or (r==2 and local_square(-E,p))):
            bad.append(p)
    return E,bad

if __name__=='__main__':
    assert test(8,6,1,3)==(50,[])
    assert test(300,299,8,172)==(13456,[])
    count=0
    for t in range(5,1001,25):
        n=4*t*(t+1);m=n-3;w=t*(2*t+1)
        E,bad=test(n,m,t,w)
        assert 5 in bad,(t,E,bad)
        E,bad=test(n,n-2,t,w)
        assert 5 in bad
        count+=1
    print('Repeated-root cases with t=5 mod 25: both deficits 2 and 3 excluded:',count)
    print('t=5:',test(120,117,5,55))
