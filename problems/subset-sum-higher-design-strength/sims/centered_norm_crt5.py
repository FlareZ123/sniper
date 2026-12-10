#!/usr/bin/env python3
"""Exact divisor-CRT solver for one centered scalar profile (d,p,h).

The solver is exhaustive when the supplied prime factorization is complete.
Default factor acquisition uses exact trial division; optional --sympy is
for exploratory large profiles (do not certify unproved primality claims).
"""
from fractions import Fraction
from math import gcd, isqrt
from itertools import product
import argparse
import random


def trial_factor(n):
    out = {}
    q = 2
    while q*q <= n:
        if n % q == 0:
            a = 0
            while n % q == 0:
                n //= q
                a += 1
            out[q] = a
        q = 3 if q == 2 else q+2
    if n > 1:
        out[n] = 1
    return out


def shape(d, p, h):
    assert d >= 3 and p >= d*d+2 and d % 2 == p % 2 == 1 and h >= 1
    m = d*p**h
    P = p**(h+1)
    M = m-2
    N = d*P+M
    C = gcd(p-1, (d-1)*(d-2))
    cm, cn = gcd(C, M), gcd(C, N)
    assert gcd(M, N) == gcd(P, M) == gcd(P, N) == 1
    assert cm*cn == C
    return m, P, M, N, C, M//cm, N//cn


def scalar(d, p, h, u, l):
    m = d*p**h
    a, b = p-1, d*d
    while a % d == 0:
        a //= d
        b *= d
    return (2 <= u <= p-2 and 1 <= l < m and u % b == l % d == 0
            and (2*l-u+1) % p == 0
            and u*(u-1)*(d-1)*(d-2) % (p-1) == 0
            and u*(u-1)*(m-1)*(m-2) == (p-1)*l*((p+2*u)*m-4*u-2*p*l))


def reconstruct(d, p, h, a, info):
    m, P, M, N, C, _, _ = info
    E = Fraction(d*d*a*(a+P), M*N)
    if C % E.denominator or E.numerator % (d*d):
        return []
    Uprod = E*(p-1)
    if Uprod.denominator != 1:
        return []
    delta = p*p-4*Uprod.numerator
    if delta < 0:
        return []
    v = isqrt(delta)
    if v*v != delta:
        return []
    out = set()
    for sv, sw in product((-1, 1), repeat=2):
        n = p+sv*v
        if n % 2:
            continue
        u = n//2
        U = sw*d*(2*a+P)
        n = U+m*(p+2*u)
        if n % 4:
            continue
        w = n//4
        if (w-u) % p:
            continue
        l = (w-u)//p
        if scalar(d,p,h,u,l):
            out.add((u,l))
    return sorted(out)


def norm_crt(d, p, h, factor=trial_factor):
    """Return exact scalar roots and diagnostic counts.

    factor(n) must return the *complete* prime factorization as {q: exponent}.
    The arithmetic checks are exact even when the factor acquisition is external.
    """
    info = shape(d,p,h)
    m,P,M,N,C,M0,N0 = info
    powers = []
    for n in (M0,N0):
        fac = factor(n)
        blocks = [int(q)**int(a) for q,a in fac.items()]
        v = 1
        for q in blocks:
            assert q > 1 and gcd(v,q) == 1
            v *= q
        assert v == n
        powers.extend(blocks)
    D = M0*N0
    assert 4*D > 5*P
    counts = dict(partitions=0, size=0, crt=0, roots=0)
    roots = set()
    # The cofactor theorem for M and N forces both effective factors
    # to be nontrivially split. Use no such optimization here: this code
    # checks every allocation, relying only on the norm and CRT lemma.
    def walk(i, A, B):
        if 4*A >= P or 4*B >= 5*P:
            return
        if i == len(powers):
            counts['partitions'] += 1
            assert A*B == D and gcd(A,B)==1
            counts['size'] += 1
            x = (-P*pow(A,-1,B)) % B if B > 1 else 0
            a = A*x
            if not (0 < 4*a < P) or not (N < d*(a+P)):
                return
            counts['crt'] += 1
            sols = reconstruct(d,p,h,a,info)
            roots.update(sols)
            counts['roots'] += len(sols)
            return
        q = powers[i]
        walk(i+1,A*q,B)
        walk(i+1,A,B*q)
    walk(0,1,1)
    return sorted(roots), counts


def literal_u(d,p,h):
    """Independent exact per-u quadratic solver for testing only."""
    m = d*p**h
    step = d*d
    a = p-1
    while a % d == 0:
        a //= d
        step *= d
    out = set()
    for u in range(step,p-1,step):
        if u*(u-1)*(d-1)*(d-2) % (p-1):
            continue
        A = 2*p*(p-1)
        B = -(p-1)*((p+2*u)*m-4*u)
        C = u*(u-1)*(m-1)*(m-2)
        D = B*B-4*A*C
        if D < 0:
            continue
        q = isqrt(D)
        if q*q != D:
            continue
        for n in (-B-q,-B+q):
            if n % (2*A) == 0:
                l = n//(2*A)
                if scalar(d,p,h,u,l):
                    out.add((u,l))
    return sorted(out)


def test():
    # Small exact factorization and independent quadratic comparisons.
    primes = [n for n in range(3,350) if trial_factor(n)=={n:1}]
    count=0
    crt=0
    for d in primes:
        for p in primes:
            if p < d*d+2:
                continue
            for h in (1,2):
                got, c=norm_crt(d,p,h)
                want=literal_u(d,p,h)
                assert got==want,(d,p,h,got,want)
                count+=1
                crt+=c['crt']
    print('exact self-test',count,'profiles,',crt,'CRT candidates')


def sample(n):
    from sympy import nextprime, factorint
    rng = random.Random(427605)
    totals = dict(partitions=0,size=0,crt=0,roots=0)
    for _ in range(n):
        d = int(nextprime(rng.randrange(2050,5000)))
        p = int(nextprime(rng.randrange(d*d+2,4*d*d)))
        h = 1
        got,c = norm_crt(d,p,h,factorint)
        assert not got, (d,p,h,got)
        for k,v in c.items():
            totals[k]+=v
    print('exploratory sample',n,'large deletion-prime profiles:',totals)


if __name__ == '__main__':
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('d',type=int,nargs='?')
    ap.add_argument('p',type=int,nargs='?')
    ap.add_argument('h',type=int,nargs='?',default=1)
    ap.add_argument('--sympy',action='store_true')
    ap.add_argument('--self-test',action='store_true')
    ap.add_argument('--sample',type=int,default=0)
    args=ap.parse_args()
    if args.self_test:
        test()
    elif args.sample:
        sample(args.sample)
    else:
        if args.d is None or args.p is None:
            ap.error('provide d p [h] or --self-test or --sample N')
        if args.sympy:
            from sympy import factorint
            factor=factorint
        else:
            factor=trial_factor
        print(norm_crt(args.d,args.p,args.h,factor))
