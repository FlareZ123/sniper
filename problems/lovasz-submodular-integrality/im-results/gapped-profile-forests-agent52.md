# Bounded exceptional tight profiles and a forest criterion for extremality

A52, 2026-12-10. Author-level companion to the internally verified Lovasz 10.4-10.5 answers. Independent review and scoped novelty assessment pending; no additional original problem count.

## 1. A quantitative bound on exceptional profiles

Let B be a Boolean set algebra on a point set X. Suppose r:B->R is normalized, nonnegative, bounded and submodular, with a uniform positive slack gap eta: r(A)>0 implies r(A)>=eta>0. Write M=sup r and T={A:r(A)=0}. The tight family is closed under finite unions and intersections, by nonnegativity and submodularity.

Give each point its Boolean membership profile in T. A profile is exceptional if at least two distinct, B-separable points have that profile. Then

    number of exceptional profiles <= floor(M/eta).

More generally, whenever k B-separable pairs (x_i,y_i) have equal profiles within each pair and distinct profiles between pairs, there is A in B with r(A)>=k eta.

**Proof.** Induct in an interval [P,Q] of B, where P is tight, Q is tight or all of X, and all pair endpoints lie in Q\\P. For zero pairs take P. For one pair, choose a separating algebra set C and put A=P union (Q intersection C). It lies in the interval and splits a pair with equal tight profiles. Therefore it is not tight, and r(A)>=eta.

