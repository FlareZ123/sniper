#!/usr/bin/env python3
"""Exact finite certificate for the Agent63 exceptional-ray theorem.

Only Python's standard library is used.  This checks the finite arithmetic
remaining after the analytic reduction in q1-cone-primitive-divisor-agent63.md.
It does not check the inherited private-neighbor valuation lemma or the graph
reduction.  There is no cutoff on the opposite class size, degree, or n.
"""

from math import gcd
import json


def exceptional_ray_constants(f: int, b: int) -> tuple[int, ...]:
    """Return X,x0,g0,h1,A,B,Delta,N with the manuscript's notation."""
    X = b + f
    x0 = gcd(X, b)
    X1, b1 = X // x0, b // x0
    g0 = gcd(b - 1, b + 1)
    d0, e0 = (b - 1) // g0, (b + 1) // g0
    h1 = gcd(X1, e0)
    assert (b1 * e0) % h1 == 0
    assert (X1 * d0) % h1 == 0
    A, B = b1 * e0 // h1, X1 * d0 // h1
    assert gcd(A, B) == 1
    Delta = B - A
    assert Delta > 0
    assert (32 * Delta * f * f) % (g0 * g0) == 0
    N = 32 * Delta * f * f // (g0 * g0)
    return X, x0, g0, h1, A, B, Delta, N


def check_f2_degeneracies() -> list[tuple[int, int, int, int]]:
    """Exhaust F2=0: b-1 divides 4, X*r=2b(b+1)/(b-1)."""
    candidates = []
    for b in (2, 3, 5):
        product = 2 * b * (b + 1) // (b - 1)
        for X in range(b + 1, product + 1):
            if product % X:
                continue
            r = product // X
            f = X - b - 2 + r
            candidates.append((b, X, f, r))
            assert X < 2 * f + 1
    assert candidates == [
        (2, 3, 3, 4), (2, 4, 3, 3), (2, 6, 4, 2),
        (2, 12, 9, 1), (3, 4, 2, 3), (3, 6, 3, 2),
        (3, 12, 8, 1), (5, 15, 9, 1),
    ]
    return candidates


def check_girth_ray() -> dict:
    pairs = parity_feasible = max_b = 0
    cap_survivors = []
    divisibility_survivors = []
    for f in range(3, 67):
        # The Moore lower bound and strict cubic upper bound are proved in
        # the manuscript.  The loop terminates exactly at that upper bound.
        b = f * f - f + 1
        while b * b * b < 64 * f**5:
            pairs += 1
            max_b = max(max_b, b)
            X = b + f
            if (X * f) % 2 == 0:
                parity_feasible += 1
                X, x0, g0, h1, A, B, Delta, N = exceptional_ray_constants(f, b)
                j_min = A * B - A - B
                if j_min <= N:
                    # Every n>=1 has j=AB*n-A-B.  Since j|N, j<=N;
                    # hence this is an exhaustive, derived upper bound.
                    n_max = (N + A + B) // (A * B)
                    row = {
                        "f": f, "b": b, "X": X, "x0": x0,
                        "g0": g0, "h1": h1, "A": A, "B": B,
                        "Delta": Delta, "N": N, "j_min": j_min,
                        "n_max": n_max,
                    }
                    cap_survivors.append(row)
                    for n in range(1, n_max + 1):
                        j = A * B * n - A - B
                        if j > 0 and N % j == 0:
                            divisibility_survivors.append((f, b, n, j))
            b += 1

    assert pairs == 13015
    assert parity_feasible == 9770
    assert max_b == 4311
    assert [(r["f"], r["b"], r["A"], r["B"], r["N"], r["n_max"])
            for r in cap_survivors] == [
                (4, 14, 35, 39, 2048, 1),
                (4, 20, 35, 38, 1536, 1),
            ]
    assert not divisibility_survivors
    return {
        "pairs": pairs,
        "parity_feasible": parity_feasible,
        "max_b": max_b,
        "cap_survivors": cap_survivors,
        "divisibility_survivors": divisibility_survivors,
    }


def main() -> None:
    result = {
        "certificate": "Agent63 primitive-denominator exceptional-ray closure",
        "arithmetic": "exact Python integers; standard library only",
        "F2_zero_candidates": check_f2_degeneracies(),
        "girth_at_least_five_C_zero": check_girth_ray(),
    }
    print(json.dumps(result, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
