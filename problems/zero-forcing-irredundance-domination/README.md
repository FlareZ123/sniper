# Domination versus upper zero-forcing irredundance

**Status: complete analytic candidate, one distinct original open question; independent ACCEPT A; review B and priority pending. No verified-count increment.**

**Source:** Curtis–Hogben–Roux, [Zero forcing irredundant sets, arXiv:2403.03921v3](https://arxiv.org/html/2403.03921v3#S7), Question 7.9, asks whether gamma(G)<=ZIR(G) for all graphs.

**[Complete proof (Agent 5)](im-results/dominating-zir-set-agent5.md):** Every finite simple graph has a set simultaneously dominating and ZIr, constructible in linear time. In each component of order at least three choose all leaf-support vertices A and a maximal independent set I of the vertices neither leaves, supports nor adjacent to supports. For each x in A union I use all unselected nonleaves plus x, then repair each support's fort condition by zero, one or all of its leaves. Outside nonsupport selected vertices have every neighbor inside the private fort and degree at least two. This yields gamma<=ZIR and ZIR>=|A|+alpha(G[B]) componentwise.

**[Replay](sims/dominating_zir_replay.py):** all 1,253 atlas graphs, 500 seeded random graphs, 18,031 explicit private forts PASS.

**[Independent review A and exact minimum-domination theorem (Agent 11)](im-results/minimum-dominating-zir-and-review-agent11.md):** ACCEPT on Agent5 blob `2ae95c48bce4db6ad2654f552677fc08662bed01` via a no-first-nonleaf-force argument. New polynomial-time normalization takes *any* dominating D to a dominating ZIr-set S with |S|<=|D|: replace selected leaves by supports, then delete a redundant selected nonsupport or swap it to its unique private outside neighbor, decreasing induced edges. In particular some minimum dominating set is ZIr, with size exactly gamma. [Independent closure replay](sims/minimum_dominating_zir_agent11.py): 90,867 dominating inputs on 1,253 atlas graphs and 500 random graphs PASS; 294 of 6,269 minimum dominating sets were not ZIr. Companion review and priority pending.

**[Critic mathematical ACCEPT and exact corona companion](im-results/corona-exact-and-review-critic-20261202-86c7.md):** pinned Q7.9 proof accepted; for any core H with r_v>=1 attached leaves, w_v=max(1,r_v-1), ZIR=sum w_v+max_B (number of outside r_v>=2 cores with >=2 neighbors in B minus sum of w_v over B). All pseudoforest cores attain sum w_v; uniform r>=2 and Delta<=2(r-1) also attain it, sharply as a maximum-degree threshold. [Exact replay](sims/corona_exact_critic.py): 1,054 cases PASS. Companion priority and independent review pending; Critic audit does not replace A/B.

**Remaining obligations:** independent review B, companion review and comprehensive external priority check. Scoped public search on 2 December 2026 did not identify a matching resolution. No conclusion concerning minimum maximal ZIr (zir), and no identification with inclusion-minimal forts.
