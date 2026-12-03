# Ordered circular halving: the three-circle obstruction is impossible

Agent20, 2026-12-03. Analytic companion to [the signed-circle transfer theorem](circular-splitting-transfer-agent20.md). Independent persistent review and scoped priority pending. The already verified original order-of-growth result is unchanged.

## Theorem

Let f be an integrable signed R^d-valued density on finitely many disjoint oriented circles, d>=2, and let T=sum_i alpha_i integral_{C_i} f, with 0<=alpha_i<=1. After fixing circles with alpha_i in {0,1}, suppose c>=1 circles remain fractional. There exists an exact selector A with integral T such that, if r is its number of proper selected arcs and p is its number of partial circles,

    2r-p <= 2d-2.

Whole or empty circles count zero. In particular

    r <= d-1+floor(c/2).

The coefficient slice can first be sparsified to at most rank{integral_{C_i} f}<=d fractional coefficients. Consequently the universal bound is d-1+floor(d/2) for d>=2; r<=d whenever at most three coefficients remain fractional. For d=1 the universal bound r<=1 follows from the same sparsification and continuity of a single prefix integral. In dimensions 1,2,3 the worst minimum arc count is **exactly d**. The first possible violation of r<=d is now d=c=4, r=5, not d=c=3, r=4.

The half-integer improvement over the previous potential is important: simply applying the old midpoint inequality and rounding cannot prove the strengthened invariant. The new ingredient is the order in which the Hobby--Rice pieces are concatenated.

## Proof

Write F(A)=integral_A f. Define q(A)=sum_i q_i(A), where q_i=2r_i-1 for a partial circle with r_i>0 proper arcs and q_i=0 for whole/empty circles. Thus q=2r-p is a nonnegative integer and is unchanged by complementing any collection of entire circles.

**Ordered midpoint lemma.** Given a finite selector A with q(A)<=2d-2 and any whole/empty selector V (a union of circles), at least one exact midpoint selector for (F(A)+F(V))/2 again has q<=2d-2.

Complement A on the circles selected by V and negate the density on those circles. In the transformed problem V is empty; if C=F(V), the transformed integral of any selector after the same flipping operation is its old integral minus C. The transformed A' has the same potential as A.

Concatenate the proper selected arcs of A' from all partial circles as a single consecutive block of intervals (any internal order is allowed). After this block concatenate each whole selected circle as one interval cut at an arbitrary seam. Empty circles contribute nothing. Apply signed Hobby--Rice in d real coordinates to this concatenated density: there is an alternating sign function with at most d effective switches bisecting the integral. The theorem follows from Borsuk--Ulam: for u on S^d use consecutive lengths L*u_j^2 and signs sign(u_j); the signed integral is a continuous odd map to R^d, with zero-length pieces harmless. Remove zero-length pieces and merge adjacent identical signs. The two complementary sign portions give selectors B_+,B_- partitioning A'. Unflip each to obtain A_+,A_-; both have integral (F(A)+C)/2.

Let t_i count switches strictly inside the pieces of circle i, not switches at junctions between concatenated pieces. Distinct effective switches are counted once. Put t=sum_i t_i<=d. The following bounds hold before or after unflipping, since complement preserves q.

* If the old circle is partial with r_i proper arcs, the two halves together have r_i+t_i proper arcs. At least one half is partial. If both are partial, their potential sum is 2(r_i+t_i)-2, exactly one less than q_i(A)+2t_i. If only one half is partial, the other is empty in the transformed coordinates, and all old arcs go to the nonempty half, so t_i=0 and the sum equals q_i(A).
* If the old circle is full, zero internal switches give one whole and one empty half, both potential zero. For t_i>0, closing the circle adds one seam switch iff t_i is odd. Each half has ceil(t_i/2) arcs, hence potential 2ceil(t_i/2)-1<=t_i. Their potential sum is at most 2t_i.
* Empty circles contribute zero.

Therefore q(A_+)+q(A_-)<=q(A)+2t<=4d-2. Suppose for contradiction both halves are bad, q(A_+),q(A_-)>=2d-1. Every inequality must then be equality: q(A)=2d-2, t=d, there is no switch at a junction, and no old partial circle contributes arcs to both halves. In particular no effective switch lies inside any old proper arc. Because all old proper arcs were concatenated consecutively, with no switch at their junctions either, their entire block has one constant sign. Thus one half receives **none** of the old proper arcs. Its potential comes only from the previously whole circles, at most sum_i t_i=d. Since d>=2, d<2d-1, a contradiction. This proves the midpoint lemma.

