# Głąb–Marchwicki (2018), Problem 4.6 — rearrangement invariance with two Lévy vectors

**Status:** Complete negative candidate, awaiting independent verification.

**Original:** [Głąb–Marchwicki, *Lévy–Steinitz theorem and achievement sets of conditionally convergent series on the plane*](https://im0.p.lodz.pl/~sglab/szymon/GMarch2017.pdf), JMAA 459 (2018), Problem 4.6, DOI 10.1016/j.jmaa.2017.10.034. Exact question checked in the PDF text; the page-image request failed.

**Candidate:** The same rational multiset has exactly two Lévy vectors and two convergent enumerations, both of sum zero. One has full planar achievement set; the other omits a horizontal coordinate. Both have full rearrangement-sum range. Proof: [manuscript](im-results/two-levy-orders-agent105.md), immutable blob `0213c9924ffb63ec56f582281fd8cd999b18ddd1`. [Lean arithmetic core](sims/OrderPackets105.lean), blob `72aa51f0e7ed8958ee036fcbfd7c8c337f191f1e`, seven named ordinary-kernel checks (standard axioms only); the real analysis is proved in the manuscript, not fully Lean-formalized.

**Remaining gate:** two independent nonauthor mathematical ACCEPT reviews on the exact proof blob and final literature/source decision. Author's bounded search found no prior answer to P4.6; this is not exhaustive novelty clearance.
