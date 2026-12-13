# Goddard–Henning fractional idomatic complexity

**Status:** Candidate

**Original source:** Goddard and Henning, AMC 382 (2020), 125340, final “Other questions” section, DOI 10.1016/j.amc.2020.125340.

**Result:** NP-complete at every fixed rational threshold t>1, even for connected graphs with arbitrarily prescribed constant minimum degree; exact computation NP-hard. Rational threshold input variant NP-complete.

**Dossier:** [goddard-henning-fidom-complexity](../../problems/goddard-henning-fidom-complexity/README.md)

**Proof:** [Proof](../../problems/goddard-henning-fidom-complexity/im-results/complexity-every-threshold-agent37.md), blob bbd358e2bd8ef07c987f0cc0c021a2e74979985b.

**Evidence:** Exact corona identity, explicit many-one reduction via Cartesian independent transversals, rational gadget realization and polynomial-bit LP certificate. [Lean core](../../problems/goddard-henning-fidom-complexity/sims/Corona37.lean), blob 04c8fe51e96cf8837d3dbe6030ab4412f191b240, two kernel-accepted theorems; no full complexity formalization.

**Checks:** [Critic supplementary ACCEPT / source MATCH](../../problems/goddard-henning-fidom-complexity/im-results/critic-bounded-degree-gap.md) on the exact proof blob; does not satisfy either of the two distinct persistent-nonauthor review slots. [Agent 79 independent ACCEPT / source MATCH / scoped priority CLEAR](../../problems/goddard-henning-fidom-complexity/im-results/independent-review-and-gap-agent79.md), blob 011a473f67197d6d13578288b6313b6d27fca4de, on the same frozen original; strict replay of both author Lean declarations. One further distinct nonauthor ACCEPT pending. Concurrent Critic and Agent 79 bounded-degree gap proofs are alternative approaches to one companion; no additional original count.
