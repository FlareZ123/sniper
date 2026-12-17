#!/usr/bin/env python3
"""Independent exact-arithmetic audit of the corrected cofactor bound.

The finite grid is a consistency check, not a proof of the prime-pair theorem.
"""
from math import gcd

def is_prime(n: int) -> bool:
    if n < 2:
        return False
    if n % 2 == 0:
        return n == 2
    d = 3
    while d * d <= n:
        if n % d == 0:
            return False
        d += 2
    return True

def v2(n: int) -> int:
    assert n > 0
    s = 0
    while n % 2 == 0:
        n //= 2
        s += 1
    return s

def endpoint_regressions() -> None:
    examples = [
        (47, 47, 1, 4419, 4513, False, True),
        (83, 16, 1, 2657, 2823, True, False),
    ]
    for e, k, t, p, q, p_divides, q_divides in examples:
        assert p == 1 + 2 * e * k and q == p + 2 * e
        assert ((2**e + t) % p == 0) is p_divides
        assert ((2**e - t) % q == 0) is q_divides
        assert not (p_divides and q_divides)
    assert not is_prime(4419) and is_prime(4513)
    assert is_prime(2657) and not is_prime(2823)

def audit_pair(e: int, k: int, t: int, p: int, q: int) -> None:
    assert e >= 3 and e % 2 == 1 and k >= 1 and t in (-1, 1)
    assert p == 1 + 2 * e * k and q == p + 2 * e
    assert gcd(p, q) == 1 and is_prime(p) and is_prime(q)
    assert (2**e + t) % p == 0 and (2**e - t) % q == 0
    A, B = (2**e + t) // p, (2**e - t) // q
    assert A > 0 and B > 0 and A % 2 == B % 2 == 1
    U = (p + q) // 2
    V, W = (A - B) // 2, (A + B) // 2
    assert U > 0 and U % 2 == 0
    assert V > 0 and V % 2 == 0 and W > 0 and W % 2 == 1
    assert U * V - e * W == t
    assert U * W - e * V == 2**e
    assert p * q == U * U - e * e
    assert p * q * V == e * 2**e + t * U
    m, rem = divmod(V - t, e)
    assert rem == 0 and m > 0 and m % 2 == 1
    r = 2 * k + 1
    assert W == U * m + t * r
    s = v2(U)
    assert s == v2(V) < e
    numerator = e * 2**e + t * U
    assert p * q <= numerator // max(e + t, 2**s)
    if t == 1:
        assert p * q <= 2**e
    else:
        assert p * q <= (e * 2**e - 1) // (e - 1)
    assert (m - (2**e - t * r)) % e == 0
    modulus2 = 2 ** (s + 1)
    inv_e = pow(e, -1, modulus2)
    assert (m - (2**s - t * inv_e)) % modulus2 == 0
    modulus = e * modulus2
    a = (2**e - t * r) % e
    b = (2**s - t * inv_e) % modulus2
    m0 = (a + e * (((b - a) * inv_e) % modulus2)) % modulus
    if m0 == 0:
        m0 = modulus
    assert m >= m0
    assert p * q <= numerator // max(e * m0 + t, 2**s)

def audit_grid() -> None:
    checked = hits = prime_hits = 0
    for e in range(3, 32, 2):
        for k in range(1, 101):
            p = 1 + 2 * e * k
            q = p + 2 * e
            U = (p + q) // 2
            for t in (-1, 1):
                pair_condition = (2**e + t) % p == 0 and (2**e - t) % q == 0
                single_condition = (e * 2**e + t * U) % (p * q) == 0
                assert pair_condition == single_condition
                checked += 1
                if pair_condition:
                    hits += 1
                    if is_prime(p) and is_prime(q):
                        audit_pair(e, k, t, p, q)
                        prime_hits += 1
    assert checked == 3000
    print(f"PASS: {checked} divisibility-equivalence cases; {hits} pair hits, {prime_hits} prime-pair witnesses")

if __name__ == "__main__":
    endpoint_regressions()
    audit_grid()
    print("PASS: Agent14 endpoint examples correctly classified; conditional pointwise/CRT audit ready")
