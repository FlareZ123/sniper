#!/usr/bin/env python3
"""Exact local-global test for paired slopes with fixed nonzero pair sums.
Standard library only. General finite residue search may be expensive.
The even-sum / integral-cross-product branch uses Hilbert symbols instead.
"""
from fractions import Fraction
from itertools import product
from math import gcd, isqrt


def prime_factors(n):
    n = abs(n)
    if n == 0:
        raise ValueError('zero has infinitely many prime divisors')
    p = 2
    while p*p <= n:
        if n % p == 0:
            yield p
            while n % p == 0:
                n //= p
        p += 1 if p == 2 else 2
    if n > 1:
        yield n


def vp(n, p):
    assert n != 0
    e = 0
    while n % p == 0:
        n //= p
        e += 1
    return e


def legendre(a, p):
    assert a % p != 0
    return 1 if pow(a % p, (p-1)//2, p) == 1 else -1


def hilbert(a, b, p):
    assert a and b
    if p == 'inf':
        return -1 if a < 0 and b < 0 else 1
    e, f = vp(a,p), vp(b,p)
    u, v = a//p**e, b//p**f
    if p == 2:
        return (-1)**(((u-1)*(v-1)//4 + e*(v*v-1)//8 + f*(u*u-1)//8)%2)
    return (-1)**((e*f*((p-1)//2))%2)*legendre(u,p)**(f%2)*legendre(v,p)**(e%2)


def rational_conic(C):
    """Hasse-Minkowski test for sum C_i a_i^2=0, C_i !=0."""
    c,d,e = C
    u,v = -c*e,-d*e
    return all(hilbert(u,v,p)==1 for p in ['inf',*prime_factors(2*c*d*e)])


def dot(a,b):
    return sum(x*y for x,y in zip(a,b))


def cross(a,b):
    x,y,z = a; u,v,w = b
    return y*w-z*v,z*u-x*w,x*v-y*u


def quadratic(C,a):
    return sum(c*x*x for c,x in zip(C,a))


def local_class(C, lam, p):
    """Return a primitive residue chart certifying the necessary open conditions.
    Normalize one unit coordinate to 1; lifting is by strong Hensel.
    """
    E = max(vp(c,p) for c in C)
    M = 2*(E+(p==2))+2
    m = p**M
    for j in range(3):
        i,k = [l for l in range(3) if l != j]
        for b in range(m):
            for d in range(m):
                a = [0,0,0]; a[j]=1; a[i]=b; a[k]=d
                if quadratic(C,a)%m:
                    continue
                s=min(vp(c*x,p) for c,x in zip(C,a) if x)
                h=lam*p**s
                if h.denominator%p==0:
                    continue
                if p==2:
                    v=tuple((c*x//2**s)%2 for c,x in zip(C,a))
                    if not any(tuple(x%2 for x in cross(v,w))==tuple(c%2 for c in C)
                               and dot(a,w)%2==h.numerator%2 for w in product(range(2),repeat=3)):
                        continue
                return tuple(a),m
    return None


def decide(C,N):
    assert len(C)==3 and all(C)
    P=C[0]*C[1]*C[2]
    Q=Fraction(4*N-sum(c**3 for c in C),3)
    if Q.denominator!=1:
        return False
    D=-P*Q.numerator
    if D<0 or isqrt(D)**2!=D:
        return False
    lam=Fraction(isqrt(D),abs(P))
    if all(c%2==0 and (lam*c).denominator==1 and (lam*c).numerator%2==0 for c in C):
        return rational_conic(C)
    if not rational_conic(C):
        return False
    return all(local_class(C,lam,p) is not None for p in prime_factors(2*P))


def bezout(a,b):
    if b==0:
        return abs(a), (1 if a>0 else -1 if a<0 else 0),0
    g,u,v=bezout(b,a%b)
    return g,v,u-(a//b)*v


def bezout3(a):
    g,u,v=bezout(a[0],a[1]); h,r,s=bezout(g,a[2]); assert h==1
    e=(r*u,r*v,s); assert dot(a,e)==1
    return e


def witness_from_direction(C,N,a):
    assert all(a) and quadratic(C,a)==0
    g0=gcd(*a); a=tuple(x//g0 for x in a)
    P=C[0]*C[1]*C[2]; Q=Fraction(4*N-sum(c**3 for c in C),3)
    if Q.denominator!=1:
        return None
    D=-P*Q.numerator
    if D<0 or isqrt(D)**2!=D:
        return None
    lam=Fraction(isqrt(D),abs(P))
    ca=tuple(c*x for c,x in zip(C,a)); g=gcd(*ca); v=tuple(x//g for x in ca)
    h=g*lam
    if h.denominator!=1:
        return None
    h=h.numerator
    for w0 in product(range(2),repeat=3):
        if tuple(x%2 for x in cross(v,w0))!=tuple(c%2 for c in C) or dot(a,w0)%2!=h%2:
            continue
        e=bezout3(a)
        w=tuple(x+(h-dot(a,w0))*y for x,y in zip(w0,e))
        B=cross(v,w)
        plus=tuple((c+b)//2 for c,b in zip(C,B))
        minus=tuple((c-b)//2 for c,b in zip(C,B))
        assert dot(ca,B)==0 and quadratic(C,B)==Q
        assert sum(b**3+d**3 for b,d in zip(plus,minus))==N
        return a,plus,minus
    return None


def find_direction(C,bound):
    u,v,w=C
    for a in range(1,bound+1):
        for b in range(1,bound+1):
            z,r=divmod(-u*a*a-v*b*b,w)
            if r==0 and z>0 and isqrt(z)**2==z:
                return a,b,isqrt(z)
    return None


def a49(t):
    return (20*(9-2*t),20*(-17-5*t),20*(1+10*t)),17138940*t-5712980


if __name__=='__main__':
    count=0; examples=[]
    for t in range(-9999,10000,3):
        C,N=a49(t)
        assert N%9==4
        P=C[0]*C[1]*C[2]
        assert Fraction(4*N-sum(c**3 for c in C),3)==-P*Fraction(17,10)**2
        good=decide(C,N)
        count+=good
        if good and abs(t)<=30:
            a=find_direction(C,1000)
            if a:
                W=witness_from_direction(C,N,a)
                assert W
                examples.append((t,N,W))
    for t in range(-100,101):
        assert not decide(*a49(252+363*t))
    print('A49 t multiples of 3 in [-9999,9999]:',count,'soluble of',len(range(-9999,10000,3)))
    print('Explicit examples (t,N,(a,b_plus,b_minus)):')
    for e in examples:
        print(e)
    n=0
    for C in product(range(-3,4),repeat=3):
        if not all(C):continue
        a=find_direction(C,5)
        if not a:continue
        a=tuple(x//gcd(*a) for x in a)
        ca=tuple(c*x for c,x in zip(C,a)); g=gcd(*ca); v=tuple(x//g for x in ca)
        for w in product(range(-2,3),repeat=3):
            B=cross(v,w)
            if any((b-c)%2 for b,c in zip(B,C)):continue
            N,r=divmod(sum(c**3 for c in C)+3*quadratic(C,B),4)
            assert r==0
            assert decide(C,N)
            assert witness_from_direction(C,N,a)
            n+=1
    print('Known soluble small lattice cases checked:',n)
