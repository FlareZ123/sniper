"""Exact localized opposite-Schur certificates at the cubic X248 profile.

The tangent retains R B_o^{-1} R^T before taking a scalar bound.  Selecting
actual full-incidence columns gives a much sharper local test than bounding
the entire opposite block.  All arithmetic below is rational.  The proof
of the localization and of the residue alternatives is in the companion
residue-rank manuscript; this file is its finite scalar certificate.
"""

from fractions import Fraction as F

from cone_cubic_two_shell114 import Go, L, X, a, b, c, co, d, ell, q0, s0, v0

# B_o has this constant diagonal, and off-diagonal entries 0 or -co.
D_o = Go + b * c + v0 * co
rho = c * c / (L * L * s0 * D_o)
assert D_o > 0 and rho > 0


def full_column_lower(order, full_count):
    """Normalized indicator cut-weight lower bound.

    z=1_D-(order/X)1 and w=R^T z have constant entry
    order*(1-b/X) on each full-D column.  Testing the opposite quadratic
    form with the indicator of those columns gives the displayed bound.
    """
    return (
        d * order * (1 - F(order, X))
        + rho * full_count * order * order * (1 - F(b, X)) ** 2
    )


def shell_gap(order, full_count, cut_size, alpha):
    """One-shell local Schur test for a component cut in an active partition.

    Inactive edges form a matching, so the first shell has cut_size
    distinct vertices, each with one inward edge.  With e internal shell
    edges there are 2*cut_size-2*e outer edges.  The two energy bounds
    below intersect at e=cut_size/2 and have opposite slopes.
    """
    assert 0 <= alpha <= F(1, 2)
    envelope = cut_size * q0 * (1 - 2 * alpha + 2 * alpha * alpha)
    midpoint = F(cut_size, 2)
    bound1 = (1 - 2 * alpha) * cut_size * q0 + alpha**2 * (cut_size - 2 * ell * midpoint)
    bound2 = (1 - alpha)**2 * cut_size * q0 + 2 * alpha**2 * q0 * (cut_size - midpoint)
    assert bound1 == bound2 == envelope
    assert ell < 0 and q0 > 0
    for edges in range(cut_size + 1):
        bound1 = (1 - 2 * alpha) * cut_size * q0 + alpha**2 * (cut_size - 2 * ell * edges)
        bound2 = (1 - alpha)**2 * cut_size * q0 + 2 * alpha**2 * q0 * (cut_size - edges)
        assert min(bound1, bound2) <= envelope
    mass = order + alpha * cut_size
    centered_norm = order + alpha**2 * cut_size - mass**2 / X
    full_column_entry = order - F(b, X) * mass
    assert full_column_entry > 0
    lower = d * centered_norm + rho * full_count * full_column_entry**2
    return lower - envelope


