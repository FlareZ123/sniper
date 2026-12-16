"""Exact generalized-Pell tools for MAX four-run threshold integrality.

All arithmetic is integral. v_min is complete but may be slow: the
fundamental unit can be exponentially large. No finite search cutoff is
used for the correctness result. Run this file to check the small cases.
"""
from math import isqrt
from fractions import Fraction


def mul(d, x, y):
    a, b = x
    c, e = y
    return a*c+d*b*e, a*e+b*c


def power(d, z, k):
    r = (1, 0)
    while k:
        if k & 1:
            r = mul(d, r, z)
        z = mul(d, z, z)
        k >>= 1
    return r


def fundamental(d):
    a0 = isqrt(d)
    assert d > 1 and a0*a0 != d
    m, n, a = 0, 1, a0
    p0, p1, q0, q1 = 0, 1, 1, 0
    while True:
        p0, p1 = p1, a*p1+p0
        q0, q1 = q1, a*q1+q0
        if p1*p1-d*q1*q1 == 1:
            return p1, q1
        m = n*a-m
        n = (d-m*m)//n
        a = (a0+m)//n


def congruent(c, v, Z, Y):
    """Integer reconstruction and b divisibility; not positivity."""
    if Z % v or (Z//v-v-c+1) % 2 or (Y-v-1) % 2:
        return False
    s = (Y-v-1)//2
    a = (Z//v-v-c+1)//2
    u = a-s-1
    return v*(2*s+u+v+c+1)*(u+c) % (c*c) == 0


def recover(c, v, Z, Y):
    assert congruent(c, v, Z, Y)
    s = (Y-v-1)//2
    a = (Z//v-v-c+1)//2
    u = a-s-1
    b = v*(2*s+u+v+c+1)*(u+c)//(c*c)
    assert min(s,u,b) > 0
    assert c*s*(s+1) == u*v*(2*s+u+v+c+1)
    assert b*u*c == s*(s+1)*(u+c)
    return a,b,c,s,u,v


def first_positive(c, v, seed, unit=None):
    d = v*(v+c)
    k = v*c*(d-1)
    Z,Y=seed
    assert Z > 0 and Z*Z-d*Y*Y == k and congruent(c,v,Z,Y)
    if unit is None:
        unit = fundamental(d)
    M = 2*v*c*c
    # Since a norm-one multiplication is invertible modulo M, its orbit
    # through (1,0) returns to (1,0), giving a congruence-preserving unit.
    p,q = unit
    r = (p%M,q%M)
    ell = 1
    while r != (1%M,0):
        x,y = mul(d,r,(p,q))
        r=(x%M,y%M)
        ell+=1
    unit2=power(d,unit,ell)
    while True:
        a=(Z//v-v-c+1)//2
        s=(Y-v-1)//2
        u=a-s-1
        if min(s,u)>0:
            return recover(c,v,Z,Y),unit2
        Z,Y=mul(d,(Z,Y),unit2)


def orbit_seed(c,v):
    """Return a congruent positive-norm seed, or None, for an infinite
    fixed-(c,v) branch. Exact, unbounded running time in c,v."""
    d=v*(v+c)
    root=isqrt(d)
    if root*root==d:
        return None  # square-D branches have only finitely many solutions
    k=v*c*(d-1)
    p,q=fundamental(d)
    M=2*v*c*c
    # Each positive orbit has a representative with
    # sqrt(k)<= Z+Y sqrt(d)< (p+q sqrt(d))*sqrt(k).
    # Therefore Y>=0 and Y<(p+q*sqrt(d))*sqrt(k)/(2 sqrt(d)).
    # Integer-safe overbound; filter by equation, not floating point.
    ymax=(p+q*(root+1))*(isqrt(k)+1)//(2*root)+1
    for Y in range(ymax+1):
        Z=isqrt(k+d*Y*Y)
        if Z*Z != k+d*Y*Y:
            continue
        start=(Z%M,Y%M)
        zr,yr=start
        j=0
        while True:
            if congruent(c,v,zr,yr):
                return mul(d,(Z,Y),power(d,(p,q),j))
            zr,yr=mul(d,(zr,yr),(p,q))
            zr,yr=zr%M,yr%M
            j+=1
            if (zr,yr)==start:
                break
    return None


def v_min(c):
    """Smallest v with unbounded positive solutions, guaranteed <=c."""
    assert c>0
    for v in range(1,c+1):
        d=v*(v+c)
        if isqrt(d)**2==d:
            continue
        # Explicit congruent seeds, avoiding unnecessary enumeration.
        if v==1 or v==c:
            seed=(v*(v+c-1),v-1)
            assert congruent(c,v,*seed)
            return v,seed
        seed=orbit_seed(c,v)
        if seed is not None:
            return v,seed
    raise AssertionError('v=c always has a seed')


def main():
    for c in range(1,21):
        # Check the proof's explicit seed for every c.
        rec,_=first_positive(c,c,(c*(2*c-1),c-1))
        assert rec[2]==c and rec[5]==c
        if isqrt(c+1)**2!=c+1:
            rec,_=first_positive(c,1,(c,0))
            assert rec[5]==1
    for c in range(1,16):
        v,seed=v_min(c)
        rec,_=first_positive(c,v,seed)
        a,b,_,s,u,_=rec
        assert c*(v+c)*b>v*(a-1)**2
        print(c,v,Fraction(v,c*(v+c)),a.bit_length(),b.bit_length())
    print('PASS: all seed, congruence, conic, reconstruction and lower-bound checks')


if __name__=='__main__':
    main()
