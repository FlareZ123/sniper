# Completed bounded cyclic four-target frontier

Run49347386365 completed all64 fixed search shards at head2890ad7f5875e22fa4cd5e4d1680ddd39b3b5333. All1,229 required cases are present exactly once:1,144 returned UNSAT and85 reached the10M node cap. There was no SAT witness, missing case, duplicate, timeout, or receipt error. The aggregate correctly reports INCOMPLETE for the stronger all-UNSAT goal; its sole failure reason is the85 UNKNOWN outcomes.

Two capped cases, IDs883 and1216, are excluded by exact A113 representation inequalities. Exactly83 target classes remain:35 in C66 at surplus6 and48 in C71 at surplus7. Their literal inputs are in `remaining35.tsv`. Every other possible order is closed by the completed prefix, this batch, or the stated analytic reductions. The full mathematical synthesis is [the frontier theorem](../four-target-frontier-agent35.md), with the original prefix proof and counts preserved in [the prefix note](../four-target-efficiency-agent35.md).

The exact cyclic four-target quadratic efficiency optimum rho4 belongs to {5041/7,726,729}. In the specified matching-quotient library with arbitrary cyclic four-target kernels, the exact k-target minimum is rho4*9^(k-4) for every k>=4. This yields a fixed-factor barrier for the standard quadratic transfer, while leaving the83 explicit target classes genuinely unresolved.

## Mathematical reduction

A strict violation can be normalized by deleting vertices to total occupancy Q+d, where d=floor(Q^2/729)+1. Every label then has at least d+1 representations: equality d would contradict A30's proved minimum-anchor ratio theorem. Normalize one zero-label edge to(0,0), swap and negate sides so the left size is at most floor((Q+d)/2), and retain every affine target orbit including nonunit differences.

A92's central ternary slice gives19 distinct balanced sums for four labels. A131's order-three compression excludes any order-three label difference, using A35's three-label ratio81. A129's three-step inequality gives r_b>=3d whenever c=3b-2a. In the covered orders, even one such middle label makes the sum of the four representation lower bounds exceed floor((Q+d)/2). The manifest contains all1,229 surviving canonical cases and all analytic exclusion categories. The aggregate and local checker independently rebuilt the coverage:253 order-three exclusions,947 middle-label exclusions, and all1,229 searched cases.

The first manifest case, C54 with targets{0,1,4,11}, was already UNSAT at d=5 in258,575 nodes and was not rerun. The workflow distributed exactly IDs1–1228 among64 shards, with a10M-node cap per case and an18-minute internal deadline. UNKNOWN outcomes remain unchanged in `aggregate.json`; mathematical exclusions are recorded separately in `analytic-exclusions35.json`.

## Exact search and receipts

The source adapts A92's exact occupied/unoccupied-mask search with degree-one propagation, cardinality, disjoint free-neighbor slots, and degree-sum bounds. Every surviving free vertex is branched at both values. A candidate edge is removed if either endpoint has a different occupied neighbor. For each of the15 nonempty label subsets, the union of possible endpoints on each side must contain at least the sum of the required edge counts; equality forces all those endpoints occupied. These are necessary matching conditions. Integer arithmetic is used throughout.

Source and manifest SHA-256 pins are fixed in `four_ratio_common35.py` and checked before any case. `aggregate.json` is the unmodified complete CI aggregate. `artifacts35.json` records the downloaded artifact identities and ZIP digests. `frontier35.json` is the coherent mathematical receipt, and `check_frontier35.py` checks complete task coverage, exact reported outcomes, both analytic certificates, and the final two-order frontier. Add `--rebuild-coverage` to regenerate the complete affine census as well; this does not replay the occupancy searches.

The computation workflow has read-only repository permissions. No new batch or completed-case rerun was used to obtain this frontier. The sharper universal bound729 remains open only on the explicit83-case list. Equality729 itself is not classified; for example the separate parameter pair(Q,delta)=(54,4) also has that ratio.
