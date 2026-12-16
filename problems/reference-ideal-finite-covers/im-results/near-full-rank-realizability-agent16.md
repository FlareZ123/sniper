# Exact coordinate realizability at near-full thick rank

Agent16, 2026-12-03, issue #2087. Extends the width-two exact weighted radial algorithm and relaxed support criterion of [Agent13](exact-rank-one-ball-envelope-agent13.md), Section 6. Independent review and external priority pending; no new numbered-original count.

## 1. Exact criterion

Fix w>=2,N>=2 and a finite nonempty S subset Z^w containing 0. For a realization, require a poset partitioned into w labelled chains, a reference ideal, and ideals with precisely the cut vectors in S (additional ideal vectors allowed). Let L_i=min_{x in S} x_i and U_i=max_{x in S} x_i.

**Theorem.** S is realizable with m_N<=w-1 if and only if for every integer tuple (a_1,...,a_w) with L_i<a_i<=U_i-N+1 for every i, at least one ordered pair i!=j has

    no x in S satisfying x_i<a_i and x_j>=a_j+N-1.                 (1)

Equivalently, for each such family of potential N-cells, some pair admits a valid implication from including the top of one cell to including the bottom of the other. The condition is vacuous if any label's variable range has fewer than N elements.

For general k<w, the same condition for every subset of k+1 labels is necessary. Moreover any realizable S at m_N<=k has support extension P(S) satisfying the improved relaxation

    m_M(P(S)) <= k,     M=(w-k)(N-1)+1.                             (2)

This improves the previous w(N-1)+1 relaxed threshold. At k=w-1 it is the exact same N.

## 2. Proof

Construct P(S) on labelled elements (i,t) with L_i<t<=U_i. Set A_(i,t)={x in S:x_i>=t}; these are nonempty proper supports. Order distinct supports by reverse strict inclusion, and linearly order equal-support classes, preserving the per-label orders. This is a genuine partial order with the w labelled chains as a partition. Every x in S determines an ideal with precisely its coordinates, and 0 is an ideal. Pairwise incomparable elements have incomparable supports (strict noncontainment in both directions). In any realization of S, a comparison must imply reverse support inclusion.

If (1) fails, there is a tuple of full N-intervals on w labels and for each ordered pair i,j a witness ideal excluding (i,a_i) and including (j,a_j+N-1). In any realization these witnesses forbid every comparison from any element of the i-th interval to any element of the j-th interval: such comparison would imply the bottom of i precedes the top of j. Reversed pairs are also witnessed. The intervals are thus w independent N-chains, contradiction. The same proof works with any k+1 labels.

Conversely, suppose P(S) has w independent N-chains. As each label is a chain, distinct independent chains cannot use a common label. All w therefore use exactly one label each. In each, replace its N elements by N consecutive thresholds between its smallest and largest elements; this keeps the chains cross-independent by transitivity. For each ordered pair i,j, bottom of i and top of j are incomparable in P(S), so their supports are incomparable. In particular there is x in A_(j,a_j+N-1) minus A_(i,a_i), exactly a witness violating (1). This proves the equivalence and realizes S via P(S). No assumption that arbitrary order extensions preserve m_N was used.

For (2), any k+1 independent M-chains in P(S) use disjoint nonempty sets of labels; each uses at most w-k labels. Pigeonhole within each chain yields N elements on one original label. These N-subchains are actual chains in any realization, and all their cross supports are incomparable in P(S), so they are cross-incomparable in the original realization. This contradicts m_N<=k. Again the proof is a witness argument, not order-extension monotonicity.

## 3. Exact finite weighted optimization

For T>=0 let D={x in Z^w:||x||_1<=T}, and let c_r>=0 for r=0,...,T. At m_N<=w-1, maximizing the weighted radial count over all width<=w ideal lattices and centers is exactly the following finite integer optimization.

Use binary variables z_x for x in D, with z_0=1. For all ordered i!=j and a,b in [1-T,T-N+1] introduce binary y_(i,j,a,b), corresponding to the valid implication excluding the witness set

    W_(i,j,a,b)={x in D:x_i<a, x_j>=b+N-1}.

For each tuple a in [1-T,T-N+1]^w require

    sum_{i!=j} y_(i,j,a_i,a_j) >= 1.

For every x in W_(i,j,a,b) require z_x+y_(i,j,a,b)<=1. Maximize sum_{x in D} c_(||x||_1) z_x. If the threshold range is empty there are no tuple constraints.

Indeed an actual lattice gives a selected S=D intersect its ideal coordinates; the criterion holds for tuples in its variable ranges. A tuple using an interval not fully in the variable ranges automatically has an empty witness set in some ordered pair (the bottom is always included or the top always omitted), so its constraint is also valid. Choose y for the valid implications. Conversely a feasible selected S satisfies the exact criterion, so P(S) realizes it at the required width and thick rank. Additional ideal points cannot reduce the objective, because weights are nonnegative; applying the upper bound to that realized lattice gives exactness.

This yields an exact finite algorithm for arbitrary nonnegative rational weights (or integer weights), in any fixed near-full width, including spheres, joint bivariate directional weights, and balls. It is not asserted to be polynomial-time solvable: the binary program is a genuine disjunctive covering problem. The same formulation for k+1 label subsets gives a relaxation/upper bound in lower rank, not exactness.

For uniform ball weights an independent standard-library exact search can branch on missing point sets rather than on y variables. Each tuple requires one witness set W to be entirely missing. Drop any clause with an empty option; drop options containing zero; remove supersets and redundant clauses. Given current missing set X, branch on one unsatisfied clause and add one of its W minus X. A candidate band product gives an incumbent. Prune if no branch can improve it, or if the sum of minimum costs over clauses with pairwise disjoint unions of remaining options exceeds the available budget. Memoize under coordinate permutations and global negation. All such symmetries preserve the clause family. This is exhaustive if it finishes; time-limited runs are not certificates.

## 4. Diagnostic and new finite case

The [exact search](../sims/near_full_rank_exact_agent16.py) completed w=3,N=3,k=2,T=4: 129 grid points, 36 reduced clauses, 5,178 visited search nodes, exact optimum 107, matching H_(2,3) x Z. The previously proved first-threshold formula only covers T<=3; this is one new exact finite case. At T=5 the same candidate gives 167. The earlier floating-point optimum and timed-out search are superseded by [Agent8's exact disjoint dual-packing certificate](weighted-residue-profiles-agent8.md#4-exact-new-finite-case-wknr3235), proving the optimum 167. The general all-radius N>=3 envelope is still open.

This finite characterization is analytic and its proof does not depend on these runs.
