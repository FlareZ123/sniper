#!/usr/bin/env python3
"""Exact rational certificate for the first failure at a = 500001/1000000.

No floating-point, logarithm, exponential, special-function library, or sum
over the target n cells occurs.  Integer outward intervals enclose rational
powers, Euler-transformed eta series, and a positive beta series.  The two
resulting coefficient evaluations are combined with the separately proved
uniform remainder |H_n - C*n^(1-a) - A - B2/n| < 12*n^(-a-1).

See exact_onset61.md for the analytic correspondence and all series tails.
The rational-power primitive follows the independently reconstructed
alternating-binomial method of finite_review61.py, at higher precision.
"""

from __future__ import annotations

import argparse
import hashlib
import json
from dataclasses import dataclass
from fractions import Fraction
from pathlib import Path

BITS = 256
SCALE = 1 << BITS
POWER_TERMS = 192
ETA_TERMS = 128
BETA_TERMS = 160
EXPONENT_NUMERATOR = 500001
EXPONENT_DENOMINATOR = 1000000
FIRST_FAILURE = 10816562870


def require(condition: bool, message: str) -> None:
    if not condition:
        raise ValueError(message)


def ceildiv(x: int, y: int) -> int:
    require(y > 0, "nonpositive divisor")
    return -((-x) // y)


@dataclass(frozen=True)
class I:
    """The closed real interval [lo / SCALE, hi / SCALE]."""

    lo: int
    hi: int

    def __post_init__(self) -> None:
        require(self.lo <= self.hi, "reversed interval")

    def __add__(self, other: I) -> I:
        return I(self.lo + other.lo, self.hi + other.hi)

    def __neg__(self) -> I:
        return I(-self.hi, -self.lo)

    def __sub__(self, other: I) -> I:
        return self + (-other)

    def __mul__(self, other: I) -> I:
        corners = (self.lo * other.lo, self.lo * other.hi,
                   self.hi * other.lo, self.hi * other.hi)
        return I(min(corners) // SCALE, ceildiv(max(corners), SCALE))

    def scale(self, numerator: int, denominator: int = 1) -> I:
        require(denominator > 0, "nonpositive rational scale denominator")
        if numerator < 0:
            return (-self).scale(-numerator, denominator)
        return I(self.lo * numerator // denominator,
                 ceildiv(self.hi * numerator, denominator))

    def times_rational(self, q: Fraction) -> I:
        return self.scale(q.numerator, q.denominator)

    def reciprocal(self) -> I:
        if self.hi < 0:
            return -(-self).reciprocal()
        require(self.lo > 0, "reciprocal interval touches zero")
        return I(SCALE * SCALE // self.hi,
                 ceildiv(SCALE * SCALE, self.lo))

    def add_upper(self, bound: int) -> I:
        require(bound >= 0, "negative upper remainder")
        return I(self.lo, self.hi + bound)

    def add_lower_error(self, bound: int) -> I:
        require(bound >= 0, "negative lower remainder")
        return I(self.lo - bound, self.hi)


ZERO = I(0, 0)
ONE = I(SCALE, SCALE)


def rational(numerator: int, denominator: int = 1) -> I:
    require(denominator > 0, "nonpositive rational denominator")
    return I(numerator * SCALE // denominator,
             ceildiv(numerator * SCALE, denominator))


class Power:
    def __init__(self, p: int, q: int):
        require(0 < p < q, "power exponent outside (0,1)")
        self.p, self.q = p, q
        self.power_calls = 0
        self.binomial_calls = 0
        self.maximum_range_steps = 0
        self.base = self.binomial(1, 2)

    def binomial(self, u: int, v: int) -> I:
        require(v > 0 and 0 <= 2 * u <= v,
                "binomial ratio outside [0,1/2]")
        require(POWER_TERMS > 0 and POWER_TERMS % 2 == 0,
                "binomial truncation must be positive and even")
        self.binomial_calls += 1
        term, total = rational(self.p * u, self.q * v), ONE
        for k in range(1, POWER_TERMS + 1):
            total = total + term if k % 2 else total - term
            if k < POWER_TERMS:
                term = term.scale((k * self.q - self.p) * u,
                                  self.q * (k + 1) * v)
        # T_1 <= 1/2 and T_(k+1)/T_k <= 1/2.
        return total.add_upper(ceildiv(SCALE, 1 << (POWER_TERMS + 1)))

    def __call__(self, u: int, v: int = 1) -> I:
        require(u > 0 and v > 0, "nonpositive rational power base")
        self.power_calls += 1
        invert = u < v
        if invert:
            u, v = v, u
        factors = 0
        while 2 * u >= 3 * v:
            u, v = 2 * u, 3 * v
            factors += 1
            require(factors <= 128, "range reduction safety bound exceeded")
        self.maximum_range_steps = max(self.maximum_range_steps, factors)
        result = self.binomial(u - v, v)
        for _ in range(factors):
            result = result * self.base
        return result.reciprocal() if invert else result


def euler_eta(power: Power, *, negative_exponent: bool) -> I:
    """Enclose eta(-b) from k^b, or eta(a) from k^(-a).

    For 0<a,b<1, d_j = sum_k (-1)^k binom(j,k) (k+1)^(-s).
    If s=a, all d_j are in (0,1].  If s=-b, d_0=1 and
    -1<d_j<0 for j>=1.  The corresponding omitted Euler tails
    are respectively [0,2^-N] and [-2^-N,0].
    """
    require(ETA_TERMS >= 2, "too few Euler-transform terms")
    row = [power(k) for k in range(1, ETA_TERMS + 1)]
    if not negative_exponent:
        row = [x.reciprocal() for x in row]
    total = ZERO
    for j in range(ETA_TERMS):
        if negative_exponent and j >= 1:
            require(row[0].hi < 0, "negative finite-difference enclosure failed")
        else:
            require(row[0].lo > 0, "positive finite-difference enclosure failed")
        total = total + row[0].scale(1, 1 << (j + 1))
        row = [row[k] - row[k + 1] for k in range(len(row) - 1)]
    tail = ceildiv(SCALE, 1 << ETA_TERMS)
    return (total.add_lower_error(tail) if negative_exponent
            else total.add_upper(tail))


def symmetric_beta(power_a: Power) -> I:
    """B(1-a,1-a) = 2^a sum_(k>=0) (a)_k/[k! 2^k(k+1-a)]."""
    p, q = power_a.p, power_a.q
    term, total = rational(q, q - p), ZERO
    for k in range(BETA_TERMS):
        require(term.lo > 0, "positive beta term enclosure failed")
        total = total + term
        numerator = (p + k * q) * ((k + 1) * q - p)
        denominator = 2 * q * (k + 1) * ((k + 2) * q - p)
        require(2 * numerator <= denominator, "beta term ratio exceeds 1/2")
        term = term.scale(numerator, denominator)
    # Every remaining ratio is below 1/2; term now encloses T_N.
    return power_a(2) * total.add_upper(2 * term.hi)


def decimal_endpoint(value: int, digits: int, *, upper: bool) -> str:
    """Directed decimal rendering by integer division only."""
    unit = 10 ** digits
    integer = ceildiv(value * unit, SCALE) if upper else value * unit // SCALE
    sign = "-" if integer < 0 else ""
    integer = abs(integer)
    return f"{sign}{integer // unit}.{integer % unit:0{digits}d}"


def record(interval: I, digits: int = 40) -> dict:
    return {
        "lo": interval.lo,
        "hi": interval.hi,
        "decimal_lower": decimal_endpoint(interval.lo, digits, upper=False),
        "decimal_upper": decimal_endpoint(interval.hi, digits, upper=True),
    }


def git_blob(data: bytes) -> str:
    return hashlib.sha1(b"blob " + str(len(data)).encode() + b"\0" + data).hexdigest()


def certificate() -> dict:
    p, q = EXPONENT_NUMERATOR, EXPONENT_DENOMINATOR
    a = Fraction(p, q)
    b = 1 - a
    require(Fraction(1, 2) <= a <= Fraction(51, 100),
            "exponent outside explicit remainder theorem")
    power_a, power_b = Power(p, q), Power(q - p, q)
    eta_a = euler_eta(power_a, negative_exponent=False)
    eta_a_minus_one = euler_eta(power_b, negative_exponent=True)
    two_to_b = power_b(2)
    denominator_a = ONE - two_to_b
    denominator_a_minus_one = ONE - two_to_b.scale(2)
    require(denominator_a.hi < 0 and denominator_a_minus_one.hi < 0,
            "eta-to-zeta denominator sign failed")
    zeta_a = eta_a * denominator_a.reciprocal()
    zeta_a_minus_one = eta_a_minus_one * denominator_a_minus_one.reciprocal()
    beta = symmetric_beta(power_a)
    C = beta.times_rational((2 * a - 1) / a)
    A = (zeta_a.scale(2) - ONE).times_rational(a / (a + 1))
    B2 = zeta_a_minus_one.times_rational(
        -2 * a * (a*a + a + 1) / ((a + 2) * (1 - a))) - rational(
            (a * (a + 1) / (2 * (a + 2))).numerator,
            (a * (a + 1) / (2 * (a + 2))).denominator)
    require(C.lo > 0 and A.hi < 0 and B2.lo > 0,
            "coefficient sign enclosure failed")
    rows = []
    for n in (FIRST_FAILURE - 1, FIRST_FAILURE):
        require(n >= 20, "index below explicit remainder cutoff")
        leading = C * power_b(n)
        corrected = leading + A + B2.scale(1, n)
        error = power_a(n).reciprocal().scale(12, n)
        require(error.lo > 0, "nonpositive error radius")
        H = I(corrected.lo - error.hi, corrected.hi + error.hi)
        negative = n == FIRST_FAILURE - 1
        require(H.hi < 0 if negative else H.lo > 0,
                "corrected residual does not determine the strict sign")
        # Short rational margins are additional consequences of the full
        # enclosure, not assumptions or precomputed input intervals.
        low_num, high_num = (-41, -40) if negative else (19, 20)
        margin_den = 10 ** 12
        require(low_num * SCALE < H.lo * margin_den,
                "short lower rational margin failed")
        require(H.hi * margin_den < high_num * SCALE,
                "short upper rational margin failed")
        rows.append({
            "n": n,
            "leading_C_n_to_1_minus_a": record(leading),
            "corrected_residual_C_n_to_1_minus_a_plus_A_plus_B2_over_n": record(corrected),
            "uniform_error_radius_12_n_to_minus_a_minus_one": record(error),
            "H_enclosure": record(H),
            "strict_sign": "negative" if negative else "positive",
            "short_rational_margin": {
                "lower_numerator": low_num,
                "upper_numerator": high_num,
                "denominator": margin_den,
                "both_inequalities_strict": True,
            },
        })
    source = Path(__file__).read_bytes()
    return {
        "schema": "agent61-exact-first-failure-v1",
        "scope": "Rational coefficient/sign certificate conditional on the explicit analytic remainder theorem; not end-to-end Lean.",
        "source_blob": git_blob(source),
        "source_sha256": hashlib.sha256(source).hexdigest(),
        "exponent": {"numerator": p, "denominator": q},
        "scale": SCALE,
        "parameters": {"bits": BITS, "power_terms": POWER_TERMS,
                       "eta_terms": ETA_TERMS, "beta_terms": BETA_TERMS},
        "coefficient_formula_sources": {
            "threshold_asymptotics_agent80_blob": "ee52e6978488a63ec18b4f7e7a8826d753c6f33c",
            "sharp_onset_agent41_blob": "8782a728d3bf45a755034a8724af5a98717e476a",
        },
        "uniform_remainder": {
            "formula": "abs(H_n-C*n^(1-a)-A-B2/n)<12*n^(-a-1)",
            "manuscript_blob": "315576b932699ea9723f47e22a6184b49b5f0648",
            "n_minimum": 20,
            "a_lower": [1, 2],
            "a_upper": [51, 100],
        },
        "coefficients": {
            "eta_a": record(eta_a),
            "eta_a_minus_one": record(eta_a_minus_one),
            "zeta_a": record(zeta_a),
            "zeta_a_minus_one": record(zeta_a_minus_one),
            "beta_1_minus_a_1_minus_a": record(beta),
            "C": record(C), "A": record(A), "B2": record(B2),
        },
        "rows": rows,
        "conclusion": {"first_strict_failure": FIRST_FAILURE,
                       "preceding_index_has_strict_original_inequality": True,
                       "strict_original_inequality_at_all_indices_from_2_through_preceding_index": True,
                       "strict_reverse_inequality_at_all_indices_from_first_failure_onward": True,
                       "uses_previously_proved_all_index_critical_exponent_ordering": True},
        "work": {
            "power_calls": power_a.power_calls + power_b.power_calls,
            "binomial_calls": power_a.binomial_calls + power_b.binomial_calls,
            "maximum_range_steps": max(power_a.maximum_range_steps,
                                       power_b.maximum_range_steps),
            "target_cell_integrals_evaluated": 0,
        },
    }


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path,
                        default=Path(__file__).with_suffix(".json"))
    args = parser.parse_args()
    result = certificate()
    args.output.write_text(json.dumps(result, indent=2) + "\n")
    for row in result["rows"]:
        h = row["H_enclosure"]
        print(f"n={row['n']}: {h['decimal_lower']} < H_n < {h['decimal_upper']}")
    print(f"first strict failure: {result['conclusion']['first_strict_failure']}")
    print(f"wrote {args.output}")


if __name__ == "__main__":
    main()
