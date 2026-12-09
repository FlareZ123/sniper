#!/usr/bin/env python3
"""Exact diagnostics for the aligned sandwich decrement theorem.

No finite scan is used as the proof of the unbounded theorem.
"""
from fractions import Fraction as F
from functools import lru_cache
from math import comb
from random import Random
from collections import Counter


@lru_cache(None)
def C(n, k):
    return comb(n, k) if 0 <= k <= n else 0


def vp_int(x, p):
    assert x != 0
    v = 0
    while x % p == 0:
        x //= p
        v += 1
    return v


def vp(x, p):
    x = F(x)
    return (vp_int(x.numerator, p) - vp_int(x.denominator, p)
            if x else float('inf'))


def mod(x, p, k):
    x = F(x)
    assert vp(x, p) >= 0
    m = p**k
    return x.numerator * pow(x.denominator, -1, m) % m


@lru_cache(None)
def kernel(p, h):
    L, q = 0, 1
    while q*p <= h-1:
        L, q = L+1, q*p
    H, H2, R = F(0), F(0), F(0)
    for i in range(1, h):
        u = F(q, i)
        H += u
        H2 += u*u
        R += u*H
    assert 2*R == H*H+H2
    j0 = (h-1)//q
    rho = sum(pow(i, -1, p)*sum(pow(j, -1, p)
              for j in range(1, i+1)) for i in range(1, j0+1)) % p
    assert mod(R, p, 1) == rho
    if p == 2:
        assert rho == 1
    return L, q, R, vp(R, p)


def decrement(a, b, h):
    ca, cb = C(2*a, a), C(2*b, b)
    T = sum(C(2*a-i-1, a-1)*(C(2*b+i, b)-cb) +
            C(2*b-i-1, b-1)*(C(2*a+i, a)-ca)
            for i in range(1, h))
    return T, ca*cb


def compressed_U(p, m, a, k):
    q, S = p**(m-k+1), p**(k-1)
    modulus = p**k
    def product(n, z):
        result = 1
        for j in range(1, n+1):
            result = result * mod(1-F(z, j), p, k) % modulus
        return result
    P = product((a-1)//q, S)
    Q = product((2*a-1)//q, 2*S)
    U = P*P*pow(Q, -1, modulus) % modulus
    if p == 2:
        assert U == P
    return U


def check(p, a, b, h, tally, prime_power_m=None):
    L, q, R, w = kernel(p, h)
    ra, rb = vp(a, p), vp(b, p)
    r, m = min(ra, rb), vp(a+b, p)
    e = r-L
    assert e >= 1
    delta = int(p == 2)
    D = min(m-L, 2*e)-delta
    T, B = decrement(a, b, h)
    assert T > 0
    scaled = -F(T*q*q, B*a*b)
    assert vp(scaled-R, p) >= D
    tally['error_bound'] += 1
    if D > w:
        assert vp(T, p) == vp(B, p)+ra+rb-2*L+w
        tally['exact_valuation'] += 1
        if w:
            tally['positive_kernel_valuation'] += 1
    if prime_power_m is None:
        return
    assert m == prime_power_m and a+b == p**m and a <= b and ra == rb
    cs = C(2*(a+b), a+b)
    U = -F(B*a, cs*(a+b))
    assert vp(cs, p) == delta and vp(U, p) == 0 and mod(U, p, 1) == 1
    assert vp(B, p) == m-r+delta
    tally['central_unit'] += 1
    if D <= w:
        return
    Z = F(T, cs*p**(m+r-2*L))/R
    assert vp(Z, p) == 0
    assert vp(T, p) == m+r+delta-2*L+w
    tally['prime_power_valuation'] += 1
    for k in range(1, min(D-w, m-r)+1):
        Uc = compressed_U(p, m, a, k)
        assert mod(U, p, k) == Uc
        assert mod(Z, p, k) == (-a//p**r)*Uc % p**k
        tally['compressed_residue'] += 1


def main():
    tally = Counter()
    rng = Random(420098)
    primes = (2, 3, 5, 7, 11, 13, 17, 19)
    # Exhaustive small aligned arguments, including unequal valuations and
    # the borderline D=0 where no unit conclusion is available.
    for p in primes:
        for a in range(p, 81, p):
            for b in range(a, 81, p):
                for h in range(2, p**min(vp(a,p),vp(b,p))+1):
                    check(p, a, b, h, tally)
    # Explicit larger examples at diverse p-adic depths, including cases
    # where rho=0 and the positive exact valuation w is still resolved.
    for p in primes:
        for _ in range(220):
            r = rng.randrange(1, 5)
            a = p**r*rng.randrange(1, 8)
            b = p**r*rng.randrange(1, 8)
            if max(a,b)>2500:
                continue
            h = rng.randrange(2, min(p**r, 80)+1)
            check(p, a, b, h, tally)
    # Prime-power totals, all aligned splits through a bounded range, with
    # exact residue checks at every allowed k for a reproducible sample.
    for p in primes:
        m = 2
        while p**m <= 1800:
            s = p**m
            for a in range(p, s//2+1, p):
                r = vp(a,p)
                bound = min(p**r, 55)
                hs = {2, bound, rng.randrange(2,bound+1)}
                for h in sorted(hs):
                    check(p, a, s-a, h, tally, m)
            m += 1
    # At the actual ordinary sign crossing of these two splits, previous
    # mod-2/mod-4 flags agree, but the new exact valuations differ.
    s, a, c, h = 1024, 128, 192, 46
    t1,_ = decrement(a,s-a,h)
    t2,_ = decrement(c,s-c,h)
    assert (vp(t1,2),vp(t2,2)) == (8,7)
    assert decrement(c,s-c,h-1)[0] < decrement(a,s-a,h-1)[0]
    assert t2 > t1
    tally['crossing_example'] += 1
    # Fixed-edge limiting coefficient: the numerator has a unique term of
    # minimal dyadic valuation, including the first index at the lowbit.
    for t in range(1, 257):
        r = vp(t, 2)
        n = 2**(2*t+1)
        c_t = C(2*t,t)
        for h in range(2, 2**r+2):
            i = h-1
            n = (2*n - 2**h*(2**i-1)*C(2*t-i-1,t-1)
                 - (C(2*t+i,t)-c_t))
            L = i.bit_length()-1
            expected = (t.bit_count()+r-L if i < 2**r
                        else t.bit_count()-vp(t//2**r+1,2))
            assert vp(n,2) == expected
            tally['edge_limit_valuation'] += 1
        if t < 256:
            assert (2*(t+1)-(t+1).bit_count()-vp(t+1,2) -
                    (2*t-t.bit_count()-r)) == 1+r
            tally['edge_order_identity'] += 1
    print('PASS', dict(sorted(tally.items())))


if __name__ == '__main__':
    main()
