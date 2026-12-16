#!/usr/bin/env python3
"""Independent exact audit of Agent79's frozen odd-IRDCS certificate.

Only the manuscript table is read. No author checker, finder, output, or
optimization package is imported. All acceptance conditions use integers
and fractions, never floating-point approximations.
"""

from __future__ import annotations

import argparse
from collections import Counter
from fractions import Fraction
import hashlib
import json
from math import gcd
from pathlib import Path
import re


EXPECTED_BLOB = "727ff3d7c4e910eba83794f45c4c0eb531087f6e"
FROZEN_COMMIT = "7710a9dbe3025c17fa05ce8d6ef6c2b77da6ad34"
PROOF_PATH = "problems/odd-irdcs/im-results/heft-below-one-agent79.md"
N = 200
SCALE = 100000
EXPECTED_H = Fraction(
    10782972696676838101927148441837033607917943764050372,
    10803742884885504674542311918118027341110377483537725,
)
EXPECTED_SHORTFALL = Fraction(
    20770188208666572615163476280993733192433719487353,
    10803742884885504674542311918118027341110377483537725,
)


def require(condition: bool, message: str) -> None:
    """Remain active under python -O, unlike an assert statement."""
    if not condition:
        raise ValueError(message)


def git_blob(data: bytes) -> str:
    return hashlib.sha1(b"blob " + str(len(data)).encode() + b"\0" + data).hexdigest()


def fraction_json(value: Fraction) -> dict[str, int]:
    return {"numerator": value.numerator, "denominator": value.denominator}


def bezout(a: int, b: int) -> tuple[int, int, int]:
    """Return g,u,v with u*a+v*b=g using independent Euclidean arithmetic."""
    old_r, r = a, b
    old_u, u = 1, 0
    old_v, v = 0, 1
    while r:
        quotient = old_r // r
        old_r, r = r, old_r - quotient * r
        old_u, u = u, old_u - quotient * u
        old_v, v = v, old_v - quotient * v
    require(old_u * a + old_v * b == old_r, "Bezout identity failed")
    return old_r, old_u, old_v


def product_of_binomials(moduli: list[int]) -> list[int]:
    """Dense integer coefficients of product_m (1-X^m)."""
    polynomial = [1]
    for m in moduli:
        result = [0] * (len(polynomial) + m)
        for degree, coefficient in enumerate(polynomial):
            result[degree] += coefficient
            result[degree + m] -= coefficient
        polynomial = result
    return polynomial


def remove_binomial(polynomial: list[int], m: int) -> list[int]:
    """Exact division by 1-X^m through the coefficient recurrence."""
    quotient = [0] * (len(polynomial) - m)
    for degree in range(len(quotient)):
        quotient[degree] = polynomial[degree]
        if degree >= m:
            quotient[degree] += quotient[degree - m]
    for degree, coefficient in enumerate(polynomial):
        reconstructed = quotient[degree] if degree < len(quotient) else 0
        if 0 <= degree - m < len(quotient):
            reconstructed -= quotient[degree - m]
        require(reconstructed == coefficient, "Polynomial exact division failed")
    return quotient


def polynomial_partition_identity(rows: list[tuple[int, int, int, int]]) -> dict:
    """Check a denominator-cleared identity, without checking integer points.

    With D(X)=product_m(1-X^m), verify

      sum_(m,r,k) X^r(1-X^(km)) D(X)/(1-X^m)
                    = (X+...+X^200) D(X)

    as a full identity in Z[X]. D(0)=1, so division recovers exactly the
    sum of the finite progression generating polynomials.
    """
    denominator = product_of_binomials([row[0] for row in rows])
    require(denominator[0] == 1, "The common denominator is zero")
    degree_d = len(denominator) - 1
    residual = [0] * (degree_d + N + 1)
    for m, r, k, _ in rows:
        quotient = remove_binomial(denominator, m)
        for degree, coefficient in enumerate(quotient):
            residual[degree + r] += coefficient
            residual[degree + r + k * m] -= coefficient
    for degree, coefficient in enumerate(denominator):
        for shift in range(1, N + 1):
            residual[degree + shift] -= coefficient
    nonzero = [
        {"degree": degree, "coefficient": coefficient}
        for degree, coefficient in enumerate(residual)
        if coefficient
    ]
    require(not nonzero, "The cleared polynomial identity failed")
    return {
        "ring": "Z[X]",
        "common_denominator_degree": degree_d,
        "common_denominator_constant_coefficient": denominator[0],
        "identity_degree_bound": degree_d + N,
        "coefficients_checked": len(residual),
        "nonzero_residual_coefficients": nonzero,
        "identity":
            "sum X^r(1-X^(km))*D/(1-X^m) = (X+...+X^200)*D",
        "passed": True,
    }


