#!/usr/bin/env python3
"""Exact finite regression for elementary Ryser/Lander parameter reductions.

This is a finite exhaustive regression, not a proof of either conjecture.
"""
from math import gcd, isqrt

LIMIT = 5000


def primes_up_to(n):
    sieve = bytearray(b"\x01") * (n + 1)
    sieve[:2] = b"\x00\x00"
    for p in range(2, isqrt(n) + 1):
        if sieve[p]:
            sieve[p * p : n + 1 : p] = b"\x00" * (((n - p * p) // p) + 1)
    return [p for p in range(2, n + 1) if sieve[p]]


def valuation(n, p):
    e = 0
    while n % p == 0:
        n //= p
        e += 1
    return e


def factor_primes(n, primes):
    out = []
    for p in primes:
        if p * p > n:
            break
        if n % p == 0:
            out.append(p)
            while n % p == 0:
                n //= p
    if n > 1:
        out.append(n)
    return out


def check_recurrence(A, m):
    """Check (A,m)=(U_j,U_{j+1}) for U_0=0,U_1=1, U_{j+1}=hU_j-U_{j-1}."""
    h_num = m * m + A * A - 1
    h_den = A * m
    assert h_num % h_den == 0, (A, m, h_num, h_den)
    h = h_num // h_den
    assert h >= 2, (A, m, h)
    u0, u1 = 0, 1
    for _ in range(10000):
        if (u0, u1) == (A, m):
            return h
        u0, u1 = u1, h * u1 - u0
        if u1 > m:
            break
    raise AssertionError((A, m, h, "recurrence pair not found"))


def main():
    primes = primes_up_to(LIMIT)
    parameter_sets = 0
    common_prime_cases = 0
    valuation_parity_cases = 0
    n_divides_v_cases = 0

    for v in range(3, LIMIT + 1):
        v_primes = factor_primes(v, primes)
        for k in range(2, (v // 2) + 1):
            numerator = k * (k - 1)
            if numerator % (v - 1):
                continue
            lam = numerator // (v - 1)
            n = k - lam
            if n <= 1:
                continue
            parameter_sets += 1

            # k^2 - n = lambda*v follows exactly from the parameter equation.
            assert k * k - n == lam * v, (v, k, lam, n)
            for p in v_primes:
                if n % p:
                    continue
                common_prime_cases += 1
                e = valuation(v, p)
                a = valuation(n, p)
                assert (k * k - n) % (p**e) == 0
                # If a<e, congruence forces 2*nu_p(k)=a.
                if a < e:
                    assert a % 2 == 0, (v, k, lam, n, p, a, e)
                    valuation_parity_cases += 1

            if v % n == 0:
                n_divides_v_cases += 1
                m = isqrt(n)
                assert m * m == n and m > 1, (v, k, lam, n)
                assert lam % m == 0, (v, k, lam, n, m)
                A = lam // m
                assert A > 0 and gcd(A, m) == 1
                assert (m * m - 1) % A == 0
                assert (A * A - 1) % m == 0
                if A > m - 1:
                    A = (m * m - 1) // A
                assert 1 <= A <= m - 1, (v, k, lam, n, A, m)
                check_recurrence(A, m)
                assert v == m * (m * m + A * A - 1 + 2 * A * m) // A

    print(f"PASS: exhaustive parameter scan v<={LIMIT}")
    print(f"  nontrivial cyclic parameter tuples: {parameter_sets}")
    print(f"  common-prime (p|gcd(v,n)) incidences: {common_prime_cases}")
    print(f"  cases with nu_p(n)<nu_p(v), forcing even nu_p(n): {valuation_parity_cases}")
    print(f"  n|v tuples covered by square/recurrence reduction: {n_divides_v_cases}")


if __name__ == "__main__":
    main()
