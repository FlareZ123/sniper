#!/usr/bin/env python3
"""Construct exact integer unit-width rank-two field detectors of any degree.

Standard library only.  The analytic theorem is every-degree-unit-width-
agent146.md, Git blob cc11eff1ccb1d88e60af951e1254424b00bb34e6.
Every arithmetic check below uses fractions.Fraction, integer powers, and
deterministic trial-division primality.  No floating point is used.

Usage:
    python generate_every_degree146.py 4 --output every_degree4_report146.json
    python generate_every_degree146.py 4 --fixed-scale 16 --output degree4_N16.json

The optional fixed scale is certified directly, without a growing-grid search.
The separate uniform-scale-sixteen-agent146.md proves that 16 always succeeds.

The output encodes the full rational witness by its distinct columns;
duplicate each of those columns twice in the displayed order.
"""
from __future__ import annotations

import argparse
from fractions import Fraction as Q
import json
from math import comb, isqrt
from pathlib import Path

Interval = tuple[Q, Q]
PROOF_BLOB = "cc11eff1ccb1d88e60af951e1254424b00bb34e6"


def singleton(a: int | Q) -> Interval:
    return Q(a), Q(a)


def add(a: Interval, b: Interval) -> Interval:
    return a[0] + b[0], a[1] + b[1]


def neg(a: Interval) -> Interval:
    return -a[1], -a[0]


def sub(a: Interval, b: Interval) -> Interval:
    return add(a, neg(b))


def mul(a: Interval, b: Interval) -> Interval:
    products = [x*y for x in a for y in b]
    return min(products), max(products)


def reciprocal(a: Interval) -> Interval:
    if not (a[1] < 0 or a[0] > 0):
        raise ValueError("An interval denominator contains zero")
    return 1/a[1], 1/a[0]


def positive_power(a: Interval, exponent: int) -> Interval:
    """Integer powers of a strictly positive interval, including negative."""
    if a[0] <= 0:
        raise ValueError("Positive interval required for integer power")
    if exponent >= 0:
        return a[0]**exponent, a[1]**exponent
    return a[1]**exponent, a[0]**exponent


def isum(values) -> Interval:
    answer = singleton(0)
    for value in values:
        answer = add(answer, value)
    return answer


def cross(a: list[Interval], b: list[Interval]) -> list[Interval]:
    return [
        sub(mul(a[1], b[2]), mul(a[2], b[1])),
        sub(mul(a[2], b[0]), mul(a[0], b[2])),
        sub(mul(a[0], b[1]), mul(a[1], b[0])),
    ]


def sign_parity(exponent: int) -> int:
    return 1 if exponent % 2 == 0 else -1


def prime(n: int) -> bool:
    if n < 2:
        return False
    if n % 2 == 0:
        return n == 2
    return all(n % k for k in range(3, isqrt(n)+1, 2))


def next_prime_above(bound: int) -> int:
    candidate = max(2, bound+1)
    while not prime(candidate):
        candidate += 1
    return candidate


def floor_fraction(q: Q) -> int:
    return q.numerator // q.denominator


def determinant3(A: list[list[Q]]) -> Q:
    (a,b,c), (d,e,f), (g,h,i) = A
    return a*(e*i-f*h) - b*(d*i-f*g) + c*(d*h-e*g)


