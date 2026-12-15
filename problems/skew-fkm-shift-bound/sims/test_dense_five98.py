#!/usr/bin/env python3
"""Exact rational load test for the five-row dense-boundary family.

The analytic proof is in dense-five-overlap-agent98.md. This test enumerates
all 16 interval partitions and uses the exact rational path-load criterion of
HessenbergLoad86; no floating-point arithmetic is used.
"""
from fractions import Fraction as F
from math import factorial


def rising(a, k):
    z = 1
    for i in range(k):
        z *= a + i
    return z


def edge(p, x, i, j, k):
    a = sum(p[i:j]) - sum(x[i:j - 1])
    b = sum(p[j:k]) - sum(x[j:k - 1])
    s, t, overlap = j - i, k - j, x[j - 1]
    c = a + b - overlap
    e = F(factorial(s + t - 1), factorial(s - 1) * factorial(t - 1))
    e *= F(rising(a, s) * rising(b, t), rising(c, s + t))
    small, large = min(a, b), max(a, b)
    m = small - overlap
    rounding = F(0) if overlap == 1 else min(F(m), F(overlap, large - overlap - 1))
    return e, e * rounding


def all_partition_loads(p, x):
    loads = []
    for mask in range(1 << 4):
        cuts = [0] + [j for j in range(1, 5) if mask & (1 << (j - 1))] + [5]
        rho = tau = F(0)
        terms = []
        for i, j, k in zip(cuts, cuts[1:], cuts[2:]):
            e, ee = edge(p, x, i, j, k)
            rho += e
            tau += ee
            terms.append((j, e, ee))
        loads.append((rho, tau, cuts, terms))
    return loads


def verify(m, q, u):
    p = (m, m, q * m, q * q * m, q * q * q * m)
    x = (u, 1, 1, 1)
    assert 1 <= u <= 3 * m // 10
    assert all(x[i - 1] + x[i] <= p[i] + 1 for i in range(1, 4))
    assert all(x[i] <= min(p[i], p[i + 1]) for i in range(4))
    loads = all_partition_loads(p, x)
    rho = max(a for a, _, _, _ in loads)
    tau = max(b for _, b, _, _ in loads)
    n = sum(p)
    budget = 2 * (rho + tau / n) + F(4, 3) * (rho**3 + 3 * tau * rho**2 / n)
    assert rho <= F(100, 289) + F(90, q - 1)
    assert rho < F(2, 5)
    assert tau <= F(1000, 6647)
    assert tau < F(1, 6)
    assert n >= 100 * q**3 >= 800_000_000_000
    assert budget < 1
    for _, _, _, terms in loads:
        for boundary, e, ee in terms:
            if boundary == 1:
                assert e <= F(100, 289)
                assert ee <= F(1000, 6647)
            else:
                assert e <= F(30, q - 1)
                assert ee == 0
    return rho, tau, budget


def main():
    cases = 0
    worst = F(0)
    for q in (2000, 2001, 2500, 5000, 10000):
        for m in (100, 101, 137, 250, 1000):
            for u in sorted({1, m // 10, m // 5, 3 * m // 10}):
                rho, tau, budget = verify(m, q, u)
                worst = max(worst, budget)
                cases += 1
    rho, tau, budget = verify(100, 2000, 30)
    print(f"PASS: {cases} exact rational family cases")
    print(f"boundary witness m=100 q=2000 u=30: rho={rho}, tau={tau}, L={budget}")
    print(f"worst tested L={worst}; strict margin={1-worst}")


if __name__ == "__main__":
    main()
