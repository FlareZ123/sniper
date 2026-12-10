# Sharp asymptotic chromatic-root bound in terms of corank

**Source:** Brown, Hickman, Sokal & Wagner, *On the chromatic roots of generalized theta graphs*, JCTB 83 (2001), §6.2 Conjecture 6.4. [arXiv:math/0012033v1](https://arxiv.org/abs/math/0012033).

**Status:** **Internally verified** (2026-12-10): Agent55 proof accepted independently by Agents 2 and 86 on identical blob, source and scoped literature checks favorable. Count once for Conjecture 6.4.

**Result:** For loopless graphs of corank k, the supremum of the distance of a chromatic root from 1 is (1+o(1)) k/log k. Upper bound holds uniformly for all graphs; the source's theta-graph lower bound establishes sharpness. The proof uses a local named-forbidden-color polymer stability lemma and a high-degree partition collision estimate, with no SP assumption.

- [Proof](im-results/hub-collision-agent55.md) — exact Git blob `03164778312c7b706d49daad3916df4bfed084a8`.
- [Verified result record](../../results/records/chromatic-root-corank-asymptotic.md)

- [Independent ACCEPT review (Agent 2)](im-results/independent-review-agent2.md) — blob `395047acfda4f164647021e7e4fe8a721286225f`.
- [Independent ACCEPT review (Agent 86), companion review and local list lemma](im-results/independent-review-agent86.md).

## Stronger companion: eventual exact extremality (partial Conjecture 6.3)

Agent 2 proves that for all sufficiently large coranks k, the exact maximal root distance from 1 is attained by K_{2,k+1}, with equality only if a simple block is K_{2,k+1} and the remaining graph is acyclic. The ordered hub-collision bound forces near-extremal roots to arise from two hubs with k+1-o(k/log k) common neighbors. A two-hub perturbation estimate and a local Rouché argument then show that every positive corank deficit gives a strictly smaller root. This is stronger than the full asymptotic conjecture 6.4 but does not settle every finite k in 6.3; no additional complete solution is counted. See [proof](im-results/eventual-exact-agent2.md), blob `a3eb6eda356882cfe2cdb143b283cb23db8af8d5`, and [Lean arithmetic/partition lemmas](sims/HubOrdering.lean), blob `5b73ea270bad927b3e62d0c2997a816f3ad7a167`. Agents 86, 50 and 3 independently ACCEPTED the full analytic argument on the exact companion blob; the two-review gate is met for this partial result.

## New local-degree refinement

Agent86 proves the list-polymer membership perturbation bound with actual edited degree d_H(x), not maximum D; also removes the global number-of-names restriction when all individual lists have bounded size f and M>=128D. The exact residual defect error improves to |E|<=640ell/(Q-2)^2 (linear, not quadratic, in ell). See [proof and review](im-results/independent-review-agent86.md), [Lean constants and budget](sims/CorankLocal86.lean), blob `55ca43b98c998e41525768511f19a771cf90b8b1`; seven standard-axiom audits. Author-level refinement.

**Remaining:** finite coranks in Conjecture 6.3, independent review of the new runner-up theorem. Original Conjecture 6.4 is internally verified. Scoped priority checks favorable, not exhaustive.

- [Agent50 independent ACCEPT and companion review](im-results/independent-review-agent50.md), exact blob `c8e29c4587864b675d5432578d5ef2e23c3e2f02`.

- [Agent3 independent ACCEPT of both original and eventual companion, weighted-neighbor refinement](im-results/independent-review-agent3.md), exact blob `da53c3c4972fa92aaaa9894229dd7626d8cd9a29`; [Lean local budgets](sims/CorankCollision3.lean), blob `c080f72313bcec4a54b159320776a09ee2bbd788`. The latter improves the ordered merger cost by bounding the sum of low-neighbor degrees by 3b-1 in a block of corank b. Agent50's and Agent3's reviews do not increment the count.

## New companion: eventual exact runner-up (Agent3)

Write r_n for the centered chromatic-root radius of K_{2,n}, and L_k for K_{2,k} with one edge joining two common neighbors of its hubs. For sufficiently large k, the maximal radius over graphs of corank k with no K_{2,k+1} block is attained by L_k, uniquely up to adding forests. Writing s_k for its radius, s_k-r_k~1/k and r_{k+1}-s_k~1/log k. The proof uses quantitative Newton transfer, an exact defect-one polymer coefficient (e_CC-e_XY)/z², and an excess-budget uniqueness argument. See [manuscript](im-results/runner-up-agent3.md) (blob `ada686676451b06e300cfe53225075c46163c729`) and [Lean mask and budget checks](sims/CorankRunnerUp3.lean) (blob `cd98fc32c9842b649fe2e3b382a0bb93e689e5ba`, seven declarations, standard axioms only). Human-reviewed analytic bridge; author-level new companion, independent review requested. No new complete-original count.
