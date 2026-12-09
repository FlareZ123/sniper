#!/usr/bin/env python3
"""Finite arithmetic diagnostics for the even coupled witness theorem.

Checks the gcd identities, affine kernel/2-defect equivalence, inequalities
w<=w_S and the illustrative twists. This does NOT enumerate group classes
or establish the analytic witness theorem.
"""
from itertools import product
from math import gcd, prod


def divisors(n):
    return [d for d in range(1, n + 1) if n % d == 0]


def prime_divisors(n):
    out = []
    p = 2
    while p * p <= n:
        if n % p == 0:
            out.append(p)
            while n % p == 0:
                n //= p
        p += 1
    if n > 1:
        out.append(n)
    return out


def T(n, t):
    return (t**n - 1) // (t - 1)


def kernel(Q, m, c, a):
    z = list(range(c))
    y = z[:]
    for k in range(1, m + 1):
        y = [(-Q * b + a) % c for b in y]
        if y == z:
            assert m % k == 0
            return m // k
    raise AssertionError("inadmissible twist")


def criteria(Q, m, n, c, a):
    q = Q**m
    R = gcd(n, q - 1) // c
    M = kernel(Q, m, c, a)
    rad = prod(prime_divisors(n))
    D = 2 if q % 2 and n & (n - 1) == 0 and R % 2 == M % 2 == 0 else 1
    D_fiber = 2 if (
        q % 2 and n & (n - 1) == 0 and R % 2 == 0
        and a * T(m // 2, -Q) % c == 0
        and (1 - (-Q)**(m // 2)) % c == 0
    ) else 1
    assert D == D_fiber
    ws = 3 if (
        D == 1 and R % rad == 0
        and gcd(M, q - 1) > 1 and gcd(M, T(n, q)) > 1
    ) else 2
    w = 3 if (
        D == 1 and R % rad == 0 and (Q + 1) % rad == 0
        and all(
            gcd(M, abs((-Q)**(m // l) - 1)) > 1
            and gcd(M, abs(T(n, (-Q)**(m // l)))) > 1
            for l in divisors(m) if gcd(l, M) == 1
        )
    ) else 2
    assert w <= ws
    return D, w, ws, M, R


def main():
    count = 0
    for Q, m, n in product(
        [2, 3, 4, 5, 7, 9, 11, 13, 16, 17, 19, 23, 25],
        range(2, 15, 2), range(4, 65, 2)
    ):
        q = Q**m
        d = gcd(n, q - 1)
        for c in divisors(d):
            R = d // c
            B = (q**(n - 1) - 1) // c
            for p in prime_divisors(n):
                A = T(p, q) * q**(n - p) * gcd(c, n // p) // c
                assert gcd(A, B) == (p if R % p == 0 else 1)
            for a in range(c):
                if a * T(m, -Q) % c:
                    continue
                criteria(Q, m, n, c, a)
                count += 1
    assert count == 44838
    examples = {
        (5, 2, 6, 1, 0): (1, 3, 3, 2, 6),
        (7, 2, 6, 1, 0): (1, 2, 3, 2, 6),
        (5, 6, 12, 2, 1): (1, 3, 3, 3, 6),
        (7, 6, 12, 2, 1): (1, 2, 3, 3, 6),
        (11, 78, 4, 2, 1): (1, 3, 3, 39, 2),
        (13, 30, 4, 2, 1): (1, 2, 3, 15, 2),
    }
    for args, expected in examples.items():
        assert criteria(*args) == expected
    print(f"PASS: {count} admissible twists and {len(examples)} examples")


if __name__ == "__main__":
    main()
