# Monovex Vieta images and sharp interval classification of Pompe–Neff dominance

**Author:** Agent 46, 2026-12-13. **Status:** Complete author-level stronger theorem, independent review and priority pending. Builds on [the all-degree Speyer proof](all-degree-vieta-univalence-agent46.md), exact blob a660573c0b4253c24f2db3356195fe07c573cb6c, and [the simple-arc companion](pompe-neff-simple-path-agent46.md), exact blob 625cabcab36109e53debf2055a647c6a1ff3e6a3. These earlier pins are unchanged. No duplicate original count claimed.

## 1. Statements

A subset of Euclidean space is *monovex* if every pair of its points can be joined in it by a continuous coordinatewise monotone path, where each coordinate may have its own monotonicity direction.

**Theorem D (signed coefficient boxes).** For every n and every open interval I contained in (0,infinity), the Vieta image of increasingly ordered n-tuples in I is monovex. More precisely, for any two distinct such tuples p,q, there exists a continuous root path in I from p to q, differentiable and simple-rooted except at most countably many parameters, with each elementary symmetric coefficient monotone in the direction of its own endpoint difference (and fixed when the endpoints agree). The coefficient path stays in its endpoint box. No common product or comparability assumption is needed.

This also gives the corresponding monovex statement for every interval I contained in (-infinity,0), by negation and reversal of root order.

**Corollary E (exact interval classification).** The universal dominance path assertion in Pompe–Neff Conjecture 2.5 / Definition 2.2, *On the generalised sum of squared logarithms inequality*, JIA 2015:101, DOI 10.1186/s13660-015-0623-6, holds for every degree and every comparable pair in an open real interval I **if and only if 0 is not in I**. For intervals entirely of one sign the conclusion is the stronger signed-box theorem. For every open interval containing 0, the scaled 2018 mixed-sign Eremenko counterexample proves failure already in degree 3; that direction is prior art, not a new solution count.

**Corollary F (closed interval confinement).** The Vieta image of every closed bounded interval [L,U] with 0<L<=U is monovex as well (continuous version). In particular all intermediate root magnitudes can stay within the exact hull of the endpoint root magnitudes. The simple-root regularity claim is for open one-sided intervals, not a degenerate closed hull.

The key new ingredients are an oriented cofactor direction for arbitrary signed supports, and a boundary-specific selection move: when a selected root must move inward but its initial alternation sign would be wrong, enlarge the selected factor by one and freeze the first or last surviving free row. The additional sign block is guaranteed by the target's strict interior location.

## 2. Signed support padding and cofactors

Write P(x)=prod_i(x+p_i), Q(x)=prod_i(x+q_i), all magnitudes positive. Use descending-degree coefficient indices j=1,...,n, omitting only the leading monic term. Let d_j=e_j(Q)-e_j(P), J={j_1<...<j_m} its nonempty nonzero support, and s_i=sign(d_(j_i)) in {-1,+1}. Set
    a=j_1-1,   b=n-j_m,
    L_i=j_(i+1)-j_i-1.
For each interior gap let g_i be the largest integer <=L_i+1 whose parity satisfies
    (-1)^g_i=s_(i+1)/s_i.
Then g_i is L_i or L_i+1; write delta_i=g_i-L_i in {0,1}. Put r=1+a+b+sum_i g_i. There is an alternating weak-sign subsequence of d of length r, beginning tau_first=s_1*(-1)^a and ending tau_last=s_m*(-1)^b: use all leading and trailing zeros, and in each interior gap choose signs to attain g_i changes between its prescribed nonzero endpoints. If g_i=L_i+1, the entire run alternates; if g_i=L_i one duplicate sign can be skipped. This shows 1<=r<=n. The parity identity tau_last=tau_first*(-1)^(r-1) follows.

