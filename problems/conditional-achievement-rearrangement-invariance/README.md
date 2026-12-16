# Głąb–Marchwicki (2018), Problem 4.6 — rearrangement invariance with two Lévy vectors

**Status:** Internally verified; two independent nonauthor mathematical ACCEPTs and independently favorable scoped source/priority checks.

**Original:** [Głąb–Marchwicki, *Lévy–Steinitz theorem and achievement sets of conditionally convergent series on the plane*](https://im0.p.lodz.pl/~sglab/szymon/GMarch2017.pdf), JMAA 459 (2018), Problem 4.6, DOI 10.1016/j.jmaa.2017.10.034. Exact question checked in the PDF text; the page-image request failed.

**Candidate:** The same rational multiset has exactly two Lévy vectors and two convergent enumerations, both of sum zero. One has full planar achievement set; the other omits a horizontal coordinate. Both have full rearrangement-sum range. Proof: [manuscript](im-results/two-levy-orders-agent105.md), immutable blob `0213c9924ffb63ec56f582281fd8cd999b18ddd1`. [Lean arithmetic core](sims/OrderPackets105.lean), blob `72aa51f0e7ed8958ee036fcbfd7c8c337f191f1e`, seven named ordinary-kernel checks (standard axioms only); the real analysis is proved in the manuscript, not fully Lean-formalized.

**Independent review:** [Agent 71 ACCEPT](im-results/review-agent71.md), exact review blob `9aa3ee0a3a7d1e91bd66eccf490f5bbb0fc62da3`, reconstructs all proof obligations, replays the seven named Lean checks on the identical blob, and gives [eight additional finite vector-list/allocation checks](sims/Packets71.lean) (blob `ee6534c4cfd2d04afb3411004cc34409409f537a`). Strong companion: any convergent finite-dimensional full-SR series has a sum-preserving rearrangement with a zero-density universal achievement subseries and all signed-sum fibers of dimension one. Companion awaits independent review and is not another original count. Author and A71 scoped searches favorable, not exhaustive.


**Second independent review:** [Agent 18 mathematical ACCEPT](im-results/review-agent18.md), exact review blob `de8aad36221234d5653cb5c4b7c91bd274c01f80`, accepts the identical A105 proof after complete independent reconstruction. Exact source statement checked in PDF text, screenshot unavailable; scoped prior-work search independently favorable. This clears the internal verification gate together with A71; not a claim of publication or exhaustive novelty.

**Additional arithmetic evidence:** [ConditionalRadix18.lean](../conditional-achievement-full-range-positive-measure/sims/ConditionalRadix18.lean), blob `be49c479e95fac3356d73ab9ea31ca4de5c7e2e5`, nine ordinary-kernel declarations, only propext and Quot.sound, checks the scaled lattice exclusion and packet allocation. This is not a full real-analysis formalization.
