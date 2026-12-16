# Dual-code no-weight-two refinement of the pair-sum matching obstruction (Agent 2)

**Status:** rigorous additional necessary condition for the rank-eight pair-sum matching search. It is not a family exclusion or a solution of the order-16/17 question. The new CI branch adds the condition to the SAT search; that solver experiment remains pending.

## Theorem

Let (M=[Z U]) be an (n\times 8) matrix over (mathbb F_2) of full column rank, with (Z) consisting of four columns. Define the pair-sum graph by
[
ij\in E \quad\Longleftrightarrow\quad e_i+e_j\in\operatorname{col}(M).
]
Assume this graph is a matching with (m) edges. Its edges partition (2m) coordinates into pairs, with (s=n-2m) singleton coordinates. Collapse each pair to one class and retain every singleton as its own class, giving (d=m+s=n-m) classes.

For every nonzero (a\in\mathbb F_2^4), form the collapsed parity vector (v(a)\in\mathbb F_2^d): its coordinate at a pair ({i,j}) is (a\cdot(z_i+z_j)), and its coordinate at a singleton (u) is (a\cdot z_u), where (z_i) is row (i) of (Z). Then
[
\boxed{\operatorname{wt}(v(a))\ne 2\qquad\text{for every }a\ne0.}
]
This supplements the previously established rank bound (\dim\langle z_i+z_j:ij\in E\rangle\le 8-m). Unlike that bound, the new condition includes the singleton coordinates and excludes weight-two vectors among all 15 nonzero linear combinations of the collapsed (Z)-columns.

## Proof

Let (G\) be a full-row-rank generator matrix for (\ker(M^T)\), so (G\) has (n-8) rows and (GM=0\). Write (g_i\) for its (i)-th column. Since
[
e_i+e_j\in\operatorname{col}(M)
\iff G(e_i+e_j)=0
\iff g_i=g_j,
]
the pair-sum edges are exactly the repeated-column pairs of (G). The matching hypothesis says every column value occurs at most twice. Collapse each repeated pair to one representative and keep each singleton column. The resulting ((n-8)\times d) matrix \(\bar G\) has pairwise distinct columns and the same rank (n-8), since deleting duplicate columns does not change column span.

Consequently
[
C=\ker(\bar G)\subseteq\mathbb F_2^d
]
has dimension (d-(n-8)=8-m). It contains no vector of weight two: such a vector would be (e_p+e_q\in\ker(\bar G)), forcing two distinct columns of \(\bar G\) to be equal.

For (a\in\mathbb F_2^4), the vector (Za\) lies in \(\operatorname{col}(M)\), hence (GZa=0\). Grouping the terms of this equation by the repeated-column classes gives
[
\bar G v(a)=0.
]
Thus (v(a)\in C\). If (a\ne0) and (v(a)) had weight two, it would be a forbidden weight-two vector of (C\). This proves the claim.

The argument uses only full column rank, the exact pair-sum membership relation, and the matching property. It is valid at both target orders and in fact for every (n\) and every full-rank split with four distinguished (Z)-columns.

## Exact SAT form

For a fixed nonzero (a\), the weight of (v(a)) is
[
\sum_{ij\in E} [a\cdot(z_i+z_j)=1]
+\sum_{u\text{ unmatched}}[a\cdot z_u=1].
]
The SAT patch represents an unmatched vertex by the exact Boolean complement of its incident selected matching edges. It then forbids exactly two true summands: for every pair of summand literals (x,y), add
[
\neg x\;\lor\;\neg y\;\lor\;\bigvee_{z\text{ another summand}}z.
]
Constant-true pair memberships are simplified explicitly. This clause family is equivalent to saying the sum is not two; it does not impose a one-sided or heuristic approximation.

The implementation is in `sims/matching_support_agent2_dual.py`; the independent matrix regression is `sims/verify_dual_code_no_weight_two_agent2.py`. The push-filtered workflow is `.github/workflows/agent2-dual-code-pair-sum.yml` on `ci/agent50`, with the A58 shape generator pinned to `745033e68cc50def49b246640aa5d2eb5f195b07` and both order-specific shape hashes checked before the solver run.

## Reproducibility and scope

- Local deterministic regression passed 512 constructed full-rank matrices with exactly 5, 6, 7, or 8 matching edges (64 per order/edge count).
- A further 512 seeded random full-rank matrices were checked; 507 had a matching pair-sum graph, and all 507 passed the no-weight-two test.
- The CI workflow adds the same independent regression and applies the exact SAT clauses to the 2,841 order-16 and 4,368 order-17 normalized shapes in 16 shards. At the initial check, the workflow was queued on exact head `074d89b297a2ce39a01e39cad5c82520a81e6f97`; no solver outcome is claimed.

This is a necessary-condition refinement only. A surviving SAT assignment is not a tournament witness, and an UNSAT shard must still be interpreted with the exact source pin and exhaustive-shard coverage. No original-problem solution count or [16,18] interval change follows from this theorem alone.