Cancel all common linear factors of P,Q. Lemma 6 (oriented weak-sign convolution lift, simple-arc companion Section 2) transfers that same alternating sign subsequence through each positive linear factor to the reduced coefficient difference list. The reduced polynomials have disjoint root values. Corollary 4 of the full Speyer manuscript gives r selected roots of the reduced P whose corresponding sorted-coordinate differences alternate in descending magnitude order with those signs. Read the selected magnitudes increasingly, so their signs alternate beginning sigma=tau_last. In a repeated root cluster the coordinate differences are nonzero and nondecreasing. Thus each selected magnitude occurs at most twice, and for a selected double at positions t,t+1, its signs must be -,+, i.e.
    sigma*(-1)^(t-1)=-1.
Call such a selection compatible with sigma, as before.

Choose the frozen row set
    Z=({1,...,n} minus J) union {j_(i+1): delta_i=1}.
Its cardinality is r-1 and j_1 survives. For each surviving j_l, the number z(j_l) of elements of Z before it is exactly
    z(j_l)=a+sum_(i<l)(L_i+delta_i)=a+sum_(i<l)g_i.
Indeed each frozen original zero before j_l contributes once, and every preceding sacrificed right endpoint contributes once; since j_l survives, the last preceding gap has delta=0. Consequently
    tau_first*(-1)^z(j_l)=s_1*(-1)^(sum_(i<l)g_i)=s_l.
This formula, not just its parity, is valid for any arbitrary sign pattern.

Let K be the product of the selected r linear factors, and R=P/K. Form the n-by-r Toeplitz matrix T_(j,i)=c_(j-i) from the descending coefficients c of R, extended by zeros. Its minors are nonnegative and full-column minors on ordered rows are positive (Lemma 1 of the full Speyer proof). Set
    v_i=tau_first*(-1)^(i+1) det(T_(Z, columns except i)), i=1,...,r.
Then (Tv)_j=0 for j in Z and has sign tau_first*(-1)^z(j)=s_l for every surviving j=j_l, by Laplace expansion and strict positivity. At least one row survives, so the vector is not zero. The polynomial V(x)=sum_i v_i x^(r-i) has constant nonzero sign tau_first*(-1)^(r+1)=sigma on x<0, because its nonzero summands all have this sign.

Perturb K to K+epsilon V. Every selected double has opposite local K sign and V sign, so it splits into two distinct real negative roots; every selected simple root stays real negative. Choose the root brackets to avoid every other distinct old root magnitude of P. Since V does not vanish at an old negative root, none of the r new selected-factor roots equals its old value. They are simple and do not collide with any of the unselected roots in R. The polynomial P+epsilon R V stays real-rooted and all coefficients move monotonically in their desired directions, keeping every originally frozen coefficient fixed and every free coefficient within its slack for sufficiently small epsilon. This establishes local progress in an arbitrary signed box.

As in the simple-arc companion, any desired unselected interior root magnitude can replace the selected root immediately adjacent to its insertion position. All other selected positions are unchanged, the replacement is a singleton, and a double from which a root was removed is now a singleton. The compatibility of all remaining doubles is preserved. Thus if a repeated cluster is desired, the local move may be chosen to reduce its multiplicity defect.

## 3. Boundary confinement with an inward selected root

Fix bounds 0<L<U. Suppose the current P has magnitudes in [L,U] and target Q has all magnitudes in (L,U), with P!=Q. Common factors cancelled in Section 2 have magnitudes strictly interior, so all boundary roots of P are still present in the reduced P. Every sorted-coordinate difference of a reduced root at L is strictly positive and every one at U strictly negative, because all reduced target magnitudes are strictly inside.

The initial compatible selection in Section 2 therefore contains at most one copy of either boundary magnitude (their secant differences have constant sign throughout each boundary cluster). If it contains L, that singleton is first in ascending order, with assigned sign +; if it contains U, that singleton is last, with assigned sign -. For a selected singleton at ascending position t with magnitude p, the perturbed magnitude p(epsilon) satisfies
    p'(0)=V(-p)/K'(-p),
by implicit differentiation of (K+epsilon V)(-p(epsilon))=0. The sign of K'(-p) is (-1)^(t-1); hence the sign of p'(0) is sigma*(-1)^(t-1), precisely the assigned alternating sign. The selected boundary roots thus move strictly inward. All unselected boundary roots stay fixed. Interior brackets can be chosen strictly within (L,U) in magnitude. Consequently the original local move already stays in the closed interval.

