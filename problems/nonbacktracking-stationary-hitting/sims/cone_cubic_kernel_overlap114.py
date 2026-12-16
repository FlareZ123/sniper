"""Exact scalar certificate for the kernel-contrast overlap obstruction.

The companion residue-rank manuscript proves the local-ring quadratic
lemma, the kernel descriptions, and the graph/variance argument.  This
standard-library certificate checks its exact modulus529 residues, binary
intersection thresholds, real triangle contradiction, and component-size
cutoffs.  No Smith-exponent case split or graph census is required.
"""

from fractions import Fraction as F

from cone_cubic_residue_lift114 import reduce
from cone_cubic_two_shell114 import Gi, Go, K, L, X, Y, a, b, c, ci, co, d, q0, s0, v0


def main():
    g_o = Go + b * c + v0 * co
    gamma = c * c / g_o
    lam = Gi + (X - 3) * ci + a * c
    # If e_i-e_j mod23 lies in im(T), its Schur quadratic form is0 mod529.
    # Thus overlap == a-lam/gamma+(ci/gamma) A_F(i,j) modulo529.
    nonedge_residue = reduce(a - lam / gamma)
    edge_residue = reduce(a - lam / gamma + ci / gamma)
    assert (nonedge_residue, edge_residue) == (411, 19)
    # The previously certified contrast bounds are266 off F and145 on F.
    nonedge_values = tuple(v for v in range(a - 266 + 1) if v % 529 == nonedge_residue)
    edge_values = tuple(v for v in range(a - 145 + 1) if v % 529 == edge_residue)
    assert nonedge_values == (411, 940)
    assert edge_values == (19, 548)

    # Two940 overlaps through one binary row force the third overlap>=661.
    # Among the permitted values it must940 and cannot be an F-edge.
    assert 2 * 940 - a == 661 > max(411, 19, 548)
    # Therefore the940 relation is a union of cliques.  A triangle is
    # impossible by the inherited signed Schur inequality: F has no edges
    # among those three vertices, so their indicator energy is exactly3.
    variance = 3 * a + 6 * 940 - F(9 * a * b, X)
    triangle_gap = d * (3 - F(9, X)) + (K / s0) * variance - 3
    assert variance == F(324081, 62)
    assert triangle_gap == F(
        6686058675884084136138524367847282782999,
        11180103580953227994937016199322407358795,
    )
    assert triangle_gap > F(59, 100)
    # Hence940 pairs form a matching inside every kernel-label class.

    # For m rows with e internal F-edges, h0 high nonedges and h1 high
    # F-edges, sum_y t_y^2 = a*m+411*m*(m-1)-784*e+1058*(h0+h1).
    # We have h0<=floor(m/2), h1<=e.  Cauchy requires this second moment
    # to be at least (a*b/X)*m^2.  Define the positive quadratic gap B.
    B = F(a * b, X) - 411
    assert B == F(2555, 62)
    assert a - 411 + F(1058, 2) + F(274, 2) == 1474
    assert a - 411 + F(1058, 2) + F(274 * 3, 2) == 1748
    # If internal F-edges form a matching, the upper-minus-mean bound is
    # m*(1474-B*m); it is strictly negative for every integer m>=36.
    assert 36 * (36 * B - 1474) == F(10656, 31) > 0
    # With only the cubic degree bound e<=3m/2, it is m*(1748-B*m),
    # strictly negative for every integer m>=43.
    assert 43 * (43 * B - 1748) == F(64027, 62) > 0

    # The graph arguments give: nullity1 components have order<=42;
    # bipartite nullity2 components have two parts<=35; bipartite
    # nullity3 components have smaller part<=35 and part imbalance1.
    assert 2 * 35 == 70 and 2 * 35 + 1 == 71
    # Under total nullity<=4, absence of a component>92 would imply
    # X<=46*nullity: a nullity1 block has<=42 vertices, while a block of
    # nullity>=2 has<=92 vertices; inactive vertices contribute1 each.
    assert 42 <= 46 and 92 == 2 * 46 and X > 4 * 46
    # The inherited rank<=3 Gram lemma makes a component>92 bipartite.
    # A local nullity<=3 contradicts order>92.  Local nullity4 exhausts
    # total nullity4 and is connected spanning, already excluded by the
    # inherited connected-support nullity>=5 theorem.
    assert max(42, 70, 71) < 92

    # No active nullity-one component: its full count is19 or548.
    # The local indicator test excludes548 for all orders n>=4.
    rho = c * c / (L * L * s0 * g_o)
    quadratic = 548 * rho * (1 - F(b, X)) ** 2 - d / X
    linear = d - q0
    gap548_at4 = 16 * quadratic + 4 * linear + 2 * q0
    assert quadratic > 0 and 8 * quadratic + linear > 0
    assert gap548_at4 > 3
    # A940 pair forces common F-neighbors with overlap19 to both.
    assert 19 + a - 940 == 298 < min(411, 548)
    # Two active neighbors give proportional T rows; three force a
    # forbidden940 triangle via residual1200-sets inside1788 columns.
    assert (a - 19, Y - (2 * a - 940)) == (1200, 1788)
    assert 19 + 2 * 1200 - 1788 == 631 > max(411, 548)
    # With no940 pairs, active edge overlaps19, e_active>=n and
    # e_inactive<=n/2, variance<=n*(161-B*n)<0 for every n>=4.
    assert a - 411 - 784 + F(274, 2) == 161
    assert 4 * B - 161 == F(119, 31) > 0
    assert 4 * (161 - 4 * B) == -F(476, 31)

    print("PASS: kernel-contrast overlaps are411/940 off F and19/548 on F")
    print("PASS:940 pairs form a matching; exact triangle gap:", triangle_gap)
    print("PASS: kernel-label classes with internal F matching have at most35 vertices")
    print("PASS: nullity1 components have order<=42")
    print("PASS: bipartite nullity2/3 components have order<=70/71")
    print("Combined with the companion graph proof: nullity(T)>=5 and rank(T)<=243")
    print("PASS: no active component has nullity1; c548 gap at n4:", gap548_at4)
    print("At nullity5: spanning, or one247-vertex nullity4 component plus one inactive vertex")
    print("The complete X248 profile and higher-nullity supports remain unresolved.")


if __name__ == "__main__":
    main()
