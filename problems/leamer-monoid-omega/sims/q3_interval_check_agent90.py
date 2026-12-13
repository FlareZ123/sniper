#!/usr/bin/env python3
"""Exact bounded enumeration for denominator-three Leamer interval profiles.

Model:
    Gamma = <m, m+1, ..., m+k>, k=3g,
    s = Dg, D >= 4, D % 3 != 0, m > 2s,
    T = floor((m-1)/s).

For each x, H[x] is the exact maximum n such that (x,n) is in the
Leamer monoid; H[x]=INF means the whole vertical column is present.
A positive-height point (x,n) is reducible iff it can be split into
two positive-height points. Since each column is an initial interval,
the maximum split height is max_{0<y<x}(H[y]+H[x-y]); every height above
that threshold is an atom. The bitset DP then computes every factorization
length for all x <= X and n <= N.

The cutoffs X=2*conductor+2*m and N=2*T+6 are exploration bounds, not
asserted here as a theorem for this new family. Thus outputs are exact
for the finite box only and are evidence, not a proof of the global
Delta-set or mu formulas.
"""

from __future__ import annotations

import argparse
from math import gcd

INF = 10**9


def calc(m: int, k: int, D: int, *, x_factor: int = 2, n_extra: int = 6):
    if k % 3:
        raise ValueError("k must be divisible by 3")
    g = k // 3
    d = D * g
    if D < 4 or D % 3 == 0:
        raise ValueError("require D >= 4 and 3 does not divide D")
    if m <= 2 * d or k >= m:
        raise ValueError("require m > 2Dg and k < m")
    tau = (m - 1) // d
    if tau < 2:
        raise ValueError("require T >= 2")
    if tau < (m + k - 1) // (m + k - d):
        raise ValueError("chosen forward orientation is not dominant")

    conductor = m * ((m - 2) // k + 1)
    X = x_factor * conductor + 2 * m
    N = 2 * tau + n_extra

    # Exact membership in Gamma=<m,...,m+k>.
    mem = [False] * (X + 1)
    mem[0] = True
    for x in range(1, X + 1):
        mem[x] = any(mem[x - a] for a in range(m, min(x, m + k) + 1))
    assert all(mem[conductor:])

    # Exact column heights, using the conductor as the infinite-column
    # threshold: once x+n*s >= conductor, all subsequent terms lie in Gamma.
    H = [0] * (X + 1)
    atoms = [[] for _ in range(N + 1)]
    for x in range(1, X + 1):
        if not mem[x]:
            continue
        h = 0
        while x + (h + 1) * d < conductor and mem[x + (h + 1) * d]:
            h += 1
        H[x] = INF if x + (h + 1) * d >= conductor else h

        if H[x] >= 1:
            atoms[1].append(x)

        max_split = 0
        for y in range(1, x // 2 + 1):
            if H[y] and H[x - y]:
                max_split = max(max_split, min(INF, H[y] + H[x - y]))
            if max_split >= H[x]:
                break
        if H[x] > max_split:
            for height in range(max_split + 1, min(H[x], N) + 1):
                atoms[height].append(x)

    # Bit j of ls[n][x] records a factorization of (x,n) of length j.
    ls = [[0] * (X + 1) for _ in range(N + 1)]
    ls[0][0] = 1
    for height in range(1, N + 1):
        row = ls[height]
        for atom_height in range(1, height + 1):
            old = ls[height - atom_height]
            for atom_x in atoms[atom_height]:
                for x in range(atom_x, X + 1):
                    row[x] |= old[x - atom_x] << 1

    mu = 0
    delta = set()
    max_length = 0
    witnesses = []
    mu_witnesses = []
    for height in range(1, N + 1):
        for x, bits in enumerate(ls[height]):
            if not bits:
                continue
            lengths = [j for j in range(bits.bit_length()) if (bits >> j) & 1]
            if not lengths:
                continue
            min_length = lengths[0]
            max_length = lengths[-1]
            max_length = max(max_length, max_length)
            if min_length > mu:
                mu = min_length
                mu_witnesses = [(x, height, lengths)]
            elif min_length == mu and len(mu_witnesses) < 10:
                mu_witnesses.append((x, height, lengths))
            max_length = max(max_length, lengths[-1])
            for a, b in zip(lengths, lengths[1:]):
                delta.add(b - a)
                if b - a >= 2 and len(witnesses) < 30:
                    witnesses.append((x, height, lengths))

    return {
        "m": m,
        "k": k,
        "D": D,
        "g": g,
        "s": d,
        "T": tau,
        "conductor": conductor,
        "X": X,
        "N": N,
        "mu_box": mu,
        "delta_box": sorted(delta),
        "witnesses": witnesses,
        "mu_witnesses": mu_witnesses,
    }


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--g", type=int, default=1)
    parser.add_argument("--D", type=int, default=5)
    parser.add_argument("--T", type=int, default=7)
    parser.add_argument("--m-offset", type=int, default=1,
                        help="m=T*D*g+m_offset; use 1..D*g to scan a T-band")
    parser.add_argument("--x-factor", type=int, default=2)
    parser.add_argument("--n-extra", type=int, default=6)
    args = parser.parse_args()
    k = 3 * args.g
    s = args.D * args.g
    m = args.T * s + args.m_offset
    result = calc(m, k, args.D, x_factor=args.x_factor, n_extra=args.n_extra)
    for key, value in result.items():
        print(f"{key}: {value}")


if __name__ == "__main__":
    main()
