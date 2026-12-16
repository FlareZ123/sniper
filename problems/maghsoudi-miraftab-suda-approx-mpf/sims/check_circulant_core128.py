#!/usr/bin/env python3
"""Check exact rows in the all-parameter rectangular core-rigidity proof.

Standard library only. Finite diagnostic of explicit uniform formulas;
not an exhaustive search over arbitrary clique factors.
"""

import argparse
import json


def check(r: int, s: int, direct_product: bool = False) -> dict:
    assert r >= 4 and s >= 4 and r % 2 == s % 2 == 0
    modulus = r * s + 1
    odds_r = set(range(1, r, 2))
    odds_s = set(range(1, s, 2))
    D = odds_r | {modulus - a for a in odds_r}
    F = {(r * a) % modulus for a in range(1 - s, s, 2)}
    assert len(D) == r and len(F) == s and not D & F
    assert F == {r * a + delta for a in odds_s for delta in (0, 1)}
    T = D | F
    U = set(range(1, modulus)) - T
    counts = [0] * modulus
    for d in D:
        for f in F:
            counts[(d + f) % modulus] += 1
    assert counts == [0] + [1] * (modulus - 1)

    def row(u: int) -> set[int]:
        assert u in U
        return {a for a in T if (a - u) % modulus in D}

    checked_rows = 0
    for a in sorted(odds_s):
        u = r * (a + 1) if a <= s - 3 else r * (s - 1) - 2
        y = r * a + 1
        assert row(u) == {y}, (r, s, a, u, row(u), y)
        assert row(modulus - u) == {modulus - y}
        checked_rows += 2
    for j in range(1, r // 2):
        u = r + 2 * j
        suffix = set(range(2 * j + 1, r, 2))
        assert row(u) - F == suffix
        assert row(modulus - u) - F == {modulus - a for a in suffix}
        checked_rows += 2
    surviving = {1, modulus - 1}
    eliminated = T - surviving
    assert row(2) - eliminated == surviving
    checked_rows += 1
    assert checked_rows == r + s - 1

    for u in U:
        assert ((1 - u) % modulus in D) == ((modulus - 1 - u) % modulus in D)
        assert ((r - u) % modulus in F) == ((modulus - r - u) % modulus in F)

    # Multiplication by s exchanges the factor roles for parameters (s,r).
    swapped_D = odds_s | {modulus - a for a in odds_s}
    swapped_F = {(s * a) % modulus for a in range(1 - r, r, 2)}
    assert {(s * f) % modulus for f in F} == swapped_D
    assert {(s * d) % modulus for d in D} == swapped_F
    assert {(s * a) % modulus for a in T} == swapped_D | swapped_F
    assert (s * r) % modulus == modulus - 1

    errors = None
    switched_errors = None
    if direct_product:
        vertices = list(range(1, modulus))
        b_neighbors = {u: {v for v in vertices if (v - u) % modulus in D} for u in vertices}
        c_neighbors = {u: {v for v in vertices if (v - u) % modulus in F} for u in vertices}
        observed_errors = set()
        for u in vertices:
            for v in vertices:
                product = len(b_neighbors[u] & c_neighbors[v])
                target = int(u != v)
                assert product == target - int(u in D and v in F)
                if product != target:
                    observed_errors.add((u, v))
        assert observed_errors == {(d, f) for d in D for f in F}
        errors = len(observed_errors)

        # Exact boundary example: a core B-switch dirties just one new vertex,
        # creates six new errors, and repairs no original puncture error.
        switched_b = {u: set(neighbors) for u, neighbors in b_neighbors.items()}
        a, b, c, d = r, r + 1, modulus - r, modulus - r + 1
        assert len({a, b, c, d}) == 4 and {a, b, c, d} <= T and 2 in U
        for x, y in ((a, b), (c, d)):
            assert y in switched_b[x]
            switched_b[x].remove(y)
            switched_b[y].remove(x)
        for x, y in ((a, d), (c, b)):
            assert y not in switched_b[x]
            switched_b[x].add(y)
            switched_b[y].add(x)
        expected_difference = {(a, 2): 1, (c, 2): -1,
                               (b, 1): 1, (b, modulus - 1): -1,
                               (d, 1): -1, (d, modulus - 1): 1}
        assert len(expected_difference) == 6
        assert not set(expected_difference) & observed_errors
        changed_errors = set()
        for u in vertices:
            for v in vertices:
                original = len(b_neighbors[u] & c_neighbors[v])
                switched = len(switched_b[u] & c_neighbors[v])
                assert switched - original == expected_difference.get((u, v), 0)
                if switched != int(u != v):
                    changed_errors.add((u, v))
        assert changed_errors == observed_errors | set(expected_difference)
        switched_errors = len(changed_errors)
        assert switched_errors == r * s + 6

    return {"r": r, "s": s, "n": r * s, "core_vertices": len(T),
            "clean_vertices": len(U), "isolating_or_suffix_rows": checked_rows,
            "direct_error_count": errors, "switched_error_count": switched_errors}


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--max-r", type=int, default=40)
    parser.add_argument("--max-s", type=int, default=40)
    parser.add_argument("--balanced-max", type=int, default=120)
    parser.add_argument("--direct-parameter-max", type=int, default=12)
    args = parser.parse_args()
    assert min(args.max_r, args.max_s, args.balanced_max) >= 4
    pairs = {(r, s) for r in range(4, args.max_r + 1, 2)
             for s in range(4, args.max_s + 1, 2)}
    pairs |= {(q, q) for q in range(4, args.balanced_max + 1, 2)}
    rows = [check(r, s, max(r, s) <= args.direct_parameter_max) for r, s in sorted(pairs)]
    direct = [row for row in rows if row["direct_error_count"] is not None]
    print(json.dumps({"status": "PASS", "rectangular_parameters": [4, args.max_r, 4, args.max_s],
                      "balanced_max": args.balanced_max,
                      "parameter_cases": len(rows),
                      "checked_rows": sum(row["isolating_or_suffix_rows"] for row in rows),
                      "direct_product_cases": len(direct),
                      "direct_checked_ordered_entries_per_product": sum(row["n"] ** 2 for row in direct),
                      "direct_error_counts": [[row["r"], row["s"], row["direct_error_count"], row["switched_error_count"]] for row in direct]},
                     indent=2))


if __name__ == "__main__":
    main()
