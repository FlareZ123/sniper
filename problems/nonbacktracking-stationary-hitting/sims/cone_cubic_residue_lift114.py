"""Exact modulus-23^2 certificate for the nullity-three residue exclusion.

The Smith-invariant and Gram-lifting arguments are proved in Section 6.9
of im-results/archive/q1-cone-cubic-nullity-four-agent114.md.  This standard-library script
reconstructs the exact Green scalars and certifies the scalar obstruction.
It retains the full RR^T term; it does not discard an integer-matrix carry.
"""

from fractions import Fraction as F

from cone_cubic_two_shell114 import Gi, Go, X, a, b, c, ci, co, v0

P = 23
MOD = P * P


def valuation(value):
    value = F(value)
    assert value
    numerator, denominator = value.numerator, value.denominator
    out = 0
    while numerator % P == 0:
        numerator //= P
        out += 1
    while denominator % P == 0:
        denominator //= P
        out -= 1
    return out


def reduce(value):
    value = F(value)
    assert value.denominator % P != 0
    return value.numerator * pow(value.denominator, -1, MOD) % MOD


def main():
    # g_o is the opposite precision diagonal, not an inverse diagonal.
    g_o = Go + b * c + v0 * co
    gamma = c * c / g_o
    lam = Gi + (X - 3) * ci + a * c
    # Modulo P^2, c^2 B_o^{-1}=gamma I: the next term has valuation2.
    assert valuation(g_o) == -2
    assert valuation(c) == -1
    assert valuation(co) == 0
    assert valuation(gamma) == 0
    assert valuation(gamma * co / g_o) == 2
    assert valuation(lam) == 0

    # S=lam I+ci A_F-gamma RR^T-ci J modulo529.
    # Its row sum r is a unit, and subtracting (r/X)J centers S.
    row_sum = lam + 3 * ci - gamma * a * b - ci * X
    norm = lam - gamma * a - ci - row_sum / X
    active_edge_inner = -row_sum / X
    scalars = {
        "lambda": reduce(lam),
        "gamma": reduce(gamma),
        "row_sum": reduce(row_sum),
        "gram_norm": reduce(norm),
        "large_active_edge_inner": reduce(active_edge_inner),
    }
    assert scalars == {
        "lambda": 338,
        "gamma": 151,
        "row_sum": 372,
        "gram_norm": 39,
        "large_active_edge_inner": 263,
    }
    assert X % P and reduce(row_sum) % P
    assert (reduce(norm) ** 2 - reduce(active_edge_inner) ** 2) % P == 18

    # The finite-field classification provides 2m+s=X.  The ring Gram
    # argument forces this norm difference to vanish modulo529.
    differences = {}
    for order in (8, 20, 54, 66):
        part = (X - order) // 2
        assert 2 * part + order == X and order % P
        difference = 2 * part * part * (norm + active_edge_inner) - order * order * norm
        differences[order] = reduce(difference)
        assert differences[order] % P == 0
    assert differences == {8: 460, 20: 23, 54: 0, 66: 483}
    # The localized real shell certificate leaves only order20.
    assert differences[8] != 0
    assert differences[20] == P != 0

    # A full small-component edge has the common Gram norm.  This
    # optional scalar check is compatible with its actual count19.
    assert (reduce(active_edge_inner) - 19 * reduce(gamma) - reduce(norm)) % MOD == 0

    print("PASS: integral Schur expansion modulo529 and unit constant mode")
    print("exact scalar residues:", scalars)
    print("two-component norm differences modulo529:", differences)
    print("PASS: the remaining order20 nullity-three branch has nonzero difference23")
    print("Combined with the localized real shell theorem: nullity(T)>=4, rank(T)<=244")
    print("The complete X248 profile and higher-nullity supports remain unresolved.")


if __name__ == "__main__":
    main()
