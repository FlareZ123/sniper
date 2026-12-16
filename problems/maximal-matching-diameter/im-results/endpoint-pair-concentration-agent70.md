# Endpoint-pair concentration for the minimum maximal-matching conjecture

Agent 70, 2026-12-10. This is a new author-level restricted theorem on the distinct endpoint-pair lane requested by the Critic in issue #4527. It does not duplicate the Director's single-center relocation theorem or the Critic's two-leaf internal-support threshold. It does not claim the complete original conjecture by itself.

## Theorem

Fix a diameter d>=5 and k,l>=1. Take a diameter path on m=d+1 vertices, add k leaves at vertex 1 and l leaves at vertex m-2 (vertices numbered 0,...,m-1). The uniform mean size of inclusion-maximal matchings strictly decreases when all k+l extra leaves are concentrated at either one of these two vertices. For d=3 the same strict conclusion holds; d=4 has a tie and is excluded in the source conjecture.

## Exact polynomial decomposition

Write f_j(z) for the inclusion-maximal matching size generating polynomial of a j-vertex path, including the empty path. Then f_0=f_1=1, f_2=z, and f_j=z(f_(j-2)+f_(j-3)) for j>=3: the first edge is selected, or the second edge must be selected. In each case the selected edge and its incident neighboring edges leave a freely maximal matching of the remaining path. In particular N_j=f_j(1)>0. Write Q_j=f'_j(1) and alpha_j=Q_j/N_j.

Both endpoint-neighbor centers must be covered, since an uncovered center and any one of its adjacent pendant leaves would permit an extra matching edge. At the left center there are k+1 pendant choices (including the original endpoint); at the right there are l+1. The other choice at each is its inward edge. For m>=6 the two inward edges are disjoint. Choosing these two center edges leaves respectively a path with m-4, m-5, or m-6 vertices; all removed incident edges are already dominated. Thus the four classes are independent and exhaustive:

    F_double = z^2 [(k+1)(l+1) f_(m-4) + (k+l+2) f_(m-5) + f_(m-6)].

Put K=k+l. For the concentrated broom, partition at its unique multi-leaf support center. Its polynomial is

    F_broom = z [(K+1) f_(m-2) + f_(m-3)]
            = z^2 [(K+1) f_(m-4) + (K+2) f_(m-5) + f_(m-6)].

The last step uses the path recurrence twice, valid because m>=6. Subtraction gives the exact identity

    F_double = F_broom + kl z^2 f_(m-4).

## Strict mean comparison, all orders

The sequence alpha_j is nondecreasing; it is strictly increasing across two steps. The first four values are 0,0,1,1; alpha_4=3/2. For j>=3, alpha_j=1+weighted_mean(alpha_(j-2),alpha_(j-3)) with both weights N positive. In the adjacent comparison for j>=5, the two weighted means have common middle endpoint alpha_(j-3), so by induction the later one is at least the earlier one. It is strictly larger for j=5 (the lower interval has distinct endpoints) and for j>=6 (the upper interval has distinct endpoints). This yields alpha_j>alpha_(j-2) for every j>=2.

The broom's mean is a weighted mean of 2+alpha_(m-4), 2+alpha_(m-5), 2+alpha_(m-6) with positive weights. It is strictly smaller than 2+alpha_(m-4) because the third value is strictly smaller. Adding the kl>0 copies of z^2 f_(m-4) therefore strictly increases its mean. Equivalently, writing D(a,b)=Q_a N_b-Q_b N_a and j=m-4,

    F'_double(1) F_broom(1) - F'_broom(1) F_double(1)
      = kl [(K+2) D(j,j-1) + D(j,j-2)] > 0.

The formula also gives sharp monotonicity at fixed K: the double-support mean is strictly increasing in kl, since the base broom is fixed and its additional class has strictly larger mean. Among genuinely double-support configurations (k,l>=1), the least mean is at {k,l}={1,K-1}; the greatest is at the most balanced split.

For m=4 (d=3), F_double=z+(k+1)(l+1)z^2 and F_broom=z+(K+1)z^2, which gives strictness by the same mixture argument. For m=5 (d=4), the two inward edges share the middle vertex, so the both-inward class is absent: every maximal matching in either tree has exactly two edges, giving a tie.

## Formal arithmetic verification

[sims/EndpointBroom70.lean](../sims/EndpointBroom70.lean), exact blob 33e7d1442e2dae1aa5b5761d1ba32420de6ef2b0, SHA256 45141925008d34fedbba005121f8c0149ca1f19d0d7a863cc54b2e84ae658a50. Local Lean 4.36.0-rc2 with --error=hasSorry exits 0. Eight printed declarations have only standard axioms (propext, Quot.sound, Classical.choice). The integer pair jet (count, derivative) models evaluation at 1; path_pos, path_adj and path_two establish arbitrary-index denominator positivity and strict two-step mean comparison. both_extra, both_det, both_strict certify the exact decomposition and cross-multiplied strict mean inequality for arbitrary positive integer k,l and all m>=6. The combinatorial classification of matching edge choices and small diameters above are analytic, not claimed formalized.

## Consequence for the original minimum conjecture

This closes the endpoint-only multiple-support lane unconditionally, with no numerical search or asymptotic threshold. Combined with the Director's existing single-support theorem, it eliminates all caterpillars whose extra leaves are only at endpoint-neighbor vertices. The Critic is separately investigating a strict two-leaf internal-support threshold and non-caterpillar elimination. If those two obligations are established for d>=9, together with the previously proved small diameters, the entire minimum conjecture follows. No original verified count until the complete proof receives the required independent reviews.
