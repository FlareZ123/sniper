#!/usr/bin/env python3
"""Exact finite bases for A69's weighted-moment induction, plus regression.
The proof that the residue classes suffice is in candidate-binary-agent69.md.
"""
from math import comb


def v2(n):
    assert n != 0
    return (n & -n).bit_length() - 1


def check_moment_base(t):
    N = 2 ** t
    W = 2 ** (2 * t)
    period = W // 4
    us = [(-1) ** k * comb(N - 1, k) for k in range(N)]
    xs = [2 * k + 1 - N for k in range(N)]
    count = 0
    for m in range(1, 2 * t - 2):
        mod = 2 ** m * W
        for a in range(1, period, 2):
            R = 1 + 2 ** m * a
            ds = []
            for u in us:
                z = (pow(u, R, mod) - u) % mod
                assert z % (2 ** m) == 0
                ds.append(z // (2 ** m))
            for j in range(1, period, 2):
                z = sum(d * pow(x, j, W) for d, x in zip(ds, xs)) % W
                assert z == W // 2, (t, m, a, j, z)
                count += 1
    return count


def check_binary(q, R):
    N = 2 ** q
    m = v2(R - 1)
    A, B = N - 1, 3 * q + m - 3
    mod = 2 ** (B + 1)
    actual = sum(pow(comb(N - 1, k), R, mod) for k in range(N)) % mod
    expected = (pow(2, A, mod) + 2 ** B) % mod
    assert actual == expected, (q, m, R, actual, expected)
    if A != B:
        assert actual != 0 and v2(actual) == min(A, B)
    else:
        assert actual == 0


def main():
    counts = [check_moment_base(t) for t in (3, 4)]
    assert counts == [192, 5120]
    print("PASS: weighted moment bases", counts)
    n = 0
    for q in range(4, 11):
        h_values = {2 ** m * a for m in range(1, 13)
                    for a in (1, 3, 7, 9, 15)}
        h_values.update(2 ** (2 ** q - 3 * q + 2 + i)
                        for i in (-2, -1, 0, 1, 2))
        for h in sorted(h_values):
            check_binary(q, h + 1)
            n += 1
    assert n == 450
    print(f"PASS: {n} exact binary congruence instances")
    mod = 2 ** 32
    z = sum(pow(comb(31, k), 2 ** 30 + 1, mod) for k in range(32)) % mod
    assert z == 2 ** 31
    print("PASS: q=5,m=30 counterexample; valuation 31, conjectured 42")


if __name__ == "__main__":
    main()
