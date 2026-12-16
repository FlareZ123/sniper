#!/usr/bin/env python3
"""Exact diagnostics for high-prime raw fibers; the infinite theorem is analytic."""
from itertools import product
from math import gcd, prod
from random import Random


def prime(n):
    return n >= 2 and all(n % d for d in range(2, int(n**0.5) + 1))


def add(x, y, ds):
    return tuple((a+b) % d for a, b, d in zip(x,y,ds))


def mul(i, x, ds):
    return tuple(i*a % d for a,d in zip(x,ds))


def check_fiber(ds, b, k):
    G = list(product(*(range(d) for d in ds)))
    idx = {x:i for i,x in enumerate(G)}
    n = len(G)
    z = (0,) * len(ds)
    allowed = [x for x in G if x not in (z,b)]
    # Full prescribed-sum counts of the surviving ground, exact integer DP.
    B = [[0]*n for _ in range(k+1)]
    B[0][0] = 1
    for y in allowed:
        perm = [idx[add(x,y,ds)] for x in G]
        for s in range(k,0,-1):
            prev = B[s-1]
            for i,j in enumerate(perm):
                B[s][j] += prev[i]
    vectors = {}
    for y in allowed:
        forced = [0]*n
        raw = [0]*n
        for i in range(1,k+1):
            iy = mul(i,y,ds)
            sign = (-1)**(i-1)
            for s,x in enumerate(G):
                forced[idx[add(x,iy,ds)]] += sign*B[k-i][s]
            for j in range(k-i+1):
                raw[idx[add(iy,mul(j,b,ds),ds)]] += 1
        vectors[y] = (forced,raw)
    # All pairs in a fiber differ exactly by the signed raw triangle.
    fibers = {}
    tests = 0
    for y,(f,r) in vectors.items():
        w = y[1:]
        residual = [x-(-1)**(k-1)*v for x,v in zip(f,r)]
        if w in fibers:
            assert fibers[w] == residual, (ds,b,k,y)
            tests += n
        else:
            fibers[w] = residual
    return tests


def sum_formula_checks():
    checks = 0
    for k in range(3,201):
        for e in range(3,k+1,2):
            h = k//e
            R = sum(k-i+1 for i in range(e,k+1,e))
            assert 2*R == h*(2*k+2-e*(h+1))
            h1 = (k-1)//e+1
            h2 = (k+1)//e
            a = sum(k-i+1 for i in range(1,k+1,e))
            b = sum(k-i+1 for i in range(e-1,k+1,e))
            assert 2*a == h1*(2*k-e*(h1-1))
            assert 2*b == h2*(2*k+4-e*(h2+1))
            # If p>k is prime, simultaneous divisibility of a,b is impossible.
            # The only candidate p from a is its second factor (h1 < p).
            p = 2*k-e*(h1-1)
            if p>k and prime(p):
                assert b%p != 0
            # The candidate for R never exceeds k+1, and equality is composite.
            c = 2*k+2-e*(h+1)
            assert 0<c<=k+1
            if c>k:
                assert not prime(c)
            checks += 1
    return checks


def aligned_checks():
    checks=0
    for D in (1,3,5,7,9,15,21,25):
        for q in (3,5,7,11,13):
            if gcd(D,q)!=1:
                continue
            for k in range(3,100):
                if (k+1)%D or q>k:
                    continue
                for target in range(D):
                    # For a fixed nonzero q-coordinate, sum over all B-coordinates.
                    R=0
                    for i in range(q,k+1,q):
                        g=gcd(i,D)
                        # Each admissible j has exactly g solutions for w_B.
                        R += g*sum((target-j)%g==0 for j in range(k-i+1))
                    h=k//q
                    assert 2*R==h*(2*k+2-q*(h+1))
                    checks+=1
    return checks


def digit_checks():
    tests=0
    for p in (3,5,7,11,13):
        for h in (p,p*p):
            q=p*h
            # Limit only the diagnostic; formulas in the proof are unbounded.
            if q>400:
                continue
            for c in range(1,p+1):
                r=c*h-1
                for ell in range(p):
                    t=((2*ell+1)*h-1)//2
                    def P(E):
                        return sum((t-i*E)%q<=r-i for i in range(1,r+1) if i%p)
                    if c<p:
                        cs=list(range(1,2*p,2))
                        vals={C:P((C*h+1)//2) for C in cs}
                        L=sum(min(d,2*c-d) for d in range(1,2*c) if d%p==(2*ell+1)%p)
                        assert 2*p*((p-1)*vals[p]-sum(vals[C] for C in cs if C!=p)) == (p-1)*h*(p*L-c*c)
                        assert max(abs(vals[p]-v) for v in vals.values())*2*p>=h
                    else:
                        assert P(0)-P(h)==h*((p-1)//2-ell)
                    tests+=1
    return tests


if __name__=='__main__':
    rng=Random(81)
    fiber=0
    profiles=0
    for ds in ((7,3),(7,5),(11,3),(11,5),(7,3,3),(13,9),(5,3),(49,3)):
        # ds[0] is a high-prime power, with all remaining components coprime.
        p=next(d for d in range(3,ds[0]+1) if ds[0]%d==0)
        n=prod(ds)
        for _ in range(5):
            b=tuple(rng.randrange(d) for d in ds)
            if not any(b): b=(1,)+b[1:]
            k=rng.randrange(2,min(p-1,(n-3)//2)+1)
            fiber+=check_fiber(ds,b,k)
            profiles+=1
    print('exact full-DP fiber contrasts:',fiber,'across',profiles,'profiles')
    print('scalar sum and high-prime checks:',sum_formula_checks())
    print('aligned cofactor sums:',aligned_checks())
    print('interior/outer digit geometry checks:',digit_checks())
