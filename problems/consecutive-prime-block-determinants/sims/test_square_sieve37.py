#!/usr/bin/env python3
"""Finite regression for the strengthened 3/8-density square-sieve local step."""
from math import sqrt


def is_prime(n: int) -> bool:
    if n < 2:
        return False
    d = 2
    while d * d <= n:
        if n % d == 0:
            return False
        d += 1
    return True


def order_mod_2(p: int) -> int:
    x, n = 1, 0
    while True:
        x = (2 * x) % p
        n += 1
        if x == 1:
            return n


def in_sieve_set(p: int) -> bool:
    """The two Chebotarev subfamilies: p=5 mod 8 or p=1 mod 8 non-quartic."""
    if p % 8 == 5:
        return True
    if p % 8 == 1:
        return pow(2, (p - 1) // 4, p) != 1
    return False


def main() -> None:
    primes = [p for p in range(5, 250) if is_prime(p) and in_sieve_set(p)]
    assert primes
    extra = 0
    local_checks = 0
    for p in primes:
        order = order_mod_2(p)
        assert order % 4 == 0, (p, order)
        if p % 8 == 1:
            extra += 1
            assert pow(2, (p - 1) // 4, p) != 1
        squares = {(x * x) % p for x in range(p)}
        for e in range(1, p, 2):
            lam = pow(2, e + 1, p)
            assert lam not in (2 % p, (-2) % p), (p, e, lam)
            for r in range(p):
                for t in (-1, 1):
                    count = 0
                    for x in range(p):
                        z = (2 * x * (r * x + t)) % p
                        value = (z * z + lam * z + 1) % p
                        count += value in squares
                    bound = (p + 3 * sqrt(p) + 4) / 2
                    assert count <= bound + 1e-12, (p, r, t, e, count, bound)
                    local_checks += 1
    assert extra > 0, "no non-quartic p=1 mod 8 witness in regression range"
    print(f"PASS: {len(primes)} sieve primes; {extra} non-quartic 1 mod 8 primes; {local_checks} local counts")


if __name__ == "__main__":
    main()
