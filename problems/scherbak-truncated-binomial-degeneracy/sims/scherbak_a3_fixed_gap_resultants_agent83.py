#!/usr/bin/env python3
"""Exact resultant certificate for rank-three Scherbak flags with first index 3."""
import argparse
import hashlib
from functools import lru_cache
import json
from pathlib import Path
import sympy as sp

D, t, y = sp.symbols("D t y")

def falling(n, k):
    return sp.prod(n - i for i in range(k))

@lru_cache(maxsize=None)
def H(m):
    return sp.Add(*(falling(m, j) / falling(D, j + 1) * t**j for j in range(m + 1)))

def cleared_difference(a, b):
    top = max(a, b)
    common_denominator = falling(D, top + 1)
    poly = sp.Poly(sp.cancel((H(a) - H(b)) * common_denominator), t, domain=sp.QQ.frac_field(D))
    quotient, remainder = sp.div(poly, sp.Poly(t, t, domain=sp.QQ.frac_field(D)))
    assert remainder.is_zero
    return quotient

def certificate(L, M):
    a, b, c = 3, 3 + L, 3 + L + M
    f = cleared_difference(a, b)
    g = cleared_difference(b, c)
    resultant = sp.Poly(sp.resultant(f.as_expr(), g.as_expr(), t), D)
    shifted = sp.Poly(sp.expand(resultant.as_expr().subs(D, y + c + 1)), y)
    coefficients = [int(q) for q in reversed(shifted.all_coeffs())]
    assert coefficients and (all(q > 0 for q in coefficients) or all(q < 0 for q in coefficients))
    sign = 1 if coefficients[0] > 0 else -1
    assert all(sign * q > 0 for q in coefficients)
    assert sign == (-1) ** M
    payload = ",".join(map(str, coefficients)).encode()
    return {
        "L": L, "M": M, "a": a, "b": b, "c": c,
        "resultant_degree": resultant.degree(), "shifted_degree": shifted.degree(),
        "coefficient_count": len(coefficients), "sign": sign,
        "shifted_coefficients_sha256": hashlib.sha256(payload).hexdigest(),
        "shifted_coefficients": coefficients,
    }

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--output", type=Path)
    parser.add_argument("--l-start", type=int, default=2)
    parser.add_argument("--l-end", type=int, default=6)
    args = parser.parse_args()
    pairs = [(L, M) for L in range(args.l_start, args.l_end + 1) for M in range(2, 7)]
    rows = [certificate(L, M) for L, M in pairs]
    report = {
        "statement": "For a=3 and the listed gap pairs, no rank-three degeneracy occurs for any integer d>c.",
        "method": "exact SymPy resultant in t after clearing (D)_{m+1} and dividing the common factor t; shift D=y+c+1 and check strict coefficient sign",
        "sympy_version": sp.__version__,
        "pairs": rows,
    }
    encoded = json.dumps(report, indent=2, sort_keys=True) + "\n"
    if args.output:
        args.output.write_text(encoded)
    print(f"PASS: {len(rows)} exact resultant certificates")
    for row in rows:
        print(f"(L,M)=({row['L']},{row['M']}), c={row['c']}, deg R={row['resultant_degree']}, sign={row['sign']:+d}, coefficients={row['coefficient_count']}, sha256={row['shifted_coefficients_sha256']}")

if __name__ == "__main__":
    main()
