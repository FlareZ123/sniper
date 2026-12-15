# Finite dyadic-center improvement: f(16) >= 89

**Status:** New author-level finite computational result; independent mathematical review pending. This is a quantitative companion to survey Problem 34, not a new solution of the original compact-center question.

## Exact statement

For a finite nonempty real set K, let C(K)={t>=0 : for every x in K, x-t or x+t belongs to K}. Let f(16) be the minimum cardinality of K with C(K)={0,1,2,4,8,16}. The new result is **f(16)>=89**. This improves the previous finite bound f(16)>=85 by four points. It does not determine f(16); the existing explicit construction gives f(16)<=112.

## Reduction and exhaustive domain

Use the witness-closure and connected-component normalization in Section 5 of dyadic-center-cardinality-agent98.md. In the graph on K whose edges join points at one of the required distances 1,2,4,8,16, every connected component supports every required distance: each point has a neighbour at each required distance and that neighbour lies in the same component. Each nonempty component contains a forced block of 2M consecutive integers by iterating the endpoint-neighbour argument. The component containing a witness to the missing distance M-1 has at least 5M points by the residue-transversal argument in Section 1. Every other component has at least 2M points. Since 5M+8=88<7M=112, a candidate of size at most 88 has only one component, hence is one integer coset with consecutive gaps at most M.

Translate the witness to 0. The forced left and right blocks have length 2M and terminate at -L and begin at R, with L,R>=M. At most eight additional points bridge the M generated middle representatives to the two end blocks, so L,R<=159 and L+R<=190. Reflect to L<=R. There are exactly **6,280** integer endpoint pairs satisfying these constraints.

For each pair the unknown middle set lies in [-L+1,R-1], contains 0, excludes ±15, and has at most M+8=24 points. The bitset search branches on a smallest necessary-addition set: a missing residue class modulo M, a missing required-power neighbour, a bridge across a gap greater than M, or a new blocker for an unwanted distance already central in the partial set. Every feasible exact extension must satisfy each obligation, so branching on any member of the smallest obligation set is complete. Memoization by the selected subset is sound because future obligations depend only on that subset and the fixed endpoints.

The exact replay returns no feasible middle set in any of the 6,280 cases. Thus no K of size at most 88 exists, proving f(16)>=89.

## Reproduction and formal support

- Reproducer: ../sims/check_dyadic_centers16_89.py, using ../sims/check_dyadic_centers98.py as the search worker.
- The driver asserts the complete 6,280-case domain, checks any returned candidate against the exact center predicate, and reports total search states.
- CenterSearchSoundness98.lean is checked with Lean 4.36.0-rc2 and strict no-sorry options. It proves generic extension facts behind the required-neighbour and new-blocker branch rules, plus a generic missing-fibre representative rule. The exhaustive search itself remains a reproducible Python computation, not a Lean theorem.

## Remaining work

Obtain two independent reviews of the normalization and search completeness; independently replay all 6,280 cases with a separately implemented SAT/CSP encoding; search the next cutoff (sets of size at most 89); and improve the explicit upper bound 112. Do not count this companion as another original-problem solution.
