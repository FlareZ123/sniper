#!/usr/bin/env python3
"""Exact arithmetic replay for the power-divisor threshold-graph construction.

Checks the compressed divisor plan and all integer identities used in the
lower bound. It deliberately does not expand potentially enormous zero blocks;
the Lean certificate proves the finite Plan inductively.
"""
from fractions import Fraction


def verify(base: int, exponent: int) -> tuple[int, int, int, Fraction]:
    assert base >= 2 and exponent >= 2
    k = base**exponent
    K = k * (k + 1)
    jumps = exponent // 2
    state = 1
    index = 1
    normalized_edge_contribution = Fraction(0)
    normalized_lower_gain = Fraction(0)

    for j in range(jumps):
        p = base ** (2*j)
        q = base ** (2*j + 1)
        s = base ** (2*j + 2)
        assert state == p
        assert p < q < s <= k
        assert K % p == 0 and K % q == 0 and K % s == 0
        assert 2*q <= p+s

        a = K//p - K//q
        assert a > 0
        assert K - a*p == K*p//q
        assert K % (K-a*p) == 0
        next_state = 1 + K*p//(K-a*p)
        assert next_state == q+1

        normalized_edge_contribution += Fraction(index*a, K)
        normalized_lower_gain += Fraction(q-p, 2*q)
        assert K*(q-p) <= 2*q*(index*a)

        zeros = s-q-1
        assert zeros >= 0
        index += 1 + zeros
        state = q+1+zeros
        assert state == s
        assert state <= 2*index

    terminal = K//state-k
    assert terminal > 0 and K == state*(k+terminal)
    assert normalized_lower_gain == Fraction(jumps*(base-1), 2*base)
    assert normalized_edge_contribution >= normalized_lower_gain
    return k, jumps, index, normalized_lower_gain


if __name__ == "__main__":
    checked = 0
    for base in range(2, 13):
        for exponent in range(2, 61):
            verify(base, exponent)
            checked += 1
    print(f"PASS: {checked} exact compressed plans (bases 2..12, exponents 2..60)")
