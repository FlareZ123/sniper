#!/usr/bin/env python3
"""Exact local compatibility tests for the Gaussian/Pell norms in Awan Q1."""
from math import comb, gcd


def valuation(n: int, p: int) -> int:
    assert n > 0
    e = 0
    while n % p == 0:
        n //= p
        e += 1
    return e


def B(n: int) -> int:
    return comb(n + 4, 4)


def check_pair(a: int, b: int) -> None:
    assert 0 <= a <= b
    D = B(a) + B(b)
    M = 12 * D + 1
    N = 384 * D + 7
    u, v = a + b + 5, b - a

    gaussian_norm = (u * u + v * v - 5) ** 2 + 4 * (u * v) ** 2
    X = 4 * u * u - 5
    Y_num = 3 * u * u + v * v - 5
    assert Y_num % 2 == 0
    Y = Y_num // 2
    pell_norm = X * X - 8 * Y * Y

    assert gaussian_norm == 16 * M
    assert pell_norm == -N
    assert N == 32 * M - 25
    assert gcd(M, N) == gcd(M, 25)

    eM, eN = valuation(M, 5), valuation(N, 5)
    if eM == 1:
        raise AssertionError("represented D cannot have v_5(12D+1)=1")
    if eM >= 2:
        m = M // 25
        assert eN == 2 + valuation(abs(32 * m - 1), 5)
        assert eN % 2 == 0, "5 is inert in Q(sqrt(2)); ideal norms have even 5-valuation"


def main() -> None:
    pairs = 0
    levels = set()
    for b in range(401):
        for a in range(b + 1):
            check_pair(a, b)
            pairs += 1
            levels.add(B(a) + B(b))

    for M in range(1, 200_000):
        N = 32 * M - 25
        if N > 0:
            assert gcd(M, N) == gcd(M, 25)

    for m in range(1, 20_000):
        M = 25 * m
        N = 32 * M - 25
        assert valuation(N, 5) == 2 + valuation(abs(32 * m - 1), 5)

    # Finite residue census for the 5-adic density calculation. Since 384
    # is a unit modulo 5^r, k -> 31+384k permutes Z/(5^r).
    for r in range(1, 8):
        modulus = 5 ** r
        image = {(31 + 384 * k) % modulus for k in range(modulus)}
        assert len(image) == modulus
        exact_even_valuation = sum(
            4 * (5 ** (r - j - 1)) for j in range(0, r, 2)
        )
        assert exact_even_valuation == sum(
            1 for x in range(modulus)
            if x != 0 and valuation(x, 5) < r and valuation(x, 5) % 2 == 0
        )

    print(f"PASS: {pairs:,} original pairs across {len(levels):,} levels")
    print("PASS: Gaussian and Pell norm identities; gcd(M,N)=gcd(M,25)")
    print("PASS: exact 5-adic valuation transfer for 19,999 multiples")
    print("PASS: represented levels avoid v_5(12D+1)=1 and require even v_5(384D+7)")
    print("PASS: 5-adic residue permutations and finite even-valuation density census (r<=7)")


if __name__ == "__main__":
    main()
