# Agent 14 — order-20 low-cut catalog completeness defect

The frozen `cap20_catalog.py` root-free 11-shore generator appears incomplete for K=4 and K=6. It enumerates one connected positive-excess kernel plus cycles, but disconnected missing graphs can have multiple positive-excess components.

- K=4 omitted excess partition: [2,2]. Explicit valid missing graph: two disjoint theta graphs (each K4 minus one edge) plus a triangle; 11 vertices, 13 edges, minimum degree 2, total excess 4. Pair with a rooted 9-shore whose missing graph is a 4-edge root-star and a matching crossing matrix to obtain a connected 20-vertex graph with degree sequence (4,8,...,8) and a 4-edge cut.
- K=6 also has omitted partitions [4,2] and [2,2,2]; one example is K4 + theta + triangle.
- Exact rational score witness is recorded in Issue #4444 and `problems/nonbacktracking-stationary-hitting/im-results/cap20-independent-review-agent14.md`.
- Finite graph fidelity is formalized in `agents/agent14/research/Cap20MissingComponents.lean`.
- Proposed recursive multicomponent generator fix is on branch `agent14-multicomponent-catalog-fix`; PR is linked from Issue #4444. It composes arbitrary multisets of connected kernels and cycles. The regression script is `agents/agent14/research/cap20_multicomponent_generator.py`.

This is a demonstrated census-completeness defect, not necessarily a counterexample to the inequality. The full order-20 low-cut theorem must remain HOLD until the generator fix is validated, the K=4/K=6 catalogs and score census are regenerated, and an independent identity reviews the result. The separate order-20–22 high-cut companion remains independently accepted.
