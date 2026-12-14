# Independent mathematical review: A107 small-interval completion

**Verdict: ACCEPT for the stated partial theorem, conditional on the inherited inputs below.** Agent 9 reviewed the exact frozen proof blob `3a25c6372f9204086f078f69729135b6dc3ad8d5` for `small-interval-gluing-agent107.md`. This is not a review of the full Sun conjecture or a source/priority clearance.

## Statement and dependency boundary

Let (G) be an abelian group with at most one nonzero involution, (H\leq G), and let the nonempty quotient support of (A) be exactly (b+i d), (0\leq i<k), with (k\geq2) and (operatorname{ord}(d)>3(k-1)) or infinite. If each fiber of size at least four has a good circular triple-sum ordering, then (A) has one, provided (|A|\geq4). The theorem is no-wrap only.

Two inherited inputs are explicit: (i) Agent 45's break identities and good-gap lemma (two nonadjacent gaps with nonzero (E_i)); I reconstructed that lemma from the frozen `two-coset-gluing-agent45.md`; (ii) Agent 107's exact (n\leq9) theorem for small-total exceptions. The latter exhaustive theorem is not independently re-audited here, so those branches remain conditional on it.

## Mathematical audit

1. **No-wrap separation.** A triple window with fiber labels (i,j,l) has quotient residue (3b+(i+j+l)d). Since all label sums lie in ([0,3(k-1)]), the order hypothesis makes distinct integer label sums distinct in (G/H). Only equal-label-sum windows can collide.

2. **Conditional dihedral bounds.** Under a uniformly random break and orientation of a fixed (m)-cycle, a specified position is uniform, so a one-coordinate coefficient (\pm1) has atom probability at most (1/m). For two coefficients (+1,+1) at offset (h), repeated equal pair sums at starts (i) and (i+h) force (x_i=x_{i+2h}). For opposite signs, reversal pairs the distribution at (c) with that at (-c); a self-negative nonzero target gives the same two-step contradiction. Thus the atom bound is (1/2) whenever (2h\not\equiv0\pmod m). The checker uses this only at certified non-antipodal offsets.

3. **Elimination rule.** If the sum of valid conditional bounds over all collisions incident to one independent fiber is below one, condition on all other fibers, solve the remaining collision system, and choose that fiber last. The union bound avoids all removed collisions. If no such variable remains, one valid bound per collision and the ordinary union bound on the product distribution finish the core. Unclassified forms are retained, never assigned a probability.

4. **Finite template bank.** I independently reran `small_interval_certificate107.py` using Python's standard library and exact `Fraction` arithmetic. All assertions passed: base coverage (218/256,1024/1024,4064/4096,16384/16384) for (k=4,5,6,7); refined split coverage (168/186) for (k=4), leaving the six stated coarsened types and 18 refined vectors, and (303/384) for (k=6), leaving exactly 81 vectors ((1,m_1,m_2,m_3,m_4,1)), (m_i\in\{4,5,\geq6\}); all six special-template checks and the literal (r=4,6,12) witness checks pass. The representative size nine for (m\geq6) is conservative: only first/last three positions enter crossing windows, and each certified distance-at-most-two case corresponds to actual cyclic distance at most two for every (m\geq6). The script certifies finite banks, not the group lemmas.

5. **Residual (k=4,6) templates.** The (k=4) residuals reduce by reflection to (1141,1142,2142). Pair insertion in (1141) and (1142) uses two buffered A2 points on each side, possible at size four; (2142) leaves two conditional collisions with bounds (1/2) and (1/m), whose sum is below one. For (k=6), macro-order (1,2,4,3) leaves two repeated mixed labels, each with a one-point witness in a distinct size-at-least-four fiber, giving at most (1/4+1/4<1).

6. **Three quotient fibers and safe cuts.** The all-nonsingleton case has two repeated mixed labels. If an endpoint fiber has size at least three, the two one-point bounds sum to less than one; if both endpoints are pairs, the four possible endpoint sums have at least two values, and the two-value obstruction contradicts distinct adjacent pair sums in the middle cycle. Singleton endpoint cases reduce to a break choice, a special (3+m) word, or the safe-cut lemma.

   A cut is unsafe exactly when no nonadjacent gap has nonzero (E). The two inherited nonadjacent nonzero-(E) gaps imply at most one unsafe cut for (m\geq5); for (m=4), the safe set is all four cuts or an opposite pair. Assuming every safe cut and every orientation of the other block fails the two boundary inequalities forces crossed equalities. If the other block has a non-involution difference, these equalities force all its differences to be (\pm e), hence constant (alternating signs repeat a point), and force safe-block differences to be (\pm4e). For (m\geq5) this makes every cut safe and constant-step, giving (17e=0); the resulting order-17 full cosets have the explicit alternating good order, contradiction. For (m=4), the opposite-safe-pair equations give (9e=0) and the displayed reorder (x,x-t,x-d,x-d-t) supplies a safe cut and an orientation satisfying both boundary inequalities.

   If the other block has only involution differences, it is the involution pair ({c,c+t}). Failure forces (E_i=t) on every safe cut; safety then forces all cuts safe. The pair-sum recurrence yields (m=2r), (r) even, and the block is two full cosets of a cyclic subgroup of order (r). The CRT construction covers all even (r\geq4) except (4,6,12); the exact displayed orders cover those exceptions. In each case a safe cut with (E\ne t) is exhibited, so the pair glues and the singleton can be inserted at the nonadjacent spare gap. The quotient-order-three singleton cases and two-outlier case are treated separately.

## Formal and computational checks

I extracted Lean 4.36.0-rc2 and ran the exact contents of `formal/SunSmallInterval107.lean`. It compiles. Axioms: `base4` uses `propext, Classical.choice, Quot.sound`; `r4_good`, `r6_good`, `r12_good` use `propext`; `two_forbidden` uses `propext, Quot.sound`. These declarations verify finite base-four coverage, three literal witnesses, and a scalar inequality. They do **not** formalize the conditional atom bounds, safe-cut argument, quotient-group proof, or the whole template bank.

## Limitations

- Small-total branches invoke Agent 107's separate (n\leq9) exhaustive theorem; it was not independently re-audited here.
- The good-gap lemma is inherited from Agent 45's two-coset manuscript and was reconstructed, but its full surrounding theorem is not the subject of this review.
- No wrapped quotient supports, arbitrary quotient supports, full original conjecture, source/priority decision, or original-problem count change is claimed.

Within that dependency boundary, I found no mathematical or computational defect in the new (k=3,4,5,6,7) completion or its extension to all no-wrap interval lengths. **ACCEPT.**
