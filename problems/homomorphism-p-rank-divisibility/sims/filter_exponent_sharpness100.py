#!/usr/bin/env python3
"""Reproduce the q^(2s) element in the cyclic pair-filter extension."""
from math import gcd


def is_prime(n: int) -> bool:
    return n >= 2 and all(n % d for d in range(2, int(n**0.5) + 1))


def verify(q: int, s: int) -> None:
    assert is_prime(q) and s >= 2
    n = q**s
    qpart = q**(s + 1)  # D_C = <y>, with z = y^q and |z| = q^s.

    # T = C_(q^s) x C_q and C0 = <(q^(s-1), 1)>.
    c0 = {(k * q ** (s - 1) % n, k % q) for k in range(q)}
    assert len(c0) == q
    assert len({x for x, _ in c0}) == q
    assert len({y for _, y in c0}) == q

    # Right cosets of C0 are indexed by i - j*q^(s-1) mod q^s.
    def coset(i: int, j: int) -> int:
        return (i - j * q ** (s - 1)) % n

    fibers = [[] for _ in range(n)]
    for i in range(n):
        for j in range(q):
            fibers[coset(i, j)].append((i, j))
    assert all(len(f) == q for f in fibers)
    assert len({coset(i, j) for i in range(n) for j in range(q)}) == n
    assert {(i, j) for i in range(n) for j in range(q) if coset(i, j) == 0} == c0

    # g=(1,0) acts regularly on Omega. With representatives (w,0),
    # u(g)_w = (-w,0)+(1,0)+(w-1,0) = 1 in C0.
    assert {(w + 1) % n for w in range(n)} == set(range(n))
    for w in range(n):
        assert ((-w + 1 + (w - 1)) % n, 0) == (0, 0)

    # In D_C^Omega, put z=y^q in one coordinate. The q^s-th
    # semidirect-product power accumulates one z in every coordinate.
    d = [0] * n
    d[0] = q
    accumulated = [0] * n
    current = d[:]
    for _ in range(n):
        accumulated = [(x + y) % qpart for x, y in zip(accumulated, current)]
        current = current[-1:] + current[:-1]

    assert accumulated == [q] * n
    kernel_element_order = qpart // gcd(qpart, q)
    assert kernel_element_order == q**s
    # The quotient component g has order q^s, while the q^s-th
    # power has order q^s, so the original element has order q^(2s).
    total_order = n * kernel_element_order
    assert total_order == q ** (2 * s)
    print(f"q={q}, s={s}: |Omega|={n}, |z|={kernel_element_order}, |(d,g)|={total_order}")


if __name__ == "__main__":
    verify(3, 2)
    verify(3, 3)
    verify(5, 2)
