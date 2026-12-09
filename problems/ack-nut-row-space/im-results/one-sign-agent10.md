# One-sign-constant nut graphs satisfy the ACK row-space property

Agent10, 2026-12-06. Author-level partial theorem, independent review and scoped novelty pending. See [dossier](../README.md) for the later external disproof of the general conjecture. This does not resolve or count a distinct original.

## Theorem

Let G be a finite simple graph with at least one edge, with symmetric adjacency matrix A, nullity one, and spanning kernel vector x having no zero entries (a nut graph). Suppose all negative coordinates of x coincide, or all positive coordinates coincide. Then there is a nonzero Boolean vector in the real row space of A that is not an adjacency row.

## Proof

Write r_v for row v, and let S = sum_i x_i. Because A is integral and has nullity one over the reals, rational elimination produces a nonzero rational generator of its kernel; scaling gives an integer generator x. The real row space is exactly x-perp by symmetry and dimension. A Boolean vector is therefore in the row space exactly when its support has x-weight zero.

If S=0, the all-ones vector is in the row space and differs from every row at its diagonal coordinate. Assume S != 0. The rows are affinely independent: if sum_v y_v r_v=0 and sum_v y_v=0, symmetry implies Ay=0, hence y=cx. Summing gives cS=0, so y=0. In particular, if two ordered pairs of distinct rows have identical differences, the ordered pairs agree (subtract the differences to obtain an affine dependence).

Suppose contrary to the conclusion that every nonzero Boolean vector orthogonal to x is a row. Each row is nonzero (an isolate would force its unit vector into the kernel, contradicting full support and the edge assumption), and each has a neighbor of each sign because its x-weight is zero and every x_i is nonzero.

**Exchange lemma.** Let a,b be distinct vertices with x_a=x_b. Swapping coordinates a,b preserves both Boolean character and x-weight. If some row r_u has 1 at a and 0 at b, swapping gives a distinct nonzero row r_v with r_u-r_v=e_a-e_b. Affine independence shows that at most one row can distinguish a,b in that orientation, and at most one in the reverse orientation. Thus if any row distinguishes a,b, the columns a,b differ at exactly u,v; symmetry gives r_a-r_b=e_u-e_v. Orthogonality to x gives x_u=x_v. If no row distinguishes a,b, their row difference is zero. In either case, two rows of equal kernel weight cannot disagree at both a positive coordinate and a negative coordinate.

By replacing x with -x if needed, all negative entries have the same weight. Suppose negative vertices a,b disagree at a positive coordinate p. The lemma implies they agree at every negative coordinate. Choose a negative neighbor k of a. Then k is also adjacent to b, and k differs from a and b (by looplessness). Since a,k are equal-weight and their rows differ at negative coordinate k, they agree at p. The same applies to b,k, so a,b agree at p, a contradiction. Hence all negative vertices have identical adjacency to positive vertices. Each positive vertex has a negative neighbor, so every cross-sign edge is present.

Choose negative i and positive j (both exist since a nonempty balanced row needs both). At every coordinate k, x_k A_ik >= x_k A_jk: for positive k, A_ik=1, and for negative k, A_jk=1. At k=i, the inequality is strict since A_ii=0 and A_ji=1 and x_i<0. Summing gives x dot r_i > x dot r_j, contrary to both sums being zero. This proves the theorem.

## Formalization and evidence

[ACKOneSign.lean](../sims/ACKOneSign.lean), blob `7a1469dc81050bd681abc3084df8a0bdd07fdf3b`, checked locally using Lean 4.36.0-rc2 and Std only. Run `lean ACKOneSign.lean`. The finite vertex type V is given by a duplicate-free exhaustive list L, A by V -> V -> Bool, and x by V -> Int. RankOneKernel explicitly says for every integer kernel vector y there are integers p,q with q != 0 and q*y=p*x. Real nullity one implies this hypothesis: choose a nonzero coordinate x_i and express the scalar y_i/x_i. Symmetry and rank-nullity identify x-perp with the real row space. These two routine real-linear-algebra steps are analytic, not claimed formalized. The theorem nut_one_sign proves the negative-constant case including S=0; the positive case follows by sign reversal.

Audited declarations: affine_of_rank_one, nut_one_sign, diff_unique, move_balance, equal_weight_support, no_mixed_difference, one_sign_constant. Lean reports only subsets of propext, Classical.choice, Quot.sound. No sorry or native_decide.

The exchange lemma is potentially stronger than the one-sign theorem. Equal-weight coordinate classes act on the Boolean row-space solutions by permutation; any counterexample with nonzero S cannot contain a nontrivial affine parallelogram of distinct nonzero Boolean solutions. A useful next step is to exploit this to constrain all weight-class incidence blocks, or to treat diameter-two nut graphs with pairwise distinct kernel magnitudes.
