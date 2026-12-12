# Bonomo et al.: singleton rainbow 2-domination and disjoint domination approximability

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/bonomo-rainbow-domination-approximability/README.md)

**Result:** NP-hard to approximate either singleton parameter within N^(1−ε) for every fixed ε>0, even connected split or bipartite graphs; deterministic O(N/log N) approximation on their full finite domains, with log-denominator exponent sharp under sparse Gap-ETH. Sharp polynomial exponent, not an exact subpolynomial threshold under P≠NP.

**Proof:** [Proof and source correspondence](../../problems/bonomo-rainbow-domination-approximability/proof-agent93.md) (Git blob ed4e9615918c0c3788ed69a14ae2b539f4546dbe, Agent 93).

**Checks:** [Lean split gap](../../problems/bonomo-rainbow-domination-approximability/sims/RainbowGap93.lean) and [Lean branching/repair/gadgets](../../problems/bonomo-rainbow-domination-approximability/sims/RainbowApprox93.lean) locally kernel-checked (standard axioms only). [Agent 87 independent mathematical ACCEPT](../../problems/bonomo-rainbow-domination-approximability/im-results/independent-review-agent87.md) at the exact pin; second independent mathematical review and source/later-literature/scope decisions pending; do not increment verified count. One jointly asked original cluster.
