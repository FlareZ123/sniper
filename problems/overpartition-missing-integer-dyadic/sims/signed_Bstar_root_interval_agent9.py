#!/usr/bin/env python3
"""Exact signed-cone B_m interval and 2-adic layer regression for Agent 9."""
from math import isqrt


def roots_even(a, T):
    return [s for s in range(0, 2 * a, 2) if (s * s - T * T) % a == 0]


def count_residue(L, U, residue, period):
    if L > U:
        return 0
    return (U - residue) // period - (L - 1 - residue) // period


def layer_residue(a, s, j):
    """Unique CRT progression for x=s (mod 2a), v2(x)=j+1."""
    modulus_t = 1 << (j + 1)
    t = ((1 << j) - s // 2) * pow(a, -1, modulus_t) % modulus_t
    period = 2 * a * modulus_t
    return (s + 2 * a * t) % period, period


def direct_signed_B_layers(T, k):
    """Literal signed triples, counting each ordered factor pair once."""
    M = T * T
    out = [0] * k
    total = 0
    for v0 in range(1, T, 2):
        N = M - v0 * v0
        for a in range(1, isqrt(N) + 1, 2):
            if N % a:
                continue
            b = N // a
            ordered_pairs = [(a, b)] if a == b else [(a, b), (b, a)]
            for v in (v0, -v0):
                for aa, bb in ordered_pairs:
                    if 0 < 2 * v + aa < 2 * bb:
                        x = v + aa
                        j = (x & -x).bit_length() - 2
                        out[j] += 1
                        total += 1
    return out, total


def positive_B_count(T):
    """Exact positive smaller-cone count at 4*T^2 (Agent 141's B_m)."""
    M = 4 * T * T
    total = 0
    for t in range(1, 2 * T, 2):
        N = M - t * t
        for a in range(1, isqrt(N) + 1, 2):
            if N % a:
                continue
            b = N // a
            if a < b and (a % 4) != (t % 4):
                total += 1
    return total


def signed_B_interval(a, T):
    """Even x=v+a interval equivalent to 0<2v+a<2b and |v|<T."""
    ymax = isqrt(4 * T * T - a * a - 1)
    y1 = ymax - ((ymax + a) % 4)
    U = (y1 + a) // 2
    L = max(a - T + 1, 2 * ((a + 3) // 4))
    L += L & 1
    U -= U & 1
    return L, U


def crt_signed_B_layers(T, k):
    out = [0] * k
    exact_total = 0
    checks = 0
    for a in range(1, 2 * T, 2):
        roots = roots_even(a, T)
        L, U = signed_B_interval(a, T)
        assert L % 2 == 0 and U % 2 == 0, (k, a, L, U)
        assert L <= T <= U, (k, a, L, U, T)
        boundary_hits = 0
        for s in roots:
            for j in range(k - 1):
                residue, period = layer_residue(a, s, j)
                n = count_residue(L, U, residue, period)
                out[j] += n
                exact_total += n
                checks += 1
            # T is the only x in 0<x<2T with v2(x)=k.
            if (T - s) % (2 * a) == 0:
                out[k - 1] += 1
                exact_total += 1
                boundary_hits += 1
            checks += 1
        assert boundary_hits == 1, (k, a, roots, boundary_hits)
    assert out[k - 1] == T, (k, out[k - 1], T)
    return out, exact_total, checks


def divisor_count(n):
    r = isqrt(n)
    return sum(1 if d * d == n else 2 for d in range(1, r + 1) if n % d == 0)


def main():
    checks = 0
    for k in range(2, 14):
        T = 1 << k
        direct_layers, direct_total = direct_signed_B_layers(T, k)
        crt_layers, crt_total, count = crt_signed_B_layers(T, k)
        assert direct_layers == crt_layers, (k, direct_layers, crt_layers)
        assert direct_total == crt_total, (k, direct_total, crt_total)
        positive_total = positive_B_count(T)
        assert direct_total == positive_total, (k, direct_total, positive_total)
        threshold = (2 * k - 4 + 2) // 3
        assert all(n % 2 == 0 for n in crt_layers[threshold:]), (k, threshold, crt_layers)
        for d in range(1, (k + 1) // 3 + 1):
            j = k - d - 1
            stabilized = sum(divisor_count(4 ** d - u * u)
                             for u in range(1, 2 ** d, 2))
            assert crt_layers[j] == stabilized, (k, d, j, crt_layers[j], stabilized)
        checks += count
        print(f"k={k}: B_m layers={crt_layers}; exact count={crt_total}; top band >= {threshold} PASS")
    print(f"PASS: {checks} exact root-class/layer progressions; top-distance stabilization checks pass")


if __name__ == "__main__":
    main()
