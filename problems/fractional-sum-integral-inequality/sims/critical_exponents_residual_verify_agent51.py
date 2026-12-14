#!/usr/bin/env python3
"""Exact rational interval certificate for the 58 residual comparisons.

Verification uses Python integer arithmetic only. The optional --seed command
uses binary floating point to propose rational separators; it cannot certify
anything. The default command reads the proposed rational data and recomputes
both strict signs with outward-rounded intervals.
"""

from __future__ import annotations

import argparse
from dataclasses import dataclass
from fractions import Fraction
from functools import lru_cache
from math import factorial
import json
from pathlib import Path

if not __debug__:
    raise RuntimeError("Verification requires assertions; do not use python -O.")


SCALE_BITS = 192
S = 1 << SCALE_BITS
LOG_TERMS = 80
EXP_TERMS = 64
BETA_TERMS = 256


def ceildiv(n: int, d: int) -> int:
    assert d > 0
    return -((-n) // d)


@dataclass(frozen=True)
class I:
    """The closed real interval [lo/S, hi/S]."""

    lo: int
    hi: int

    def __post_init__(self):
        assert self.lo <= self.hi

    def __add__(self, other: I) -> I:
        return I(self.lo + other.lo, self.hi + other.hi)

    def __sub__(self, other: I) -> I:
        return I(self.lo - other.hi, self.hi - other.lo)

    def __mul__(self, other: I) -> I:
        products = (self.lo * other.lo, self.lo * other.hi,
                    self.hi * other.lo, self.hi * other.hi)
        return I(min(products) // S, ceildiv(max(products), S))

    def rat(self, n: int, d: int = 1) -> I:
        """Multiply by the nonnegative exact rational n/d."""
        assert n >= 0 and d > 0
        return I(self.lo * n // d, ceildiv(self.hi * n, d))

    def recip(self) -> I:
        assert self.lo > 0
        return I(S * S // self.hi, ceildiv(S * S, self.lo))

    def add_upper_error(self, n: int, d: int) -> I:
        """Add [0,n/d], rounding its upper endpoint outward."""
        assert n >= 0 and d > 0
        return I(self.lo, self.hi + ceildiv(S * n, d))


ZERO = I(0, 0)
ONE = I(S, S)


def rational(n: int, d: int) -> I:
    assert d > 0
    return I(S * n // d, ceildiv(S * n, d))


def atanh_log(yn: int, yd: int) -> I:
    """Enclose 2*atanh(y), 0<=y<=1/3, by a positive series."""
    assert 0 <= 3 * yn <= yd and yd > 0
    if yn == 0:
        return ZERO
    power = rational(yn, yd)
    total = ZERO
    for k in range(LOG_TERMS):
        total = total + power.rat(2, 2 * k + 1)
        power = power.rat(yn * yn, yd * yd)
    # Tail <= 2*y^(2K+1)/((2K+1)*(1-y^2))
    #      <= 9/(4*(2K+1)*3^(2K+1)).
    e = 2 * LOG_TERMS + 1
    return total.add_upper_error(9, 4 * e * 3 ** e)


LOG_TWO = atanh_log(1, 3)


@lru_cache(maxsize=None)
def log_ge_one(n: int, d: int) -> I:
    """Enclose log(n/d) for exact n/d>=1, using powers of two."""
    assert n >= d > 0
    if n == d:
        return ZERO
    j = n.bit_length() - d.bit_length()
    if n < d << j:
        j -= 1
    assert j >= 0
    rd = d << j
    assert rd <= n < 2 * rd
    # r=n/rd in [1,2), y=(r-1)/(r+1) in [0,1/3).
    return LOG_TWO.rat(j) + atanh_log(n - rd, n + rd)


def exp_nonnegative(x: I) -> I:
    """Enclose exp(x), assuming 0<=x<=128."""
    assert 0 <= x.lo <= x.hi <= 128 * S
    if x.hi == 0:
        return ONE
    u = x.rat(1, 256)
    assert u.hi <= S // 2
    term = ONE
    total = ONE
    for k in range(1, EXP_TERMS + 1):
        term = (term * u).rat(1, k)
        total = total + term
    # For 0<=u<=1/2, the tail after degree N is at most
    # 2*(1/2)^(N+1)/(N+1)! by a geometric comparison.
    e = EXP_TERMS + 1
    total = total.add_upper_error(2, 2 ** e * factorial(e))
    for _ in range(8):
        total = total * total
    return total


def rational_power(n: int, d: int, p: int, q: int) -> I:
    """Enclose (n/d)^(p/q), for n,d,p,q positive."""
    assert n > 0 and d > 0 and 0 < p < q
    if n >= d:
        return exp_nonnegative(log_ge_one(n, d).rat(p, q))
    return exp_nonnegative(log_ge_one(d, n).rat(p, q)).recip()


class IncompleteBeta:
    """F_a(t)=integral_0^t x^(a-1)(1-x)^(-a) dx."""

    def __init__(self, p: int, q: int):
        assert 0 < p < q
        self.p, self.q = p, q
        self.cache: dict[tuple[int, int, int], I] = {}
        self.beta = self.left(1, 2, p) + self.left(1, 2, q - p)

    def left(self, n: int, d: int, p: int) -> I:
        assert 0 <= 2 * n <= d and 0 < p < self.q
        if n == 0:
            return ZERO
        key = (n, d, p)
        if key in self.cache:
            return self.cache[key]
        q = self.q
        # T_k=(a)_k t^k/(k!*(a+k)). T_0=1/a.
        term = rational(q, p)
        total = ZERO
        for k in range(BETA_TERMS):
            total = total + term
            # T_(k+1)/T_k=t*(a+k)^2/((k+1)*(a+k+1)).
            term = term.rat((p + k * q) ** 2 * n,
                            q * (k + 1) * (p + (k + 1) * q) * d)
        # Since 0<a<1, (a)_k/k!<=1 and 1/(a+k)<=1/a.
        # Sum from k=N is <=t^N/(a*(1-t))<=2^(1-N)/a.
        total = total.add_upper_error(2 * q, p * 2 ** BETA_TERMS)
        ans = rational_power(n, d, p, q) * total
        self.cache[key] = ans
        return ans

    def value(self, n: int, d: int) -> I:
        assert 0 <= n <= d
        if n == 0:
            return ZERO
        if n == d:
            return self.beta
        if 2 * n <= d:
            return self.left(n, d, self.p)
        # Substitution x -> 1-x gives F_a(t)=B(a,1-a)-F_(1-a)(1-t).
        return self.beta - self.left(d - n, d, self.q - self.p)

    def difference(self, n: int) -> I:
        """Enclose exactly L_n(a)-R_n(a) for the original problem."""
        assert n >= 2
        values = [self.value(m, n) for m in range(1, n + 1)]
        lhs = ZERO
        for m in range(1, n):
            weight = rational_power(m * (m + 1), 1,
                                    self.p, self.q).recip()
            lhs = lhs + weight * (values[m] - values[m - 1])
        return lhs - values[0]


def propose_separators() -> dict:
    """Untrusted floating-point proposal stage; not used by the verifier."""
    def left(t: float, a: float) -> float:
        if t == 0:
            return 0.0
        term = 1.0 / a
        total = 0.0
        for k in range(80):
            total += term
            term *= t * (a + k) ** 2 / ((k + 1) * (a + k + 1))
        return t ** a * total

    def diff(n: int, a: float) -> float:
        beta = left(0.5, a) + left(0.5, 1 - a)
        def f(t: float) -> float:
            if t == 1:
                return beta
            return left(t, a) if t <= 0.5 else beta - left(1 - t, 1 - a)
        values = [f(m / n) for m in range(1, n + 1)]
        return sum((m * (m + 1)) ** (-a) * (values[m] - values[m - 1])
                   for m in range(1, n)) - values[0]

    roots = {}
    for n in range(2, 61):
        lo, hi = 0.5, 0.75
        for _ in range(42):
            mid = (lo + hi) / 2
            if diff(n, mid) < 0:
                lo = mid
            else:
                hi = mid
        roots[n] = (lo + hi) / 2
    data = []
    for n in range(2, 60):
        b = Fraction(round((roots[n] + roots[n + 1]) / 2 * 10 ** 9), 10 ** 9)
        data.append({"n": n, "numerator": b.numerator, "denominator": b.denominator})
    return {"status": "untrusted proposals; run integer verifier", "separators": data}


def verify(data: dict) -> dict:
    rows = data["separators"]
    assert [row["n"] for row in rows] == list(range(2, 60))
    certificates = []
    for row in rows:
        n, p, q = row["n"], row["numerator"], row["denominator"]
        assert all(type(v) is int for v in (n, p, q))
        assert q > 0 and q < 2 * p and 4 * p < 3 * q
        kernel = IncompleteBeta(p, q)
        dn = kernel.difference(n)
        dnext = kernel.difference(n + 1)
        assert dn.hi < 0, (n, "first sign not certified", dn)
        assert dnext.lo > 0, (n, "second sign not certified", dnext)
        certificates.append({
            "n": n, "numerator": p, "denominator": q,
            "D_n_lower_scaled": dn.lo, "D_n_upper_scaled": dn.hi,
            "D_next_lower_scaled": dnext.lo, "D_next_upper_scaled": dnext.hi,
        })
    return {
        "status": "all 58 strict separator pairs certified by integer interval arithmetic",
        "scale": S, "scale_bits": SCALE_BITS,
        "log_terms": LOG_TERMS, "exp_terms": EXP_TERMS, "beta_terms": BETA_TERMS,
        "certificates": certificates,
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--seed", action="store_true")
    parser.add_argument("--input", type=Path)
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    if args.seed:
        result = propose_separators()
    else:
        assert args.input is not None, "--input is required for verification"
        result = verify(json.loads(args.input.read_text()))
    args.output.write_text(json.dumps(result, indent=2) + "\n")
    print(result["status"])


if __name__ == "__main__":
    main()