class Detector:
    def __init__(self, degree: int):
        if degree < 2:
            raise ValueError("The degree must be at least two")
        self.degree = degree
        self.m = degree+1
        self.coefficient_bound = 2**self.m-self.m-1
        self.P = next_prime_above(self.coefficient_bound)
        self.c = self.m-sign_parity(self.m)*self.P
        self.lo = Q(2)
        self.hi = Q(4)
        while self.F(self.hi) <= 0:
            self.hi *= 2
        if not self.F(self.lo) < 0 < self.F(self.hi):
            raise AssertionError("Invalid initial root isolation")
        self.refinements = 0

    def F(self, t: Q) -> Q:
        return (t-1)**self.m + sign_parity(self.m)*(self.c*t-1)

    def f(self, t: Q) -> Q:
        return self.F(t)/t

    def refine(self):
        midpoint = (self.lo+self.hi)/2
        value = self.F(midpoint)
        if value == 0:
            raise AssertionError("Unexpected rational root of irreducible f")
        if value < 0:
            self.lo = midpoint
        else:
            self.hi = midpoint
        self.refinements += 1

    def observation(self, i: int, j: int) -> int | None:
        if j == 0:
            return 1 if i != 0 else None
        if i == 0:
            return 1
        if i == j:
            return 1
        if i == j+1:
            return 0
        if (i, j) == (1, self.m):
            return self.c
        return None

    def core_interval(self, i: int, j: int) -> Interval:
        observed = self.observation(i, j)
        if observed is not None:
            return singleton(observed)
        t = self.lo, self.hi
        if (i, j) == (0, 0):
            return t
        r = sub(t, singleton(1))
        k = j-i+1
        term = positive_power(r, k)
        if sign_parity(k-1) < 0:
            term = neg(term)
        return mul(add(singleton(1), term), reciprocal(t))

    def core_value(self, t: Q, i: int, j: int) -> Q:
        observed = self.observation(i, j)
        if observed is not None:
            return Q(observed)
        if (i, j) == (0, 0):
            return t
        k = j-i+1
        return (1+sign_parity(k-1)*(t-1)**k)/t

    def observed_rows_signs(self, j: int) -> tuple[list[int], list[int]]:
        if j == 0:
            return list(range(1, self.m+1)), [-1, -1]+[1]*(self.m-2)
        if j < self.m:
            return [0, j, j+1], [-1, 1, 1]
        return [0, 1, self.m], (
            [1, -1, -1] if self.m % 2 == 0 else [-1, -1, 1]
        )

    def grid_floors(self, N: int) -> dict[tuple[int, int], int]:
        """Refine the one real root until every irrational grid cell is fixed."""
        while True:
            result = {}
            unresolved = False
            for i in range(self.m+1):
                for j in range(self.m+1):
                    if self.observation(i, j) is not None:
                        continue
                    lo, hi = self.core_interval(i, j)
                    a, b = floor_fraction(N*lo), floor_fraction(N*hi)
                    if a != b:
                        unresolved = True
                    else:
                        result[i, j] = a
            if not unresolved:
                return result
            self.refine()

    def literal_box(self, N: int, floors) -> list[list[int]]:
        lower = [[0]*(2*(self.m+1)) for _ in range(self.m+1)]
        for j in range(self.m+1):
            rows, signs = self.observed_rows_signs(j)
            sign_at = dict(zip(rows, signs))
            for i in range(self.m+1):
                observed = self.observation(i, j)
                if observed is None:
                    lower[i][2*j] = lower[i][2*j+1] = floors[i, j]
                else:
                    sigma = sign_at[i]
                    lower[i][2*j] = N*observed - int(sigma < 0)
                    lower[i][2*j+1] = N*observed - int(sigma > 0)
        return lower

    def certify(self, N: int, lower):
        box = [[(Q(v, N), Q(v+1, N)) for v in row] for row in lower]
        a = [row[0] for row in box]
        z = [row[2] for row in box]
        A, Z = isum(a[3:]), isum(z[3:])
        D = sub(mul(a[2], z[1]), mul(a[1], z[2]))
        n0 = [
            sub(mul(A, z[2]), mul(a[2], Z)),
            sub(mul(a[1], Z), mul(A, z[1])),
        ] + [D]*(self.m-2)
        report = []
        all_positive = D[0] > 0 and a[0][0] > 2
        for j in range(self.m+1):
            rows, signs = self.observed_rows_signs(j)
            if j == 0:
                normal = n0
            else:
                normal = cross([a[i] for i in rows],
                               [box[i][2*j] for i in rows])
            signed = [v if s > 0 else neg(v) for s,v in zip(signs, normal)]
            all_positive &= all(v[0] > 0 for v in signed)
            report.append({
                "pair": j, "rows_zero_based": rows, "signs": signs,
                "signed_normal_bounds": [[str(v) for v in I] for I in signed],
            })
        return bool(all_positive), D, report

    def rational_witness(self, N: int, lower):
        while True:
            q = (self.lo+self.hi)/2
            core = [[self.core_value(q, i, j) for j in range(self.m+1)]
                    for i in range(self.m+1)]
            belongs = all(
                Q(lower[i][2*j+k], N) <= core[i][j]
                <= Q(lower[i][2*j+k]+1, N)
                for i in range(self.m+1)
                for j in range(self.m+1) for k in range(2)
            )
            if belongs:
                break
            self.refine()

        r = q-1
        x = [Q(sign_parity(i-1))*r**(1-i) for i in range(1, self.m+1)]
        y = [Q(sign_parity(j-1))*r**j for j in range(1, self.m+1)]
        delta = sign_parity(self.m)*self.F(q)
        if delta == 0:
            raise AssertionError("The rational Schur correction vanished")
        for i in range(self.m):
            for j in range(self.m):
                correction = delta if (i,j) == (0,self.m-1) else 0
                assert q*core[i+1][j+1]-1 == x[i]*y[j]+correction

        # Explicit three-term factorization, checked entry by entry.
        left = [[q, Q(0), Q(0)]]
        for i in range(self.m):
            left.append([Q(1), x[i]/q, delta/q if i == 0 else Q(0)])
        right = [[Q(1)]+[1/q]*self.m,
                 [Q(0)]+y,
                 [Q(0)]*(self.m+1)]
        right[2][self.m] = Q(1)
        for i in range(self.m+1):
            for j in range(self.m+1):
                assert core[i][j] == sum(left[i][k]*right[k][j] for k in range(3))

        minor = determinant3([[core[i][j] for j in [0,1,self.m]]
                              for i in [0,1,2]])
        assert minor == delta/q == sign_parity(self.m)*self.f(q) != 0
        return q, core, delta, minor

    def construct(self, fixed_scale: int | None = None):
        N = 1 if fixed_scale is None else fixed_scale
        if N < 1:
            raise ValueError("The scale must be a positive integer")
        grid_attempts = []
        while True:
            floors = self.grid_floors(N)
            lower = self.literal_box(N, floors)
            accepted, D, normal_report = self.certify(N, lower)
            grid_attempts.append({"N": N, "accepted": accepted})
            if accepted:
                break
            if fixed_scale is not None:
                raise ValueError("The requested fixed scale failed an exact normal-sign bound")
            N *= 2

        q, core, delta, minor = self.rational_witness(N, lower)
        coefficients = [
            sign_parity(self.m-k)*comb(self.m, k)
            for k in range(self.m, 1, -1)
        ]+[-self.P]
        assert coefficients[0] == 1
        assert sum(abs(a) for a in coefficients[:-1]) == self.coefficient_bound
        assert prime(self.P) and self.P > self.coefficient_bound
        assert self.F(self.lo) < 0 < self.F(self.hi)
        return {
            "status": "constructed-and-exactly-certified",
            "analytic_proof_blob": PROOF_BLOB,
            "degree": self.degree,
            "shape": [self.m+1, 2*(self.m+1)],
            "m": self.m, "P": self.P, "c": self.c,
            "polynomial_coefficients_descending": coefficients,
            "nonconstant_absolute_coefficient_sum": self.coefficient_bound,
            "N": N, "all_interval_widths": 1,
            "integer_lower_endpoints": lower,
            "grid_attempts": grid_attempts,
            "root_refinements": self.refinements,
            "root_bracket": [str(self.lo), str(self.hi)],
            "F_at_root_bracket": [str(self.F(self.lo)), str(self.F(self.hi))],
            "anchor_D_bounds_unscaled": [str(v) for v in D],
            "normal_certificates": normal_report,
            "rational_q": str(q),
            "scaled_rational_witness_distinct_columns": [
                [str(N*v) for v in row] for row in core
            ],
            "duplicate_each_witness_column_twice": True,
            "schur_outer_plus_single_entry_identity": True,
            "explicit_three_term_factorization_checked": True,
            "schur_correction_unscaled": str(delta),
            "three_minor_rows_zero_based": [0,1,2],
            "three_minor_columns_in_full_box_zero_based": [0,2,2*self.m],
            "unscaled_nonzero_three_minor": str(minor),
            "scaled_nonzero_three_minor": str(N**3*minor),
            "certified_rational_rank": 3,
            "scope": (
                "Exact integer box, full-box normal signs, witness membership, "
                "three-term factorization, and nonzero minor. Universal real "
                "rank-two uniqueness and exact field degree follow from the "
                "pinned analytic proof; no floating-point or sampled certificate."
            ),
        }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("degree", type=int)
    parser.add_argument("--output", type=Path)
    parser.add_argument("--fixed-scale", type=int, default=None)
    args = parser.parse_args()
    report = Detector(args.degree).construct(args.fixed_scale)
    data = json.dumps(report, indent=2)+"\n"
    if args.output:
        args.output.write_text(data, encoding="utf-8")
        print(json.dumps({k: report[k] for k in
            ["status", "degree", "shape", "P", "c", "N", "root_refinements"]}))
    else:
        print(data, end="")


if __name__ == "__main__":
    main()

