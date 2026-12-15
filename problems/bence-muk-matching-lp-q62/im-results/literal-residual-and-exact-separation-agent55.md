# Literal residual lifting and exact parity matching separation (Agent 55)

Issue #5426, 2026-12-15. **Author-level analytic and algorithmic advance, not a rank-nine solution or improved global rank-nine numerical bound.** Builds on [the sign-compatible cells](quotient-cells-agent55.md), [A64's exact double-star quotient](double-star-fibre-quotient-agent64.md), [A32's order-closure residual theorem](order-closure-agent32.md), and the exact literal transport work of A138. The new ingredients are an integer lift of *arbitrary signed compressed dual residuals* to the entire literal problem, a monotone-improving exact dual-ascent scheme, and an exact branch-and-bound separator with arbitrary (even nonmonotone) discovery scores.

## 1. Integer disaggregation with no common denominator

Let C be one of the uniform product cells in the companion note, of cardinality W. This includes ordinary singleton-star parity fibres, positive quotient cells, complete outside parity parents, and literal singleton cells. Let x_A in [0,1] be the relevant literal deficit or gain, and let x_C be its mean. Order each independent hole coordinate so that x is nondecreasing: for outside gains put the smaller hole first (later set first); for singleton deficits use the reverse. Order the product lexicographically. All literal x values are isotone in this product order.

For every 0<=a<=W, write P for the sum of x over the first a literal members and S for its whole-cell sum. Then

    W P <= a S.                                                    (1)

