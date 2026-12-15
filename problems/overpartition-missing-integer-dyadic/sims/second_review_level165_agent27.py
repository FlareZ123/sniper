#!/usr/bin/env python3
"""Independent second-review check: direct exact t=17 norm-row/class census.

This deliberately does not import either author's checker or Agent1's code.
It independently reconstructs all proper reduced forms for every discriminant
occurring in the t=17 norm census, then Mobius-inverts the two divisors 1,17.
"""
from collections import Counter
from itertools import product
from math import gcd, isqrt

T = 17
NORM = 1 << (T + 2)
PRIMES = (3, 5, 11)
SECTORS = tuple(product((1, -1), repeat=3))
DELTA = (0, 0, 0, 0, 0, 0, 1, 0)
EXPECTED = (1, 1, 1, 0, 0, 1, 0, 0)


def symbol(a, p):
    a %= p
    if a == 0:
        return 0
    return 1 if pow(a, (p - 1) // 2, p) == 1 else -1


def is_prime(n):
    return n >= 2 and all(n % p for p in range(2, isqrt(n) + 1))


def is_prime(n):
    return n >= 2 and all(n % p for p in range(2, isqrt(n) + 1))


def proper_h(m):
    # Reduced primitive positive forms [a,b,c], b^2-4ac=-m.
    count = 0
    for a in range(1, isqrt(m // 3) + 1):
        for b in range(-a, a + 1):
            n = b*b + m
            if n % (4*a):
                continue
            c = n // (4*a)
            if c < a or gcd(gcd(a, abs(b)), c) != 1:
                continue
            if (abs(b) == a or a == c) and b < 0:
                continue
            count += 1
    return count


def distinct_prime_factors(n):
    count = 0
    p = 2
    while p*p <= n:
        if n % p == 0:
            count += 1
            while n % p == 0:
                n //= p
        p += 1
    return count + int(n > 1)


def norm_census():
    values = Counter()
    prime_power_parity = Counter()
    prime_power_counts = Counter()
    new_fundamental_even_a = Counter()
    seen = {}
    for v in range(1, isqrt(NORM // 7) + 1, 2):
        vv = v*v
        for u in range(1, isqrt(NORM - 7*vv) + 1, 2):
            r = NORM - u*u
            if r % vv:
                continue
            m = r // vv
            if m < 7 or m % 8 != 7:
                continue
            if m in seen:
                raise AssertionError(("duplicate m", m, seen[m], (u, v)))
            seen[m] = (u, v)
            e = tuple(symbol(-m, p) for p in PRIMES)
            assert all(x in (-1, 1) for x in e), (m, e)
            h = proper_h(m)
            values[e] += h
            omega = distinct_prime_factors(m)
            assert (h % 2 == 1) == (omega == 1), (m, h, omega)
            if omega == 1:
                prime_power_parity[e] += 1
                prime_power_counts[e] += 1
            if m != 7 and is_prime(m):
                # Since h_m divides the prime 17 and m>7, its order is 17.
                # The row coefficient v is V_D(1), so v_D(v)=a_D.
                a_D = 0
                vv0 = v
                while vv0 % m == 0:
                    vv0 //= m
                    a_D += 1
                if a_D % 2 == 0:
                    new_fundamental_even_a[e] += 1
                    fundamental_examples[e].append((m, v, a_D))
            if m != 7 and is_prime(m):
                # Since h_m divides the prime 17 and m>7, its order is 17.
                # The row coefficient v is V_D(1), so v_D(v)=a_D.
                a_D = 0
                vv0 = v
                while vv0 % m == 0:
                    vv0 //= m
                    a_D += 1
                if a_D % 2 == 0:
                    new_fundamental_even_a[e] += 1
    cumulative = tuple(values[e] % 2 for e in SECTORS)
    pp = tuple(prime_power_parity[e] % 2 for e in SECTORS)
    counts = tuple(prime_power_counts[e] for e in SECTORS)
    fundamental_counts = tuple(new_fundamental_even_a[e] for e in SECTORS)
    fundamental_parity = tuple(n % 2 for n in fundamental_counts)
    return len(seen), sum(values.values()), cumulative, pp, counts, fundamental_counts, fundamental_parity, seen


def main():
    rows, class_total, cumulative, prime_power, prime_power_counts, fundamental_counts, fundamental, seen = norm_census()
    exact = tuple((x + d) % 2 for x, d in zip(cumulative, DELTA))
    exact_prime_power = tuple((x + d) % 2 for x, d in zip(prime_power, DELTA))
    print("t=17 norm rows:", rows)
    print("sum of proper class numbers:", class_total)
    print("U_e(17) parity:", cumulative)
    print("U_e(1) parity:", DELTA)
    print("exact-order parity R_e(17):", exact)
    print("cumulative omega(m)=1 sector counts:", prime_power_counts)
    print("cumulative omega(m)=1 parity:", prime_power)
    print("exact-order omega(m)=1 parity:", exact_prime_power)
    print("new prime fundamental fields with even a_D counts:", fundamental_counts)
    print("new prime fundamental fields with even a_D parity:", fundamental)
    print("first witnesses by sector:", {e: fundamental_examples[e][:3] for e in SECTORS})
    print("new prime fundamental fields with even a_D counts:", fundamental_counts)
    print("new prime fundamental fields with even a_D parity:", fundamental)
    assert rows == 381
    assert class_total == 131071
    assert exact == EXPECTED, (exact, EXPECTED)
    assert exact_prime_power == EXPECTED, (exact_prime_power, EXPECTED)
    assert fundamental == EXPECTED, (fundamental, EXPECTED)
    assert fundamental == EXPECTED, (fundamental, EXPECTED)

    D = NORM - 1
    assert D == 524287 and all(D % p for p in range(2, isqrt(D) + 1))
    assert D % 8 == 7 and seen[D] == (1, 1)
    sector = tuple(symbol(-D, p) for p in PRIMES)
    print("prime fundamental witness:", D, "norm row", seen[D], "sector", sector)
    assert sector == (-1, -1, -1)
    print("PASS: independent full t=17 class-number census and exact-order parity.")


if __name__ == "__main__":
    main()
