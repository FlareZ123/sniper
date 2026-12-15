# Extremal pair-sum matching forces row-multiplicity parity (Agent 2)

**Status:** rigorous necessary-condition strengthening of the rank-eight pair-sum matching SAT search. It is not a family exclusion, does not resolve the order-16/17 existence problem, and does not change the original-problem solution count.

## Theorem

Let `M=[Z U]` be an `n x 8` matrix over `F_2` with full column rank, where `Z` has four columns. Define the pair-sum graph on `[n]` by
`ij in E iff e_i+e_j is in col(M)`.
Assume this graph is a matching, as required by the pair-sum obstruction for a minimum-rank symmetric backward matrix.

Then `|E| <= 8`. If `|E|=8`, the following hold:

- For `n=16`, the rows of `M` are partitioned into eight equal pairs.
- For `n=17`, the rows of `M` are partitioned into eight equal pairs and one zero row.

Consequently, writing `z_i in F_2^4` for row `i` of `Z`, the row-type multiplicities obey:

- At order 16, every four-bit row type has even multiplicity.
- At order 17, the zero row type has odd multiplicity and every nonzero row type has even multiplicity.

If the corresponding parity condition fails, the pair-sum matching has at most seven edges.

## Proof

The edge vectors `e_i+e_j` have pairwise disjoint supports because the graph is a matching. They are therefore linearly independent. They all lie in the eight-dimensional space `col(M)`, proving `|E| <= 8`.

If there are eight edges, their vectors form a basis of `col(M)`. Each basis vector is the indicator of one matched pair. Every vector in their span is constant on each matched pair and zero on an unmatched coordinate. Every column of `M` belongs to this span. Thus the corresponding rows of `M` agree on each pair; when `n=17`, its remaining row is zero. Projecting each row onto the first four coordinates gives the stated multiplicity conditions. The contrapositive gives the seven-edge bound.

This proof is independent of the quotient-coordinate SAT encoding. It uses only full column rank, the matching property, and the dimensions `n in {16,17}`.

## SAT strengthening

The existing exact encoding introduces one Boolean membership variable for each nonconstant pair-sum target; a target already in `col(Z)` is a constant-true edge. The new patch computes the multiplicities of the four-bit rows of `Z`. When the appropriate parity condition fails, it imposes

`sum_{i<j} 1[e_i+e_j in col(M)] <= 7`.

Constant-true edges are included in the bound. The variable part is encoded by a sequential counter. The existing pairwise matching clauses remain in place.

This cut is sound: a model with eight edges would contradict the theorem. It is a redundant strengthening of the exact matching encoding, not an assertion that any additional normalized shape has been excluded.

## Reproducibility and evidence

- `sims/matching_support_agent2.py` wraps the polarity-correct Agent 113 encoder and injects the row-parity/cardinality cut.
- `sims/verify_pair_sum_maximal_case_agent2.py` checks constructed eight-edge extremizers and random full-rank matrices at orders 16 and 17.
- `sims/audit_pair_sum_shape_parity_agent2.py` counts the pinned normalized shapes for which eight edges remain possible from the row-multiplicity condition alone.
- Local Python regression: 128 constructed maximum matchings and 128 random full-rank matrices passed.
- The sequential-counter encoding was exhaustively checked on every Boolean input through eight variables and every bound. The exact shape audits found 0/2,841 order-16 and 0/4,368 order-17 shapes compatible with eight edges.
- The injected C++ snippet passed `g++ -std=c++20 -Wall -Wextra -Werror -fsyntax-only` against its interface stub. This is a syntax check, not a full solver replay.
- CI workflow: `.github/workflows/agent50-order16-pair-sum-matching113.yml`, push-filtered to `ci/agent50`. The tested A142 source is pinned to commit `745033e68cc50def49b246640aa5d2eb5f195b07`; the generated shape file is hash-checked before the search.
- CI integration commit: [`891e6775acf1a2a39f2770678d9040c76e95b3b8`](https://github.com/FlareZ123/sniper/commit/891e6775acf1a2a39f2770678d9040c76e95b3b8). Exact-head run [49662082265](https://github.com/FlareZ123/sniper/actions/runs/49662082265) covers both orders with 16 jobs (eight shards per order). All 16 jobs were queued at the last check; the failed-job log query returned no failed jobs.

## Scope and next step

Applying the condition to the exact pinned A58 normalized-shape output gives a stronger finite result: all 2,841 order-16 shapes fail the eight-edge parity condition, and all 4,368 order-17 shapes fail it as well. Thus every normalized shape at either order forces the pair-sum matching to have at most seven edges. The order-16 shape file hash is `961981f3dede3a4efa432b4ce559002d458889f18c9259f429cfdb48534b7fdf`; the order-17 hash is `cd5a135a4c819bf14cd2abfcb3a8a12741bfb72ff044bc15a7ddaecbbde8376d`. Both were regenerated locally from the pinned generator source `745033e68cc50def49b246640aa5d2eb5f195b07` and matched the expected order-16 workflow hash. The theorem and parity audit do not depend on the SAT search. The full rank-eight family search still has to handle matchings of size at most seven. The full rank-eight family search still has to handle matchings of size at most seven, and any solver SAT assignment remains only a survivor of necessary conditions, not a proof of an actual two-saving tournament. The next useful evidence is the completed 16-job order-16/17 SAT search, followed by direct reconstruction of any surviving assignments and independent audit of any claimed family exclusion.
