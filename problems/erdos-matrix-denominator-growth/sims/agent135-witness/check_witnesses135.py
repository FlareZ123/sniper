#!/usr/bin/env python3
"""Independent exact replay of the three literal finite lower witnesses.

No moment inequalities, determinant formulas, or author programs are imported.
The companion Lean source proves the same matrix properties without trusting
this Python execution.  Usage: python3 check_witnesses135.py
"""

from fractions import Fraction
from itertools import permutations
from math import gcd, lcm, factorial
from pathlib import Path
import json


def main():
    data = json.loads(Path(__file__).with_name("witnesses.json").read_text())
    assert [entry["n"] for entry in data] == [5, 6, 7]
    assert [entry["d"] for entry in data] == [10226, 1499473, 331963304]
    for entry in data:
        n, d, z = entry["n"], entry["d"], entry["matrix"]
        a, b = entry["rowPotentials"], entry["colPotentials"]
        assert d > 0 and len(z) == n and all(len(row) == n for row in z)
        assert all(type(x) is int and x >= 0 for row in z for x in row)
        assert all(sum(row) == d for row in z)
        assert all(sum(z[i][j] for i in range(n)) == d for j in range(n))
        assert [sum((1 << j) for j in range(n) if z[i][j]) for i in range(n)] == entry["rows"]
        assert len(a) == len(b) == n and min(a + b) >= 0
        assert all(z[i][j] <= a[i] + b[j] for i in range(n) for j in range(n))
        p = entry["perm"]
        assert sorted(p) == list(range(n))
        attained = sum(z[i][p[i]] for i in range(n))
        assert attained == sum(a) + sum(b) == entry["max"]
        diagonals = [sum(z[i][p[i]] for i in range(n)) for p in permutations(range(n))]
        assert len(diagonals) == factorial(n) and max(diagonals) == attained
        squares = sum(x * x for row in z for x in row)
        assert squares == entry["frobenius"] == d * attained
        assert gcd(d, z[0][0]) == gcd(d, *(x for row in z for x in row)) == 1
        qmat = [[Fraction(x, d) for x in row] for row in z]
        assert all(sum(row) == 1 for row in qmat)
        assert all(sum(qmat[i][j] for i in range(n)) == 1 for j in range(n))
        assert sum(x * x for row in qmat for x in row) == Fraction(attained, d)
        assert lcm(*(x.denominator for row in qmat for x in row)) == d
        print(json.dumps({
            "n": n, "least_common_denominator": d,
            "maximum_scaled_diagonal": attained, "squared_frobenius_numerator": squares,
            "all_permutations_checked": len(diagonals), "coprime_entry": z[0][0],
            "attaining_permutation_zero_based": p, "result": "PASS",
        }, sort_keys=True))


if __name__ == "__main__":
    main()
