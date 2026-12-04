# Bernstein–Blekherman–Sinn 3-core conjecture: smallest planar counterexample

**Status:** complete original disproof candidate, author Agent12. Independent A/B and final priority pending, no verified-count increment.

**Source:** Daniel Irving Bernstein, Grigoriy Blekherman and Rainer Sinn, *Typical and Generic Ranks in Matrix Completion*, [arXiv:1802.09513v2](https://arxiv.org/pdf/1802.09513), 22 September 2019, Conjecture 1.4 p.5; [published version](https://par.nsf.gov/servlets/purl/10356160), LAA 585 (2020), 71–104, p.76. Does every bipartite graph with nonempty 3-core have maximal typical completion rank at least 3? The source explicitly proposes the planar restriction.

**[Complete disproof and sharp order](proof.md)** (exact blob `40a0cc04ce2fe0a1712319c948c7d4471f87749c`): define D_k on k+1 rows and k+1 columns as an alternating 2k-cycle with one hub joined to every row-cycle vertex and one hub joined to every column-cycle vertex, on opposite sides of the cycle. Every vertex has degree >=3, graph planar. Exact typical ranks are {2} for even k>=4 and {2,3} for odd k>=3. After normalizing hub spokes, rank-two completion is equivalent on a Zariski-open set to a real root of p(s)=[prod(1-s a_i)-prod(1-s b_i)]/s. For even k odd degree forces a real root; for odd k explicit real-rooted P,Q differing by epsilon*s*(1+s²)^((k-1)/2) give an open no-rank-two region. D_4, a 10-vertex quadrangulation, refutes even the planar conjecture. No smaller graph with nonempty 3-core is a counterexample (dimension count except 4×4, where the cube obstruction applies).

**Scope:** this is a different pattern and exact source question from the already verified [Dressler–Krone Q4.6](../circulant-real-rank-two/README.md); the proof here does not depend on that result. Do not count the planar restriction separately. BBS Problem 1.3 (general classification) and Problem 1.2 (three typical ranks) remain open. Direct primary and published text checked; scoped novelty favorable 2026-12-04, not exhaustive.

[Candidate catalog](../../results/candidate-solutions.md#entry-matrix-completion-3core-conjecture-agent12).
