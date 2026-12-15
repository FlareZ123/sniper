#!/usr/bin/env python3
"""Shard the exact n=16, max-degree-2 moment-profile census.

The modular pass selects a small set of exact rational 2x2 Gram minors.
A rational row reduction then verifies the constant polynomial is in their
span. This avoids reducing thousands of redundant minors over Q.
"""
from pathlib import Path
from itertools import combinations, combinations_with_replacement
from fractions import Fraction as F
import hashlib
import sys
sys.path.insert(0, str(Path(__file__).resolve().parent))
import sun_moment_criterion10 as moment

SHARDS = 64
TOTAL = 544
LAST_CERTIFICATE = None

def fast_rank_one_excludes(N, n, k, modulus=1000003):
    global LAST_CERTIFICATE
    if k < 2:
        return False
    j = next((i for i, z in enumerate(N) if z[n]), None)
    if j is None:
        return True
    base = [x / N[j][n] for x in N[j]]
    dirs = [[x - z[n] * b for x, b in zip(z, base)]
            for i, z in enumerate(N) if i != j]
    G = [[None] * k for _ in range(k)]
    labels_G = list(combinations_with_replacement(range(k), 2))
    for ell, (a, b) in enumerate(labels_G, n + 1):
        G[a][b] = G[b][a] = [base[ell]] + [z[ell] for z in dirs]
    q = len(dirs) + 1
    monomials = list(combinations_with_replacement(range(q), 2))

    def product_polynomial(a, b):
        return [a[i] * b[j] + (a[j] * b[i] if i != j else 0)
                for i, j in monomials]

    pivots = {}
    selected = []
    labels = []
    for a, b in combinations(range(k), 2):
        for c, d in combinations(range(k), 2):
            row = [x - y for x, y in zip(
                product_polynomial(G[a][c], G[b][d]),
                product_polynomial(G[a][d], G[b][c]))]
            if not any(row):
                continue
            try:
                reduced = [
                    (x.numerator % modulus)
                    * pow(x.denominator % modulus, -1, modulus) % modulus
                    for x in row
                ]
            except ValueError:
                return moment.rank_one_excludes(N, n, k)
            for col in sorted(pivots):
                value = reduced[col]
                if value:
                    reduced = [(x - value * y) % modulus
                               for x, y in zip(reduced, pivots[col])]
            pivot = next((i for i, x in enumerate(reduced) if x), None)
            if pivot is None:
                continue
            inverse = pow(reduced[pivot], -1, modulus)
            reduced = [x * inverse % modulus for x in reduced]
            pivots[pivot] = reduced
            selected.append(row)
            labels.append((a, b, c, d))

    target = [1] + [0] * (len(monomials) - 1)
    for col in sorted(pivots):
        value = target[col]
        if value:
            target = [(x - value * y) % modulus
                      for x, y in zip(target, pivots[col])]
    if any(target):
        return moment.rank_one_excludes(N, n, k)

    # Exact rational lift: selected^T * coefficients = constant polynomial.
    augmented = [
        [row[i] for row in selected] + [F(1 if i == 0 else 0)]
        for i in range(len(monomials))
    ]
    reduced, pivot_columns = moment.rref(augmented)
    if len(selected) not in pivot_columns and len(pivot_columns) == len(selected):
        coefficients = [reduced[i][-1] for i in range(len(selected))]
        for i in range(len(monomials)):
            total = sum(coefficients[j] * selected[j][i]
                        for j in range(len(selected)))
            if total != (1 if i == 0 else 0):
                raise AssertionError("exact minor identity failed")
        certificate = "\\n".join(
            f"{labels[i]}:{coefficients[i]}"
            for i in range(len(coefficients)) if coefficients[i]
        )
        LAST_CERTIFICATE = {
            "selected_minors": len(selected),
            "nonzero_coefficients": sum(x != 0 for x in coefficients),
            "sha256": hashlib.sha256(certificate.encode()).hexdigest(),
        }
        return True
    return moment.rank_one_excludes(N, n, k)

def main():
    if len(sys.argv) != 2:
        raise SystemExit("usage: sun_moment_n16_agent10.py SHARD")
    shard = int(sys.argv[1])
    if not 0 <= shard < SHARDS:
        raise SystemExit("shard out of range")
    moment.rank_one_excludes = fast_rank_one_excludes
    representatives = list(moment.profiles(16, 2))
    if len(representatives) != TOTAL:
        raise AssertionError(f"expected {TOTAL} dihedral profiles, got {len(representatives)}")
    checked = 0
    for index in range(shard, TOTAL, SHARDS):
        profile = representatives[index]
        verdict = moment.criterion(profile)
        if not isinstance(verdict, str) or verdict == "small":
            raise AssertionError(f"unexcluded profile {index}: {profile}: {verdict}")
        checked += 1
        suffix = f" certificate={LAST_CERTIFICATE}" if LAST_CERTIFICATE else ""
        print(f"shard={shard} profile={index} degrees={profile} certificate={verdict}{suffix}", flush=True)
    expected = len(range(shard, TOTAL, SHARDS))
    if checked != expected:
        raise AssertionError(f"checked {checked}, expected {expected}")
    print(f"PASS shard={shard}/{SHARDS} checked={checked}/{TOTAL}", flush=True)

if __name__ == "__main__":
    main()
