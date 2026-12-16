#!/usr/bin/env python3
"""Exact 2-adic layer decomposition regression for Agent 9's square ray.

For x even, the nonboundary layer j is v2(x)=j+1.  Intersecting
x == s (mod 2a) with x == 2^(j+1) (mod 2^(j+2)) gives one
progression modulo a*2^(j+2).  This checks that CRT count against the
unlayered root-interval count and the original direct shell predicates.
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
    return sum(count_residue(L, U, s, 2 * a) for s in roots) & 1 if L <= U else 0


def layer_residue(a, s, j):
    """Residue/period for x == s (mod 2a), v2(x) == j+1."""
    modulus_t = 1 << (j + 1)
    t = ((1 << j) - s // 2) * pow(a, -1, modulus_t) % modulus_t
    period = 2 * a * modulus_t
    return (s + 2 * a * t) % period, period


def layer_interval_parity(a, roots, L, U, k):
    L += L & 1
    U -= U & 1
    if L > U:
        return 0
    total = 0
    for s in roots:
        for j in range(k - 1):  # v2(x)=1,...,k-1
            residue, period = layer_residue(a, s, j)
            total += count_residue(L, U, residue, period)
        # In 0 < x < 2^(k+1), the only x with v2(x)=k is x=T.
        T = 1 << k
        if L <= T <= U and (T - s) % (2 * a) == 0:
            total += 1
    return total & 1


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


def direct_shells(T):
    M = T * T
    first = second = 0
    for v in range(1, T, 2):
        N = M - v * v
        for a in range(1, isqrt(N) + 1, 2):
            if N % a:
                continue
            s1 = a <= 2 * v and 2 * M > 2 * v * v + 2 * a * v + a * a
            s2 = (v * v + 2 * a * v < M
                  and v * v + 2 * a * a <= M + 2 * a * v
                  and M < v * v + 2 * a * a + 2 * a * v)
            first ^= int(s1)
            second ^= int(s2)
    return first, second


def main():
    checks = 0
    for k in range(2, 14):
        T = 1 << k
        shell_parities = [0, 0, 0]
        for a in range(1, T, 2):
            roots = roots_even(a, T)
            for i, (L, U) in enumerate(intervals(a, T)):
                plain = interval_parity(a, roots, L, U)
                layered = layer_interval_parity(a, roots, L, U, k)
                assert plain == layered, (k, a, i, L, U, roots, plain, layered)
                shell_parities[i] ^= layered
                checks += 1
        direct = direct_shells(T)
        assert shell_parities[0] == direct[0], (k, shell_parities, direct)
        assert (shell_parities[1] ^ shell_parities[2]) == direct[1], (
            k, shell_parities, direct
        )
        print(f"k={k}: first={direct[0]}, second={direct[1]} PASS")
    print(f"PASS: {checks} interval/layer comparisons and all direct shell checks")


if __name__ == "__main__":
    main()
