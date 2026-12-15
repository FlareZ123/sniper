#!/usr/bin/env python3
"""Exact arithmetic regression for the residual c>=2 envelope.

This checks the numerical envelope used in the proof note. It is not a
substitute for the symbolic Macaulay inequalities or group-theoretic lemmas.
"""

from math import comb


def macaulay_raise(n, degree):
    if n == 0:
        return 0
    rem = n
    last = 10**9
    terms = []
    for k in range(degree, 0, -1):
        a = k - 1
        while a + 1 < last and comb(a + 1, k) <= rem:
            a += 1
        if a >= k and comb(a, k) <= rem:
            terms.append((a, k))
            rem -= comb(a, k)
            last = a
    assert rem == 0
    return sum(comb(a + 1, k + 1) for a, k in terms)


def M2(n):
    return macaulay_raise(n, 2)


def M3(n):
    return macaulay_raise(n, 3)


def F(n):
    if n == 0:
        return 0
    t = 0
    while (t + 1) * (t + 2) // 2 <= n:
        t += 1
    u = n - t * (t + 1) // 2
    return comb(t + 2, 3) + comb(u + 1, 2) - t + 1


def G(n):
    if n == 0:
        return 0
    return max(F(n), M2(n - 1))


def H(T):
    return max(M3(q) + M2(c)
               for q in range(1, T - 1)
               for c in range(2, T - q + 1)
               if q + c <= T)


EXPECTED_H = {6: 8, 8: 12, 10: 17, 12: 22,
              14: 27, 16: 36, 18: 39, 20: 46}
EXPECTED_G = {6: 8, 8: 13, 10: 20, 12: 23,
              14: 30, 16: 36, 18: 39, 20: 46}


def verify(k):
    target = 3 ** (k * k + 9)

    # q>=1, c>=2: sum all possible low-rank contributions exactly.
    for s in range(1, k + 2):
        budget = 2 * (k - s) + 6
        for q in range(1, budget - 1):
            for c in range(2, budget - q + 1):
                if q + c > budget:
                    continue
                subtotal = 0
                for h in range(1, min(s, k) + 1):
                    cost_h = c + 2 * (s - h)
                    subtotal += 3 ** (h * h + M3(q) + M2(cost_h))
                assert subtotal < target, (k, s, q, c)

    # q=0: central-derived one-rank envelope.
    for s in range(1, k + 1):
        budget = 2 * (k - s) + 6
        for c in range(2, budget + 1):
            assert s * s + G(c) <= k * k + 8, (k, s, c, G(c))

    return {"k": k, "q_positive": "low-rank sum < 3^(k^2+9)",
            "q_zero": "central envelope <= 3^(k^2+8)"}


if __name__ == "__main__":
    assert {t: H(t) for t in EXPECTED_H} == EXPECTED_H
    assert {t: G(t) for t in EXPECTED_G} == EXPECTED_G
    for n in range(501):
        assert M3(n) <= M2(n), ("M3<=M2", n)
        assert F(n) <= M2(n), ("F<=M2", n)
        assert G(n) <= M2(n), ("G<=M2", n)
    for a in range(201):
        for b in range(201):
            assert M2(a) + M2(b) <= M2(a + b), ("M2 superadditivity", a, b)
    for u in range(8, 201):
        n = 2 * u + 6
        m = 0
        while (m + 1) * (m + 2) // 2 <= n:
            m += 1
        assert m <= u - 2
        assert 2 * M2(n) <= n * (m + 1)
        assert M2(n) <= (u + 3) * (u - 1)
    for k in range(5, 101):
        verify(k)
    print("validated all envelope checks for k=5..100")
