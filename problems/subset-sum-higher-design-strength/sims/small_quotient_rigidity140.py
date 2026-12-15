#!/usr/bin/env python3
"""Exact auxiliary diagnostics for A140 small-quotient rigidity.
Finite artificial profiles; no claim to enumerate scalar survivors.
"""
from fractions import Fraction as R
from math import gcd

def f(t,b):
    return -t+t*t/2+(2-4*t)*b+10*b*b

def analytic_regression():
    count = 0
    # Rational enclosure of sqrt(1+h/E), not a floating-point root.
    for p in (10**7+19,10**9+7,10**12+39,10**15+37):
        for v in (p//20, p//3, p//2, p-p//20, p-p//100, p-200001):
            if not 2 <= v <= p-2:
                continue
            E = R(v*(p-v),p-1)
            if E <= 199990:
                continue
            b = R(p-v,p-1)
            x = R(v,p)
            assert x == 1-b+b/p and E/p == b*x
            for t in (R(1,50),R(1,100),R(1,1234),R(1,10**6)):
                K = 3-t
                h = K*K-1
                A = E+1-8*E/p+8*E/p**2
                lo = 1+h/(2*E)-h*h/(8*E*E)
                hi = 1+h/(2*E)
                assert 0<lo and lo*lo <= 1+h/E <= hi*hi
                for D in (100001,10**7+1):
                    tail = -2*K*(1-R(2,p))*(2*x-1)-(E-1)*(1+R(2,p)-R(4,D*p*p))
                    Glo,Ghi=A*lo+tail,A*hi+tail
                    assert abs(Glo-f(t,b)) < 100/E
                    assert abs(Ghi-f(t,b)) < 100/E
                    B=t*(1-t)/2
                    assert f(t,B)==-3*t**3+R(5,2)*t**4
                    assert f(t,b)-f(t,B)==(b-B)*(2-4*t+10*(b+B))
                    count+=1
    assert count>0
    return count

def vp(n,p):
    assert n != 0
    n=abs(n); a=0
    while n%p==0:
        n//=p; a+=1
    return a

def prime_factors(n):
    p=2
    while p*p<=n:
        if n%p==0:
            yield p
            while n%p==0:
                n//=p
        p+=1
    if n>1:
        yield n

def divisor_regression():
    profiles=0
    local=0
    exact=0
    for l in range(1,35):
        for s in range(1,27):
            for z in range(1,180):
                r=l+z
                if z*(z-s)%l:
                    continue
                q=l+2*z+z*(z-s)//l
                if q<=0 or gcd(q,r)!=1:
                    continue
                profiles+=1
                for prime in prime_factors(gcd(z,l)):
                    assert z-s!=0
                    assert vp(z,prime)+vp(z-s,prime)==vp(l,prime)
                    local+=1
                F=s*z
                for e in range(1,s+1):
                    if s%e:
                        continue
                    N=2*(2*q-r)*(4*q-r)+(8*q-6*r+l)*e
                    A=r*r-s*z
                    assert l*l*N == 2*(2*A-l*r)*(4*A-l*r)+l*(8*A-6*l*r+l*l)*e
                    assert (l*l*N-3*l**3*(2*l+e))%z==0
                    if N%(2*F)==0:
                        exact+=1
                        assert 3*l**3*(2*l+e)%z==0
                        assert 3*l*(2*l+e)%z==0
    assert profiles>0 and local>0 and exact>0
    return profiles,local,exact

if __name__=="__main__":
    print("normalized inverse rational enclosures:",analytic_regression())
    print("divisor profiles, common-prime checks, integral D reconstructions:",divisor_regression())
    assert 27**3*44 < 8*48**3
    print("PASS: A140 exact auxiliary quotient-rigidity diagnostics")
