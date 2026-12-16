#!/usr/bin/env python3
"""Exact 2-adic layer decomposition regression for Agent 9's square ray.

For x even, the nonboundary layer j is v2(x)=j+1. Intersecting
x == s (mod 2a) with x == 2^(j+1) (mod 2^(j+2)) gives one
progression modulo a*2^(j+2). The test checks each layer separately
against direct enumeration of both original shell predicates.
"""
from math import isqrt


def roots_even(a, T):
    return [s for s in range(0, 2 * a, 2) if (s * s - T * T) % a == 0]


def count_residue(L, U, residue, period):
    if L > U:
        return 0
    return (U - residue) // period - (L - 1 - residue) // period


def interval_parity(a, roots, L, U):
    L += L & 1
    U -= U & 1
    if L > U:
        return 0
    return sum(count_residue(L, U, s, 2 * a) for s in roots) & 1


def layer_residue(a, s, j):
    """Residue/period for x == s (mod 2a), v2(x) == j+1."""
    modulus_t = 1 << (j + 1)
    t = ((1 << j) - s // 2) * pow(a, -1, modulus_t) % modulus_t
    period = 2 * a * modulus_t
    return (s + 2 * a * t) % period, period


def layer_interval_parities(a, roots, L, U, k):
    L += L & 1
    U -= U & 1
    out = [0] * k
    if L > U:
        return out
    for s in roots:
        for j in range(k - 1):
            residue, period = layer_residue(a, s, j)
            out[j] ^= count_residue(L, U, residue, period) & 1
        T = 1 << k
        if L <= T <= U and (T - s) % (2 * a) == 0:
            out[k - 1] ^= 1
    return out


def intervals(a, T):
    M = T * T
    L1 = (3 * a + 1) // 2
    if L1 & 1:
        L1 += 1
    ymax = isqrt(4 * M - a * a - 1)
    target = (-a) % 4
    yy = ymax - ((ymax - target) % 4)
    U1 = -1 if yy < 0 else (yy + a) // 2
    L2 = max(L1, isqrt(M - a * a) + 1)
    U2 = isqrt(M + a * a - 1)
    r = isqrt(M - a * a)
    L3 = max(a + 1, r + 1, 2 * a - r)
    if L3 & 1:
        L3 += 1
    U3 = (3 * a) // 2
    if U3 & 1:
        U3 -= 1
    return [(L1, U1), (L2, U2), (L3, U3)]


def direct_shell_layers(T, k):
    M = T * T
    first = [0] * k
    second = [0] * k
    for v in range(1, T, 2):
        N = M - v * v
        for a in range(1, isqrt(N) + 1, 2):
            if N % a:
                continue
            s1 = a <= 2 * v and 2 * M > 2 * v * v + 2 * a * v + a * a
            s2 = (v * v + 2 * a * v < M
                  and v * v + 2 * a * a <= M + 2 * a * v
                  and M < v * v + 2 * a * a + 2 * a * v)
            x = v + a
            j = (x & -x).bit_length() - 2
            if s1:
                first[j] ^= 1
            if s2:
                second[j] ^= 1
    return first, second


def main():
    checks = 0
    for k in range(2, 14):
        T = 1 << k
        by_shell = [[0] * k for _ in range(3)]
        for a in range(1, T, 2):
            roots = roots_even(a, T)
            for i, (L, U) in enumerate(intervals(a, T)):
                plain = interval_parity(a, roots, L, U)
                layers = layer_interval_parities(a, roots, L, U, k)
                assert plain == (sum(layers) & 1), (
                    k, a, i, L, U, roots, plain, layers
                )
                by_shell[i] = [x ^ y for x, y in zip(by_shell[i], layers)]
                checks += 1
        direct_first, direct_second = direct_shell_layers(T, k)
        assert by_shell[0] == direct_first, (k, by_shell[0], direct_first)
        computed_second = [x ^ y for x, y in zip(by_shell[1], by_shell[2])]
        assert computed_second == direct_second, (k, computed_second, direct_second)
        profile = [x ^ y for x, y in zip(by_shell[0], computed_second)]
        print(f"k={k}: first={by_shell[0]}, second={computed_second}, combined={profile} PASS")
    print(f"PASS: {checks} interval/layer comparisons and every direct layer/shell parity")


if __name__ == "__main__":
    main()
