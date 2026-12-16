"""Exact common-column / signed-cut bridge for the cubic X=248 profile.

Run with Python 3; only standard-library rational arithmetic is used.
The inherited Green constants are reconstructed by the two-shell module.
For every 8-vertex set with at most six F-cut edges, this proves that its
cross-incidence rows have at most 178 common columns.  It therefore
excludes the nullity-three order-eight residue component, whose actual
full-column count is at least 203 by the residue-rank theorem.  The same
inequality certifies the exact remaining full-column domains for every
nullity-one component in the nullity-three residue classification.
"""

from fractions import Fraction as F

from cone_cubic_two_shell114 import K, X, Y, a, d, q0, s0

kappa = K / s0


def variance_lower(n, c, q):
    """Integer second moment with at least c all-one columns on n rows.

    t^2 >= (2q+1)t-q(q+1) for every integer t.  At t=n the
    nonnegative excess is (n-q)(n-q-1).  All decisions remain exact.
    """
    assert 0 <= q < n and 0 <= c <= a
    second_moment = (2 * q + 1) * n * a - q * (q + 1) * Y
    second_moment += (n - q) * (n - q - 1) * c
    return second_moment - F((n * a) ** 2, Y)


def cut_gap(n, c, q, cut_size):
    return d * (n - F(n * n, X)) + kappa * variance_lower(n, c, q) - cut_size * q0


def best_q(n, c):
    # After removing c full columns, this is the floor of the remaining
    # mean.  Using this q makes the two consecutive-integer lower bound
    # sharp for the scalar second-moment problem; no attainability claim
    # about the complete incidence matrix is made.
    return n * (a - c) // (Y - c)


def main():
    n, q = 8, 2
    # Check the elementary integer inequality at every literal column size.
    for t in range(n + 1):
        excess = t * t - (2 * q + 1) * t + q * (q + 1)
        assert excess == (t - q) * (t - q - 1) >= 0
    assert (n - q) * (n - q - 1) == 30

    gap179 = cut_gap(8, 179, 2, 6)
    assert gap179 == F(
        359686331079759192719438827664231713178,
        33540310742859683984811048597967222076385,
    )
    assert gap179 > 0
    # The coefficient of c is positive, so c >= 179 is impossible.
    assert 30 * kappa > 0
    assert cut_gap(8, 178, 2, 6) < 0  # Scope: this test stops at 178.

    assert variance_lower(8, 203, 2) == F(191970, 31)
    gap203 = cut_gap(8, 203, 2, 6)
    assert gap203 == F(
        15624071264926477775578158197155165276058,
        33540310742859683984811048597967222076385,
    )
    assert gap203 > F(46, 100)
    # A triangle in an active component requires c >= 186.  Its leading
    # residue forces c == 19 mod 23, improving the lower bound to 203.
    triangle_min = (3 * a - Y + 1) // 2
    assert triangle_min == 186
    residue_triangle_min = next(c for c in range(triangle_min, a + 1) if c % 23 == 19)
    assert residue_triangle_min == 203

    # A nullity-one active component has at least two active-degree-three
    # vertices: its number is even, while a component with none would be
    # an even cycle and have nullity at least two.  Every cut edge uses an
    # active-degree-two vertex, so its F-cut has at most n-2 edges.
    # On a nullity-one component c == 19 mod 23.  To exclude every c at or
    # above a threshold, one fixed q suffices because the c coefficient in
    # variance_lower is strictly positive.
    domains = {20: (19, 42, 65, 88), 54: (19, 42), 66: (19,)}
    for order, allowed in domains.items():
        excluded = allowed[-1] + 23
        q = best_q(order, excluded)
        assert 0 <= q <= order - 2
        assert cut_gap(order, excluded, q, order - 2) > 0
        # The listed values survive this necessary scalar gate alone.
        for full in allowed:
            assert cut_gap(order, full, best_q(order, full), order - 2) <= 0

    for order in range(64, 93):
        q = best_q(order, 42)
        assert 0 <= q <= order - 2
        assert cut_gap(order, 42, q, order - 2) > 0
        assert cut_gap(order, 19, best_q(order, 19), order - 2) <= 0

    # In the n=54,c=42 branch the real lower bound is greater than 50.
    # Cubic cut parity and the upper bound 52 force exactly 52 cut edges.
    assert cut_gap(54, 42, 19, 50) > 0
    assert cut_gap(54, 42, 19, 52) < 0

    # Exact cut parity rounding.  All F-cuts satisfy k == n mod 2.
    two_component_cuts = {
        (20, 19): 6, (20, 42): 10, (20, 65): 14, (20, 88): 16,
        (54, 19): 28, (54, 42): 52, (66, 19): 38,
    }
    for (order, full), lower_cut in two_component_cuts.items():
        q = best_q(order, full)
        assert lower_cut % 2 == order % 2
        assert cut_gap(order, full, q, lower_cut - 2) > 0
        assert cut_gap(order, full, q, lower_cut) < 0
    # The inherited signed cut table further improves (20,19) to k >= 10.
    three_component_cuts = {}
    for order in range(64, 93):
        lower_cut = order - (28 if order <= 82 else 26 if order <= 90 else 24)
        q = best_q(order, 19)
        assert lower_cut % 2 == order % 2
        assert cut_gap(order, 19, q, lower_cut - 2) > 0
        assert cut_gap(order, 19, q, lower_cut) < 0
        three_component_cuts[order] = lower_cut
    totals = [
        three_component_cuts[i] + three_component_cuts[j] + three_component_cuts[k]
        for i in range(64, 93)
        for j in range(i, 93)
        for k in range(j, 93)
        if i + j + k == X
    ]
    assert len(totals) == 80 and min(totals) == 166

    print("PASS: every 8-vertex set with F-cut at most 6 has at most 178 full R-columns")
    print("exact gap at 179 full columns:", gap179)
    print("PASS: the order-eight nullity-three residue component is impossible")
    print("exact gap at 203 full columns:", gap203)
    print("PASS: remaining nullity-one full-column domains:", domains)
    print("PASS: every nullity-one component of order 64 through 92 has exactly 19 full columns")
    print("PASS: order 54 with 42 full columns has exactly 52 F-cut edges")
    print("PASS: exact parity cut lower bounds:", two_component_cuts)
    print("PASS: three-component cut sum is at least 166, requiring at least 83 inactive F-edges")
    print("This excludes that residue branch, not the complete X248 profile.")


if __name__ == "__main__":
    main()
