#!/usr/bin/env python3
"""Exact certificate for two (4576,550,66) abelian group rows.

The q-adic self-conjugacy modulus is exp(J)=4, not |J|=32.
This verifies quotient exponents, parameter identities, and every scalar
(P,K) constraint from the trace-residue theorem.
"""
from math import prod

V, K, LAMBDA = 4576, 550, 66
N_PARAM = K - LAMBDA
Q = 11
CAPITAL_Q = 11
N = N_PARAM // (CAPITAL_Q * CAPITAL_Q)
L, D = 13, 32
M = L // CAPITAL_Q
B = LAMBDA * (L - 1)
PMAX = B // (CAPITAL_Q * (CAPITAL_Q - 1))
KMAX = min(K // CAPITAL_Q, M * Q * D)
GROUPS = {
    "2x2x2x572": [2, 2, 2, 572],
    "2x4x572": [2, 4, 572],
}


def prime_power_exponent(n, p):
    e = 0
    while n % p == 0:
        n //= p
        e += 1
    return e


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
        p = 3 if p == 2 else p + 2
    if n > 1:
        out.append((n, 1))
    return out


def min_quotient_exponent(cyclic_factors, p, required_order_exp):
    """Minimum possible p-part of exp(J) for a quotient of order p^f."""
    available = [prime_power_exponent(n, p) for n in cyclic_factors]
    available = [e for e in available if e]
    assert sum(available) >= required_order_exp
    for t in range(1, max(available) + 1):
        if sum(min(e, t) for e in available) >= required_order_exp:
            return p**t
    raise AssertionError("no quotient of requested order")


def quotient_exponent(cyclic_factors, d, q):
    exponent = 1
    for p, f in factor(d):
        assert p != q
        exponent *= min_quotient_exponent(cyclic_factors, p, f)
    return exponent


def verify_group(group, cyclic_factors):
    assert prod(cyclic_factors) == V
    assert quotient_exponent(cyclic_factors, D, Q) == 4
    assert pow(Q, 1, 4) == 3 == (-1) % 4
    assert V == Q * L * D
    assert N_PARAM == CAPITAL_Q**2 * N == 484
    assert LAMBDA * (V - 1) == K * (K - 1)
    assert M == 1 and B == 792 and PMAX == 7 and KMAX == 50
    feasible = []
    for p in range(N, PMAX + 1):
        for k in range(KMAX + 1):
            if (k <= p <= M * k and (p - k) % 2 == 0
                    and CAPITAL_Q**2 * p - CAPITAL_Q * k <= B
                    and k * k % Q == N % Q):
                feasible.append((p, k))
    assert feasible == []
    roots_in_interval = [k for k in range(N, min(PMAX, KMAX) + 1)
                         if k * k % Q == N % Q]
    assert roots_in_interval == []
    print(f"PASS {group}: quotient exponent 4, K in [4,7], no square residue")


def main():
    verify_group("2x2x2x572", GROUPS["2x2x2x572"])
    verify_group("2x4x572", GROUPS["2x4x572"])
    print("PASS exponent-modulus certificates: 2 group rows, 1 parameter triple")


if __name__ == "__main__":
    main()
