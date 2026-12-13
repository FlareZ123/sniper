#!/usr/bin/env python3
"""Exact replay of the prime-factor-chain lower bound for threshold graphs.

For each prime power p^e in D=k, concatenate floor(e/2) scaled geometric
chains. Check exact divisor, Perron-step, midpoint, index, terminal and gain
identities without expanding potentially enormous zero blocks.
"""
from fractions import Fraction


def factor(n: int) -> list[tuple[int, int]]:
    factors = []
    d = 2
    while d*d <= n:
        if n % d == 0:
            e = 0
            while n % d == 0:
                n //= d
                e += 1
            factors.append((d, e))
        d += 1 if d == 2 else 2
    if n > 1:
        factors.append((n, 1))
    return factors


def verify(k: int) -> tuple[int, Fraction]:
    assert k >= 2
    K = k*(k+1)
    C = 1
    state = 1
    index = 1
    actual_gain = Fraction(0)
    lower_gain = Fraction(0)
    total_jumps = 0

    for prime, exponent in factor(k):
        jumps = exponent//2
        for j in range(jumps):
            p = C*prime**(2*j)
            q = C*prime**(2*j+1)
            s = C*prime**(2*j+2)
            assert state == p
            assert p < q < s <= k
            assert K % p == K % q == K % s == 0
            assert 2*q <= p+s

            a = K//p-K//q
            assert a > 0 and K-a*p == K*p//q
            assert 1+K*p//(K-a*p) == q+1

            actual_gain += Fraction(index*a, K)
            lower_gain += Fraction(q-p, 2*q)
            assert K*(q-p) <= 2*q*(index*a)

            zeros = s-q-1
            assert zeros >= 0
            index += 1+zeros
            state = q+1+zeros
            assert state == s and state <= 2*index
            assert Fraction(q-p, 2*q) == Fraction(prime-1, 2*prime)
            total_jumps += 1
        C *= prime**(2*jumps)
        assert state == C

    assert C <= k and K % C == 0
    terminal = K//C-k
    assert terminal > 0 and K == C*(k+terminal)
    expected = sum((e//2)*Fraction(p-1, 2*p) for p,e in factor(k))
    assert lower_gain == expected and actual_gain >= lower_gain
    return total_jumps, lower_gain


if __name__ == "__main__":
    checked = 0
    for k in range(2, 5001):
        verify(k)
        checked += 1
    print(f"PASS: {checked} exact factor-chain plans (k=2..5000)")
