#!/usr/bin/env python3
"""Exact replay of the norm reduction and elementary residue/unit bounds."""
from argparse import ArgumentParser
from fractions import Fraction
from math import gcd, isqrt
from check_all_prefix_agent50 import ratio_rows, divisors


def squarefree_part(n):
    k = s = 1
    p = 2
    while p*p <= n:
        c = 0
        while n % p == 0:
            n //= p
            c += 1
        k *= p**(c//2)
        s *= p**(c % 2)
        p = 3 if p == 2 else p+2
    return k, s*n


def omega(n):
    c = 0
    p = 2
    while p*p <= n:
        if n % p == 0:
            c += 1
            while n % p == 0:
                n //= p
        p = 3 if p == 2 else p+2
    return c + (n > 1)


def check_rows(rmax):
    seen = set()
    for r in range(1, rmax+1):
        g = gcd(r, 2)
        a, e = r//g, 2//g
        for D, ell in ratio_rows(r):
            frac = Fraction(r*r-4*ell, r*r)
            q,p = frac.numerator, frac.denominator
            A,B = a*a//p,(a+e)**2//q
            assert p*A == a*a and q*B == (a+e)**2
            u,v = p-q,B-A
            N = u*v
            x,y = p*v,u*A
            z,t = x+y,2*a+e
            assert u > 0 and v > 0 and N < x == e*e*D
            assert x-y == e*t+N and x*y == N*a*a
            assert z*z == (e*e+N)*(t*t+N) and z < 2*e*e*D
            k,s = squarefree_part(e*e+N)
            assert k*k*s == e*e+N and z % (k*s) == 0
            w = z//(k*s)
            assert w > k and t*t-s*w*w == -N
            assert gcd(s,N) == gcd(s,e*e)
            assert t*t-e*e == s*(w*w-k*k)
            assert (z+e*t+N)//2 == x and (z-e*t-N)//2 == y
            assert x % v == 0 and y % u == 0 and x//v == p and y//u == A
            key = e,k,s,w,u
            assert key not in seen, key
            seen.add(key)
    return len(seen)


def check_residues(nmax, tmax):
    roots_checked = unit_pairs = 0
    for e in (1,2):
        for L in range(1,nmax+1):
            c = sum((r*r-e*e) % L == 0 for r in range(L))
            assert c <= 8*2**omega(L)
            roots_checked += 1
        for N in range(1,nmax+1):
            k,s = squarefree_part(N+e*e)
            assert gcd(s,N) == gcd(s,e*e)
            divis = [g for g in divisors(N) if N%(g*g)==0]
            assert sum(2**omega(N//(g*g)) for g in divis) == len(divisors(N))
            for g in divis:
                n = N//(g*g)
                c = sum((r*r-s)%n == 0 for r in range(n))
                assert c <= 4*2**omega(n)
                roots_checked += 1
            if s == 1:
                continue
            old = {}
            for t in range(1,tmax+1):
                a,b = divmod(t*t+N,s)
                if b or isqrt(a)**2 != a:
                    continue
                w = isqrt(a)
                g = gcd(t,w)
                T,W,n = t//g,w//g,N//(g*g)
                assert gcd(W,n) == 1
                r = T*pow(W,-1,n)%n if n>1 else 0
                key = g,r
                if key in old:
                    T0,W0 = old[key]
                    Xnum,Ynum = s*W*W0-T*T0, T*W0-T0*W
                    assert Xnum%n == 0 and Ynum%n == 0
                    X,Y = Xnum//n,Ynum//n
                    assert X*X-s*Y*Y == 1 and X >= 2 and Y > 0
                    unit_pairs += 1
                old[key] = (T,W)
    return roots_checked, unit_pairs


def main():
    ap = ArgumentParser()
    ap.add_argument('--rmax',type=int,default=512)
    ap.add_argument('--nmax',type=int,default=256)
    ap.add_argument('--tmax',type=int,default=2000)
    args = ap.parse_args()
    rows = check_rows(args.rmax)
    roots, pairs = check_residues(args.nmax,args.tmax)
    print('PASS',rows,'injective norm rows through r',args.rmax, ';',roots,'residue counts;',pairs,'successive norm-unit ratios')


if __name__ == '__main__':
    main()