def main():
    # Three nullity-one components: select 19 full columns for each.
    # No column can be full on two components, so exactly 57 are selected.
    # A 57 by 57 principal block of B_o is at most (D_o+56 co)I.
    local_coefficient = c * c / (L * L * s0 * (D_o + 56 * co))
    # For P=sum_i 1_Ci 1_Ci^T/s_i-J/X, each full-Ci column contributes
    # at least s_i*(X-b)^2/[X*(X-s_i)].  The sum of the three fractions
    # s_i/(X-s_i) is at least 3/2 because sum_i s_i=X.
    local_variance = F(19 * 3 * (X - b) ** 2, 2 * X)
    assert local_variance == F(86697, 31)
    lower_trace = 2 * d + local_coefficient * local_variance
    # Every active vertex has degree at least two; hence each component
    # cut has at most its order many edges.  Edge weights are <=q0.
    upper_trace = 3 * q0
    trace_gap = lower_trace - upper_trace
    assert trace_gap == F(
        6661251159478923580258130626121135136071514575507,
        6431875097025762843523278851323406686466227168815,
    )
    assert trace_gap > 1

    # A nullity-one component has at least two active-degree-three
    # vertices, hence its cut size is at most order-2.  Full counts are
    # congruent to19 mod23.  Linearity with a positive slope excludes all
    # counts at or above the first forbidden value in each row.
    remaining = {20: (19, 42), 54: (19,), 66: (19,)}
    for order, counts in remaining.items():
        first_forbidden = counts[-1] + 23
        assert full_column_lower(order, first_forbidden) > (order - 2) * q0
        for count in counts:
            assert full_column_lower(order, count) < (order - 2) * q0

    # The eight-vertex branch has an active triangle and at least203
    # actual full columns, already contradicted by the common-column gate.
    assert full_column_lower(8, 203) > 6 * q0

    # Sharp parity rounding for this particular scalar localized test.
    # The signed cut theorem additionally improves (20,19) from8 to10.
    cut_lower = {(20, 19): 8, (20, 42): 14, (54, 19): 44, (66, 19): 62}
    for (order, count), lower_cut in cut_lower.items():
        value = full_column_lower(order, count)
        assert lower_cut % 2 == order % 2
        assert value > (lower_cut - 2) * q0
        assert value < lower_cut * q0

    # Twelve exact one-shell tests finish all other nullity-three cases.
    # Only the order20, full-count19 case with cuts14,16,18 survives here.
    shell_tests = (
        [(54, 19, k, F(7, 20)) for k in range(44, 53, 2)]
        + [(66, 19, k, F(3, 10)) for k in (62, 64)]
        + [(20, 42, k, F(39, 100)) for k in (14, 16, 18)]
        + [(20, 19, k, F(47, 100)) for k in (10, 12)]
    )
    assert len(shell_tests) == 12
    shell_margins = [shell_gap(*test) for test in shell_tests]
    assert min(shell_margins) > F(17, 100)

    # Uniform extension: with no inactive vertices, every nullity-one
    # active component has order at most52.  Such a component has c>=19
    # full columns, so its order is at most92.  The same alpha=7/20 works
    # for all53<=n<=92 and all1<=k<=n-2, without a case enumeration.
    alpha = F(7, 20)
    r = F(b, X)
    p = 19 * rho
    # G(n,k) is the local lower bound minus the one-shell envelope.
    # G = A_nn*n^2+A_nk*n*k+A_kk*k^2+d*n+A_k*k.
    A_nn = p * (1 - r)**2 - d / X
    A_nk = -2 * alpha * (d / X + p * r * (1 - r))
    A_kk = alpha**2 * (p * r**2 - d / X)
    A_k = d * alpha**2 - q0 * (1 - 2 * alpha + 2 * alpha**2)
    assert 1 - r * (1 + alpha) > 0
    # For 1<=k<=91, G(n,k+1)-G(n,k)<0.  Drop the negative A_nk*n term.
    assert A_nk < 0 and A_kk > 0 and A_k + 183 * A_kk < 0
    # H(n)=G(n,n-2).  Its consecutive differences are positive for n>=53.
    H_A = A_nn + A_nk + A_kk
    H_B = -2 * A_nk - 4 * A_kk + d + A_k
    H_C = 4 * A_kk - 2 * A_k
    assert H_A > 0 and 107 * H_A + H_B > 0
    uniform_gap = H_A * 53**2 + H_B * 53 + H_C
    assert uniform_gap == shell_gap(53, 19, 51, alpha)
    assert uniform_gap == F(
        10762190305416067764897879098076988169756864351021,
        198032586655976169334526834251545717187708762383000,
    )
    assert uniform_gap > F(5, 100)

    print("PASS: the three-component nullity-three residue branch is impossible")
    print("exact localized trace gap:", trace_gap)
    print("PASS: remaining two-component full counts:", remaining)
    print("PASS: localized parity cut lower bounds:", cut_lower)
    print("PASS: twelve exact one-shell inequalities; minimum margin > 0.17")
    print("minimum shell margin:", min(shell_margins))
    print("PASS: with no inactive vertices, every nullity-one active component has order at most52")
    print("uniform exact gap:", uniform_gap)
    print("Remaining nullity-three case: orders(228,20), full count19, cut14/16/18")
    print("The original X248 profile is not excluded; these are necessary residue restrictions.")


if __name__ == "__main__":
    main()
