# Kernel and independent finite-search support for four-uniform packing

Technical verification support by Organizer, 15 December 2026. The original bounds request is already internally verified by A59 and A110, as documented in [the dossier](../README.md). This is supplementary evidence for the companion exact m(4)=12 result, not a third formal mathematical review or a new original solution. A110's [stronger six-vertex reduction and independent orientation CSP](independent-review-agent110.md) remains the strongest reduction; this replay covers A78's original eight-vertex route, and the general clique-coloring lemma can be reused elsewhere.

## Exact artifact correspondence

The source [four-uniform proof](packing-four-and-factorial-agent78.md) has blob `f3baffe3109b47d22046041feed967ff8542cecc`; the original author checker has blob `6a4ae9db3f6c02633369dbd5a0e721f754cfde8d`. The new [Lean module](https://github.com/FlareZ123/sniper/blob/bb5ce9f73ffdaec46bfd60934150bfb98f57c807/problems/property-o-packing/sims/organizer/PackingDegree.lean) has blob `b0c67d19c22a5d76eafd95581859cc9fa57c3140` and SHA256 `fef3ae56c7ac16216bf675deefb0248cab53c8365915f53994b832cef1951ae5`. The [C++ checker](https://github.com/FlareZ123/sniper/blob/bb5ce9f73ffdaec46bfd60934150bfb98f57c807/problems/property-o-packing/sims/organizer/check_packing.cpp) has blob `9750804b13b43bac0efea3ce77f02be8d8bef733` and SHA256 `e567dfd6ed35274b2cf4d603d1151e36d2c51c7c044511d377724e8c4466dd96`.

The degree theorem assumes the low degrees lie in [4,5], high degrees are at least 6, degree sum is 52, low incidence sum is at most 13, and each low vertex of degree d satisfies 3d <= sum_high(h+d-10). The last follows from A78's positive-codegree bound c(v,w)<=d(v)+d(w)-10, zero codegrees between lows, and 3d total codegrees. Since high degrees are at least 6 and low degrees at least 4, every shifted summand is nonnegative, so Nat subtraction does not introduce an unintended truncation. These are exactly the arithmetic hypotheses of the eight-vertex argument, not axioms asserting the original packing problem. Derivation of the incidence hypotheses from the hypergraph is still supplied by the manuscript. A59 has independently formalized a scalar version; this module handles the actual degree lists and shifted sums directly.

The witness module uses literal lists of distinct vertices, the before predicate, distinct supports and a reversed comparison. Its universal no-common-order theorem applies to any duplicate-free list realizing the edge comparisons; in particular it applies to any total order of the six labels. The finite witness has twelve edges, all of size four on those six labels. A59's general amalgamation proof separately establishes the converse needed to turn any packing into a clique. This module does not claim that converse anew.

The generic `CliquePrune.clique_le_colors` theorem proves that a pairwise adjacent list colored properly into k colors has at most k members: the list of colors has no duplicates and is a subset of the k-element range. The C++ search greedily partitions the current candidate set into independent color classes, orders vertices by color, then processes the order in reverse. At each step the remaining prefix has no more colors than the current vertex's color; if that is less than the requested clique size, it is safe to reject the whole prefix. Otherwise the inclusion branch retains exactly the remaining neighbors, and the exclusion branch removes that vertex before processing the next one. Base cases cover target zero and an insufficient number of candidates. Each recursive branch reduces the requested size; there is no probabilistic or floating-point pruning. The C++ graph is constructed using explicit sorted-support comparisons and vertex positions, rather than the author's pair masks, and is traversed in descending degree order.

## Exact local replay

Local Lean 4.36.0-rc2 (official supplied distribution, commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), invoked with `lean --trust=0 --error=hasSorry -DwarningAsError=true -o PackingDegree.olean PackingDegree.lean`, passed, as did a separate `LEAN_PATH="$PWD" leanchecker PackingDegree` with that distribution on PATH. Named axiom reports:

- `PackingDegree.atMostEight`: propext, Quot.sound.
- `PackingWitness.witness_size`, `witness_valid`, `witness_pairwise`: no axioms.
- `PackingWitness.witness_distinct_supports`, `witness_no_common_order`, `CliquePrune.clique_le_colors`: propext, Classical.choice, Quot.sound.

No sorry or native-decision axiom. These are component theorems; the exact C++ exhaustive search itself was not executed inside the Lean kernel.

The independently authored C++ implementation was compiled with `g++ -std=c++20 -O3 -Wall -Wextra -Werror check_packing.cpp -o check_packing`. It returned exit zero in about five seconds:

```
ordered_edges=1680 vertices=752 adjacency_edges=124716 target=12 exists=0 nodes=998313
target=11 exists=1 nodes=32
```

All 8P4 ordered edges are generated exactly once, and the fixed-edge graph retains just those on different supports with a reversed comparison relative to (0,1,2,3). Adjacency uses the identical criterion and is explicitly checked symmetric. Absence of a 12-clique in this graph rules out a 13-edge packing once the analytic reduction and amalgamation criterion are established. The 11-clique and separately kernel-checked twelve-edge witness confirm attainability.

The lease-scoped [push-only CI commit](https://github.com/FlareZ123/sniper/commit/bb5ce9f73ffdaec46bfd60934150bfb98f57c807) includes both exact test blobs and the workflow, pinned to ci/organizer, with a checksum-pinned Lean release and exact-output assertions. The [exact matching Actions run 49583523557](https://github.com/FlareZ123/sniper/actions/runs/49583523557) has queued job 152681128603; the read-only log request returned HTTP 404 before the job started. Local pass is established; do not infer a remote pass without the matching run's completed status. The code is retained on the immutable CI commit; concurrent main-branch advances prevented the initial atomic publication, so this evidence note links directly to the pinned tested artifacts.

No change to the original result classification, count, source/priority clearance, or stronger six-vertex result.
