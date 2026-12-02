#!/usr/bin/env python3
"""Exact replay of local coset-match certificates; standard-library only."""
import json
from math import gcd, prod
from pathlib import Path
import sys


def prime64(n):
    if n < 2 or n >= 1 << 64:
        return False
    for p in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        if n % p == 0:
            return n == p
    d, s = n - 1, 0
    while d % 2 == 0:
        d //= 2
        s += 1
    # Deterministic Miller-Rabin for n < 2^64 (Jim Sinclair's seven bases).
    for a in (2, 325, 9375, 28178, 450775, 9780504, 1795265022):
        if a % n == 0:
            continue
        x = pow(a, d, n)
        if x == 1 or x == n - 1:
            continue
        for _ in range(s - 1):
            x = x*x % n
            if x == n - 1:
                break
        else:
            return False
    return True


def carryless(a, b):
    r = 0
    while b:
        if b & 1:
            r ^= a
        a <<= 1
        b >>= 1
    return r


def mul(a, b, p):
    r = carryless(a, b)
    while r.bit_length() >= p.bit_length():
        r ^= p << (r.bit_length() - p.bit_length())
    return r


def power(a, e, p):
    r = 1
    while e:
        if e & 1:
            r = mul(r, a, p)
        a = mul(a, a, p)
        e >>= 1
    return r


def check(entry):
    n, designated, factors = entry
    assert n >= 2 and 0 <= designated < len(factors)
    polynomials, periods, indexes = [], [], []
    for i, (d, p_hex, m_hex, primes, gen_hex, ts_hex) in enumerate(factors):
        p, m, gen = (int(s, 16) for s in (p_hex, m_hex, gen_hex))
        q = 1 << d
        assert p.bit_length() == d+1 and p & 1 and d >= 2
        assert 1 <= gen < q and 0 < m <= q-1 and (q-1) % m == 0
        assert len({r for r,e in primes}) == len(primes)
        assert all(prime64(r) and e > 0 for r,e in primes)
        assert prod(r**e for r,e in primes) == q-1
        # A generator of order q-1 exhausts all nonzero ring elements, proving
        # that the quotient is a field, hence that p is irreducible.
        assert power(gen, q-1, p) == 1
        assert all(power(gen, (q-1)//r, p) != 1 for r,e in primes)
        assert power(2, m, p) == 1
        assert all(power(2, m//r, p) != 1 for r,e in primes if m % r == 0)
        k = (q-1)//m
        z = power(gen,m,p)
        labels = {power(z,j,p) for j in range(1,k)}
        assert len(labels) == k-1 and 1 not in labels
        c = power(2, (-n) % m, p)
        J = power(2, (1-n) % m, p)
        assert c == J ^ 1 and c not in (0,1)
        avoid = i == designated
        if avoid:
            assert m > n-1
            forbidden = {power(2, (-j) % m, p) for j in range(n)}
        used = set()
        for h in ts_hex:
            t = int(h,16)
            assert 0 < t < q and t not in (1,2,3)
            assert power(t,m,p) == power(t^1,m,p) == 1
            a,b = power(t^2,m,p), power(t^3,m,p)
            assert a != b and a in labels and b in labels and a not in used and b not in used
            used.update((a,b))
            if avoid:
                assert mul(c,t,p) not in forbidden and mul(c,t^1,p) not in forbidden
        assert used == labels
        polynomials.append(p)
        periods.append(m)
        indexes.append(k)
    p = 1
    for f in polynomials:
        p = carryless(p,f)
    assert p == (1 << n) ^ 3
    assert all(gcd(a,b) == 1 for i,a in enumerate(periods) for b in periods[:i])
    pairs = (prod(k+1 for k in indexes)-2)//2
    return n, indexes, pairs


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Assertions must be enabled')
    path = Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('nonprimitive_coset_certificate.json')
    entries = json.loads(path.read_text())
    seen=set()
    count=0
    for entry in entries:
        n, indexes, pairs = check(entry)
        assert n not in seen and any(k>1 for k in indexes)
        seen.add(n)
        count += len(entry[2])
        print(n, indexes, pairs)
    print('PASS:',len(seen),'orders,',count,'irreducible-factor and multiplicative-order checks')
