#!/usr/bin/env python3
"""Finite regression for the exact 5/12-density square-sieve prime set."""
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


def v2(n: int) -> int:
    k = 0
    while n % 2 == 0:
        n //= 2
        k += 1
    return k


def in_sieve_set(p: int) -> bool:
    """Equivalent exact criterion for 4 | ord_p(2), by the v2(p-1) stratum."""
    s = v2(p - 1)
    if s < 2:
        return False
    if s == 2:
        return True
    return pow(2, (p - 1) // (1 << (s - 1)), p) != 1


def main() -> None:
    primes = [p for p in range(5, 100) if is_prime(p)]
    good = [p for p in primes if in_sieve_set(p)]
    assert good
    local_checks = 0
    for p in primes:
        order = order_mod_2(p)
        assert in_sieve_set(p) == (order % 4 == 0), (p, order)
    for p in good:
        order = order_mod_2(p)
        assert order % 4 == 0, (p, order)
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
    print(f"PASS: {len(good)}/{len(primes)} primes in exact sieve set; {local_checks} local counts")


if __name__ == "__main__":
    main()