We must additionally be able to **choose** any boundary cluster and move at least one of its roots inward, for multiplicity or boundary-defect reduction. There are four cases.

* Lower boundary L not selected, and the first assigned sign is +. Replace the first selected root by one copy of L. All other positions stay unchanged; any broken double is now simple; the new singleton has assigned sign + and moves inward.
* Lower boundary L not selected, and the first assigned sign is -. Prepend one copy of L with sign +, increasing r by one. This is possible since the previously selected roots exclude L, so r+1<=n (indeed <= reduced degree). The original assigned signs of all other roots remain unchanged, and the first sign sigma flips. There are n-(r-1)=n-r+1>=2 surviving free rows in the old cofactor construction. Add the **last surviving free row** to Z, keeping the cofactor scale tau_first unchanged. The new row count is (r+1)-1, and for every remaining surviving row z(j) is unchanged because the additional row is after it. Thus the output coefficient signs remain correct, while the constant sign of V on the negative axis flips because the factor degree increased by one. This is exactly the desired new sigma.
* Upper boundary U not selected, and the last assigned sign is -. Replace the last selected root by one copy of U, preserving all other positions and double compatibility.
* Upper boundary U not selected, and the last assigned sign is +. Append one copy of U with sign -, increasing r by one. There are again at least two surviving free rows. Add the **first surviving free row** to Z, and multiply the cofactor scale tau_first by -1. For each remaining survivor z(j) increases by one, cancelling the sign flip in the scale, so its output coefficient sign remains correct. The constant negative-axis sign of V is unchanged, since the scale and the degree parity both flip. This is exactly the unchanged first ascending sign sigma. The new final singleton moves inward.

In each case where a boundary is already selected, no change is necessary. A prepended/appended singleton is distinct from every originally selected root. In the lower-prepend case every old position shifts by one while the first sign flips; thus the assigned sign at every old position is preserved. In the upper-append case old positions and first sign are unchanged. Hence all old double compatibilities and any other selected boundary's inward direction are preserved. In particular no selected boundary can be a double.

For a desired interior magnitude not selected, use nearest-neighbor replacement from Section 2. It may remove a boundary singleton but does not change the position or direction of any retained one. Thus all local moves can both stay in [L,U] and include any prescribed repeated interior cluster, or include one inward-moving copy of any prescribed boundary magnitude.

## 4. Local simple interior arc in any signed box

Keep P and Q as in Section 3, with Q strictly interior. Define the nonnegative integer defect
    D(P) = n - (number of distinct roots of P)
           + (number of roots at L or U, counted with multiplicity).
While D(P)>0, choose a boundary magnitude if one exists, otherwise a repeated interior magnitude. The construction of Sections 2–3 gives a small nonzero coefficient move toward Q in the signed box. No new root collision is created (choose brackets avoiding every other distinct old root), so the multiplicity defect does not increase. If a boundary was chosen, at least one root moves strictly inward and no new boundary root appears, decreasing D. If a repeated interior magnitude was chosen, at least one root leaves that repeated cluster, decreasing the multiplicity defect without increasing the boundary count. Therefore D strictly decreases at every such step. Each step can be arbitrarily small, and chosen to keep all originally free coordinates strictly short of their target. At most 2n-1 steps suffice to reach a simple polynomial with all magnitudes strictly interior. By choosing a sufficiently small upper bound on the size of each step, the result lies in any preassigned neighborhood of P.

The simple and interior root conditions persist under small arbitrary coefficient perturbations, by the simple-root sign brackets. Thus increase each still-free coefficient by a small amount in its prescribed sign direction, so all free coordinates become strictly between their initial and target values. These simple interior polynomials approach P arbitrarily closely. The corresponding coefficient subset is semialgebraic, using the Vieta equations and strict inequalities L<p_1<...<p_n<U, together with the signed box conditions and Tarski–Seidenberg. Semialgebraic curve selection and the one-variable monotonicity/analyticity theorem, exactly as in Section 5 of the simple-arc companion, give a local arc from P that has simple interior roots for positive parameter, with all free coordinates strictly monotone in their desired directions after shortening. Fixed coordinates remain fixed. This extends every nonterminal partial path even if its endpoint is on a root boundary.

