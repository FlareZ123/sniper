#!/usr/bin/env python3
"""Independent exact regression for the prime-discriminant proof.

Checks finite consequences of the level-15 character identity, exact-order
Möbius parity, and the reduced-form bound used to remove old prime fields.
These checks do not replace the Deuring/modular-curve or ring-class proofs.
"""
from math import gcd, isqrt

def trace_sequence(limit):
    a = [2, 1]
    for _ in range(limit - 1):
        a.append(a[-1] - 2 * a[-2])
    return a[:limit + 1]

def sector_counts(d, a):
    q = 1 << d
    numerators = (q - 3 + a[d], q - 1 - a[d], q - 1 - a[d], q + 1 + a[d])
    assert all(x % 4 == 0 for x in numerators), (d, numerators)
    u = tuple(x // 4 for x in numerators)
    assert sum(u) == q - 1
    assert 2 * (u[0] + u[1]) == q - 2
    assert 2 * (u[0] + u[2]) == q - 2
    assert 4 * u[0] == q - 3 + a[d]
    return u

def factor(n):
    out = []
    p = 2
    while p * p <= n:
        if n % p == 0:
            e = 0
            while n % p == 0:
                n //= p
                e += 1
            out.append((p, e))
        p += 1
    if n > 1:
        out.append((n, 1))
    return out

def divisors_from_factorization(fs):
    ds = [1]
    for p, e in fs:
        ds = [d * p**j for d in ds for j in range(e + 1)]
    return sorted(ds)

def mobius(n):
    fs = factor(n)
    if any(e > 1 for _, e in fs):
        return 0
    return -1 if len(fs) % 2 else 1

def reduced_class_number(D):
    """Count reduced primitive forms of discriminant -D (D prime, 7 mod 8)."""
    count = 0
    for a in range(1, isqrt(D // 3) + 1):
        for b in range(-a, a + 1):
            if (b * b + D) % (4 * a):
                continue
            c = (b * b + D) // (4 * a)
            if a > c or ((abs(b) == a or a == c) and b < 0):
                continue
            if gcd(gcd(a, abs(b)), c) != 1:
                continue
            count += 1
    return count

def is_prime(n):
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

def main():
    limit = 401
    a = trace_sequence(limit)
    U = {}
    for d in range(1, limit + 1, 2):
        U[d] = sector_counts(d, a)
        if d == 1:
            assert U[d] == (0, 0, 0, 1)
        else:
            assert a[d] % 8 == 3, (d, a[d] % 8)
            assert tuple(x % 2 for x in U[d]) == (0, 1, 1, 1)

    # Möbius inversion of the four cumulative sectors, including nonsquarefree t.
    for t in range(1, limit + 1, 2):
        fs = factor(t)
        W = [0, 0, 0, 0]
        for d in divisors_from_factorization(fs):
            mu = mobius(t // d)
            if mu:
                for j in range(4):
                    W[j] += mu * U[d][j]
        got = tuple(x % 2 for x in W)
        squarefree = all(e == 1 for _, e in fs)
        expected = (0, 0, 0, 1) if t == 1 else ((0, 1, 1, 0) if squarefree else (0, 0, 0, 0))
        assert got == expected, (t, got, expected)

    # Directly check the reduced-form inequality used in the old-field exclusion.
    tested = 0
    for D in range(7, 10001, 8):
        if is_prime(D):
            h = reduced_class_number(D)
            assert h < D, (D, h)
            tested += 1
    assert tested > 100

    print(f"PASS: level-15 exact counts and four-sector parity for {limit//2+1} odd d <= {limit};")
    print(f"      exact-order Möbius parity for every odd t <= {limit};")
    print(f"      reduced-form bound H_D < D for {tested} prime D = 7 mod 8 up to 10000.")

if __name__ == "__main__":
    main()
