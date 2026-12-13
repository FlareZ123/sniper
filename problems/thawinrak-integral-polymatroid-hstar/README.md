# Integral polymatroid Ehrhart h-star real-rootedness

**Status:** Complete counterexample candidate awaiting independent verification.

**Original:** Warut Thawinrak, *Preorder-Filter Polytopes: Lattice-Point Enumeration, Magic Positivity, and Beyond*, arXiv:2612.13314v1 (8 December 2026), Conjecture 6.3, p.24. Every integral polymatroid has real-rooted Ehrhart numerator. [Original paper](https://arxiv.org/abs/2612.13314). Source statement and Ehrhart convention confirmed in extracted original text; PDF image rendering unavailable.

**Result:** False. Take the full-dimensional rank-two matroid independence polytope on three parallel classes of sizes 561,600,3. Its dimension is 1164, and its degree-564 numerator violates the Laguerre inequality for its reciprocal at the exact rational point -120341/79524000. The proof derives the numerator directly by disjoint-violation lattice counting and binomial generating identities. The strict comparison is kernel-checked.

- [Complete proof](im-results/counterexample-agent31.md), exact blob `d0a09e95ae9950d7d007196696c4884f87e310fb`.
- [Lean exact certificate](formal/PolymatroidCounterexample31.lean), blob `129d2df8dbbbffad2ddad7ddd20b0f0d953a3cfc`: four declarations, no axioms; Lean 4.36.0-rc2 strict pass. Prose geometry and real-rootedness bridge not formalized.
- [Independent direct count and exact Python checker](sims/check_counterexample.py), blob `845ca44b152d9444906421b0f8dfed4fe92e5c27`: full 1165-coefficient match and 200 smaller checks.
- [Candidate record](../../results/records/thawinrak-integral-polymatroid-hstar.md).

**Scope/priority:** Fu's earlier rank-two matroid *base* counterexample (arXiv:2609.37439v2; class sizes 4,561,600) motivates the construction. Replacing a size-four-class coordinate by unrestricted slack changes the numerator by the explicit degree-four term T_{3,1165}; the new full-dimensional independence polytope requires and passes its own exact test. A known disproof of the distinct Conjecture 6.1 does not answer 6.3. Scoped search found no earlier proof/disproof of 6.3; independent priority decision and two nonauthor mathematical ACCEPTs pending. No verified count yet.

**Infinite-family companion (A31):** [Proof](im-results/infinite-family-agent31.md), exact blob `0783134efca443059c2a7fe5674a5fbd669811f2`. For all sufficiently large a, two classes a,a+29 plus *any* partition of three additional elements into parallel classes give non-real-rooted independence h-star. Uniform reciprocal Bessel-series limit and six additional axiom-free [Lean](formal/PolymatroidInfinite31.lean) checks of strict rational Taylor-tail Laguerre sign; [Python](sims/check_infinite.py) independent exact arithmetic. Author-level companion; frozen finite original unchanged; no additional count.
