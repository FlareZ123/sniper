#!/usr/bin/env python3
"""Exact finite diagnostics for inverse-seed full progression theorem.
Requires Python 3 and SymPy. Not a proof of the analytic sieve bound.
"""
from fractions import Fraction
from itertools import product
from math import gcd, isqrt, lcm, prod
from sympy import factorint, perfect_power, mobius, primerange


def ceil_log(x, a):
    e, y = 0, 1
    while y < x:
        e, y = e+1, y*a
    return e


def partitions(A):
    pp = [int(q)**int(v) for q, v in factorint(A).items()]
    for mask in product((0, 1), repeat=len(pp)):
        U = prod(q for q, z in zip(pp, mask) if z)
        yield U, A//U


def threshold_ok(A, n, s):
    X = A**s
    if X <= 4*A*A*(n+1):
        return False
    odd_ells = {int(l) for p in factorint(A) for l in factorint(int(p)-1)
                if l > 2}
    for U, V in partitions(A):
        if max(U, V)**(2*s) <= 16*(n+1)*X:
            return False
        for ell in odd_ells:
            if V == 1:
                continue
            assert U**ell != A
            if U**ell > A:
                if U**(s*ell) <= (2*A)**ell*(n+1)*X:
                    return False
            elif V**(s*ell) <= ell**ell*((n+1)*X)**(ell-1):
                return False
    return True


def inverse_seed(A, n, k, h, r):
    a0 = 2
    while not threshold_ok(A, n, a0):
        a0 += 1
    R = 2**len(factorint(A))
    d = ceil_log(n+1, A)-1
    L = R*(d+1)+(R+1)*(k+h)
    S = max(a0, L+ceil_log(4*n, A)+1)
    bad = set()
    for a in range(S, S+L+1):
        X = A**a
        if any(isqrt(X*i-1)**2 == X*i-1 for i in range(1, n+1)):
            bad.add(a)
    for s in range(S+k-1, S+L+1):
        if (s+r) % h == 0 and not bad.intersection(range(s-k+1, s+1)):
            return s
    raise AssertionError("inverse-seed spacing failed")


def full_certificate(A, n, k, h, r, D=7):
    s = inverse_seed(A, n, k, h, r)
    T, cert, short = h, [], 0
    for j in range(k):
        for i in range(-n, n+1):
            if not i:
                continue
            value = abs(1+A**(s-j)*i)
            f = {int(q): int(v) for q, v in factorint(value).items()}
            assert prod(q**v for q, v in f.items()) == value
            assert gcd(*f.values()) == 1
            q0 = next((q for q, v in f.items() if q <= D and v == 1), None)
            if q0 is not None:
                f, short = {q0: 1}, short+1
            for q, v in f.items():
                T = lcm(T, q**v*(q-1))
            cert.append((j, i, f))
    lower = s+ceil_log(4*(n+1), A)+2
    m = lower+(-s-lower) % T
    assert (m-r) % h == 0 and m >= 2
    assert m < lower+T
    checks = 0
    for u in range(3):
        for j, i, f in cert:
            for q, v in f.items():
                mod = q**(v+1)
                assert pow(A, m+T*u+s, mod) == 1
                res = (pow(A, m+T*u+j, mod)+i) % mod
                assert res % q**v == 0 and res != 0
                checks += 1
    return checks, short, T.bit_length()


def sieve_diagnostic(A, a, n, D):
    primes = [int(q) for q in primerange(2, D+1) if A % q]
    ds = [d for d in range(1, D+1) if gcd(A, d) == 1 and mobius(d)]
    factors = {d: [q for q in primes if d % q == 0] for d in ds}
    g = {d: prod((Fraction(q-1, q*q) for q in factors[d]), start=Fraction(1))
         for d in ds}
    H = {d: prod((Fraction(q*q-q+1, q-1) for q in factors[d]), start=Fraction(1))
         for d in ds}
    G = sum((1/H[d] for d in ds), Fraction(0))
    y = {d: Fraction(int(mobius(d)), 1)/(H[d]*G) for d in ds}
    lam = {d: sum((int(mobius(r//d))*y[r] for r in ds if r % d == 0),
                  Fraction(0))/g[d] for d in ds}
    assert lam[1] == 1 and all(abs(lam[d]) <= d*d for d in ds)
    Q = sum((lam[d]*lam[e]*g[d]*g[e]/g[gcd(d, e)]
             for d in ds for e in ds), Fraction(0))
    assert Q == 1/G
    survived, square_sum = 0, Fraction(0)
    for i in range(-n, n+1):
        val = 1+A**a*i
        selected = {q for q in primes if val % q == 0 and val % (q*q) != 0}
        survived += not selected
        square_sum += sum((lam[d] for d in ds if set(factors[d]) <= selected),
                          Fraction(0))**2
    assert survived <= square_sum
    assert square_sum <= Fraction(2*n+1, 1)/G+D**8


def main():
    rows = checks = max_bits = 0
    for A, n, k, h in product((2,3,4,5,6,7,8,9,10,12,15,21,30,35,77),
                                (1,3,8,20), (1,3), (1,3)):
        for r in range(h):
            s = inverse_seed(A, n, k, h, r)
            rows += 1
            for j in range(k):
                for i in range(-n, n+1):
                    if i:
                        v = abs(1+A**(s-j)*i)
                        assert v > 1 and gcd(v, A) == 1 and not perfect_power(v)
                        checks += 1
                        max_bits = max(max_bits, v.bit_length())
    print("seed rows, exact nonpower checks, max bits:", rows, checks, max_bits)
    rows = checks = short = max_bits = 0
    for A, n, k, h in product((2,3,4,5,8,9), (1,3,6), (1,2), (1,2)):
        c, sh, bits = full_certificate(A, n, k, h, h-1)
        rows += 1
        checks += c
        short += sh
        max_bits = max(max_bits, bits)
    print("certificate rows, modular checks, short witnesses, max period bits:",
          rows, checks, short, max_bits)
    rows = 0
    for A, a, n, D in product((2,3,6,35), (2,7), (10,80), (4,8,12)):
        sieve_diagnostic(A, a, n, D)
        rows += 1
    print("exact Selberg quadratic and survivor checks:", rows)


if __name__ == "__main__":
    main()
