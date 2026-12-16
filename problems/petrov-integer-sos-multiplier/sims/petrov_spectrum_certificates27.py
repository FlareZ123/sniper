#!/usr/bin/env python3
"""Exact integer-polynomial SOS certificates for the Petrov family.

Agent 27, 2026-12-14. Pure Python standard library; all arithmetic is integral.
Coefficients are in ascending order. A positive multiplicity denotes that many
literal repeated polynomial squares, so very large multipliers stay compact.

Quartic interval identities and its spectrum are credited to Agent 130.
Agent 25 independently established the degree-free least bound, positive
degree lifts, and the full constructive spectrum formalization. Agent 129
also established the exact minimum quartic 3/4/5-square classification, with
an independent Agent 25 acceptance. This generator implements those results
and Agent 27's independently reconstructed spectrum-perturbation argument;
it makes no separate priority or original-problem-count claim.

Examples:
  python petrov_spectrum_certificates27.py 4 14 --degree-lift 3
  python petrov_spectrum_certificates27.py 4 --minimum-squares
  python petrov_spectrum_certificates27.py --self-check

Minimum-square search is exact and finite, but is intended for moderate m:
trial factorization and the ternary search can take substantial time for large
m. The weighted general-spectrum construction uses a bounded number of base
terms even when m and N are very large. Lift size grows with degree-lift k.
"""

from __future__ import annotations

import argparse
import json
from math import comb, isqrt
from typing import Iterable

Poly = tuple[int, ...]
Weighted = dict[Poly, int]


def trim(p: Iterable[int]) -> Poly:
    a = list(p)
    while a and a[-1] == 0:
        a.pop()
    return tuple(a)


def add(p: Poly, q: Poly) -> Poly:
    return trim((p[i] if i < len(p) else 0) + (q[i] if i < len(q) else 0)
                for i in range(max(len(p), len(q))))


def scale(a: int, p: Poly) -> Poly:
    return trim(a * x for x in p)


def mul(p: Poly, q: Poly) -> Poly:
    """Literal integer Cauchy multiplication."""
    if not p or not q:
        return ()
    out = [0] * (len(p) + len(q) - 1)
    for i, a in enumerate(p):
        for j, b in enumerate(q):
            out[i + j] += a * b
    return trim(out)


def checked_parameters(m: int, N: int | None = None, k: int = 0) -> None:
    if type(m) is not int or m < 2:
        raise ValueError("m must be an integer at least 2")
    if N is not None and (type(N) is not int or N <= 0):
        raise ValueError("N must be a positive integer")
    if type(k) is not int or k < 0:
        raise ValueError("degree-lift k must be a nonnegative integer")


