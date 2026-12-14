# Bounded cyclic four-target efficiency calculation

This package tests the remaining high-order cases that could violate Q²/delta≥729 for four target differences in a cyclic group. It covers the canonical target orbits at orders54–66 and70–71 which survive the stated analytic reductions. It does not assert that a queued or partial computation proves the inequality.

## Mathematical reduction

A strict violation can be normalized by deleting vertices to total occupancy Q+d, where d=floor(Q²/729)+1. Every label then has at least d+1 representations: equality d would contradict A30's proved minimum-anchor ratio theorem. Normalize one zero-label edge to(0,0), swap and negate sides so the left size is at most floor((Q+d)/2), and retain every affine target orbit including nonunit differences.

A92's central ternary slice gives19 distinct balanced sums for four labels. A131's order-three compression excludes any order-three label difference, using A35's three-label ratio81. A129's three-step inequality gives r_b≥3d whenever c=3b−2a. In the orders covered here, even one such middle label makes the sum of the four representation lower bounds exceed floor((Q+d)/2), so it is excluded before occupancy search. The manifest contains all1,229 remaining canonical cases and all analytic exclusion categories. The shared aggregate reconstructs this coverage independently.

The first manifest case, C54 with targets{0,1,4,11}, is already completely UNSAT at d=5 in258,575 nodes; its exact output is preserved and that case is not rerun. The workflow distributes precisely IDs1–1228 among64 fixed shards, each with a10M-node cap per case and an18-minute internal deadline. UNKNOWN, TIMEOUT, missing, duplicate and SAT results remain distinct from exclusion. The aggregate succeeds only if every required case is present exactly once and UNSAT. Original outputs are retained as artifacts for subsequent mathematical synthesis.

## Exact search

The source adapts A92's exact occupied/unoccupied-mask search with degree-one propagation, cardinality, disjoint free-neighbor slots, and degree-sum bounds. Every surviving free vertex is branched at both values. The added candidate-edge rule removes an edge if either endpoint already has a different occupied neighbor. For each of the15 nonempty subsets of labels, the union of possible endpoints on each side must contain at least the sum of those labels' required edge counts; equality forces all those endpoints occupied. These are necessary matching conditions. Integer arithmetic is used throughout.

Source and manifest SHA-256 pins are fixed in `four_ratio_common35.py` and checked before any case. The computation workflow has read-only repository permissions. This is a bounded investigation: a full unrestricted cyclic theorem additionally needs the lower-order ranges and a successful complete high-order aggregate. A future ratio lower bound alone would not settle equality rigidity, since(Q,delta)=(54,4) also gives729.
