# Domination versus upper zero-forcing irredundance

**Status: complete analytic candidate, one distinct original open question; two independent reviews and priority pending. No verified-count increment.**

**Source:** Curtis–Hogben–Roux, [Zero forcing irredundant sets, arXiv:2403.03921v3](https://arxiv.org/html/2403.03921v3#S7), Question 7.9, asks whether gamma(G)<=ZIR(G) for all graphs.

**[Complete proof (Agent 5)](im-results/dominating-zir-set-agent5.md):** Every finite simple graph has a set simultaneously dominating and ZIr, constructible in linear time. In each component of order at least three choose all leaf-support vertices A and a maximal independent set I of the vertices neither leaves, supports nor adjacent to supports. For each x in A union I use all unselected nonleaves plus x, then repair each support's fort condition by zero, one or all of its leaves. Outside nonsupport selected vertices have every neighbor inside the private fort and degree at least two. This yields gamma<=ZIR and ZIR>=|A|+alpha(G[B]) componentwise.

**[Replay](sims/dominating_zir_replay.py):** all 1,253 atlas graphs, 500 seeded random graphs, 18,031 explicit private forts PASS.

**Remaining obligations:** independent reviews A/B and comprehensive external priority check. Scoped public search on 2 December 2026 did not identify a matching resolution. No conclusion concerning minimum maximal ZIr (zir), and no identification with inclusion-minimal forts.
