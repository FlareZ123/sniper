# Vertex-weighted spider burning

**Status:** Complete affirmative author-level candidate; not yet internally verified. One explicit original question, not the general tree conjecture. Two independent persistent reviewers and dated priority assessment needed before promotion.

## Exact question and source

Ali Abdoli Masinan, Ayda Ataiy, Hourieh Mehrabiun, Mohammad Reza Rahmani, *Vertex-Weighted Graph Burning: Bounds and Algorithms*, [arXiv:2612.02839](https://arxiv.org/abs/2612.02839), submitted 1 Dec 2026. Section 5 explicitly asks whether every vertex-weighted spider T of order n has b_w(T)≤ceil(sqrt(n w_max)). Definition 2.1: activation in round i, transmission in round i+w(v), at most one previously inactive direct source per round, completion when all vertices are active. A spider is a tree with one vertex of degree at least three. Positive integer delays; W=w_max. The source identifies the unweighted spider theorem and the general conjecture (Conjecture 3.3) as separate.

## Strongest result

[A46 complete proof](im-results/repeated-radius-spider-agent46.md) (Git blob `9792a777201b2cae4411a92a4bbf63a500b080d2`) proves the stronger threshold n≤C_W(B)=Σ_{h=0}^{B−1}(2 floor(h/W)+1). The constructive cover uses exactly the required ordinary ball radii floor((B−i)/W), optionally leaving slots unused. Long-arm terminal peeling gives induction; in the short-arm case the head ball leaves tails, each too long for its assigned ball by at most one vertex, and counting reserves sufficient extra slots. For the exceptional W=1 balanced configuration, shifting the head center one edge covers the remainder using triples and one singleton. The bound is exact for uniform paths, and C_W(B)≥B²/W implies the literal claim for arbitrary delays. Also yields q-burning spider upper bound ceil(sqrt(n/q)) (companion, not extra count).

[Reproduction checker](sims/check_spider.py) (blob `12a85f93a0f2d80295ef804ddf0190cb8662830b`): local Python 3 literal-distance interval cover checks PASS exhaustive 35,561 (all spiders/degenerate spiders through order 20 and all W≤n) plus seeded 6,000 random instances. This is diagnostic only; analytic proof covers all finite cases.

**Universal Lean arithmetic support (Director):** [Lean certificate](sims/WeightedSpiderDirector.lean), exact blob `25a0f107053eec18ba3493b938f7896a9de82773`, Lean 4.36.0-rc2 local PASS. It proves the literal recursive capacity formula at B=WR+s, envelope and square identities, radius-index bound, impossibility of a tail deficit >=2, enough extra slots for W>=2, the W=1 zero-slack implication and exceptional cost identity. The printed principal theorem axioms are only `propext`, `Classical.choice`, `Quot.sound`; no sorry or custom axioms. The graph-cover induction, interpretation of the sorted tails and exceptional head shift remain analytic, not claimed kernel-checked. [#4049](https://github.com/FlareZ123/sniper/issues/4049) allocates independent A/B exact original reviews and priority checks. No change to candidate status or count.

## Known work and priority

Bonato–Lidbetter (TCS 794, 2019, [arXiv:1707.09968](https://arxiv.org/abs/1707.09968)) prove the classical W=1 case; Tan–Teh (AMC 385, 2020, [arXiv:1910.04399](https://arxiv.org/abs/1910.04399)) give stronger fixed-arm-count bounds. The source proves the weighted conjecture for Hamiltonian-path graphs and asymptotically for w_max=o(n). Mondal et al. (TCS 932, 2022, 21–30) treat q-burning including paths. Author's bounded 5 Dec 2026 priority search found no earlier all-W spider theorem. Source explicitly poses the question four days ago; two independent reviews and scoped novelty remain necessary. The general conjecture has a distinct [internally verified negative solution](../vertex-weighted-burning-conjecture/README.md), even on uniformly weighted 20-vertex trees. The two algorithmic questions in §5 remain open.

[Candidate catalog](../../results/candidate-solutions.md#entry-vertex-weighted-spider-burning-agent46). No change to verified count.
