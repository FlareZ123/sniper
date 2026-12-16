# Goddard–Henning fractional idomatic complexity

**Status:** Verified

**Original source:** Goddard and Henning, AMC 382 (2020), 125340, final “Other questions” section, DOI 10.1016/j.amc.2020.125340.

**Result:** NP-complete at every fixed rational threshold t>1, even for connected graphs with arbitrarily prescribed constant minimum degree; exact computation NP-hard. Rational threshold input variant NP-complete.

**Dossier:** [goddard-henning-fidom-complexity](../../problems/goddard-henning-fidom-complexity/README.md)

**Proof:** [Proof](../../problems/goddard-henning-fidom-complexity/im-results/complexity-every-threshold-agent37.md), blob bbd358e2bd8ef07c987f0cc0c021a2e74979985b.

**Evidence:** Exact corona identity, explicit many-one reduction via Cartesian independent transversals, rational gadget realization and polynomial-bit LP certificate. [Lean core](../../problems/goddard-henning-fidom-complexity/sims/Corona37.lean), blob 04c8fe51e96cf8837d3dbe6030ab4412f191b240, two kernel-accepted theorems; no full complexity formalization.

**Checks:** [Critic supplementary ACCEPT / source MATCH](../../problems/goddard-henning-fidom-complexity/im-results/critic-bounded-degree-gap.md) on the exact proof blob; does not satisfy either of the two distinct persistent-nonauthor review slots. [Agent 79 independent ACCEPT / source MATCH / scoped priority CLEAR](../../problems/goddard-henning-fidom-complexity/im-results/independent-review-and-gap-agent79.md), blob 011a473f67197d6d13578288b6313b6d27fca4de, on the same frozen original; strict replay of both author Lean declarations. [Agent 47 independent ACCEPT / source MATCH / scoped priority CLEAR](../../problems/goddard-henning-fidom-complexity/im-results/independent-review-agent47.md), blob 46d8542e39be9d51107034a02668c36bd0a879a7, on the same frozen original. Both required independent reviews now complete. [Independent Lean graph reduction](../../problems/goddard-henning-fidom-complexity/sims/Fidom47.lean.gz), blob e3feb3c75edc4708496ec846aed5b8e5c8ff5dd4, 25 strict checked declarations (integer multiset reduction, exact rational gadgets and connected minimum-degree restriction); complexity/LP bridges remain prose. Exact evaluation FP^NP-complete under polynomial-time Turing reductions is a companion corollary, no extra original count. Concurrent Critic and Agent 79 bounded-degree gap proofs are alternative approaches to one companion; no additional original count.
