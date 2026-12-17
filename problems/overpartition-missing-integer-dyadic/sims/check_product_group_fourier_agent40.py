#!/usr/bin/env python3
"""Exact product-group Fourier witness for level 1861.

Unlike the one-coordinate projection, this uses the full odd period
M=C*R=2^67-1. It tests a primitive order-13385 character in (Z/C)^*
together with the primitive order-(R-1)/2 component in (Z/R)^*.
"""
from itertools import product
from math import gcd, isqrt
import time
import check_jump_prime_level_agent40 as base

LEVEL = 1861
R = 761838257287
C = 193707721
M = R * C
P = 2 * M
GR = 3
GC = 59
Q_C = 5 * 2677
Q_C_FACTORS = (5, 2677)
Q_R = (R - 1) // 2
Q_R_FACTORS = (3, 29, 67, 2551, 8539)
START = 12


def is_prime(n):
    return n > 1 and all(n % d for d in range(2, isqrt(n) + 1))


def main():
    start = time.time()
    m = (R - 1) // 2
    assert M == 2**67 - 1
    assert is_prime(R) and is_prime(C) and is_prime(LEVEL)
    assert C - 1 == 2**3 * 3**3 * 5 * 67 * 2677
    assert R - 1 == 2 * 3**2 * 29 * 67 * 2551 * 8539
    assert Q_C == 13385 and (C - 1) % Q_C == 0
    assert Q_R == (R - 1) // 2 == 380919128643
    Q_R_DISJOINT = 29 * 2551 * 8539
    assert gcd(Q_C, Q_R) == 1
    assert Q_C * Q_R == 3**2 * 5 * 29 * 67 * 2551 * 2677 * 8539
    assert gcd(Q_C, Q_R_DISJOINT) == 1
    assert gcd(Q_R_DISJOINT, 3**3 * 5 * 67 * 2677) == 1
    # A concrete original-problem instance: n=3 satisfies the new criterion.
    example_prime = 3
    example_c = pow(example_prime, (C - 1) // Q_C, C)
    example_r = pow(example_prime, (R - 1) // Q_R_DISJOINT, R)
    assert example_c != 1 or example_r != 1
    # The product-character kernel is the intersection of the two coordinate
    # kernels: C-kernel p^((C-1)/Q_C)=1, R-kernel p^2=1 (i.e. p=+/-1).
    inv_r_mod_c = pow(R, -1, C)
    for x, y in ((GC, R - 1), (1, GR)):
        p = y + R * (((x - y) * inv_r_mod_c) % C)
        assert p % C == x and p % R == y
        in_c_kernel = pow(p, (C - 1) // Q_C, C) == 1
        in_r_kernel = pow(p, (R - 1) // Q_R_DISJOINT, R) == 1
        assert not (in_c_kernel and in_r_kernel)
    assert all(is_prime(q) for q in (2, 3, 5, 29, 67, 2551, 2677, 8539))
    assert all(pow(GC, (C - 1) // q, C) != 1 for q in (2, 3, 5, 67, 2677))
    assert all(pow(GR, (R - 1) // q, R) != 1 for q in (2, 3, 29, 67, 2551, 8539))

    base.L.PRIMES = (LEVEL,)
    J = base.Jump(LEVEL)
    ok, checked = J.period(P)
    print("full period", P, ok, checked, flush=True)
    assert ok

    chi = int(pow((-7) % LEVEL, (LEVEL - 1) // 2, LEVEL) == 1)
    const = (-2 + J.trace(1) + 2 * chi) % 4
    def u2(x, y):
        # The unique odd representative modulo 2RC of x mod C, y mod R.
        t = y + R * (((x - y) * inv_r_mod_c) % C)
        assert t % C == x and t % R == y
        if t % 2 == 0:
            t += M
        if t < 13:
            t += P
        assert t >= 13 and t % 2 == 1 and t % C == x and t % R == y
        numerator = (const - J.trace(t)) % 4
        assert numerator % 2 == 0
        return numerator // 2

    # A primitive q_C-character projection on C and the existing primitive
    # (R-1)/2 projection on R. All arithmetic here is in F_2.
    shifts_c = [(C - 1) // q for q in Q_C_FACTORS]
    shifts_r = [(R - 1) // q for q in Q_R_FACTORS]
    mult_c = [
        pow(GC, -sum(k * b for k, b in zip(shifts_c, bits)), C)
        for bits in product((0, 1), repeat=len(shifts_c))
    ]
    mult_r = [
        pow(GR, -sum(k * b for k, b in zip(shifts_r, bits)), R)
        for bits in product((0, 1), repeat=len(shifts_r))
    ]
    assert len(set(mult_c)) == 4
    assert len(set(mult_r)) == 32

    cache = {}
    def f(x, y):
        key = (x, y)
        if key not in cache:
            cache[key] = u2(x, y)
        return cache[key]

    # Search a small deterministic set of coefficient positions. A nonzero
    # coefficient proves that the q_C x m_R primitive product component is
    # present; its character kernel is the product of the two coordinate
    # kernels because gcd(q_C,m_R)=1.
    candidates = ((1, 3), (2, 3), (1, 5), (2, 5),
                  (3, 7), (5, 11), (7, 13), (11, 17))
    witness = None
    for x, y in candidates:
        weight = sum(f(x * a % C, y * b % R) for a in mult_c for b in mult_r) % 2
        print("product primitive coefficient", x, y, "=", weight,
              "evaluations", len(cache), "seconds", round(time.time() - start, 2),
              flush=True)
        if weight:
            witness = (x, y, weight)
            break
    assert witness is not None, "no nonzero product primitive coefficient found"

    print(
        "PASS: exact product-group Fourier witness", witness,
        "with c-character order", Q_C, "and r-character order", Q_R,
        "full period", P, "seconds", round(time.time() - start, 2),
        flush=True
    )


if __name__ == "__main__":
    main()
