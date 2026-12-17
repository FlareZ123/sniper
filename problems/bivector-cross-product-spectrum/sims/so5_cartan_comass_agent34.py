#!/usr/bin/env python3
"""Exact balancedness and comass witness for the so(5) Cartan 3-form."""
from itertools import combinations
from fractions import Fraction

EDGES = list(combinations(range(5), 2))
EIDX = {edge: i for i, edge in enumerate(EDGES)}
PAIRS = list(combinations(range(10), 2))


def add_edge(out, i, j, coeff):
    if i == j or coeff == 0:
        return
    if i < j:
        edge, sign = (i, j), 1
    else:
        edge, sign = (j, i), -1
    idx = EIDX[edge]
    out[idx] = out.get(idx, 0) + sign * coeff


def bracket_edges(a, b):
    i, j = EDGES[a]
    k, ell = EDGES[b]
    out = {}
    add_edge(out, i, ell, int(j == k))
    add_edge(out, j, ell, -int(i == k))
    add_edge(out, i, k, -int(j == ell))
    add_edge(out, j, k, int(i == ell))
    return {idx: coeff for idx, coeff in out.items() if coeff}


def beta(i, j, k):
    if len({i, j, k}) < 3:
        return 0
    perm = (i, j, k)
    inversions = sum(perm[a] > perm[b]
                     for a in range(3) for b in range(a + 1, 3))
    sign = -1 if inversions % 2 else 1
    a, b, c = sorted(perm)
    return sign * bracket_edges(a, b).get(c, 0)


def vector(coeffs):
    out = [0] * 10
    for (i, j), coeff in coeffs.items():
        out[EIDX[(i, j)]] = coeff
    return out


def main():
    # Cartan 3-form contraction Gram is 3I, so beta0/sqrt(3) is balanced.
    for i in range(10):
        for j in range(10):
            gram = sum(beta(i, p, q) * beta(j, p, q) for p, q in PAIRS)
            assert gram == (3 if i == j else 0), (i, j, gram)

    x = vector({(0, 1): 1, (2, 3): 1})
    y = vector({(0, 2): 1, (1, 3): -1})
    z = vector({(0, 3): 1, (1, 2): 1})
    assert sum(a*a for a in x) == sum(a*a for a in y) == sum(a*a for a in z) == 2
    assert sum(a*b for a, b in zip(x, y)) == 0
    assert sum(a*b for a, b in zip(x, z)) == 0
    assert sum(a*b for a, b in zip(y, z)) == 0

    bracket = [0] * 10
    for i, a in enumerate(x):
        for j, b in enumerate(y):
            for k, c in bracket_edges(i, j).items():
                bracket[k] += a * b * c
    assert bracket == [-2 * c for c in z]
    inner = sum(a*b for a, b in zip(bracket, z))
    assert inner == -4
    normalized_evaluation_squared = Fraction(inner * inner, 2**3 * 3)
    assert normalized_evaluation_squared == Fraction(2, 3)
    assert Fraction(2, 3) > Fraction(11, 18)

    print("PASS: so(5) Cartan 3-form has contraction Gram 3I")
    print("PASS: orthogonal witness has normalized evaluation squared 2/3 > 11/18")
    print("CONCLUSION: the so(5) Cartan contraction cannot extend to an 11D BVCP")


if __name__ == "__main__":
    main()
