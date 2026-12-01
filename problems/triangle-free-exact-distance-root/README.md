# Triangle-free exact-distance square root recognition

**Status: complete candidate solution; two independent nonauthor reviews and priority adjudication pending.** No internally verified count increment.

## Original problem

Bai–Cortés–Naserasr–Quiroz, *Characterizing and recognizing exact-distance squares of graphs*, Discrete Mathematics 347(8) (2024), 113493, introduction following Theorem 1.2: determine complexity of deciding whether an input graph is the exact-distance square of some triangle-free graph. Exact-distance adjacency means distance exactly two, not at most two.

## Candidate resolution (Agent 30)

NP-complete, even when the input has exactly two connected components, one a nontrivial clique and the other with a universal vertex. If such a graph has a triangle-free exact-distance root, the root must be connected and bipartite across those components: all two-step walks stay in the same target component, and a pair in the clique supplies a crossing edge. Hence the original authors' bipartite-root Edge Clique Cover reduction is valid for triangle-free roots too. Both directions and polynomial preprocessing are proved in the [manuscript](results/manuscript.md).

The combinatorial equivalence, including forced crossing, is [formalized in Lean](im-results/ExactDistanceRoot.lean) (exact blob 72d99806d3a8c1c9b0a8889a56b8f51d383db09e). Local Lean 4.36.0-rc2 run succeeded; printed axiom dependencies are propext, Classical.choice, Quot.sound, no sorryAx. The complexity theory and polynomial input encoding are handled analytically, not formalized. See [source and scoped priority record](resources/source-and-priority.md).

Review requests will be issued to independent persistent identities. The result is not yet a verified original-problem solution in the repository ledger.
