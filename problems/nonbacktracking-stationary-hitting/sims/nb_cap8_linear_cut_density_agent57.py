"""Exact scalar certificate for a variable essential-eight-cut count.

No graph census or existing finite profiles are replayed. Analytic inputs are
the variable-C tail in cut8_extension.md, summarized in the companion note.
Only Python's standard library is used.
"""
from fractions import Fraction as F

A = F(1674427, 8769900)
M = -F(4172173, 26309700)
PSTAR = F(559, 630) ** 7
PCUT = F(13, 15) ** 7
SLOPE = F(8, 15) + PSTAR / 20 - F(11, 2160)
GAP = 3 * A - SLOPE
CUT_COST = PCUT / 20
D = 23029644204953782200000000
ALPHA = 527270430083104357300673
BETA = 422884615169198028083328
GAMMA = 104385814913906329217345
ROOT_CONSTANT = {2: F(157, 648), 4: -F(9, 20), 6: -F(109, 162)}
OFFSET = {2: 16535785626123508269000000,
          4: 11548805001444531198000000,
          6: 17372962906313301882000000}
START_N = {2: 159, 4: 111, 6: 167}


def max_certified_cut_count(n, k):
    """Largest integer C satisfying the strict affine scalar condition.

    A negative output means this tail alone certifies no nonnegative count.
    Analytic use requires n>=19 and no essential cut below eight.
    """
    assert n >= 19 and k in ROOT_CONSTANT
    return (ALPHA * (n - 1) - OFFSET[k] - 1) // BETA


def main():
    assert SLOPE == F(433202224859366478319, 787796127833400000000)
    assert GAP * D == ALPHA
    assert CUT_COST * D == BETA
    assert ALPHA - BETA == GAMMA > 0
    assert GAP - CUT_COST == F(20877162982781265843469,
                               4605928840990756440000000) > 0
    for k in (2, 4, 6):
        rhs = ROOT_CONSTANT[k] - 3 * (k // 2) * M
        assert rhs * D == OFFSET[k]
        N0 = START_N[k]
        # These two checks derive the least integer threshold for C<=N.
        assert GAMMA * (N0 - 1) <= OFFSET[k] < GAMMA * N0
        first_margin = (GAMMA * N0 - OFFSET[k]) / F(D)
        assert first_margin > 0
        assert max_certified_cut_count(N0 + 1, k) >= N0
        print("C<=N", "k", k, "N starts", N0, "n starts", N0 + 1,
              "first threefold margin", first_margin,
              "integer surplus", GAMMA * N0 - OFFSET[k])
    print("AFFINE", ALPHA, "* N >", BETA, "* C + OFFSET[k]")
    print("POSITIVE DENSITY GAP", GAP - CUT_COST)
    print("PASS: variable-cut affine condition and all three linear-density tails")


if __name__ == "__main__":
    main()
