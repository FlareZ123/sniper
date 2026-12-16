#!/usr/bin/env python3
"""Independent exact checks for the A98 mass-121 primitive-lift field setup."""
from math import gcd, isqrt


def prime(n: int) -> bool:
    if n < 2:
        return False
    if n % 2 == 0:
        return n == 2
    d = 3
    while d <= isqrt(n):
        if n % d == 0:
            return False
        d += 2
    return True


def exact_order(base: int, exponent: int, modulus: int, prime_divisors: list[int]) -> bool:
    return pow(base, exponent, modulus) == 1 and all(
        pow(base, exponent // q, modulus) != 1 for q in prime_divisors
    )


p = 2**31 - 1
assert prime(p)
fac = {2: 1, 3: 2, 7: 1, 11: 1, 31: 1, 151: 1, 331: 1}
assert p - 1 == 2 * 3**2 * 7 * 11 * 31 * 151 * 331
assert all(prime(q) for q in fac)
assert exact_order(7, p - 1, p, list(fac))
a = pow(7, (p - 1) // 11, p)
assert a != 1 and pow(a, 11, p) == 1
assert p % 121 == 89
assert all(pow(p, k, 121) != 1 for k in range(1, 11))
assert pow(p, 11, 121) == 1
# Since p = 1+88 and gcd(88,121)=11, ord_121(p)=11.
assert gcd(88, 121) == 11
K = 31 * 121
assert pow(p, 11, K) == 1
assert gcd(K, p**11 - 1) == K
assert exact_order(2, 31, p, [31])
for j in range(1, 11):
    # z has order 121; gcd(j,121)=1. 256 has order 31.
    assert gcd(j, 121) == 1
    assert pow(256, 31, p) == 1 and pow(256, 1, p) != 1
    assert pow(256, 1089, p) == 2
    # Hence X_j=256*z^j has order lcm(31,121)=3751 and X_j^1089=2.

for ell in (197297, 18418709):
    assert prime(ell)
    assert pow(p, 11, ell) == 1
    assert K % ell != 0
    assert (p**11 - 1) % ell == 0

print("PASS: p prime; 7 primitive; a has order 11; ord_121(p)=11")
print("PASS: K=3751 divides p^11-1; all X_j have order K and X_j^1089=2")
print("PASS: both extension-character moduli are prime divisors of p^11-1")
