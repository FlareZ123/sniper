#!/usr/bin/env python3
"""Exact discrete-circle checks for the folded-rotation stability estimates.

Distances are in integer grid steps and masses are unnormalized integers.
The continuum proof uses Kantorovich--Rubinstein; here the cyclic prefix
median formula independently evaluates the exact transportation norm.
"""
from itertools import accumulate
from math import gcd
from random import Random


def wcycle(a,b):
    assert len(a)==len(b) and sum(a)==sum(b)
    prefix=list(accumulate(x-y for x,y in zip(a,b)))
    med=sorted(prefix)[len(prefix)//2]
    return sum(abs(x-med) for x in prefix)


def wline(a,b):
    assert sum(a)==sum(b)
    return sum(abs(x) for x in accumulate(x-y for x,y in zip(a,b)))


def rotate(a,k):
    n=len(a)
    return [a[(i-k)%n] for i in range(n)]


def reflect(a,k):
    # Reflection i -> -i-1-k on midpoint sites.
    return [a[(-i-1-k)%len(a)] for i in range(len(a))]


def add(a,b):
    return [x+y for x,y in zip(a,b)]


def scale(a,q):
    return [q*x for x in a]


def marginal(a):
    n=len(a)//2
    return [a[i]+a[2*n-1-i] for i in range(n)]


def check(a,b,base,p,q):
    n=len(a)//2
    assert n%q==0 and gcd(p,q)==1
    mass=sum(a)
    u=[base]*(2*n)
    row=marginal(a)
    col=marginal(rotate(a,b))
    er=wline(row,[2*base]*n)
    ec=wline(col,[2*base]*n)
    # Exact folding identities and the two-reflection estimate.
    assert wcycle(add(a,reflect(a,0)),scale(u,2))==2*er
    assert wcycle(add(a,reflect(a,2*b)),scale(u,2))==2*ec
    defect=wcycle(rotate(a,-2*b),a)
    assert defect<=2*(er+ec)
    # Unnormalized orbit average A=sum_{k<q} T^k a.
    A=[0]*(2*n)
    for k in range(q):
        ak=rotate(a,-2*b*k)
        assert wcycle(ak,a)<=k*defect
        A=add(A,ak)
    assert 2*wcycle(A,scale(a,q))<=q*(q-1)*defect
    # Compare with rational rotation -2*p/q on the same grid.
    bp=p*n//q
    B=[0]*(2*n)
    for k in range(q):
        B=add(B,rotate(a,-2*bp*k))
    assert wcycle(A,B)<=q*(q-1)*mass*abs(b-bp)
    assert 2*wcycle(B,scale(u,q))<=mass*n
    assert 2*wcycle(a,u)*q <= 2*q*(q-1)*(er+ec+mass*abs(b-bp))+mass*n


def main():
    rng=Random(55)
    cases=0
    for n in range(2,61):
        base=7
        a=[0]*(2*n)
        for _ in range(2*n*base):
            a[rng.randrange(2*n)]+=1
        for q in range(2,n+1):
            if n%q: continue
            for p in range(1,q):
                if gcd(p,q)!=1: continue
                for b in sorted({1,n-1,rng.randrange(1,n),p*n//q}):
                    check(a,b,base,p,q)
                    cases+=1
    waves=0
    for q in range(2,50):
        for m in (2,4,6,8,10):
            n=q*m
            u=[1]*(2*n)
            a=[2 if i%(2*m)<m else 0 for i in range(2*n)]
            # Exact cost = 1/(4q) after division by mass 2n and scale n.
            assert 4*q*wcycle(a,u)==2*n*n
            waves+=1
    print(f'PASS {cases} exact reflection/average bounds; {waves} exact binary-wave costs')

if __name__=='__main__':
    main()