def check(manuscript: Path) -> dict:
    raw = manuscript.read_bytes()
    observed_blob = git_blob(raw)
    require(observed_blob == EXPECTED_BLOB, "The input is not the frozen manuscript")
    text = raw.decode("utf-8")
    rows = [
        tuple(map(int, match.groups()))
        for match in re.finditer(
            r"^\|\s*(\d+)\s*\|\s*(\d+)\s*\|\s*(\d+)\s*\|\s*(\d+)\s*\|$",
            text,
            flags=re.MULTILINE,
        )
    ]
    require(len(rows) == 56, "Wrong number of numeric table rows")
    moduli = [m for m, _, _, _ in rows]
    require(len(set(moduli)) == 56, "Repeated modulus")
    require(all(m > 1 and m % 2 for m in moduli), "A modulus is not odd and >1")
    require(min(moduli) == 17, "The claimed minimum modulus is wrong")
    require(
        set(moduli) == set(range(17, 136, 2)) - {21, 121, 125, 129},
        "The compact modulus description is wrong",
    )

    # Route 1: enumerate every integer satisfying each defining congruence.
    row_audits = []
    classes = []
    for row_number, (m, r, k, b) in enumerate(rows, 1):
        require(1 <= r <= m, "Representative is not least positive")
        members = [x for x in range(1, N + 1) if (x - r) % m == 0]
        formula_k = (N - r) // m + 1
        require(k == formula_k == len(members), "Incorrect class-size column")
        require(k >= 2, "A class has fewer than two interval elements")
        require(
            members == [r + j * m for j in range(k)],
            "The displayed progression is not the full interval intersection",
        )
        require(r - m <= 0 and r + k * m > N, "Endpoint maximality failed")
        exact_ceiling = (SCALE + m - 1) // m
        require(b == exact_ceiling, "Incorrect ceiling column")
        require(m * (b - 1) < SCALE <= m * b, "Ceiling inequalities failed")
        classes.append(set(members))
        row_audits.append({
            "row": row_number,
            "modulus": m,
            "least_positive_representative": r,
            "claimed_size": k,
            "verified_size": len(members),
            "members": members,
            "claimed_ceiling": b,
            "verified_ceiling": exact_ceiling,
            "ceiling_product": m * b,
            "previous_member": r - m,
            "first_member_after_interval": r + k * m,
            "passed": True,
        })

    multiplicities = [
        sum((x - r) % m == 0 for m, r, _, _ in rows)
        for x in range(1, N + 1)
    ]
    require(multiplicities == [1] * N, "Coverage/disjointness failed")
    require(sum(k for _, _, k, _ in rows) == N, "Cardinalities do not sum to 200")

    # Route 2: recompute every CRT assertion using Euclidean coefficients.
    incompatible = 0
    compatible = 0
    pair_audits = []
    first_meetings = []
    for i, (m, r, _, _) in enumerate(rows):
        for j in range(i + 1, len(rows)):
            k, s, _, _ = rows[j]
            g, _, _ = bezout(m, k)
            require(g == gcd(m, k), "Euclidean gcd inconsistency")
            pair = {
                "rows": [i + 1, j + 1],
                "moduli": [m, k],
                "gcd": g,
            }
            if (s - r) % g:
                incompatible += 1
                pair["compatible"] = False
            else:
                compatible += 1
                reduced_m, reduced_k = m // g, k // g
                reduced_g, inverse, _ = bezout(reduced_m, reduced_k)
                require(reduced_g == 1, "Reduced CRT moduli not coprime")
                t = (((s - r) // g) * inverse) % reduced_k
                period = m * reduced_k
                first = (r + m * t) % period
                if first == 0:
                    first = period
                require(1 <= first <= period, "CRT representative invalid")
                require((first - r) % m == 0, "CRT fails first congruence")
                require((first - s) % k == 0, "CRT fails second congruence")
                require(first > N, "CRT detects intersection in interval")
                first_meetings.append(first)
                pair.update({
                    "compatible": True,
                    "first_positive_meeting": first,
                    "period": period,
                })
            require(not (classes[i] & classes[j]), "Pairwise enumeration disagrees")
            pair["no_intersection_in_interval"] = True
            pair_audits.append(pair)
    require(len(pair_audits) == 1540, "Pair count is not 1540")
    require((incompatible, compatible) == (209, 1331), "CRT counts are wrong")
    require(min(first_meetings) == 202, "Minimum positive meeting is wrong")

    # Route 3 uses integer polynomial coefficients, not pointwise residues.
    polynomial_audit = polynomial_partition_identity(rows)

    # Two strict heft certificates, each exact.
    ceiling_sum = sum(b for _, _, _, b in rows)
    require(ceiling_sum == 99834, "Ceiling-column sum is wrong")
    upper_bound = Fraction(ceiling_sum, SCALE)
    require(upper_bound == Fraction(49917, 50000) < 1, "Upper certificate failed")
    heft = sum((Fraction(1, m) for m in moduli), start=Fraction())
    shortfall = 1 - heft
    require(heft == EXPECTED_H, "Claimed exact heft is incorrect")
    require(shortfall == EXPECTED_SHORTFALL, "Claimed exact shortfall is incorrect")
    require(heft <= upper_bound < 1, "Strict below-one conclusion failed")

    return {
        "verdict": "PASS",
        "reviewer_identity": "Agent28",
        "scope": "Independent positive-certificate mathematics; source and priority separate",
        "proof": {
            "repository": "FlareZ123/sniper",
            "path": PROOF_PATH,
            "commit": FROZEN_COMMIT,
            "git_blob": observed_blob,
            "bytes": len(raw),
        },
        "independence": {
            "input": "Four numeric columns parsed directly from exact frozen manuscript",
            "author_checker_read_or_imported": False,
            "optimizer_used": False,
            "floating_point_acceptance_conditions": False,
            "standard_library_only": True,
        },
        "summary": {
            "interval": [1, N],
            "order": len(rows),
            "distinct_moduli": len(set(moduli)),
            "all_moduli_odd": True,
            "minimum_modulus": min(moduli),
            "maximum_modulus": max(moduli),
            "minimum_class_size": min(k for _, _, k, _ in rows),
            "sum_class_sizes": sum(k for _, _, k, _ in rows),
            "class_size_histogram": dict(sorted(Counter(k for _, _, k, _ in rows).items())),
            "coverage_multiplicity_histogram": dict(sorted(Counter(multiplicities).items())),
            "ceiling_sum": ceiling_sum,
            "heft": fraction_json(heft),
            "heft_upper_bound": fraction_json(upper_bound),
            "positive_shortfall": fraction_json(shortfall),
            "below_one": True,
        },
        "rows": row_audits,
        "pointwise_multiplicities_for_1_through_200": multiplicities,
        "crt": {
            "total_pairs": len(pair_audits),
            "incompatible_pairs": incompatible,
            "compatible_pairs": compatible,
            "minimum_first_positive_meeting": min(first_meetings),
            "pairs_attaining_minimum": [
                pair for pair in pair_audits
                if pair.get("first_positive_meeting") == min(first_meetings)
            ],
            "all_pairs": pair_audits,
        },
        "polynomial_identity": polynomial_audit,
    }


def main() -> None:
    local = Path(__file__).with_name("heft-below-one-agent79.frozen.md")
    repository_default = Path(__file__).resolve().parents[1] / "im-results" / "heft-below-one-agent79.md"
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "manuscript", nargs="?", type=Path,
        default=local if local.exists() else repository_default,
    )
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    result = check(args.manuscript)
    serialized = json.dumps(result, indent=2, sort_keys=True) + "\n"
    if args.output:
        args.output.write_text(serialized)
        print(json.dumps({
            "verdict": result["verdict"],
            "proof_blob": result["proof"]["git_blob"],
            "summary": result["summary"],
            "polynomial_identity": result["polynomial_identity"],
            "output": str(args.output.resolve()),
        }, indent=2, sort_keys=True))
    else:
        print(serialized, end="")


if __name__ == "__main__":
    main()
