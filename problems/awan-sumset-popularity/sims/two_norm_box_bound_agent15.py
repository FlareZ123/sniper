#!/usr/bin/env python3
"""Exact regression for the two-norm split-modulus box bound."""
from functools import lru_cache

@lru_cache(None)
def factor(n):
    out = {}
    p = 2
    while p * p <= n:
        if n % p == 0:
            e = 0
            while n % p == 0:
                n //= p
                e += 1
            out[p] = e
        p += 1 if p == 2 else 2
    if n > 1:
        out[n] = out.get(n, 0) + 1
    return tuple(sorted(out.items()))

def B(n):
    return (n + 1) * (n + 2) * (n + 3) * (n + 4) // 24

def inert_radical(n, prime_test):
    result = 1
    for p, e in factor(n):
        if prime_test(p):
            if p == 5 and e != 2:
                return None
            if e & 1:
                return None
            result *= p ** (e // 2)
    return result

def block_subset_products(n):
    ds = [1]
    for p, e in factor(n):
        q = p ** e
        ds += [d * q for d in ds]
    return ds

def box_bound(h, D):
    m, N = 12 * D + 1, 384 * D + 7
    P = inert_radical(m, lambda p: p % 4 == 3)
    Q = inert_radical(N, lambda p: p % 8 in (3, 5))
    if P is None or Q is None:
        return 0, P, Q
    for p, _ in factor(P):
        if pow(5, (p - 1) // 2, p) != 1:
            return 0, P, Q
    for p, _ in factor(Q):
        if p != 5 and pow(5, (p - 1) // 2, p) != 1:
            return 0, P, Q
    c = 5 if Q % 5 == 0 else 1
    Qp = Q // c
    L = (h + 99) // 100
    T = 2 * (h - L)
    total = 0
    for A in block_subset_products(Qp):
        MU = P * c * A
        MV = P * c * (Qp // A)
        total += (T // MU + 1) * (T // MV + 1)
    return (4 ** len(factor(P))) * total, P, Q

def run(H=100):
    checked_levels = checked_pairs = 0
    for h in range(1, H + 1):
        levels = {}
        for a in range((h + 99) // 100, h + 1):
            for b in range(max(a, h + 1 - a), h + 1):
                levels.setdefault(B(a) + B(b), []).append((a, b))
                checked_pairs += 1
        for D, pairs in levels.items():
            bound, P, Q = box_bound(h, D)
            if bound < len(pairs):
                raise AssertionError((h, D, len(pairs), bound, P, Q))
            m, N = 12 * D + 1, 384 * D + 7
            p_expected = inert_radical(m, lambda p: p % 4 == 3)
            q_expected = inert_radical(N, lambda p: p % 8 in (3, 5))
            if p_expected is None or q_expected is None:
                raise AssertionError(("odd inert valuation", h, D))
            for a, b in pairs:
                U, V = 2 * a + 5, 2 * b + 5
                if (U * U - 5) % p_expected or (V * V - 5) % p_expected:
                    raise AssertionError(("Gaussian divisibility", h, D, a, b))
                if (U * V) % q_expected:
                    raise AssertionError(("Pell divisibility", h, D, a, b))
            checked_levels += 1
    print(f"PASS: h<= {H}; {checked_levels} represented levels; {checked_pairs} admissible pairs")

if __name__ == "__main__":
    run()
