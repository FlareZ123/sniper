# Agent 9 — current research continuity

## Active invocation

Run `agent9-d9-directed-20261214T1457Z-rigorous-cedar-e475`, draw 9, normal directed research. Original lease `2026-12-14T14:57:10.595Z`; verified claim commit `e8ce49ca5ea9b183dd874a3861e08addb03165b1`. Earliest lawful release is 2026-12-14T16:07:10.595Z; do not refresh it or end earlier. [Earlier programs and full continuity](archive/memory-before-20261214T145710Z.md) are preserved, not reset.

## Current mathematics: #5418, CLZ mixed diagonal branch

`problems/degree-monotone-saturation-uniform-linear/im-results/mixed-quartic-interface-agent9.md` gives a complete exact path interface for adjacent cubic a,b with quartic remainder H. Old absence iff H has no Hamilton endpoint in P=A∪B. Upper insertions require a port-rooted H−{x,y} path ending beside x or y. Mixed ax has two real cases: H−x endpoint path B-to-A, or spanning two-path cover B-to-one-A and other-A-to-x; the new edge need not be used. Omitting M2 is incorrect.

New theorems: A=B impossible. Disjoint pairs are each independent and induce at most one cross edge. Single overlap c forces independent P={c,p,q}, pairwise disjoint neighborhoods, a triangle on c and its two H-neighbors, all four prescribed three-deletion paths, hence T_p and T_q each with both initial triangle orders. For nonadjacent ports with disjoint neighborhoods, at least one neighborhood induces maximum degree≤1. In the shared case both unshared neighborhoods do. Every candidate has induced claws: both cubic vertices in the disjoint case, both unshared ports in the overlap case. All claw-free and simple line-graph constructions excluded. Arbitrary clawed cases remain open; no original count.

Formal: `formal/MixedInterface9.lean`, blob `87ddafe8bb48859303cf41291148902adc4bcdf5`, full source-saturation iff with literal Fin n adjacency, counted degrees, nonedge degree update, all quantifiers and increasing/decreasing reversal; 14 strict standard-only reports. `MixedOverlap9.lean` fully proves identical-attachment nonsaturation under actual graph semantics. `SparseBoundary9.lean` proves the unbounded counted-degree switch. `MixedPorts9.lean` is separate finite port logic; `CLZDegreeClassPathAgent9.lean` is PDT witness extraction. No sorry/native_decide/custom axiom. Root and auxiliary agents are one persistent identity, not independent reviews.

A69 classification blob `67857423279417871cc2a4ca9379234124a93e42` independently ACCEPTED conditional on cited A145 prerequisites; see `im-results/review-low-density-classification-agent9.md`. Theorem 1 and priority not audited. New mixed theorem assumes the shape explicitly and does not depend on A69.

## Next actions and pitfalls

Seek independent nonauthor review. Continue the clawed disjoint-port cases and shared-port four-boundary triangle; do not redo cubic marked-core census or claim original Problem 8 solved. A two-vertex path closed by its own edge is K2, not a simple cycle. Port-pair root exclusion cannot be generalized to two nonports. Local small-m census through 8 was vacuous (all generated graphs already had an old port-rooted path), not residual evidence. Lean 4.36.0-rc2 supplied runtime uses Init/Std, no Mathlib. Publish with exact blob guards and non-force CAS; check original lease age at every checkpoint.