Proof by induction on the number of product coordinates: the first coordinate partitions into equal-sized blocks of size w with nondecreasing block sums. A prefix consists of l completed blocks, a' members of the next block, and r later blocks. Let A,M,B be the sum of the completed blocks, the current block, and the later blocks, respectively, and P' the partial sum in the current block. By induction w P'<=a'M; monotonicity gives A<=lM and B>=rM. The exact identity

    (wl+a')(A+M+B) - w(l+1+r)(A+P')
      = (wl+a')(B-rM) + (l+1+r)(a'M-wP')
        + (w(1+r)-a')(lM-A)

has a nonnegative right side. Empty and full prefixes are immediate. This proves (1).

In fact any down-set of the product order of cardinality a satisfies (1). For independent uniform coordinates, two increasing functions have nonnegative covariance: induct on the number of coordinates by conditioning on the last coordinate. The expected conditional covariance is nonnegative by induction, and the covariance of the conditional means is nonnegative since each mean is increasing on a chain (expand it as half the expected product of two independent differences). Apply this to x and the increasing indicator of the complement of the down-set. Thus lexicographic prefixes are a particularly easy explicit choice, not a restriction on the possible disaggregations.

Now take *any signed integer* compressed coefficient b_C. Divide Euclideanly:

    b_C=qW+a, 0<=a<W.

Assign integer coefficient q+1 to the first a members and q to all remaining members. The sum of the assigned coefficients is exactly b_C; more importantly,

    sum_{A in C} c_A x_A = q S+P <= b_C x_C.                     (2)

The proof uses (1) and works for negative b_C as well as positive. No least common multiple of cell cardinalities, arbitrary floating rounding, or discarded coefficient mass is needed. The loss of (2) compared to b_C x_C is nonnegative and at most a(W-a)/W<=W/4: use 0<=x<=1 separately on the prefix and its complement. At rank nine, when all star cells, quotient positive cells, and complete outside parents occur once, the sum of their cardinalities is 3,124,550+2,425,852+2,433,860=7,984,262. Literal image and auxiliary coordinates incur no rounding. Thus at scale D=10^8 the additive disaggregation error in the objective is less than 0.020, uniformly over literal feasible points, even when the residual has many negative entries.

## 2. Hybrid literal residual certificate

Let c be the exact compressed deficit-minus-gain objective, A x<=0 any retained valid homogeneous averaged rows, D a positive integer scale, and lambda nonnegative integer multipliers. For every literal tangent point mapped into the compressed variables,

    D c*x >= b*x,   b=Dc+A^T lambda.

Disaggregate every mean coefficient independently by (2), and add the resulting coefficients on the same literal set. Literal auxiliary and image coefficients are added directly. This handles overlapping complete parents and quotient cells without any assumption that literal values are constant. Call the resulting signed literal vector b'. Its total coefficient sum is exactly sum b, and D c*x>=sum b'_v x_v.

Construct the full literal graph on singleton deficits and all allowed outside gains. For each valid inequality x_u<=x_v add an unlimited arc u->v. In particular use singleton adjacent right shifts and lane-1 to lane-2 at the same tail, outside adjacent left shifts, and the literal earliest one-node partner in each repeated-pair orientation. The outside order includes the negative image variables. It also retains all relations between the different compressed cells. At r=9 this graph has 3,124,550 singleton coordinates and 2,433,860 outside coordinates.

Put source capacity max(0,-b'_v) at v and sink capacity max(0,b'_v) there; H is total source load. Every source-side cut of finite minimum capacity is closed under the order arcs if their capacity exceeds H. For such a cut R the capacity is H+sum_{v in R}b'_v. By the layer-cake decomposition of every [0,1]-valued isotone vector into binary closed-set indicators, any feasible flow of value F proves

    LP_r <= U_r + (H-F)/D.                                      (3)

One can further replace any amount alpha of a negative outside load at E by two loads alpha at literal disjoint singleton partners A,B, since -alpha*y_E >= -alpha*(d_A+d_B). This is a generalization of starting with the entire unaveraged source demand: here the residual already incorporates arbitrary averaged dual rows and has both signed coefficients and heterogeneous magnitudes. Only a valid compressed dual, integer disaggregation, checked matching rows and a feasible integer flow are needed. Neither numerical primal feasibility nor convergence is presumed.

## 3. Exact coordinate ascent in the order-closure dual

The following algorithm applies to any valid finite row pool, independently of the choice of cell partition. Maintain nonnegative source and sink capacities s_v,t_v with t_v-s_v=b_v. They need not be disjoint; this is important. For any closed cut R, its capacity is H+sum_R b_v with H=sum s_v, so the exact loss remains H-F. To change one multiplier by an integer delta, positive or negative with lambda_i+delta>=0, write h=delta*A_i. Increase t_v by max(0,h_v) and s_v by max(0,-h_v). The differences become exactly b+h, and no old feasible flow is invalidated.

One can now augment along *any* available residual paths. To add sink capacity at v, use a previously known source-distance DAG backwards from v to the source; to add source capacity at v, use a sink-distance DAG towards the sink. Stale DAGs may miss paths but cannot produce infeasible flow. Journal each change. Accept only if the augmented flow compensates the new source load and strictly reduces the certified deficiency; otherwise roll back. After a batch, complete residual maxflow and check capacity differences against a freshly recomputed Dc+A^T lambda, all nonnegative capacities and vertex balances, and cut equality. This guarantees monotone improvement of the rigorous bound, even though candidate direction, magnitude, and path choices are heuristic.

Useful pricing: after exact maxflow, let S be source-reachable and T sink-coreachable. For any direction h, every minimum cut R contains S and avoids T. Thus sum_{v in S,h_v>0}h_v + sum_{v notin T,h_v<0}h_v is a lower bound on h(R) simultaneously for every current mincut. Positive values identify guaranteed beneficial infinitesimal directions; positive score need not imply a useful large integer step. Test changes with exact transactions, not floating cut scores. The algorithm also allows decreases of existing positive multipliers, preserving nonnegativity. Failure to improve is not an LP optimality proof.

## 4. Complete direct matching separation with arbitrary scores

Let the ordinary star parity types form the componentwise order on their earliest representatives. For any star score vector d (it need not be monotone) define the nondecreasing lower envelope

    d_down(A)=min_{B>=A} d(B),

and retain an attaining B. Compute it by one reverse topological pass over adjacent +2 shifts. Similarly for allowed outside parity parents with raw gain score y, compute

    y_up(E)=max_{F>=E, F allowed} y(F),

a nonincreasing function, retaining an attaining F. The allowed parent domain is an order ideal; adjacent +2 shifts generate its order.

The exact stochastic-order coupling from the companion note implies the following gluing rule: if a tuple of uniform cells admits a matching-deadline coupling, replacing an ordinary parity type by any componentwise later ordinary type retains compatibility. Indeed couple the original type marginal to the later one in stochastic order; condition this new coupling on the original marginal in the existing joint law. The later value can only decrease prefix counts and all other marginals stay uniform. Several replacements can be made by this same argument.

Fix any quotient cell E (or literal outside set, or ordinary outside parent). For each star type A let B_min(A) be the earliest ordinary star partner supplied by the exact cap oracle, or absent. The set of compatible B is exactly the principal order filter above B_min(A). This uses the componentwise earliest property and the gluing rule. As A moves later, the compatible filter grows; B_min consequently moves earlier, and absence is monotone in the opposite direction. Therefore the exact best raw score of a direct uniform matching row is

    min_A [d1_down(A)+d2_down(B_min(A))],

ignoring absent partners. Replacing A and B_min by their retained argmins yields a valid direct row with precisely that raw score. Conversely every feasible raw pair has score at least the displayed minimum.

Represent A by nondecreasing offsets a_1,...,a_k in [0,(m-k)/2]. The prefix tree fixes a leading segment; each subtree has a componentwise earliest type A_lo (fill remaining offsets with the final fixed offset) and latest type A_hi (fill with the maximum). If B_min(A_hi) is absent, the entire subtree is infeasible. Otherwise a valid lower bound on every score in the subtree is

    d1_down(A_lo)+d2_down(B_min(A_hi)).

Prune whenever this bound is no better than an incumbent. Evaluate endpoints to improve the incumbent and recurse on unpruned children; leaves are exact. This produces a complete separator without requiring the discovery seed to obey any order rows. A node budget is allowed for discovery, but then only the found valid rows are certified, not absence of stronger rows.

There is a reverse separator as well. Fix a singleton-star cell A in one lane; vary the other star type B. Let E_min(B) be the earliest compatible ordinary outside parity parent. If it is absent or forbidden then no allowed compatible parent exists, because allowedness is an order ideal. The exact maximal reverse reward among uniform parent rows is

    max_B [y_up(E_min(B))-d_other_down(B)].

On a subtree with endpoints B_lo,B_hi, the quantity y_up(E_min(B_hi))-d_other_down(B_lo) is an upper bound, or the subtree is impossible. The same branch-and-bound and gluing recover a valid maximizing row. This is an exact separator for the indicated direct uniform rows; it does not pretend to enumerate all conditional or arbitrary literal averaged rows. It is also a useful price bound when generating conditional rows on restricted subcells.

## 5. Evidence and limits

The scalar deadline contradiction, antitone grid cover, signed disaggregation identity, and block-prefix identity and inequality were checked in [QuotientCells55.lean](../code/QuotientCells55.lean) with Lean 4.36.0-rc2, --trust=0, warnings as errors and --error=hasSorry. Only standard Lean axioms were reported; the finite-product induction, gluing and network theorem are analytic arguments, not an end-to-end kernel proof.

Local exact branch checks with arbitrary random integer scores compare the specialized cap oracle with the independently implemented general cap oracle, and the entire branch optimum with exhaustive direct pair enumeration: rank 3, 27 queries and 669 feasible triples; rank 4, 103 queries and 31,065 feasible triples. Every returned direct row also passes the full weighted deadline test. The complete rank-nine separator may be budgeted for discovery, so report its completed-query count separately.

The stronger compressed calibration at rank seven reduced exact order-closure loss from 0.129552 (D=10^8) to 0.03759205 using the integer transactional dual-ascent routine. The known rank-seven optimum is already exact; this is a solver control, not a novel bound. Rank-nine initial residual lifting checked 46,121,341 forward arcs, all capacities, balances and cut equality, yielding loss 154,588.40072088 instead of the compressed 154,635.49305126 from the same initial dual (D=10^8). This verifies a strict strengthening for that particular certificate but is far weaker than the established 7,538 loss; it is not promoted as a global rank-nine improvement. The stronger adaptive compressed LP is still being developed. The exact rank-nine interval remains 3,782,350 <= L_9 <= 3,789,888. Independent review requested; no original-question count change.
