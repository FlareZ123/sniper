#!/usr/bin/env python3
"""Independent exact residual checker for Agent51's fractional thresholds.

No author implementation, log, exp, floating-point operation, or precomputed
sign enclosure is used.  Inputs are untrusted rational separators.  Rational
powers use an alternating binomial series after 3/2 range reduction; endpoint
integrals use the odds substitution and inverse-rising-factor beta moments.
See finite_review61.md for the analytic enclosure proof.
"""

from __future__ import annotations

import argparse
import hashlib
import json
from dataclasses import dataclass
from pathlib import Path
from time import perf_counter

BITS = 64
SCALE = 1 << BITS
POWER_TERMS = 48  # even: omitted binomial tail is nonnegative
INTEGRAL_TERMS = 48
INPUT_BLOB = "f1d13e5c17935f0fd751a93f19664e9b8c3cf7a6"


def require(test: bool, message: str) -> None:
    if not test:
        raise ValueError(message)


def ceildiv(x: int, y: int) -> int:
    require(y > 0, "nonpositive divisor")
    return -((-x) // y)


@dataclass(frozen=True)
class I:
    lo: int
    hi: int

    def __post_init__(self) -> None:
        require(self.lo <= self.hi, "reversed interval")

    def __add__(self, other: I) -> I:
        return I(self.lo + other.lo, self.hi + other.hi)

    def __sub__(self, other: I) -> I:
        return I(self.lo - other.hi, self.hi - other.lo)

    def __mul__(self, other: I) -> I:
        values = (self.lo * other.lo, self.lo * other.hi,
                  self.hi * other.lo, self.hi * other.hi)
        return I(min(values) // SCALE, ceildiv(max(values), SCALE))

    def scale(self, p: int, q: int = 1) -> I:
        require(p >= 0 and q > 0, "scale requires nonnegative rational")
        return I((self.lo * p) // q, ceildiv(self.hi * p, q))

    def reciprocal(self) -> I:
        require(self.lo > 0, "reciprocal interval touches zero")
        return I(SCALE * SCALE // self.hi,
                 ceildiv(SCALE * SCALE, self.lo))

    def add_upper(self, bound: int) -> I:
        require(bound >= 0, "negative remainder")
        return I(self.lo, self.hi + bound)


ZERO = I(0, 0)
ONE = I(SCALE, SCALE)


def rational(p: int, q: int) -> I:
    require(q > 0, "rational denominator nonpositive")
    return I(p * SCALE // q, ceildiv(p * SCALE, q))


class Calculator:
    def __init__(self, p: int, q: int):
        require(0 < p < q, "exponent outside (0,1)")
        self.p = p
        self.q = q
        self.power_calls = 0
        self.binomial_calls = 0
        self.maximum_range_steps = 0
        self.base = self.binomial(1, 2)

    def binomial(self, u: int, v: int) -> I:
        """Enclose (1+u/v)^(p/q), 0<=u/v<=1/2."""
        require(0 <= 2 * u <= v, "binomial outside convergence range")
        require(POWER_TERMS > 0 and POWER_TERMS % 2 == 0,
                "even positive binomial truncation required")
        self.binomial_calls += 1
        term = rational(self.p * u, self.q * v)
        total = ONE
        for k in range(1, POWER_TERMS + 1):
            total = total + term if k % 2 else total - term
            if k < POWER_TERMS:
                term = term.scale((k * self.q - self.p) * u,
                                  self.q * (k + 1) * v)
        # T_1<=1/2 and T_(k+1)/T_k<=1/2.  After an even
        # number of terms, the alternating remainder lies in [0,2^(-N-1)].
        return total.add_upper(ceildiv(SCALE, 1 << (POWER_TERMS + 1)))

    def power(self, u: int, v: int = 1) -> I:
        """Enclose (u/v)^(p/q) for a positive rational base."""
        require(u > 0 and v > 0, "nonpositive power base")
        self.power_calls += 1
        invert = u < v
        if invert:
            u, v = v, u
        factors = 0
        # u/v=(3/2)^factors*r, with 1<=r<3/2.
        while 2 * u >= 3 * v:
            u *= 2
            v *= 3
            factors += 1
            require(factors <= 64, "range reduction safety bound exceeded")
        self.maximum_range_steps = max(self.maximum_range_steps, factors)
        result = self.binomial(u - v, v)
        for _ in range(factors):
            result = result * self.base
        return result.reciprocal() if invert else result

    def small_integral(self, u: int, v: int) -> I:
        """F_a(u/v), 0<=u/v<=1/2, by the odds-coordinate series."""
        require(0 <= 2 * u <= v, "small integral outside half interval")
        if u == 0:
            return ZERO
        term = rational(self.q, self.p)  # 1/a
        total = ZERO
        for k in range(INTEGRAL_TERMS):
            total = total + term
            term = term.scale((k + 1) * u * self.q,
                              v * (self.p + (k + 1) * self.q))
        # Successive U_k ratios are <=t; tail from U_N is <=U_N/(1-t).
        total = total.add_upper(ceildiv(term.hi * v, v - u))
        prefactor = self.power(u, v - u).scale(v - u, v)
        return prefactor * total


def difference(n: int, p: int, q: int) -> tuple[I, dict]:
    require(2 <= n <= 60, "unexpected residual index")
    c = Calculator(p, q)
    reflected = Calculator(q - p, q)
    beta = c.small_integral(1, 2) + reflected.small_integral(1, 2)
    f = [ZERO]
    for m in range(1, n):
        if 2 * m <= n:
            f.append(c.small_integral(m, n))
        else:
            f.append(beta - reflected.small_integral(n - m, n))
    f.append(beta)
    w = [ZERO] + [c.power(m * (m + 1)).reciprocal()
                  for m in range(1, n)]
    # Discrete integration by parts; no subtraction of neighboring F values:
    # D_n = w_(n-1) B -(1+w_1)F(1/n)
    #       + sum_(m=2)^(n-1) (w_(m-1)-w_m) F(m/n).
    result = w[n - 1] * beta - (ONE + w[1]) * f[1]
    for m in range(2, n):
        result = result + (w[m - 1] - w[m]) * f[m]
    return result, {
        "power_calls": c.power_calls + reflected.power_calls,
        "binomial_calls": c.binomial_calls + reflected.binomial_calls,
        "maximum_range_steps": max(c.maximum_range_steps,
                                   reflected.maximum_range_steps),
    }


def git_blob(data: bytes) -> str:
    return hashlib.sha1(b"blob " + str(len(data)).encode() + b"\0" + data).hexdigest()


def verify(input_path: Path) -> dict:
    raw = input_path.read_bytes()
    require(git_blob(raw) == INPUT_BLOB, "input is not the frozen separator blob")
    data = json.loads(raw)
    rows = data["separators"]
    require([r["n"] for r in rows] == list(range(2, 60)),
            "residual indices must be exactly 2,...,59")
    out = []
    minimum_margin = None
    maximum_width = 0
    power_calls = 0
    binomial_calls = 0
    max_steps = 0
    for row in rows:
        n, p, q = row["n"], row["numerator"], row["denominator"]
        require(all(type(x) is int for x in (n, p, q)), "integer input required")
        require(q > 0 and q < 2 * p and 4 * p < 3 * q,
                "separator outside (1/2,3/4)")
        dn, stats_n = difference(n, p, q)
        dnext, stats_next = difference(n + 1, p, q)
        require(dn.hi < 0 and dnext.lo > 0,
                f"uncertified separator at n={n}")
        margin = min(-dn.hi, dnext.lo)
        minimum_margin = margin if minimum_margin is None else min(minimum_margin, margin)
        maximum_width = max(maximum_width, dn.hi - dn.lo, dnext.hi - dnext.lo)
        for stats in (stats_n, stats_next):
            power_calls += stats["power_calls"]
            binomial_calls += stats["binomial_calls"]
            max_steps = max(max_steps, stats["maximum_range_steps"])
        out.append({
            "n": n, "numerator": p, "denominator": q,
            "D_n_lower_scaled": dn.lo, "D_n_upper_scaled": dn.hi,
            "D_next_lower_scaled": dnext.lo, "D_next_upper_scaled": dnext.hi,
        })
    require(minimum_margin * 100000 > SCALE, "margin not above 1e-5")
    require(maximum_width * (10 ** 9) < SCALE, "width not below 1e-9")
    return {
        "status": "all 58 separator pairs independently certified",
        "method": "odds beta moments; alternating binomial rational powers; summation by parts",
        "input_git_blob": INPUT_BLOB,
        "scale": SCALE,
        "power_terms": POWER_TERMS,
        "integral_terms": INTEGRAL_TERMS,
        "minimum_margin_scaled": minimum_margin,
        "maximum_width_scaled": maximum_width,
        "power_calls": power_calls,
        "binomial_calls": binomial_calls,
        "maximum_range_steps": max_steps,
        "rows": out,
    }


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--input", type=Path, default=Path(__file__).with_name("separators51.json"))
    parser.add_argument("--output", type=Path, default=Path(__file__).with_name("finite_review61.json"))
    args = parser.parse_args()
    start = perf_counter()
    result = verify(args.input)
    args.output.write_text(json.dumps(result, indent=2) + "\n")
    print(result["status"])
    print(f"minimum margin {result['minimum_margin_scaled']}/{SCALE}")
    print(f"maximum width {result['maximum_width_scaled']}/{SCALE}")
    print(f"elapsed seconds {perf_counter() - start:.3f}")


if __name__ == "__main__":
    main()
