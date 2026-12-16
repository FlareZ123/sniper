#!/usr/bin/env python3
"""Exploratory arbitrary-pair Pell search for consecutive-square sums.

Requires SymPy. This is a candidate generator, not a proof of nonexistence:
the generalized-Pell seed/orbit coverage and finite cutoffs need independent
auditing. Check every alleged witness directly from the defining sums.
"""
import argparse
import json
from concurrent.futures import ProcessPoolExecutor, as_completed
from math import gcd, isqrt
from pathlib import Path

from sympy import divisors, factorint
from sympy.solvers.diophantine.diophantine import diop_DN


def pell_seeds(D, K):
    """Return positive seeds and the norm-one unit for X^2-DY^2=K."""
    q = isqrt(D)
    if q * q == D:
        out = set()
        for r in divisors(K):
            s = K // r
            if (r + s) % 2:
                continue
            X = (r + s) // 2
            diff = s - r
            if diff % (2 * q):
                continue
            Y = diff // (2 * q)
            if X * X - D * Y * Y == K:
                out.add((int(X), int(Y)))
        return sorted(out), None
    seeds = [(abs(int(x)), abs(int(y))) for x, y in diop_DN(D, K)]
    units = diop_DN(D, 1)
    if not units:
        return [], None
    return seeds, tuple(map(int, units[0]))


def pair_candidates(d, e, max_N):
    """Generate N values arising from the pair of lengths d<e."""
    g = gcd(d, e)
    a, b = d // g, e // g
    C = (e**3 - e - d**3 + d) // 3
    if C % g:
        return []
    D, K = a * b, a * (C // g)
    seeds, unit = pell_seeds(D, K)
    max_q = (12 * max_N // d - d * d + 1) // 3
    if max_q < 0:
        return []
    max_X = a * isqrt(max_q)
    found = set()
    for X0, Y0 in seeds:
        X, Y = X0, Y0
        while X <= max_X:
            if X % a == 0:
                m, n = X // a, Y
                if (m >= d + 1 and n >= e + 1
                        and (m - d + 1) % 2 == 0
                        and (n - e + 1) % 2 == 0):
                    twelve_N = d * (3 * m * m + d * d - 1)
                    if twelve_N % 12 == 0:
                        N = twelve_N // 12
                        if (0 < N <= max_N
                                and e * (3 * n * n + e * e - 1) == twelve_N):
                            found.add(N)
            if unit is None:
                break
            U, V = unit
            X, Y = X * U + D * Y * V, X * V + Y * U
    return sorted(found)


def valuation2(n):
    """Exponent of 2 in a positive integer."""
    return (n & -n).bit_length() - 1


def all_representations(N):
    """Return all (length,start,center) representations of N."""
    F = 12 * N
    ds = [1]
    for p, exponent in factorint(F).items():
        powers = [p**j for j in range(exponent + 1)]
        ds = [d * q for d in ds for q in powers]
    out = []
    for d in ds:
        if d**3 > 3 * N:
            continue
        q = F // d - d * d + 1
        if q < 0 or q % 3:
            continue
        m = isqrt(q // 3)
        if m * m == q // 3 and m >= d + 1 and (m - d + 1) % 2 == 0:
            out.append((d, (m - d + 1) // 2, m))
    out = sorted(out)
    # Exact pairwise 2-adic invariants: even lengths share one residue
    # modulo 2^(v2(12N)+1); odd centers share one residue modulo 4.
    t = valuation2(F)
    even_lengths = [d for d, _, _ in out if d % 2 == 0]
    if even_lengths:
        modulus = 1 << (t + 1)
        assert len({d % modulus for d in even_lengths}) == 1
    odd_centers = [m for d, _, m in out if d % 2 == 1]
    if odd_centers:
        assert len({m % 4 for m in odd_centers}) == 1
    return out


def self_check():
    """Recover the known 42/43 pair in the four-way example."""
    d, e, m, n = 42, 43, 7267, 7182
    C = (e**3 - e - d**3 + d) // 3
    assert d * m * m - e * n * n == C == 1806
    twelve_N = d * (3 * m * m + d * d - 1)
    assert twelve_N == e * (3 * n * n + e * e - 1)
    assert twelve_N == 12 * 554503705
    assert 554503705 in pair_candidates(42, 43, 10**18)
    assert len(all_representations(554503705)) == 4


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--max-length", type=int, default=100)
    parser.add_argument("--max-N", type=int, default=10**18)
    parser.add_argument("--workers", type=int, default=4)
    parser.add_argument("--output", type=Path, default=Path("pell-pair-candidates.json"))
    args = parser.parse_args()
    self_check()
    pairs = [(d, e) for d in range(1, args.max_length + 1)
             for e in range(d + 1, args.max_length + 1)]
    candidates = {}
    with ProcessPoolExecutor(max_workers=args.workers) as pool:
        future_to_pair = {
            pool.submit(pair_candidates, d, e, args.max_N): (d, e)
            for d, e in pairs
        }
        for future in as_completed(future_to_pair):
            d, e = future_to_pair[future]
            for N in future.result():
                candidates.setdefault(N, set()).add((d, e))
    report = []
    for N, pair_list in sorted(candidates.items()):
        reps = all_representations(N)
        if len(reps) >= 3:
            report.append({
                "N": N,
                "generating_pairs": sorted([list(p) for p in pair_list]),
                "representations": [
                    {"length": d, "start": s, "center": m} for d, s, m in reps
                ],
            })
    args.output.write_text(json.dumps(report, indent=2) + "\n")
    print(json.dumps({
        "pair_count": len(pairs),
        "candidate_count": len(candidates),
        "at_least_three_way_count": len(report),
        "five_way_candidates": [x for x in report if len(x["representations"]) >= 5],
        "output": str(args.output),
    }, indent=2))


if __name__ == "__main__":
    main()
