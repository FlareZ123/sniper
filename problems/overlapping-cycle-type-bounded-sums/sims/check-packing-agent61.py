#!/usr/bin/env python3
"""Independent exact regression for signed-integer formula (not the proof).
Run with Python 3; no nonstandard packages. The direct evaluator substitutes
x+y-t and xy into the recurrence first and integrates explicit t monomials.
"""
from collections import Counter, defaultdict
from fractions import Fraction
from math import comb, factorial, prod
from random import Random


def ps(n, h, p):
    if n == 0:
        return 2
    s, t = 2, h
    for _ in range(1, n):
        s, t = t, h*t - p*s
    return t


def digit(base, K, z, j):
    return ((z + (K*base**(j-1) if j else 0)) // base**j + K) % base - K


def norm(parts, m, a, b):
    return Fraction(m, comb(a+m-1, m-1)*comb(b+m-1, m-1)*prod(parts)*
                    prod(factorial(c) for c in Counter(parts).values()))


def packed(parts, m, a, b):
    if m == 0:
        return Fraction(sorted(parts) == sorted((a, b)))
    N = sum(parts)
    assert N == a+b+m and min(parts) >= 1
    B = N-len(parts)
    H, F = B+1, factorial(B+1)
    M = B+H*(B//2)
    weights = []
    for i in range(M+1):
        v, u = divmod(i, H)
        d = a+b-2*v
        if v > min(a, b) or d > u:
            weights.append(0)
        else:
            j = u-d
            weights.append((-1)**j*comb(u, d)*comb(d, a-v)*(F//(j+1)))
    K = 4**N*sum(map(abs, weights))
    base = 2*K+2
    p = base**H
    Q = prod(ps(L, base+1, p)-ps(L, base, p) for L in parts)
    R = 0
    for w in weights:
        R = R*base+w
    return norm(parts, m, a, b)*Fraction(digit(base, K, Q*R, M), F)


def direct(parts, m, a, b):
    if m == 0:
        return Fraction(sorted(parts) == sorted((a, b)))
    def add(P, Q, sign=1):
        R = defaultdict(int, P)
        for e, c in Q.items():
            R[e] += sign*c
        return {e:c for e,c in R.items() if c}
    def mul(P, Q):
        R = defaultdict(int)
        for (x,y,t), c in P.items():
            for (X,Y,T), C in Q.items():
                if x+X <= a and y+Y <= b:
                    R[x+X,y+Y,t+T] += c*C
        return {e:c for e,c in R.items() if c}
    def S(n, eps):
        H = {(1,0,0):1,(0,1,0):1,(0,0,1):-1,(0,0,0):eps}
        H = {e:c for e,c in H.items() if c and e[0] <= a and e[1] <= b}
        P = {(1,1,0):1} if a and b else {}
        s, t = {(0,0,0):2}, H
        if n == 0:
            return s
        for _ in range(1,n):
            s, t = t, add(mul(H,t),mul(P,s),-1)
        return t
    R = {(0,0,0):1}
    for n in parts:
        R = mul(R,add(S(n,1),S(n,0),-1))
    ans = sum((Fraction(c,t+1) for (x,y,t),c in R.items() if (x,y)==(a,b)),Fraction())
    return norm(parts,m,a,b)*ans


def run():
    rng = Random(611313)
    for _ in range(1000):
        cs = [rng.randrange(-100,101) for _ in range(rng.randrange(1,24))]
        K = sum(map(abs,cs)) + rng.randrange(20)
        base = 2*K+2
        z = sum(c*base**i for i,c in enumerate(cs))
        for j,c in enumerate(cs):
            assert digit(base,K,z,j)==c
    tests = [((2,2),0,2,2),((4,),0,2,2),((1,1,1,1),4,0,0),((4,),4,0,0),
             ((9,),1,4,4),((1,)*9,1,4,4),((1,4,5),4,3,3),((2,)*4,4,2,2)]
    for _ in range(600):
        N = rng.randrange(2,31)
        m = rng.randrange(1,N+1)
        a = rng.randrange(N-m+1)
        b = N-m-a
        if min(a+m,b+m)<2:
            continue
        p = []
        left = N
        while left:
            n = rng.randrange(1,left+1)
            p.append(n)
            left -= n
        tests.append((tuple(sorted(p)),m,a,b))
    for parts,m,a,b in tests:
        q = packed(parts,m,a,b)
        assert 0 <= q <= 1, (parts,m,a,b,q)
        assert q == direct(parts,m,a,b), (parts,m,a,b,q)
    assert packed((9,),1,4,4)==1
    assert packed((1,1,1,1),4,0,0)==Fraction(1,6)
    print(f'PASS: 1000 signed-polynomial digit tests, {len(tests)} exact probability comparisons')


if __name__ == '__main__':
    run()
