#!/usr/bin/env python3
"""Scalar reciprocity and tame residue certificates for the exact-order trace-form reduction."""
from itertools import product
from math import prod
import random


def leg(a,p):
    z=pow(a%p,(p-1)//2,p)
    assert z in (1,p-1)
    return 1 if z==1 else -1


def choose2(n): return n*(n-1)//2


def global_check(coeff, primes):
    # Coefficients are signed odd squarefree products of split-at-2 primes.
    # Their classes at 2 are +/-1. The hypotheses det square, Hasse +1
    # are precisely that the number of -1 classes is divisible by 4.
    n2=sum(a%8==7 for a in coeff)
    if n2%4: return False
    assert prod(coeff)%8==1
    c=sum(a<0 for a in coeff)
    R=eta=0
    local_hasse=1
    for p in primes:
        units=[a//p for a in coeff if a%p==0]
        if p%8==7: R+=sum(leg(u,p) for u in units)
        else: eta+=sum(leg(u,p)==-1 for u in units)
        # Independent Hilbert symbol product over all diagonal pairs.
        for i,a in enumerate(coeff):
            for b in coeff[i+1:]:
                x,y=int(a%p==0),int(b%p==0)
                local_hasse*=leg(-1,p)**(x*y)*leg(a//p if x else a,p)**y*leg(b//p if y else b,p)**x
    assert local_hasse==(-1)**choose2(c)
    assert (c+R-2*eta)%4==0,(coeff,c,R,eta)
    return True


def det(M,p):
    A=[list(row) for row in M];d=1;n=len(A)
    for i in range(n):
        j=next((j for j in range(i,n) if A[j][i]%p),None)
        if j is None:return 0
        if i!=j:A[i],A[j]=A[j],A[i];d=-d
        a=A[i][i]%p;d=d*a%p;inv=pow(a,-1,p)
        for j in range(i+1,n):
            v=A[j][i]*inv%p
            A[j]=[(x-v*y)%p for x,y in zip(A[j],A[i])]
    return d%p


def finite_trace_test(p,poly):
    # poly is monic irreducible, constant term first, leading 1 omitted.
    f=len(poly);zero=(0,)*f;one=(1,)+(0,)*(f-1)
    def add(a,b):return tuple((x+y)%p for x,y in zip(a,b))
    def mul(a,b):
        c=[0]*(2*f-1)
        for i,x in enumerate(a):
            for j,y in enumerate(b):c[i+j]=(c[i+j]+x*y)%p
        for i in range(2*f-2,f-1,-1):
            for j,v in enumerate(poly):c[i-f+j]=(c[i-f+j]-c[i]*v)%p
        return tuple(c[:f])
    def power(a,n):
        r=one
        while n:
            if n&1:r=mul(r,a)
            n//=2
            if n:a=mul(a,a)
        return r
    def trace(a):
        r=zero
        for _ in range(f):r=add(r,a);a=power(a,p)
        assert all(x==0 for x in r[1:]);return r[0]
    basis=[tuple(int(i==j) for i in range(f)) for j in range(f)]
    # Check every nonzero unit for small test fields.
    count=0
    for u in product(range(p),repeat=f):
        if u==zero:continue
        sign=power(u,(p**f-1)//2)
        assert sign in (one,((p-1),)+(0,)*(f-1))
        chi=1 if sign==one else -1
        M=[[trace(mul(u,mul(x,y))) for y in basis] for x in basis]
        d=det(M,p)
        assert d and leg(d,p)==(-1)**(f-1)*chi
        count+=1
    return count


def main():
    primes=(7,17,23,31,41,47,73)
    rng=random.Random(133)
    n=0
    # Include deterministic edge cases and randomized forms with q_2 standard invariants.
    for coeff in product((1,-1,7,-7,17,-17),repeat=4):
        n+=global_check(coeff,primes)
    for _ in range(5000):
        coeff=[rng.choice((-1,1))*prod(p for p in primes if rng.randrange(3)==0) for _ in range(rng.randrange(1,13))]
        n+=global_check(coeff,primes)
    # X^2+1 irreducible over F7, X^2-3 over F17, X^3-2 over F7.
    finite=sum(finite_trace_test(p,poly) for p,poly in [(7,(1,0)),(17,(-3,0)),(7,(-2,0,0))])
    for R,c,e in product(range(4),range(4),range(2)):
        if c%2==R%2 and (choose2(c)-choose2(-R)-e)%2==0:
            assert (c+R-2*e)%4==0
    print(f'PASS: {n} global diagonal forms, {finite} scaled finite-field trace forms, scalar mod-4 criterion.')

if __name__=='__main__':main()