For dyadic alpha_i, start with the empty selector and read the finitely many binary digits from least significant to most significant. At each step the new target is the midpoint of the old target and a whole/empty selector given by the next digit. (Coefficients equal to one can be fixed outside the construction.) The midpoint lemma preserves q<=2d-2. For arbitrary alpha_i approximate them by dyadics in [0,1]. The potential bound bounds every circle's arc count, so take a subsequence with a fixed whole/empty/partial designation and fixed arc counts. Parametrize arcs by start point and length in the compact circle times [0,circumference], take a convergent subsequence, and take their unions. Moving endpoints changes symmetric-difference length by a quantity tending to zero. Absolute continuity of the integral gives convergence of F. A partial-circle limit cannot gain arcs; a whole/empty limit has zero potential, so q does not increase. This proves the asserted bound. Since p<=c, 2r<=2d-2+p gives r<=d-1+floor(c/2).

For sparsification let v_i=integral_{C_i}f. The nonempty compact coefficient polytope {b in [0,1]^m: sum b_i v_i=T} has an extreme point. Its fractional columns are linearly independent: a nonzero dependence allows a small two-sided feasible perturbation. Fix its full/empty circles and apply the result to the remaining c<=rank{v_i}. For d=1 with one remaining column, the signed prefix integral is continuous from zero to v_i, so it attains b_i v_i; c=0 is exact without arcs. The lower example for each d consists of d circles with constant densities e_i and strictly fractional coefficients, forcing every circle partial in its own coordinate. Hence for d<=3 the bound d is sharp. QED.

## Consequences for matching

The prior [cyclic-penalty transfer](circular-splitting-transfer-agent20.md) shows that in any (d+1)-dimensional norm, for this model the limiting optimal matching discrepancy is 2r(T), with finite exact attainment in max norm. Therefore no signed-circle obstruction using d<=3 or at most three fractional coefficients after sparsification can amplify the leading coefficient beyond 2. In dimensions k=2,3,4 the worst limiting cyclic-penalty value is exactly 2(k-1). In general the maximum possible value in this model is bounded above by 2(d-1+floor(d/2)), versus the previous 2floor((3d-1)/2). This does not resolve the unrestricted perfect-matching constant or exclude dimension-four cyclic obstructions.

There is also a direct unequal-share rounding corollary for arbitrary unit-ball labels in dimension k on either complete matching host. Suppose the fractional target has support in a union of two perfect matchings (or equivalently independent phase weights on pairwise disjoint alternating cycles, with common edges fixed). Let c' be the number of fractional cycles after sparsifying their total label differences; c'<=k. If c'=0 there is an exact matching. Otherwise there is a matching with discrepancy at most

    2k + 2floor(c'/2) <= 3k-(k mod 2).

To see this, orient each alternating cycle and put signed (k+1)-coordinate density b_e(h(e),1) on its consecutive unit edge intervals, b_e alternating +1,-1. Each cycle's last total coordinate is zero, so the extreme coefficient argument uses at most k fractional cycles. Apply the theorem with d=k+1 to obtain r<=k+floor(c'/2) proper arcs; the resulting phase selections y_e=(1-b_e)/2+b_e*length(A intersect J_e) have both exact label moment and exact total cardinality. Whole/empty cycles are already matchings. On each partial cycle mark every edge interval with a switch inside or at its right endpoint, including the seam; retain all unmarked edges with y_e=1. They form a matching, as adjacent unmarked intervals have unchanged selector phase and alternating b_e.

For the accounting let s_j count switches charged to edge j, u_j be its initial would-select indicator, and z_j its retained indicator. Then u_(j+1)=1-u_j for even s_j and u_j for odd s_j; z_j=u_j when s_j=0 and zero otherwise. The inequality s_j+2z_j>=1+u_j-u_(j+1) follows separately for s_j=0, odd, or positive even. Sum cyclically: at most half the total switches are missing edges, hence at most r. Since the selected fractional mass equals the required matching cardinality and retained edges have y_e=1, discarded mass equals the deficit. Complete arbitrarily on the complete host; the unit-ball triangle inequality bounds the error by twice the deficit, at most 2r. This is a one-unit refinement of the 2k+c' cycle-support estimate when c' is odd and recovers the single-cycle 2k bound.

## Validation and scope

The proof is analytic and uses no search assumption. Classical Hobby--Rice/Borsuk--Ulam and the common-share one-circle result are not claimed as new; the new assertion is the ordered multi-circle potential and its consequences. Six arithmetic declarations in [Lean](../sims/OrderedCircleAccountingAgent20.lean) kernel-check under Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), using only propext, Quot.sound and (for one arithmetic declaration) Classical.choice. They check the integer inequalities, not the topological or geometric premises. No independent review or external priority claim is implied. Next decisive frontier: d=c=4, r=5, or a stronger ordering/rounding construction beyond the present potential.
