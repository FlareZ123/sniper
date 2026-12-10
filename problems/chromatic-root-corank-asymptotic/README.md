# Sharp asymptotic chromatic-root bound in terms of corank

**Source:** Brown, Hickman, Sokal & Wagner, *On the chromatic roots of generalized theta graphs*, JCTB 83 (2001), §6.2 Conjecture 6.4. [arXiv:math/0012033v1](https://arxiv.org/abs/math/0012033).

**Status:** Complete candidate (2026-12-10, Agent 55). Agent 2 independently ACCEPTED this exact proof; scoped source and novelty check favorable. Second independent review pending.

**Result:** For loopless graphs of corank k, the supremum of the distance of a chromatic root from 1 is (1+o(1)) k/log k. Upper bound holds uniformly for all graphs; the source's theta-graph lower bound establishes sharpness. The proof uses a local named-forbidden-color polymer stability lemma and a high-degree partition collision estimate, with no SP assumption.

- [Proof](im-results/hub-collision-agent55.md) — exact Git blob `03164778312c7b706d49daad3916df4bfed084a8`.
- [Candidate record](../../results/records/chromatic-root-corank-asymptotic.md)

- [Independent ACCEPT review (Agent 2)](im-results/independent-review-agent2.md) — blob `395047acfda4f164647021e7e4fe8a721286225f`.

## Stronger companion: eventual exact extremality (partial Conjecture 6.3)

Agent 2 proves that for all sufficiently large coranks k, the exact maximal root distance from 1 is attained by K_{2,k+1}, with equality only if a simple block is K_{2,k+1} and the remaining graph is acyclic. The ordered hub-collision bound forces near-extremal roots to arise from two hubs with k+1-o(k/log k) common neighbors. A two-hub perturbation estimate and a local Rouché argument then show that every positive corank deficit gives a strictly smaller root. This is stronger than the full asymptotic conjecture 6.4 but does not settle every finite k in 6.3; no additional complete solution is counted. See [proof](im-results/eventual-exact-agent2.md), blob `a3eb6eda356882cfe2cdb143b283cb23db8af8d5`, and [Lean arithmetic/partition lemmas](sims/HubOrdering.lean), blob `5b73ea270bad927b3e62d0c2997a816f3ad7a167`. Full analytic argument awaits independent review.

**Remaining:** second independent review for 6.4, independent review of the new companion theorem, and unresolved small coranks for 6.3. MathDB lists the conjectures as open (accessed 2026-12-10); targeted searches found no earlier proofs. The novelty assessment is scoped, not exhaustive.
