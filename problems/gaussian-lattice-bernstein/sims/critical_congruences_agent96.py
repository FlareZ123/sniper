#!/usr/bin/env python3
"""Exact finite regression for A96 critical inverse / strip counterexample.
Checks prime-power root-class formula and its sharp density bound.
No floating-point Gram matrices or claim of analytic theorem verification.
"""
from fractions import Fraction
from itertools import product
from math import gcd
from random import Random

def val(n,p,e):
    n %= p**e
    if n == 0:
        return e
    j=0
    while n%p == 0:
        n//=p
        j+=1
    return j

def simple_roots(A,B,C,p,e):
    roots=[x for x in range(p) if (A*x*x+B*x+C)%p==0]
    for k in range(1,e):
        m=p**k
        roots=[x+j*m for x in roots for j in range(p)
               if (A*(x+j*m)**2+B*(x+j*m)+C)%(m*p)==0]
    return e,roots

def square_classes(D,p,e):
    k=val(D,p,e)
    if k==e:
        return (e+1)//2,[0]
    if k%2:
        return e,[]
    j=k//2
    t=e-2*j
    m=p**t
    unit=D//p**(2*j)%m
    roots=[x for x in range(m) if x%p and x*x%m==unit]
    return e-j,[p**j*x for x in roots]

def classes(A,B,C,p,e):
    assert any(z%p for z in (A,B,C))
    if A%p==0:
        if B%p==0:
            return e,[]
        return simple_roots(A,B,C,p,e)
    if p==2 and B%2:
        return simple_roots(A,B,C,p,e)
    if p==2:
        h,roots=square_classes((B//2)**2-A*C,p,e)
        a,b=A,B//2
    else:
        h,roots=square_classes(B*B-4*A*C,p,e)
        a,b=2*A,B
    m=p**h
    inv=pow(a,-1,m)
    return h,sorted({(x-b)*inv%m for x in roots})

def check(A,B,C,p,e):
    if not any(z%p for z in (A,B,C)):
        return False
    m=p**e
    h,rr=classes(A,B,C,p,e)
    q=p**h
    assert len(set(rr))==len(rr)
    actual={x for x in range(m) if (A*x*x+B*x+C)%m==0}
    predicted={x for x in range(m) if x%q in rr}
    assert actual==predicted,(A,B,C,p,e,h,rr,actual)
    if rr:
        f=e-val(A,p,e)
        defect=2*h-f
        assert defect>=0 and (defect!=0 or len(rr)==1)
        density_sq=Fraction(len(rr)**2*p**f,q*q)
        bound=Fraction(2) if p==2 else Fraction(4,3) if p==3 else Fraction(1)
        assert density_sq<=bound,(A,B,C,p,e,density_sq)
    return True

def main():
    count=0
    for p,e in [(2,1),(2,2),(2,3),(2,4),(2,5),(3,1),(3,2),(3,3),(5,1),(5,2),(7,1),(11,1)]:
        m=p**e
        k=sum(check(A,B,C,p,e) for A,B,C in product(range(m),repeat=3))
        count+=k
        print(f"exhaustive p={p} e={e}: {k} primitive congruences")
    rng=Random(96)
    for p,e in [(2,6),(2,7),(2,10),(3,4),(3,6),(5,3),(5,4),(7,3),(11,2)]:
        m=p**e
        k=sum(check(*(rng.randrange(m) for _ in range(3)),p,e) for _ in range(500))
        count+=k
        print(f"sampled p={p} e={e}: {k} primitive congruences")
    family=0
    for N in range(1,65):
        D=24*N*N
        actual={x for x in range(D) if (x*x-N*N)%D==0}
        expected={N*j for j in range(D//N) if gcd(j,6)==1}
        assert actual==expected and Fraction(len(actual)**2,D)==Fraction(8,3)
        family+=len(actual)
    print(f"PASS: {count} prime-power cases; 64 exact extremizing families, {family} roots")
    # K_strip(4/5)<.901 by conservative rational bounds on pi and sqrt(66/25).
    t=Fraction(4,5)
    upper_sqrt=Fraction(162481,100000)
    pi_lower=Fraction(314159,100000)
    assert upper_sqrt**2>2+t*t
    assert upper_sqrt*(1+t)**4/(3*pi_lower*pi_lower*t*t)<Fraction(901,1000)
    print("PASS: rational upper bound on explicit sufficient ratio (<0.901)")

if __name__=="__main__":
    main()
