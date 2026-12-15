#!/usr/bin/env python3
"""Independent finite regression for Agent150's mixed-conductor certificate.

The exact lower bound is analytic; these tests check the strict Lean arithmetic
certificate and independently reconstruct the matching CRT upper witnesses.
"""
from pathlib import Path
import subprocess
import sys

from sympy import Poly, Symbol, cyclotomic_poly, totient

ROOT = Path(__file__).resolve().parents[4]
LEAN = ROOT / "problems/fooling-set-circulant-rank/sims/MixedConductor150.lean"
EXPECTED_BLOB = "e780c0e7bbe1d5e07192c52efbb5c9ac747c1d50"


def check_lean():
    blob = subprocess.check_output(["git", "hash-object", str(LEAN)], text=True).strip()
    assert blob == EXPECTED_BLOB, (blob, EXPECTED_BLOB)
    result = subprocess.run(
        ["lean", "--trust=0", "-DwarningAsError=true", str(LEAN)],
        cwd=ROOT, text=True, capture_output=True, check=True,
    )
    output = result.stdout + result.stderr
    expected = {
        "residual_budget", "exceptional_budget", "exceptional_saturation",
        "restricted_mean_nonzero", "exceptional_trace_nonzero",
        "parity_trace_nonzero", "bounded_max", "no_large_mixed_conductor",
        "simple_saturation",
    }
    found = {line.split(".")[-1].split()[0] for line in output.splitlines()
             if "MixedConductor150." in line and "depends on axioms:" in line}
    assert found == expected, (found, expected, output)
    assert "sorryAx" not in output and "admit" not in output
    allowed = {"propext", "Quot.sound", "Classical.choice"}
    for line in output.splitlines():
        if "depends on axioms:" in line:
            rhs = line.split("depends on axioms:", 1)[1]
            axioms = {x.strip() for x in rhs.strip().strip("[]").split(",") if x.strip()}
            assert axioms <= allowed, (line, axioms - allowed)
    print("PASS: exact pinned Lean source, 9 strict declarations, standard axioms only")


def divisors(n):
    return [d for d in range(1, n + 1) if n % d == 0]


def upper_witness(q, m):
    assert q >= 2 and q & (q - 1) == 0 and m >= 3 and m % 2 == 1
    n = q * m
    # H(0)=0 and H(y)+H(-y)=1 on every nonzero opposite pair.
    def H(y):
        y %= m
        return int(1 <= y <= (m - 1) // 2)

    values = []
    for t in range(n):
        x, y = t % q, t % m
        values.append(int(x == 0) - H(y))
    assert values[0] == 1
    for t in range(1, n):
        assert values[t] * values[(-t) % n] == 0, (q, m, t)

    z = Symbol("z")
    polynomial = Poly(sum(value * z**i for i, value in enumerate(values)), z, domain="ZZ")
    rank = 0
    for d in divisors(n):
        phi = int(totient(d))
        cyclotomic = Poly(cyclotomic_poly(d, z), z, domain="ZZ")
        if not polynomial.rem(cyclotomic).is_zero:
            rank += phi
    assert rank == q + m - 1, (q, m, rank, q + m - 1)
    return rank


def main():
    check_lean()
    cases = [(q, m) for q in (2, 4, 8, 16) for m in (3, 9, 27, 81)]
    for q, m in cases:
        rank = upper_witness(q, m)
        print(f"PASS: q={q}, m={m}, order={q*m}, exact CRT rank={rank}")
    print(f"PASS: {len(cases)} exact CRT witnesses and pointwise fooling identities")


if __name__ == "__main__":
    main()