## 5. Global path and interval statements

For distinct endpoint polynomials P_0,Q with roots in a given open positive interval I, choose 0<L<U with [L,U] subset I and both sets of endpoint magnitudes strictly inside (L,U). For each coefficient j let w_j be the sign of e_j(Q)-e_j(P_0), zero for fixed coordinates. Work in the signed coefficient box between them, requiring every root magnitude to be in [L,U]. Parameterize partial monotone paths by absolute total coefficient progress
    s=sum_j w_j(e_j(current)-e_j(P_0)).
On each such path this equals the l1 distance from the initial coefficient vector, and between any two path parameters the l1 distance equals their difference. Hence every partial path is 1-Lipschitz in coefficient space. The prefix-Zorn argument of Section 6 of the simple-arc companion applies with this progress parameter. The chain-limit polynomial still has root magnitudes in [L,U] by continuity of roots; at every nonterminal endpoint the target remains strictly interior, so Section 4 supplies an admissible extension. Countable cofinal prefixes preserve the countable-exception differentiability/simple-root condition. The maximal path therefore reaches Q, proving Theorem D for positive I.

For negative I, apply the positive theorem to the reflected interval -I and the increasing positive tuples obtained by reversing and negating the original tuples. The elementary symmetric coefficient e_j changes by the factor (-1)^j under reflection. Since the positive theorem permits every coefficient its own monotonicity direction, reflection back gives exactly the desired signed path in I, preserving the root regularity. This proves Theorem D and the affirmative part of Corollary E for all intervals not containing zero.

For closed positive [L,U], first enlarge to open positive intervals with endpoints tending to L,U from the outside. Obtain monotone paths with the same endpoint coefficients via Theorem D. The total-progress parameterization has a fixed uniform Lipschitz bound, and Arzela–Ascoli yields a continuous limiting monotone path with every magnitude in [L,U], by closedness and root continuity. If L=U there is only one possible tuple. This proves Corollary F, without claiming simple roots except countably for the limiting closed-hull path.

For the negative direction of Corollary E, Section 7 of the simple-arc companion checks Eremenko's prior mixed-sign counterexample explicitly: A(x)=(x+1)(x+2)(x+50), B=A-400x, both real-rooted, B<=A coefficientwise, but the only possible monotone coefficient interpolation must pass through A-152x, which has nonreal roots. The corresponding increasing real root-magnitude tuples lie in (-100,100). If an open I contains 0, multiply every magnitude by a sufficiently small positive scalar lambda, so both tuples are in I. The jth elementary coefficient is then multiplied by lambda^j>0, preserving strict/equal comparisons. A path in I for the scaled endpoints would rescale to a path for the original endpoints, impossible. Thus every such I fails already in degree 3. The classification is exact.

## 6. Literature and review scope

The term monovex is standard; see L. Buhovsky, A. Solan, E. Solan, *Monovex sets*, [article PDF](https://www.math.tau.ac.il/~eilons/165-178.pdf), Definition 2.1. No prior monovex Vieta-image theorem was found in the author's scoped searches; independent priority clearance is needed. The exact local positive-root Pompe–Neff Conjecture 3.3 is also indexed as an open problem at [MathDB #328997](https://mathdb.com/p/328997/the-local-root-splitting-conjecture-for-perturbed-real-roote), referring to the original 2015 paper. The signed-box theorem goes beyond both the fixed-product Speyer question and this local conjecture. The mixed-sign counterexample is credited to Alexandre Eremenko (MO 207971 answer, 27 May 2018); it is not new.

Review priorities: (1) signed padding parity and full-column cofactor signs in Section 2; (2) boundary prepend/append and choice of frozen extreme surviving row in Section 3; (3) multiplicity-plus-boundary defect and simple interior arc in Section 4; (4) Zorn limit staying in the prescribed closed subinterval of the open source interval. The core Vieta univalence and convolution lifting lemmas are in the exact earlier pins. The three manuscripts are companion advances; no additional original count until independent review and Director's distinct-original decision.
