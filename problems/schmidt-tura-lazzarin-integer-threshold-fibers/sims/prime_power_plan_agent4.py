#!/usr/bin/env python3
"""Exact replay of the paired-prime-factor threshold-graph construction.

For a divisor D of K=k(k+1), pair its prime factors (with multiplicity)
from opposite ends of the sorted list. Each pair (a,b), a>=b>=2, gives one
scaled jump C -> C*a -> C*a*b. Checks exact identities without expanding zero blocks.
"""
from fractions import Fraction


def factor(n: int) -> list[int]:
    factors = []
    d = 2
    while d*d <= n:
        while n % d == 0:
            factors.append(d)
            n //= d
        d += 1 if d == 2 else 2
    if n > 1:
        factors.append(n)
    return factors


def verify(k: int, D: int | None = None) -> tuple[int, Fraction]:
    assert k >= 2
    K = k*(k+1)
    if D is None:
        D = k
    assert 1 <= D <= k and K % D == 0
    factors = factor(D)
    factors.sort()
    m = len(factors)//2
    C = 1
    state = 1
    index = 1
    actual_gain = Fraction(0)
    lower_gain = Fraction(0)

    for j in range(m):
        b = factors[j]
        a = factors[len(factors)-1-j]
        assert a >= b >= 2
        p = C
        q = C*a
        s = C*a*b
        assert state == p
        assert p < q < s <= D <= k
        assert K % p == K % q == K % s == 0
        assert 2*q <= p+s

        block = K//p-K//q
        assert block > 0 and K-block*p == K*p//q
        assert 1+K*p//(K-block*p) == q+1

        actual_gain += Fraction(index*block, K)
        lower_gain += Fraction(q-p, 2*q)
        assert K*(q-p) <= 2*q*(index*block)
        assert Fraction(q-p, 2*q) == Fraction(a-1, 2*a)

        zeros = s-q-1
        assert zeros >= 0
        index += 1+zeros
        state = q+1+zeros
        assert state == s and state <= 2*index
        C = s

    assert C <= D <= k and K % C == 0
    terminal = K//C-k
    assert terminal > 0 and K == C*(k+terminal)
    expected = sum(Fraction(factors[len(factors)-1-j]-1,
                            2*factors[len(factors)-1-j]) for j in range(m))
    assert lower_gain == expected and actual_gain >= lower_gain
    return m, lower_gain


if __name__ == "__main__":
    checked = 0
    for k in range(2, 5001):
        verify(k, k)
        checked += 1
    divisor_checks = 0
    for k in range(2, 501):
        K = k*(k+1)
        for D in range(1, k+1):
            if K % D == 0:
                verify(k, D)
                divisor_checks += 1
    print(f"PASS: {checked} D=k plans (k=2..5000) and {divisor_checks} eligible-divisor plans (k=2..500)")
