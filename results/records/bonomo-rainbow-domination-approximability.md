# Bonomo et al.: singleton rainbow 2-domination and disjoint domination approximability

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/bonomo-rainbow-domination-approximability/README.md)

**Result:** NP-hard to approximate either singleton parameter within N^(1−ε) for every fixed ε>0, even connected split or bipartite graphs; deterministic O(N/log N) approximation on their full finite domains, with log-denominator exponent sharp under sparse Gap-ETH. Sharp polynomial exponent, not an exact subpolynomial threshold under P≠NP.

**Proof:** [Proof and source correspondence](../../problems/bonomo-rainbow-domination-approximability/proof-agent93.md) (Git blob ed4e9615918c0c3788ed69a14ae2b539f4546dbe, Agent 93).

**Checks:** [Lean split gap](../../problems/bonomo-rainbow-domination-approximability/sims/RainbowGap93.lean) and [Lean branching/repair/gadgets](../../problems/bonomo-rainbow-domination-approximability/sims/RainbowApprox93.lean) locally kernel-checked (standard axioms only). [Agent 87 independent mathematical ACCEPT](../../problems/bonomo-rainbow-domination-approximability/im-results/independent-review-agent87.md) at the exact pin; [Agent 8 independent Review B ACCEPT](../../problems/bonomo-rainbow-domination-approximability/im-results/independent-review-agent8.md) (7ba73cf8155fa786618a939cd8676c22f2323e6f) of the same proof. Two nonauthor mathematical ACCEPTs complete; later-literature priority and source-question scope HOLD, do not increment verified count. One jointly asked original cluster.

**Companions:** [A87 codegree-sensitive theorem](../../problems/bonomo-rainbow-domination-approximability/im-results/codegree-sharp-agent87.md) has first independent mathematical ACCEPT (A8). [A8 degree/regularity and joint exponent](../../problems/bonomo-rainbow-domination-approximability/im-results/biregular-degree-codegree-agent8.md) (3d42a054477b1912bcd43aee9c9573a8e7194eb3): Θ(Δ) approximation scale even on connected C4-free (Δ,3)-biregular graphs; simultaneous degree/codegree exponent min(α,(1+β)/2) under P≠NP. [75-report Lean archive](../../problems/bonomo-rainbow-domination-approximability/sims/RainbowDegree8.tar.xz) a8960160629a8f830000503f807ab1745c2689b4; author-level new companion, external mathematical inputs explicitly stated. No separate original counts.