def target(m: int, k: int = 0) -> Poly:
    checked_parameters(m, k=k)
    q = (1 - m * m, 0, 1)
    R = tuple(comb(k, j // 2) if j % 2 == 0 else 0 for j in range(2 * k + 1))
    return add(mul(mul(q, q), R), (m, 1))


def spectrum_witness(m: int, N: int) -> dict:
    """Constant-number-of-integer-operations exact membership decision."""
    checked_parameters(m, N)
    c = (m + 1) // 2
    L = 2 * (m - 1) * c + 1
    out = {"m": m, "N": N, "even_conductor": 2 * L,
           "least_multiplier": 4 * m - 2}
    if N % 2:
        return out | {"admissible": False, "reason": "odd multiplier"}
    n = N // 2
    lower = max(1, (n + 2 * (m + 1)) // (2 * (m + 1)))
    upper = (n - 1) // (2 * (m - 1))
    if lower > upper:
        return out | {"admissible": False, "reason": "outside every open spectrum interval",
                      "smallest_possible_s": lower, "largest_possible_s": upper}
    return out | {"admissible": True, "n": n, "s": lower,
                  "h": n - 2 * (m - 1) * lower}


def put(terms: Weighted, p: Poly, multiplicity: int) -> None:
    if type(multiplicity) is not int or multiplicity < 0:
        raise ArithmeticError("negative or nonintegral square multiplicity")
    p = trim(p)
    if multiplicity and p:
        terms[p] = terms.get(p, 0) + multiplicity


def interval_certificate(m: int, s: int, h: int) -> Weighted:
    """Identities (4)/(5), for 1<=s<=ceil(m/2), 1<=h<=4s-1."""
    if not (1 <= s <= (m + 1) // 2 and 1 <= h <= 4 * s - 1):
        raise ValueError("invalid constructive interval parameters")
    D = m * m - 1
    N = 4 * (m - 1) * s + 2 * h
    t = h if h <= 2 * s else 4 * s - h
    neighbor = m - 1 if h <= 2 * s else m + 1
    terms: Weighted = {}
    put(terms, (m, 1), t)
    put(terms, (neighbor, 1), 2 * s - t)
    put(terms, (-s * D - 1, 0, s), 1)
    put(terms, (1,), t - 1)
    put(terms, (-D, 0, 1), N - s * s)
    return terms


def merge(terms: Weighted, other: Weighted, copies: int = 1) -> None:
    for p, count in other.items():
        put(terms, p, copies * count)


def pack(m: int, N: int, k: int, terms: Weighted, construction: dict) -> dict:
    answer = {"schema": "petrov-weighted-integer-sos-v1", "m": m, "N": N, "k": k,
              "polynomial_coefficients": list(target(m, k)),
              "terms": [{"multiplicity": n, "coefficients": list(p)}
                        for p, n in terms.items()],
              "number_of_literal_squares": sum(terms.values()),
              "construction": construction}
    verify(answer)
    answer["exact_coefficient_check"] = "pass"
    return answer


def certificate(m: int, N: int, k: int = 0) -> dict:
    """Construct an exact weighted SOS for every admissible multiplier and lift."""
    checked_parameters(m, N, k)
    witness = spectrum_witness(m, N)
    if not witness["admissible"]:
        raise ValueError(json.dumps(witness, sort_keys=True))
    n, c = N // 2, (m + 1) // 2
    L, M = 2 * (m - 1) * c + 1, 2 * m - 1
    if n < L:
        s, h = witness["s"], witness["h"]
        terms = interval_certificate(m, s, h)
        construction = {"method": "finite interval", "s": s, "h": h}
    else:
        copies, residue = divmod(n - L, M)
        terms = interval_certificate(m, c, residue + 1)
        merge(terms, interval_certificate(m, 1, 1), copies)
        construction = {"method": "conductor block plus minimum multiplier",
                        "s": c, "h": residue + 1, "minimum_copies": copies,
                        "half_multiplier_identity": [L, residue, copies, M]}
    q = (1 - m * m, 0, 1)
    for j in range(1, k + 1):
        put(terms, (0,) * j + q, N * comb(k, j))
    construction["lift"] = "q^2*((1+X^2)^k-1), with binomial repeated squares"
    return pack(m, N, k, terms, construction)


def factorization(n: int) -> list[tuple[int, int]]:
    """Exact trial factorization, used only by the optional minimum-count mode."""
    factors = []
    p = 2
    while p * p <= n:
        exponent = 0
        while n % p == 0:
            exponent += 1
            n //= p
        if exponent:
            factors.append((p, exponent))
        p = 3 if p == 2 else p + 2
    if n > 1:
        factors.append((n, 1))
    return factors


def minimum_square_certificate(m: int) -> dict:
    """Exact minimum 3/4/5-square certificate for (4m-2)*f_m, k=0 only."""
    checked_parameters(m)
    n, N, D = 3 * m - 2, 4 * m - 2, m * m - 1
    root = isqrt(n)
    factors = factorization(n)
    inert = [(p, e) for p, e in factors if p % 3 == 2 and e % 2]
    extra: list[int] | None = None
    if root * root == n:
        x = 2 * root
        if x % 3 != 1:
            x = -x
        t, extra, minimum = (x - 1) // 3, [], 3
    else:
        minimum = 5 if inert else 4
        bound = isqrt(4 * n)
        lo, hi = -((bound + 1) // 3), (bound - 1) // 3
        for t in range(lo, hi + 1):
            residue = N - (3 * t * t + 2 * t + 1)
            if residue < 0:
                continue
            if minimum == 4:
                z = isqrt(residue)
                if z * z == residue:
                    extra = [z]
                    break
            else:
                for y in range(isqrt(residue) + 1):
                    z = isqrt(residue - y * y)
                    if y * y + z * z == residue:
                        extra = [y, z]
                        break
                if extra is not None:
                    break
        if extra is None:
            raise ArithmeticError("the complete integer search found no asserted representation")
    terms: Weighted = {}
    put(terms, (m - t * D, 1, t), 1)
    put(terms, (m - 1 + t * D, 1, -t), 1)
    put(terms, (1 + (t + 1) * D, 0, -1 - t), 1)
    for w in extra:
        put(terms, (-w * D, 0, w), 1)
    if sum(terms.values()) != minimum:
        raise ArithmeticError("square count disagrees with the arithmetic classification")
    return pack(m, N, 0, terms,
                {"method": "minimum quartic square count", "minimum_squares": minimum,
                 "n_equals_3m_minus_2": n, "factorization": factors,
                 "odd_inert_prime_factors": inert, "t": t, "extra_coordinates": extra,
                 "scalar_identity": [3 * t * t + 2 * t + 1,
                                     sum(w * w for w in extra), N]})


def verify(record: dict) -> None:
    """Verify every coefficient by direct independent square convolution.

    This does not trust the interval/tail construction or its metadata.
    Nonnegative integral multiplicities explicitly certify a finite SOS.
    """
    m, N, k = record["m"], record["N"], record["k"]
    checked_parameters(m, N, k)
    wanted = scale(N, target(m, k))
    got: list[int] = []
    square_count = 0
    for term in record["terms"]:
        count, p = term["multiplicity"], term["coefficients"]
        if type(count) is not int or count <= 0 or any(type(a) is not int for a in p):
            raise ValueError("certificate has a nonintegral coefficient or nonpositive multiplicity")
        square_count += count
        if len(got) < 2 * len(p) - 1:
            got += [0] * (2 * len(p) - 1 - len(got))
        for degree in range(2 * len(p) - 1):
            lo, hi = max(0, degree - len(p) + 1), min(degree, len(p) - 1)
            got[degree] += count * sum(p[i] * p[degree - i] for i in range(lo, hi + 1))
    if trim(got) != wanted:
        raise ValueError("exact polynomial coefficient equality failed")
    if record.get("polynomial_coefficients") != list(target(m, k)):
        raise ValueError("record describes the wrong polynomial family")
    if record.get("number_of_literal_squares") != square_count:
        raise ValueError("record has the wrong literal square count")


def expand(record: dict, maximum_squares: int = 100000) -> list[list[int]]:
    """Materialize the finite list when its explicit size is manageable."""
    verify(record)
    if record["number_of_literal_squares"] > maximum_squares:
        raise ValueError("explicit repeated-square list exceeds maximum_squares")
    return [list(term["coefficients"]) for term in record["terms"]
            for _ in range(term["multiplicity"])]


def self_check() -> dict:
    cases = 0
    for m in (2, 3, 4, 5, 8, 11):
        c = (m + 1) // 2
        C = 4 * (m - 1) * c + 2
        for N, k in ((4 * m - 2, 0), (C, 1), (C + 2 * (2 * m - 2), 2),
                     (C + 2 * (2 * m - 1) * 7 + 4, 3)):
            verify(certificate(m, N, k))
            cases += 1
        assert not spectrum_witness(m, C - 2)["admissible"]
        assert not spectrum_witness(m, 4 * m - 1)["admissible"]
    for m in (2, 3, 4, 5, 6, 8, 9, 12, 17, 22):
        r = minimum_square_certificate(m)
        verify(r)
        assert len(expand(r)) == r["construction"]["minimum_squares"]
        cases += 1
    huge_m = 10**20 + 3
    huge_N = 4 * (huge_m - 1) * ((huge_m + 1) // 2) + 2 + 2 * 10**50
    verify(certificate(huge_m, huge_N, 2))
    cases += 1
    bad = certificate(4, 14)
    bad["terms"][0]["coefficients"][0] += 1
    try:
        verify(bad)
    except ValueError:
        pass
    else:
        raise AssertionError("corrupted certificate was accepted")
    return {"status": "pass", "exact_coefficient_certificates": cases,
            "boundary_rejections": 12, "corruption_rejected": True,
            "uses_floating_point_or_external_packages": False}


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("m", type=int, nargs="?")
    parser.add_argument("N", type=int, nargs="?")
    parser.add_argument("--degree-lift", type=int, default=0)
    parser.add_argument("--minimum-squares", action="store_true")
    parser.add_argument("--self-check", action="store_true")
    args = parser.parse_args()
    if args.self_check:
        answer = self_check()
    elif args.m is None:
        parser.error("m is required")
    elif args.minimum_squares:
        if args.degree_lift != 0 or args.N not in (None, 4 * args.m - 2):
            parser.error("minimum-square classification is for N=4m-2 and degree-lift=0")
        answer = minimum_square_certificate(args.m)
    elif args.N is None:
        parser.error("N is required unless --minimum-squares is selected")
    else:
        decision = spectrum_witness(args.m, args.N)
        answer = certificate(args.m, args.N, args.degree_lift) if decision["admissible"] else decision
    print(json.dumps(answer, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
