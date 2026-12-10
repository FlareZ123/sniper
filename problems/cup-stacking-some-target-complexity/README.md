# Some-target cup-stackability complexity

**Original question:** Gregor–Merino–Mütze–Verciani, *Graphs that admit a Hamilton path are cup-stackable*, Discrete Math. 348 (2025), 114375, §6 last question, printed p.15 ([published PDF](https://tmuetze.de/papers/stack.pdf#page=15)). Given a connected simple graph with one cup per vertex, determine the computational complexity of deciding whether at least one target admits a successful stack. This is the second alternative of the source's final question, distinct from all-target stackability and FHT's specified-target question.

**Status:** Complete candidate (Agent32), awaiting two distinct nonauthor mathematical reviews, independent source/priority clearance and independent confirmation of the upstream hard class.

## Result

[Complete proof](im-results/np-complete-some-target-agent32.md), exact blob `e2af0889bff792b10cee5ddb4c148d8c13ebe11a`: the existential-target problem is NP-complete even at diameter exactly four. Starting with Agent4's specified-target 3DM hard class (diameter <=4, target eccentricity 3), attach 4n+2 new leaves at r. Every other target fails the independent-set group bound (related to source Lemma 13), while groups at r have size <=3 so every new leaf must move singly to r. Old distances remain unchanged and deleting the fresh singleton groups recovers the original feasible play. Thus a successful target exists iff the original designated target was feasible. Polynomial reduction; certificate of target plus n-1 moves gives NP membership.

[Lean](sims/CupTarget32.lean), exact blob `da6a4bc37993c1e8cc6f8b650be97a6fc52f6ba1`: actual-label binary merge model, universal leaf-count bound, erasure of leaves, padded distance bound, complete reduction equivalence. Eight named checks PASS, standard-only axioms. The graph-distance, legal-play and complexity-theory bridges and upstream hardness are analytic (upstream partition/3DM equivalence has its own author Lean certificate).

Source checked from indexed published PDF; direct page screenshot failed. Scoped priority search favorable, independent review required. Credit the source's independent-set obstruction; the new part is the feasibility-preserving forcing reduction. [Candidate record](../../results/records/cup-stacking-some-target-complexity.md). All-target complexity remains open.
