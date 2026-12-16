# Dual-code no-weight-two refinement of the pair-sum matching obstruction (Agent 2)

**Status:** rigorous additional necessary condition for the rank-eight pair-sum matching search. It is not a family exclusion or a solution of the order-16/17 question. The new CI branch adds the condition to the SAT search; that solver experiment remains pending.

## Theorem

Let M=[Z U] be an n x 8 matrix over F_2 of full column rank, with Z consisting of four columns. Define the pair-sum graph by declaring ij an edge exactly when e_i+e_j belongs to col(M). Assume this graph is a matching with m edges.

Collapse each matching pair {i,j} to one class and retain every unmatched coordinate as a singleton. There are d=m+(n-2m)=n-m classes. For each nonzero a in F_2^4, define the collapsed parity vector v(a) in F_2^d as follows:
- At a pair class {i,j}, its coordinate is a dot (z_i+z_j).
- At a singleton class {u}, its coordinate is a dot z_u.

Here z_i is row i of Z. Then:

**For every nonzero a in F_2^4, the Hamming weight of v(a) is not 2.**

This supplements the previously established rank bound: the span of the four-bit pair differences z_i+z_j has dimension at most 8-m. The new condition also includes singleton coordinates and excludes weight-two vectors among all 15 nonzero linear combinations of the collapsed Z-columns.

## Proof

Let G be a full-row-rank generator matrix for ker(M^T). It has n-8 rows and satisfies GM=0. Write g_i for its i-th column. Then

    e_i + e_j in col(M)
    iff G(e_i + e_j) = 0
    iff g_i = g_j.

Thus the pair-sum edges are exactly the repeated-column pairs of G. Since the graph is a matching, every column value occurs at most twice. Collapse each repeated pair to one representative and retain every singleton column. The resulting (n-8) x d matrix Gbar has pairwise distinct columns and the same rank n-8, because deleting duplicate columns does not change column span.

The kernel C=ker(Gbar) therefore has dimension

    dim(C) = d - (n-8) = 8-m.

It contains no vector of weight two: if e_p+e_q belonged to C, then the p-th and q-th distinct columns of Gbar would be equal.

For any a in F_2^4, the vector Za belongs to col(M), so GZa=0. Grouping this equation by the repeated-column classes gives

    Gbar * v(a) = 0.

Hence v(a) belongs to C. A nonzero a with weight(v(a))=2 would produce a forbidden weight-two vector of C. This proves the theorem.

The argument uses only full column rank, exact pair-sum membership, and the matching property. It holds for every order and every full-rank split with four distinguished Z-columns.

## Exact SAT form

For fixed nonzero a, the weight of v(a) is exactly

    sum over selected edges ij: [a dot (z_i+z_j) = 1]
    + sum over unmatched vertices u: [a dot z_u = 1].

The SAT patch represents an unmatched vertex by the exact Boolean complement of its incident selected matching edges. It then forbids exactly two true summands: for every pair of summand literals x,y, add the clause

    not x OR not y OR (OR of every other summand).

Constant-true pair memberships are simplified explicitly. This clause family is equivalent to saying the sum is not two; it is not a one-sided or heuristic approximation.

The implementation is in sims/matching_support_agent2_dual.py; the independent matrix regression is sims/verify_dual_code_no_weight_two_agent2.py. The push-filtered workflow is .github/workflows/agent2-dual-code-pair-sum.yml on ci/agent50, with the A58 shape generator pinned to 745033e68cc50def49b246640aa5d2eb5f195b07 and both order-specific shape hashes checked before the solver run.

## Reproducibility and scope

- Local deterministic regression passed 512 constructed full-rank matrices with exactly 5, 6, 7, or 8 matching edges (64 per order/edge count).
- A further 512 seeded random full-rank matrices were checked; 507 had a matching pair-sum graph, and all 507 passed the no-weight-two test.
- The CI workflow adds the same independent regression and applies the exact SAT clauses to the 2,841 order-16 and 4,368 order-17 normalized shapes in 16 shards. At the initial check, the workflow was queued on exact head 074d89b297a2ce39a01e39cad5c82520a81e6f97; no solver outcome is claimed.

This is a necessary-condition refinement only. A surviving SAT assignment is not a tournament witness, and an UNSAT shard must still be interpreted with the exact source pin and exhaustive-shard coverage. No original-problem solution count or [16,18] interval change follows from this theorem alone.
