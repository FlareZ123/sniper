#!/usr/bin/env python3
"""Exact regression tests for the contact-depth Frobenius-defect identity."""
from math import isqrt
def is_prime(n):
    return n >= 2 and all(n % d for d in range(2, isqrt(n) + 1))
def geometric_sum(x, y, q, modulus):
    return sum(pow(x, q-1-i, modulus) * pow(y, i, modulus) for i in range(q)) % modulus
def valuation_mod(a, p, precision):
    a %= p**precision
    if a == 0: return precision
    e = 0
    while a % p == 0:
        e += 1
        a //= p
    return e
def check_degree_one_rows():
    checked, precision = 0, 4
    for p in range(7, 250):
        if not is_prime(p): continue
        modulus, q = p**precision, p
        for t in range(2, p-1):
            s = ((t-1) * pow(t+1, -1, p)) % p
            T, S = pow(t, p**(precision-1), modulus), pow(s, p**(precision-1), modulus)
            assert pow(T, p, modulus) == T and pow(S, p, modulus) == S
            B = (S*(T+1) - (T-1)) % modulus
            assert B % p == 0
            z, w = s*pow(t, -1, p) % p, (-t*s) % p
            lam = (2-z-pow(z, -1, p)) % p
            if z in (1,p-1) or w in (1,p-1) or lam in (0,4%p,(-4)%p): continue
            X, Y = S*(T+1) % modulus, (T-1) % modulus
            G = geometric_sum(X,Y,q,modulus)
            F = (S*(pow(T+1,q,modulus)-(T+1)) - (pow(T-1,q,modulus)-(T-1))) % modulus
            assert F == B*(G-1) % modulus
            assert (G-1) % p == p-1
            assert valuation_mod(F,p,precision) == valuation_mod(B,p,precision)
            checked += 1
    return checked
def check_old_identity_counterexample():
    p, q, m, T, S = 11, 11, 11**3, 596, 1170
    B = (S*(T+1)-(T-1)) % m
    F = (S*(pow(T+1,q,m)-(T+1))-(pow(T-1,q,m)-(T-1))) % m
    assert (B,F,(pow(B,q,m)-B)%m) == (451,517,880)
    assert F != (pow(B,q,m)-B) % m
if __name__ == "__main__":
    check_old_identity_counterexample()
    n = check_degree_one_rows()
    print(f"PASS: {n} allowed degree-one rows; exact valuation equality mod p^4; p=11 regression rejects B^q-B=F")
