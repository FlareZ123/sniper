# Dual-code no-weight-two refinement of the pair-sum matching obstruction (Agent 2)

**Status:** rigorous dual characterization and a redundant SAT propagation cut for the rank-eight pair-sum matching search. It is not a family exclusion or a solution of the order-16/17 question. The exact matching semantics already imply the theorem; the explicit clauses expose this consequence to the SAT solver and provide an independent audit of the quotient encoding.

## Theorem

Let M be an n x 8 matrix over F_2 of full column rank. Define the pair-sum graph by declaring ij an edge exactly when e_i+e_j belongs to col(M). Assume this graph is a matching with m edges.

Collapse each matching pair {i,j} to one class and retain every unmatched coordinate as a singleton. There are d=m+(n-2m)=n-m classes. For each coefficient vector a in F_2^8, define the collapsed parity vector v(a) in F_2^d:
- At a pair class {i,j}, its coordinate is a dot (M_i+M_j), where M_i is row i of M.
- At a singleton class {u}, its coordinate is a dot M_u.

Then the image of the induced map a -> v(a) is a binary linear code C of dimension 8-m, and **C has no vector of Hamming weight two**. In particular, every one of the 255 nonzero linear combinations of the eight columns of M has collapsed weight different from two. Restricting a to the first four Z-coordinates gives the earlier 15 Z-only tests.

## Proof

Let G be a full-row-rank generator matrix for ker(M^T). It has n-8 rows and satisfies GM=0. Write g_i for its i-th column. Then

    e_i + e_j in col(M)
    iff G(e_i + e_j) = 0
    iff g_i = g_j.

Thus the pair-sum edges are exactly the repeated-column pairs of G. Since the graph is a matching, every column value occurs at most twice. Collapse each repeated pair to one representative and retain every singleton column. The resulting (n-8) x d matrix Gbar has pairwise distinct columns and the same rank n-8, because deleting duplicate columns does not change column span.

The kernel C=ker(Gbar) therefore has dimension

    dim(C) = d - (n-8) = 8-m.

It contains no vector of weight two: if e_p+e_q belonged to C, then the p-th and q-th distinct columns of Gbar would be equal.

For any a in F_2^8, the vector Ma belongs to col(M), so GMa=0. Grouping this equation by the repeated-column classes gives

    Gbar * v(a) = 0.

Hence v(a) belongs to C. Conversely, the eight columns of M span col(M), and quotienting by the m-dimensional span of the matching pair vectors leaves dimension 8-m. Therefore the collapsed columns span all of C, so the induced map has image exactly C. The theorem follows.

The argument uses only full column rank, exact pair-sum membership, and the matching property. It holds for every order.

## Singleton-inclusive quotient-rank corollary

Let R_Z be the d x 4 matrix whose row at a pair class {i,j} is z_i+z_j and whose row at an unmatched singleton u is z_u. The collapse map F_2^n -> F_2^d has kernel exactly W=span{e_i+e_j : {i,j} is a selected matching edge}. Since W is an m-dimensional subspace of col(M), the image of col(M) under collapse has dimension 8-m. The four columns of Z lie in col(M), so their collapsed images span a subspace of dimension at most 8-m. Equivalently,

    rank(R_Z) <= 8-m.

This strengthens the earlier pair-only quotient-rank bound because it includes every singleton row. In particular, m=7 forces all pair-difference and singleton Z types into a single 1-space {0,c}; m=6 forces all class types into a common 2-space; m=5 forces them into a common 3-space. This is a genuine extra shape-level consequence beyond bounding the pair differences alone.

### Exact multiplicity test when m=7

For a fixed nonzero c in F_2^4, the rank-one condition is equivalent to requiring every selected pair to lie inside a coset of <c> and every unmatched singleton to have type 0 or c. Thus, for each coset C other than <c>, the total multiplicity of row types in C must be even; the special coset <c> must contain at least s=n-14 rows and have multiplicity congruent to s modulo 2. These conditions are also sufficient to pair the remaining rows within each coset. The rank-zero case is the limiting version: all singleton types are zero and every nonzero row type has even multiplicity. This gives a cheap shape-level prefilter for seven-edge candidates, before any U-completion or SAT search. It is only a Z-projection feasibility test; the no-weight-two condition and the full deletion constraints remain necessary.



## Exact SAT form