For at least two pairs, there is a tight S distinguishing representatives of two different profiles. The set T'=P union (Q intersection S) is tight (also when Q=X); its membership splits the pairs into two nonempty sublists without cutting any pair. Apply induction to [P,T'] and [T',Q] to obtain A1 and A2 with slack at least eta times the respective sublist lengths. Put A=A1 union (A2\\T'). Its intersection with T' is A1 and union with T' is A2. Submodularity yields

    r(A) + r(T') >= r(A1)+r(A2).

Since r(T')=0 this proves the required bound and completes induction. Taking P=empty, Q=X proves the claim. If too many exceptional profiles existed, choosing a finite number of distinct pairs would contradict boundedness.

Sharpness: on k disjoint pairs, let r(A) count pairs split by A. This is a sum of nonnegative two-point cut functions, hence normalized and submodular. Its range is 0,...,k, and its tight sets are exactly unions of whole pairs. The k pair profiles are exceptional, attaining the bound with eta=1.

## 2. Signed common minorants: exact finite multigraph obstruction

Let phi,psi be bounded normalized submodular setfunctions on any Boolean algebra B; let alpha be a bounded signed common minorant. Assume each slack r_1=phi-alpha and r_2=psi-alpha has a uniform positive gap eta_i. This holds in particular when phi,psi and alpha are integer-valued. Put M_i=sup r_i.

We use the Stone space X of B, whose points are ultrafilters and whose clopen sets identify with B. Distinct Stone points are B-separable. A bounded signed charge on B corresponds to a finite regular signed Borel measure on X: define its bounded functional on clopen simple functions using finite additivity and the variation bound, extend by uniform density to C(X), and use the Riesz representation theorem. All measures in this proof are on X, not implicitly countably additive on the original underlying set.

Let pi_i:X->Y_i be the map to the tight-membership profiles of r_i, with Y_i its compact image in the product of Boolean coordinates. Define D_i to be the finite set of exceptional profiles from section 1, plus the all-false profile if it exists. Call this latter profile the dummy; it need not be exceptional. Then |D_i|<=floor(M_i/eta_i)+1.

Build a multigraph with left vertices D_1 and right vertices D_2, identifying the two dummy vertices if both exist, and retaining the dummy if only one exists. For each x in

    pi_1^{-1}(D_1) intersection pi_2^{-1}(D_2)

introduce one edge joining pi_1(x) to pi_2(x). Edges remember their individual Stone points. Loops and parallel edges are allowed, and count as cycles of lengths one and two. Isolated vertices do not matter.

**Theorem.** alpha is extreme in the set of bounded signed common minorants if and only if this multigraph is a forest (contains no finite cycle). Every failure of extremality has a two-sided perturbation supported on at most floor(M_1/eta_1)+floor(M_2/eta_2)+2 Stone points, a sum of signed point charges with coefficients +/-1 times a sufficiently small scalar.

### Proof

A midpoint perturbation alpha +/- delta is feasible only if the bounded signed charge delta vanishes on every tight set of either slack. Conversely any nonzero such delta can be scaled by a sufficiently small positive scalar so that |delta(A)|<=r_i(A) for all A and i: on tight sets it vanishes, and otherwise r_i(A)>=eta_i while delta is uniformly bounded. Hence extremality is equivalent to triviality of the common tight annihilator.

For a signed measure mu representing a member of this annihilator, its pushforward under pi_i is supported at the dummy, or is zero when the dummy does not exist. To prove this, each nonempty intersection of finitely many tight sets is tight and has zero mu mass (also when the intersection happens to be empty). Inclusion-exclusion shows that every finite-coordinate cylinder demanding at least one true coordinate has zero pushforward mass. Cylinders of all false coordinates have the remaining total mass. Finite-coordinate clopen simple functions are uniformly dense in continuous functions on Y_i. If a dummy exists this proves the pushforward equals total mass times its point mass. If there is no dummy, finitely many true-coordinate open sets cover the compact image, so their union corresponds to the tight whole space; its mass is zero. All cylinders then have zero mass and the pushforward is zero.

Off pi_i^{-1}(D_i) the profile map is injective, including with respect to its entire domain. For a compact subset C of this open complement, pi_i(C) is compact, disjoint from D_i, with pi_i^{-1}(pi_i(C))=C. Its mu mass equals the pushforward mass, zero. By regularity of the finite signed measure this implies mu restricted to the open complement is zero (approximate any Borel subset in total variation by compact subsets). Consequently any common annihilator is supported in the indicated intersection.

Orient edges from left to right. A finite cycle, including a loop or parallel pair, has a nonzero signed circulation with edge coefficients +/-1, chosen according to its traversal direction. The finite signed sum of point masses at the edges then has zero total at each nondummy profile for either pushforward. All tight sets miss the dummy, so this measure annihilates both tight families. It is nonzero because distinct Stone points are separated by clopens; a finite set of distinct points can be separated simultaneously. The small-scalar argument gives a genuine feasible perturbation. The length of a simple cycle is at most the number of vertices, which gives the displayed bound.

Conversely, an acyclic multigraph on finitely many vertices has no parallel edges or loops, hence finitely many edges. Any common annihilator is then a finite signed sum of point masses on those edges. Its coefficients satisfy zero oriented incidence at every nondummy vertex. They also satisfy it at the (at most one) dummy vertex, because all incidences sum to zero. A finite forest has only the zero circulation, by repeatedly deleting a leaf edge. Thus mu=0, proving extremality.

For a fixed-total slice or an active lower-total bound, make the first whole-space upper row equal to the prescribed total. This preserves submodularity, feasibility and the gap, and forces delta(J)=0. The theorem applies to that modified slack. If a lower-total bound is inactive, the small perturbation can also be chosen to preserve that inequality. Thus the same characterization covers the signed total slices.

## 3. Positive common minorants with integer data

In the positive case, if alpha is integer-valued, it is a finite nonnegative sum of Stone point masses with integer coefficients. One elementary proof: a nonzero positive integer charge has a positive set of least positive integer mass; its restriction is a constant multiple of a zero-one ultrafilter charge, since a split into two positive parts contradicts minimality. Subtract this restriction and iterate, reducing the integer total. This gives a finite support H in the Stone space.

Any feasible midpoint perturbation satisfies alpha +/- delta>=0, so its representing signed measure is dominated by alpha in variation and supported on H. This follows either from the nonnegative Riesz extensions of alpha +/- delta or by testing all clopen sets. Construct the same profile graph using *all* profiles of the points of H on either side, with the two dummy vertices identified if they exist. Introduce one edge for each distinct support point, regardless of whether its profile is exceptional in the whole space. The balance argument from section 2 applies directly, with no need for the exceptional-profile bound. A cycle gives a feasible perturbation after scaling by both the positive slack gap and the least positive atomic weight; a forest forces every midpoint perturbation to be zero. Thus a feasible positive integer charge is extreme exactly when this finite support graph is a forest. For bounded integer-valued phi,psi, the verified A36 theorem states that every extreme positive common minorant is integral. Together these results give a characterization of all such extreme points. The active/fixed total modification is as before.

## 4. General reduction to basic positive minorants

For a single increasing normalized bounded submodular phi, adjoin one new point * and define phi'(A)=phi(A) for sets not containing *, and phi'(A union {*})=phi(J). This is increasing, normalized and submodular: in the mixed case submodularity follows from monotonicity on the original algebra, and in the other cases it is immediate. The map alpha -> alpha' assigning the extra point mass phi(J)-alpha(J) is an affine bijection between positive minorants of phi and basic positive minorants of phi'. Therefore any exact criterion for basic extremality, in particular A58's alternating-chain seminorm criterion, extends to all positive minorants by this one-point slack extension. This is a reduction, not a new verification claim for A58's theorem.

For normalized submodular phi not assumed increasing but admitting a positive minorant, replace it by phi_up(A)=inf_{C superset A} phi(C). It is normalized (phi is nonnegative from feasibility), increasing and submodular: use arbitrarily close minimizing supersets C,D and apply the original inequality to C union D and C intersection D. The positive minorants are unchanged, by monotonicity of each positive charge. Hence the reduction applies there as well.

For unrestricted signed single minorants, every extreme charge is basic: the standard basic-extension theorem supplies a basic beta>=alpha; if alpha is not basic then beta differs from alpha and both beta and 2alpha-beta are feasible signed minorants. The basic midpoint criterion depends only on the slack, not on positivity.

## 5. Formal evidence and scope

[TightProfile52.lean](../sims/TightProfile52.lean), exact Git blob 1e4e5d45e626711fe16002d6368a45cf2fe6b793, replayed with Lean 4.36.0-rc2, warningAsError=true. Five named checks pass with only standard axioms: tight_both, cut_tight, combine_identities, large_slack, profile_count_bound. The quantitative lemma is kernel-checked for an abstract Boolean set algebra of predicates on an arbitrary type, with rational slack/gap and arbitrary finite witness list; it constructs a set of slack at least k eta. The real version uses precisely the same inequalities. Stone duality, signed regular measure pushforward, graph reduction and the positive/slack-extension bridges are written proofs, not claimed kernel checked. The graph theorem is a finite obstruction characterization even on an infinite algebra, not an algorithm for finding all profiles from finitely many oracle calls.

Context: Lovasz arXiv:2302.04704v2, Problems 10.4 and 10.5; the A36 original answers are already internally verified, and A58's alternating-chain criterion is a related author-level strengthening. No additional original-question count is requested.
