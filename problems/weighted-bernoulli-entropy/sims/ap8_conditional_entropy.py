#!/usr/bin/env python3
"""Exact finite certificate for the eight-weight AP conditional-entropy profile.

Enumerates all 2^8 subsets, groups by cardinality and index sum, and verifies
that K_j=H(sum indices | |A|=j) is strictly discretely concave.  Logarithmic
inequalities are converted to exact integer product comparisons.
"""
from collections import Counter
from math import comb, lcm
from pathlib import Path

N = 8


def profiles():
    out = [Counter() for _ in range(N + 1)]
    for mask in range(1 << N):
        j = mask.bit_count()
        index_sum = sum(i for i in range(N) if (mask >> i) & 1)
        out[j][index_sum] += 1
    return out


def mult_product(multiplicities, common_denominator, scale):
    result = 1
    for c in multiplicities:
        result *= c ** (scale * c // common_denominator)
    return result


def bareiss_det(matrix):
    a = [row[:] for row in matrix]
    n = len(a)
    sign, previous = 1, 1
    for k in range(n - 1):
        if a[k][k] == 0:
            pivot = next((i for i in range(k + 1, n) if a[i][k]), None)
            if pivot is None:
                return 0
            a[k], a[pivot] = a[pivot], a[k]
            sign = -sign
        pivot = a[k][k]
        for i in range(k + 1, n):
            for j in range(k + 1, n):
                numerator = a[i][j] * pivot - a[i][k] * a[k][j]
                assert numerator % previous == 0
                a[i][j] = numerator // previous
        for i in range(k + 1, n):
            a[i][k] = 0
        previous = pivot
    return sign * a[n - 1][n - 1]


def lean_source(profile_lists, binomials):
    lines = [
        "set_option maxRecDepth 10000",
        "set_option exponentiation.threshold 1024",
        "namespace AP8Certificate",
    ]
    for j, values in enumerate(profile_lists):
        lines.append(f"def c{j} : List Nat := {values}")
    for j, total in enumerate(binomials):
        lines.append(
            f"theorem total_{j} : c{j}.foldl (· + ·) 0 = {total} := by decide"
        )
    lines += [
        "def multProduct (L C : Nat) (cs : List Nat) : Nat :=",
        "  cs.foldl (fun acc c => acc * c ^ (L * c / C)) 1",
    ]
    for j in range(N - 1):
        scale = lcm(binomials[j], binomials[j + 1], binomials[j + 2])
        lines.append(
            f"def lhs{j} : Nat := {binomials[j]}^{scale} * "
            f"{binomials[j + 2]}^{scale} * "
            f"(multProduct {scale} {binomials[j + 1]} c{j + 1})^2"
        )
        lines.append(
            f"def rhs{j} : Nat := {binomials[j + 1]}^{2 * scale} * "
            f"multProduct {scale} {binomials[j]} c{j} * "
            f"multProduct {scale} {binomials[j + 2]} c{j + 2}"
        )
        lines.append(f"theorem strict_{j} : lhs{j} < rhs{j} := by decide")
    lines.append("end AP8Certificate")
    return "\n".join(lines) + "\n"


def main():
    c = profiles()
    binomials = [comb(N, j) for j in range(N + 1)]
    multiplicities = [sorted(row.values()) for row in c]
    assert [sum(row) for row in multiplicities] == binomials
    assert sum(len(row) for row in c) == 93
    assert max(max(row.values()) for row in c) == 8

    certificates = []
    for j in range(N - 1):
        scale = lcm(binomials[j], binomials[j + 1], binomials[j + 2])
        lhs = (
            binomials[j] ** scale
            * binomials[j + 2] ** scale
            * mult_product(multiplicities[j + 1], binomials[j + 1], scale) ** 2
        )
        rhs = (
            binomials[j + 1] ** (2 * scale)
            * mult_product(multiplicities[j], binomials[j], scale)
            * mult_product(multiplicities[j + 2], binomials[j + 2], scale)
        )
        assert lhs < rhs, f"conditional entropy second difference not negative at j={j}"
        certificates.append((scale, lhs.bit_length(), rhs.bit_length()))

    relations = [
        (0, 1, 2, 3),
        (0, 1, 3, 4),
        (0, 1, 4, 5),
        (0, 1, 5, 6),
        (0, 1, 6, 7),
        (0, 2, 3, 5),
    ]
    rows = []
    for a, b, c_, d in relations:
        assert a + d == b + c_
        row = [0] * N
        row[a] += 1
        row[d] += 1
        row[b] -= 1
        row[c_] -= 1
        rows.append(row)
    assert bareiss_det([row[:6] for row in rows]) == 1

    lean_path = Path(__file__).with_name("AP8DiscreteConcavity.lean")
    expected = lean_source(multiplicities, binomials)
    if not lean_path.exists():
        raise SystemExit(f"missing Lean certificate: {lean_path}")
    assert lean_path.read_text() == expected, "Lean certificate drift; regenerate from this script"

    print("AP8 conditional-entropy certificate PASS")
    print("subset masks: 256; conditional fibers: 93; max fiber multiplicity: 8")
    print("collision relation rank: 6 (unit minor determinant 1)")
    for j, (scale, lb, rb) in enumerate(certificates):
        print(f"Delta^2 K_{j} < 0: exact scale={scale}, lhs_bits={lb}, rhs_bits={rb}")
    print("Lean source matches independently regenerated exact profiles.")


if __name__ == "__main__":
    main()