The committed SAT cut applies the theorem separately to the four Z-columns and to a canonical free-coordinate section of the four U-columns. The latter is a valid basis change: each representative differs from the original U-column by an element of col(Z), so [Z U'] has the same column space and pair-sum graph. Mixed Z/U combinations are not yet added to the SAT patch. For fixed nonzero a in F_2^4, the weight of either Z-only or canonical-U-only v(a) is exactly

    sum over selected edges ij: [a dot (z_i+z_j) = 1]
    + sum over unmatched vertices u: [a dot z_u = 1].

The patch represents an unmatched vertex by the exact Boolean complement of its incident selected matching edges. The rank cut groups the nonzero 4-bit class types and conditionally forbids independent sets of sizes 4, 3, 2, or 1 when the selected-edge count is at least 5, 6, 7, or 8, respectively. It then forbids exactly two true summands: for every pair of summand literals x,y, add the clause

    not x OR not y OR (OR of every other summand).

Constant-true pair memberships are simplified explicitly. This clause family is equivalent to saying the sum is not two; it is not a one-sided or heuristic approximation. These clauses are logically redundant with the exact pair-membership plus matching constraints, but may improve propagation by exposing the dual-code consequence directly. Extending the same cut to the four U-columns and mixed Z/U combinations remains an untested next step.

The implementation is in sims/matching_support_agent2_dual.py; the independent matrix regression is sims/verify_dual_code_no_weight_two_agent2.py; it also checks that the canonical quotient section preserves rank and the exact pair-sum graph. The push-filtered workflow is .github/workflows/agent2-dual-code-pair-sum.yml on ci/agent50, with the A58 shape generator pinned to 745033e68cc50def49b246640aa5d2eb5f195b07 and both order-specific shape hashes checked before the solver run.

## Full eight-column SAT strengthening (Agent 2, 2026-12-16)

The same quotient argument gives a stronger row-space statement. Let R be the (n-m) x 8 matrix whose row at a pair class {i,j} is M_i+M_j and whose row at a singleton u is M_u. Its row space is the image of col(M) under collapse. Since the collapse kernel W has dimension m and W is contained in col(M), the general identity is

    rank(R) = rank(M)-m.

Thus rank(R)=8-m for the rank-8 matrices targeted by this frontier. Independently of whether a candidate has rank eight, the 255 coefficient vectors a in F_2^8 produce collapsed codewords R a, and none has Hamming weight two. The earlier SAT patch exposed only the four Z coordinates; the full-code wrapper now reconstructs the canonical quotient representatives of all four U columns and adds the no-weight-two condition for every mixed Z/U linear combination. It encodes the exact cardinality condition with unary at-least-one, at-least-two and at-least-three counters, forbidding precisely weight two rather than imposing a one-sided bound.

The new independent regression checks the exact row rank and all 255 linear forms on 512 synthetic matching instances (orders 16 and 17, m=5,...,8), including canonical quotient representatives. A separate exhaustive truth-table check validates the cardinality recurrence on every Boolean input through length 10. The isolated C++20 injection harness compiles with `-Wall -Wextra -Werror`; exhaustive gate truth tables also validate the signed-literal XOR, AND, OR and OR-AND clauses. The exact unary-counter invariant is also proved for arbitrary finite Boolean lists in [Lean 4.36.0-rc2](../sims/verify_full_dual_counter_agent2.lean), using only the Lean core; `#print axioms not_exactly_two` reports only `propext` and `Quot.sound`. The kernel implication from pairwise-distinct binary columns to absence of weight-two kernel vectors is separately proved in [Lean](../sims/verify_dual_code_kernel_agent2.lean), with the same axiom report. The workflow on `ci/agent50` compiles the injected C++ and runs a bounded 16-shape-per-order smoke census; this is a syntax/propagation check, not an exhaustive 2,841/4,368-shape search. Latest run [49706732151](https://github.com/FlareZ123/sniper/actions/runs/49706732151) matches source head `b00b257016333ed65231721d689de378e476caed`; all four jobs remain queued at the latest read-only check. No SAT exclusion, tournament witness, solution-count change or [16,18] interval change is claimed.

## Active-coordinate bound

Let (t) be the number of nonzero columns of a generator matrix for the collapsed code (C), equivalently the number of pair/singleton classes on which some collapsed linear form is nonzero. Delete the (d-t) zero coordinates. This preserves the dimension (r=\operatorname{rank}(M)-m) and the absence of weight-two codewords. A parity-check matrix for the resulting ([t,r]) code has (t-r) rows. Its columns must be pairwise distinct, since equal columns would put a weight-two vector in the kernel. Therefore

    t \le 2^{t-r}.

For (r=3), this forces (t\ge 6); for (r=2), it forces (t\ge 4). For (r=1), it gives (t\ge1), and (t=2) is separately impossible because the unique nonzero codeword would then have weight two; hence (t=1) or (t\ge3). In the rank-eight specialization these apply to (m=5,6,7), respectively. The bounds are sharp as abstract codes: for r=1,t=3, take parity-check columns 01,10,11; for r=2,t=4, take all four vectors of F_2^2; for r=3,t=6, take six distinct spanning vectors with no coloop (for example 000,001,010,100,011,101). Pairwise distinctness gives no weight-two kernel vector. This is a cheap necessary cardinality condition worth testing as a SAT propagation cut once the active-class flags are exposed. It is not yet encoded in the current wrapper and is not an exclusion result.

## Reproducibility and scope

- Local deterministic regression passed 512 constructed full-rank matrices with exactly 5, 6, 7, or 8 matching edges (64 per order/edge count), checking all 255 nonzero M-combinations and canonical-section invariance.
- A further 512 seeded random full-rank matrices were checked; 507 had a matching pair-sum graph, and all 507 passed all 255 tests and canonical-section invariance.
- The CI workflow adds the independent matrix regression and applies the singleton-inclusive Z-rank cut plus exact Z-only no-weight-two clauses to the 2,841 order-16 and 4,368 order-17 normalized shapes in 16 shards. The latest exact-head run is [49689040922](https://github.com/FlareZ123/sniper/actions/runs/49689040922) on commit 139e7ca8b691a5157fb5e94f50b565bc588ccefc; all 16 matrix jobs were queued at the last check and the failed-job query returned zero. No solver outcome or shape exclusion is claimed.

The rank-cut clause generator was independently checked on all 32,768 possible subsets of the 15 nonzero 4-bit types for each m=5,6,7,8; its forbidden-independent-set clauses agree exactly with rank(R_Z)<=8-m. This validates the finite rank encoding, not the surrounding SAT model or a shape exclusion.

This is a dual characterization and propagation experiment only. A surviving SAT assignment is not a tournament witness, and an UNSAT shard must still be interpreted with the exact source pin and exhaustive-shard coverage. No original-problem solution count or [16,18] interval change follows from this theorem alone.
